<?php

namespace App\Http\Controllers;

use App\Models\OrderMaster;
use App\Models\SalesBillToken;
use App\Models\TokenWiseOrder;
use App\Models\TokenWiseOrderDetails;
use App\Models\TakeAwayDetails;
use App\Models\MergeMaster;
use App\Models\MergeDetails;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class OrderMasterController extends Controller
{
    public function index($id)
    {
        $orders = DB::select('SELECT * FROM get_all_order_masters(?)', [$id]);

        if (!empty($orders)) {
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Order Masters',
                'details' => $orders,
            ], 200);
        } else {
            return response()->json([
                'status' => 404,
                'error' => true,
                'message' => 'No Data Found!',
                'details' => [],
            ], 404);
        }
    }

    public function getOrderMaster(Request $request)
	{
		$orders = DB::select('SELECT * FROM public.get_all_order_masters_byid(?, ?)', [
            $request->OrderMasterId,
            $request->branchId,
        ]);

		// Check if found
		if (empty($orders)) {
			return response()->json([
				'status' => 404,
				'error' => true,
				'message' => 'Order Not Found',
			], 404);
		}

		// Convert to object (since DB::select returns an array)
		$orders = (array) $orders[0];

		// Step 2: Get details using id
		$ordersDetails = DB::select('SELECT * FROM public.get_tokenwiseorder_details(?, ?)', [$orders['OrderMasterId'],$orders['branchId']]);

		// Step 3: Attach details to master data
		$orders['orderDetails'] = $ordersDetails;

		// Step 4: Return combined JSON response
		return response()->json([
			'status' => 200,
			'error' => false,
			'message' => 'Order data retrieved successfully',
			'details' => $orders,
		], 200);
	}

    public function store(Request $request)
	{
		DB::beginTransaction();
		try {

			$prefix_zeros = 5;
            $maxInvoice = (int) (OrderMaster::max(DB::raw('CAST("OrderMasterId" AS INTEGER)')) ?? 0);
            $nextInvoice = $maxInvoice + 1;

            $formattedInvoiceNo = str_pad($nextInvoice, $prefix_zeros, '0', STR_PAD_LEFT);

            // Insert 
            $result = DB::select('SELECT insert_order_master(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS out_OrderMasterId', [
                (OrderMaster::max('OrderMasterId') ?? 0) + 1,
                $formattedInvoiceNo, // OrderNo
                $request->O,
                $request->OrderTime,
                $request->LedgerId,
                $request->SubTotal,
                $request->DiscountAmount,
                $request->VatAmount,
                $request->GrandTotal,
                $request->CashLedgerId,
                $request->CashAmount,
                $request->CardLedgerID,
                $request->CardAmount,
                $request->creditAmount,
                $request->BillStatus,
                $request->table_id,
                $request->userId,
                $request->mergeStatus,
                $request->mergeId,
                $request->orderType,
                $request->branchId,
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                $request->CreatedUser,
                NULL, //ModifiedDate
                NULL  // ModifiedUser
            ]);
            
            // dd($result);
            $insertedId = $result[0]->out_ordermasterid ?? null;

            if (!$insertedId) {
                return response()->json([
                    'status' => 500,
                    'error' => true,
                    'message' => 'Failed to Insert Order Master',
                ], 500);
            }

			// Get Eloquent instance
            $order = OrderMaster::find($insertedId);

            $SalesBillToken = (int) (SalesBillToken::max(DB::raw('CAST("billTokenNo" AS INTEGER)')) ?? 0);
            $tokenNo = $SalesBillToken + 1;

            $updateToken = DB::select('SELECT update_token_no(?, ?) AS success', [
                $tokenNo,
                $request->branchId
            ]);

            if ($updateToken[0]->success) {
                $result = DB::select('SELECT insert_tokenwiseorder(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS out_tokenId', [
                    (TokenWiseOrder::max('tokenId') ?? 0) + 1,
                    $order->OrderMasterId, //  OrderId
                    $order->OrderNo,  // OrderNo
                    $tokenNo,  // tokenNo
                    $request->grand_total,
                    $request->billStatus,
                    $request->salesMasterId,
                    $request->branchId,
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                    $request->CreatedUser,
                    NULL, // ModifiedDate
                    NULL // ModifiedUser
                ]);

                $insertedTokenId = $result[0]->out_tokenid;
            }

            // Insert orderDetails
            if ($request->has('orderDetails')) {
                foreach ($request->orderDetails as $qd) {

                    $details = DB::select('SELECT insert_tokenwiseorder_details(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS out_tokedetailsId', [
                        (TokenWiseOrderDetails::max('tokedetailsId') ?? 0) + 1,
                        $insertedTokenId, // tokenId
                        $order->OrderMasterId, // OrderId
                        $tokenNo, // tokenNo
                        $qd['ProductCode'],
                        $qd['ProductName'],
                        $qd['Product_description'],
                        $qd['Qty'],
                        $qd['UnitId'],
                        $qd['PurchaseCost'],
                        $qd['SalesRate'],
                        $qd['ExcludeRate'],
                        $qd['Subtotal'],
                        $qd['VatId'],
                        $qd['VatAmount'],
                        $qd['TotalAmount'],
                        $request->branchId,
                        now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                        $request->CreatedUser,
                        NULL, // ModifiedDate
                        NULL // ModifiedUser
                    ]);
                }
            }

            if ($request->orderType === 'takeaway') {
                $result = DB::select('SELECT insert_takeawaydetails(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS out_takeawayId', [
                    (TakeAwayDetails::max('takeawayId') ?? 0) + 1,
                    $request->CreatedUser,
                    $order->OrderMasterId,  // orderId
                    $request->OrderDate,
                    $request->customerName,
                    $request->address,
                    $request->phoneNo,
                    $request->remarks,
                    $request->branchId,
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                    $request->CreatedUser,
                    NULL, // ModifiedDate
                    NULL // ModifiedUser
                ]);
            }

            DB::select('SELECT update_table_status(?, ?, ?)', [
                $request->table_id, // table_id
                1, // status
                $request->branchId
            ]);


			DB::commit();

			return response()->json([
				'status' => 201,
				'error' => false,
				'message' => 'Order Master and Details Inserted Successfully',
                'details' => [
                    'OrderMasterId' => $order->OrderMasterId,
                    'OrderNo' => $order->OrderNo,
                ]
			], 201);

		} catch (\Throwable $e) {
			DB::rollBack();
			return response()->json([
				'status' => 500,
				'error' => true,
				'message' => $e->getMessage(),
			], 500);
		}
	}

    // public function update(Request $request, $id)
	// {
    //     $order = OrderMaster::find($id);

	// 	if (!$order) {
	// 		return response()->json([
	// 			'status' => 404,
	// 			'error' => true,
	// 			'message' => 'Order Not Found',
	// 		], 404);
	// 	}
	// 	DB::beginTransaction();
	// 	try {
    //         $result = DB::select('SELECT update_order_master(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS success', [
    //             $id,
    //             $order->OrderNo,
    //             $request->OrderDate,
    //             $request->OrderTime,
    //             $request->LedgerId,
    //             $request->SubTotal,
    //             $request->DiscountAmount,
    //             $request->VatAmount,
    //             $request->GrandTotal,
    //             $request->CashLedgerId,
    //             $request->CashAmount,
    //             $request->CardLedgerID,
    //             $request->CardAmount,
    //             $request->creditAmount,
    //             $request->BillStatus,
    //             $request->table_id,
    //             $request->userId,
    //             $request->mergeStatus,
    //             $request->mergeId,
    //             $request->orderType,
    //             $request->branchId,
    //             now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
    //             $request->ModifiedUser
    //         ]);

    //         $SalesBillToken = (int) (SalesBillToken::max(DB::raw('CAST("billTokenNo" AS INTEGER)')) ?? 0);
    //         $tokenNo = $SalesBillToken + 1;

    //         $updateToken = DB::select('SELECT update_token_no(?, ?) AS success', [
    //             $tokenNo,
    //             $request->branchId
    //         ]);

    //         if ($updateToken[0]->success) {
    //             DB::select('SELECT delete_tokenwise_order(?, ?)', [
    //                 $order->OrderMasterId, // OrderId
    //                 $order->OrderNo // OrderNo
    //             ]);

    //             $result = DB::select('SELECT insert_tokenwiseorder(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS out_tokenId', [
    //                 (TokenWiseOrder::max('tokenId') ?? 0) + 1,
    //                 $order->OrderMasterId, // OrderId
    //                 $order->OrderNo,    // OrderNo
    //                 $tokenNo,   // tokenNo
    //                 $request->grand_total,
    //                 $request->billStatus,
    //                 $request->salesMasterId,
    //                 $request->branchId,
    //                 $order->CreatedDate,
    //                 $order->CreatedUser,
    //                 now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // ModifiedDate
    //                 $request->ModifiedUser // ModifiedUser
    //             ]);

    //             $insertedTokenId = $result[0]->out_tokenid;
    //         }

    //         // Insert orderDetails
    //         if ($request->has('orderDetails')) {
    //             DB::select('SELECT delete_tokenwiseorder_details(?, ?)', [
    //                 $order->OrderMasterId, // OrderId
    //                 $order->OrderNo // tokenId
    //             ]);

    //             foreach ($request->orderDetails as $qd) {

    //                 $details = DB::select('SELECT insert_tokenwiseorder_details(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS out_tokedetailsId', [
    //                     (TokenWiseOrderDetails::max('tokedetailsId') ?? 0) + 1,
    //                     $insertedTokenId, // tokenId
    //                     $order->OrderMasterId, // OrderId
    //                     $tokenNo, // tokenNo
    //                     $qd['ProductCode'],
    //                     $qd['ProductName'],
    //                     $qd['Product_description'],
    //                     $qd['Qty'],
    //                     $qd['UnitId'],
    //                     $qd['PurchaseCost'],
    //                     $qd['SalesRate'],
    //                     $qd['ExcludeRate'],
    //                     $qd['Subtotal'],
    //                     $qd['VatId'],
    //                     $qd['VatAmount'],
    //                     $qd['TotalAmount'],
    //                     $request->branchId,
    //                     now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
    //                     $request->CreatedUser,
    //                     NULL, // ModifiedDate
    //                     NULL // ModifiedUser
    //                 ]);
    //             }
    //         }

    //         if ($request->orderType === 'takeaway') {
    //             $result = DB::select('SELECT insert_takeawaydetails(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS out_takeawayId', [
    //                 (TakeAwayDetails::max('takeawayId') ?? 0) + 1,
    //                 $request->CreatedUser,
    //                 $order->OrderMasterId,  // orderId
    //                 $request->OrderDate,
    //                 $request->customerName,
    //                 $request->address,
    //                 $request->phoneNo,
    //                 $request->remarks,
    //                 $request->branchId,
    //                 now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
    //                 $request->CreatedUser,
    //                 NULL, // ModifiedDate
    //                 NULL // ModifiedUser
    //             ]);
    //         }

    //         DB::select('SELECT update_table_status(?, ?)', [
    //             $request->table_id, // table_id
    //             1 // status
    //         ]);


	// 		DB::commit();

	// 		return response()->json([
	// 			'status' => 201,
	// 			'error' => false,
	// 			'message' => 'Order Master and Details Inserted Successfully',
    //             'details' => [
    //                 'OrderMasterId' => $order->OrderMasterId,
    //                 'OrderNo' => $order->OrderNo,
    //             ]
	// 		], 201);

	// 	} catch (\Throwable $e) {
	// 		DB::rollBack();
	// 		return response()->json([
	// 			'status' => 500,
	// 			'error' => true,
	// 			'message' => $e->getMessage(),
	// 		], 500);
	// 	}
	// }

    public function getOrderMasterDate(Request $request)
    {
        DB::beginTransaction();
		try {

            $result = DB::select('SELECT * FROM public.get_all_order_masters_date(?, ?, ?, ?)', [
                $request->FromDate,
                $request->ToDate, 
                $request->userId, 
                $request->branchId
            ]);

            DB::commit();

            return response()->json([
                'status' => 201,
                'error' => false,
                'message' => 'Order data retrieved successfully',
                'deatils' => $result,

            ], 201);
        } catch (\Throwable $e) {
			DB::rollBack();
			return response()->json([
				'status' => 500,
				'error' => true,
				'message' => $e->getMessage(),
			], 500);
		}
    }

    public function MoveTableOrder(Request $request)
    {
        DB::beginTransaction();
		try {

            $result = DB::select('SELECT update_order_master_by_move(?, ?, ?, ?)', [
                $request->OrderMasterId,
                $request->table_id,
                $request->userId,
                $request->branchId
            ]);

            DB::select('SELECT update_table_status(?, ?, ?)', [
                $request->table_id, // table_id
                1, // status
                $request->branchId
            ]);

            DB::commit();

            return response()->json([
                'status' => 201,
                'error' => false,
                'message' => 'Table moved successfully'
            ], 201);
        } catch (\Throwable $e) {
			DB::rollBack();
			return response()->json([
				'status' => 500,
				'error' => true,
				'message' => $e->getMessage(),
			], 500);
		}
    }

    public function MergeTableOrder(Request $request)
    {
        DB::beginTransaction();
		try {
            if ($request->mergeId == '0') {

                $result = DB::select('SELECT insert_merge_master(?, ?, ?, ?, ?, ?, ?) AS out_mergeId', [
                    (MergeMaster::max('mergeId') ?? 0) + 1,
                    $request->tableId,
                    $request->orderId,
                    $request->mergeStatus,
                    $request->branchId,
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                    $request->CreatedUser,
                ]);

                $mergeId = $result[0]->out_mergeid ?? null;
                $mergeDetails = [];
                if ($request->has('mergetables')) {
                    foreach ($request->mergetables as $qd) {

                        DB::select('SELECT update_table_status(?, ?, ?)', [
                            $qd['table_id'], // table_id
                            1, // status
                            $qd['branchId']
                        ]);

                        $mergeDetails[] = [
                            'mergeId' => $mergeId,
                            'tableId' => $qd['table_id']
                        ];
                    }
                }

                DB::select('SELECT update_order_merge_status(?, ?, ?, ?)', [
                    $request->OrderMasterId, // OrderMasterId
                    $mergeId, // mergeId
                    1, // mergeStatus
                    $request->branchId //branchId
                ]);

            } else {

                $existflag = OrderMaster::where('mergeId', $request->mergeId)->exists();
                if ($existflag > 0) {
                    // exists
                    $mergeDetails = [];
                    if ($request->has('mergetables')) {
                        foreach ($request->mergetables as $qd) {

                            DB::select('SELECT update_table_status(?, ?, ?)', [
                                $qd['table_id'], // table_id
                                1, // status
                                $qd['branchId']
                            ]);

                            $mergeDetails[] = [
                                'mergeId' => $request->mergeId,
                                'tableId' => $qd['table_id']
                            ];
                        }
                    }
                } else {
                    // not exists

                    $result = DB::select('SELECT insert_merge_master(?, ?, ?, ?, ?, ?, ?) AS out_mergeId', [
                        (MergeMaster::max('mergeId') ?? 0) + 1,
                        $request->tableId,
                        $request->orderId,
                        $request->mergeStatus,
                        $request->branchId,
                        now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                        $request->CreatedUser,
                    ]);

                    $mergeId = $result[0]->out_mergeid ?? null;
                    $mergeDetails = [];
                    if ($request->has('mergetables')) {
                        foreach ($request->mergetables as $qd) {

                            DB::select('SELECT update_table_status(?, ?, ?)', [
                                $qd['table_id'], // table_id
                                1, // status
                                $qd['branchId']
                            ]);

                            $mergeDetails[] = [
                                'mergeId' => $mergeId,
                                'tableId' => $qd['table_id']
                            ];
                        }
                    }

                    DB::select('SELECT update_order_merge_status(?, ?, ?, ?)', [
                        $request->OrderMasterId, // OrderMasterId
                        $mergeId, // mergeId
                        1, // mergeStatus
                        $request->branchId //branchId
                    ]);
                }
            }

            foreach ($mergeDetails as $md) {
                $result = DB::select('SELECT insert_merge_details(?, ?, ?, ?, ?, ?, ?, ?) AS id', [
                    (MergeDetails::max('mergeDetailsId') ?? 0) + 1,
                    $md['mergeId'],
                    $md['tableId'],
                    $request->branchId,
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                    $request->CreatedUser,
                    NULL, // ModifiedDate
                    NULL  // ModifiedUser
                ]);
            }

            DB::commit();

            return response()->json([
                'status' => 201,
                'error' => false,
                'message' => 'Table merged successfully'
            ], 201);
        } catch (\Throwable $e) {
			DB::rollBack();
			return response()->json([
				'status' => 500,
				'error' => true,
				'message' => $e->getMessage(),
			], 500);
		}
    }

    public function getOrderByTokenListByDate(Request $request)
    {
        DB::beginTransaction();
		try {

            if($request->orderType === 'takeaway'){

                $orderMaster = DB::select("
                    SELECT * FROM get_takeaway_order_by_token_list_by_date(?, ?, ?, ?, ?, ?, ?)
                ", [
                    $request->FromDate,
                    $request->ToDate,
                    $request->userId,
                    $request->tableId,
                    $request->OrderMasterId,
                    $request->orderType,
                    $request->branchId
                ]);
            } else {
                $orderMaster = DB::select("
                    SELECT * FROM get_takeaway_order_by_token_list_by_date(?, ?, ?, ?, ?, ?, ?)
                ", [
                    NULL,
                    NULL,
                    NULL,
                    $request->tableId,
                    NULL,
                    NULL,
                    $request->branchId
                ]);
            }

            DB::commit();

            return response()->json([
                'status' => 201,
                'error' => false,
                'message' => 'Order data retrieved successfully',
                'details' => $orderMaster,

            ], 201);
        } catch (\Throwable $e) {
			DB::rollBack();
			return response()->json([
				'status' => 500,
				'error' => true,
				'message' => $e->getMessage(),
			], 500);
		}
    }

    public function getOrderDetailsByToken(Request $request)
    {
        DB::beginTransaction();
		try {

            $orderMaster = DB::select("
                SELECT * FROM get_order_details_by_token(?, ?)
            ", [
                $request->tokenId,
                $request->branchId
            ]);
          
            DB::commit();

            return response()->json([
                'status' => 201,
                'error' => false,
                'message' => 'Order data retrieved successfully',
                'details' => $orderMaster,

            ], 201);
        } catch (\Throwable $e) {
			DB::rollBack();
			return response()->json([
				'status' => 500,
				'error' => true,
				'message' => $e->getMessage(),
			], 500);
		}
    }


    public function updateOrderwithToken(Request $request)
	{
		DB::beginTransaction();
		try {

			$prefix_zeros = 5;
            $maxInvoice = (int) (OrderMaster::max(DB::raw('CAST("OrderNo" AS INTEGER)')) ?? 0);
            $nextInvoice = $maxInvoice + 1;

            $formattedInvoiceNo = str_pad($nextInvoice, $prefix_zeros, '0', STR_PAD_LEFT);

            $SalesBillToken = (int) (SalesBillToken::max(DB::raw('CAST("billTokenNo" AS INTEGER)')) ?? 0);
            $tokenNo = $SalesBillToken + 1;

            $updateToken = DB::select('SELECT update_token_no(?, ?) AS success', [
                $tokenNo,
                $request->branchId
            ]);

            if ($updateToken[0]->success) {
                $result = DB::select('SELECT insert_tokenwiseorder(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS out_tokenId', [
                    (TokenWiseOrder::max('tokenId') ?? 0) + 1,
                    $request->OrderMasterId, //  OrderId
                    $request->OrderNo,  // OrderNo
                    $tokenNo,  // tokenNo
                    $request->grand_total,
                    $request->billStatus,
                    $request->salesMasterId,
                    $request->branchId,
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                    $request->CreatedUser,
                    NULL, // ModifiedDate
                    NULL // ModifiedUser
                ]);

                $insertedTokenId = $result[0]->out_tokenid;
            }

            // Insert orderDetails
            if ($request->has('orderDetails')) {
                foreach ($request->orderDetails as $qd) {

                    $details = DB::select('SELECT insert_tokenwiseorder_details(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS out_tokedetailsId', [
                        (TokenWiseOrderDetails::max('tokedetailsId') ?? 0) + 1,
                        $insertedTokenId, // tokenId
                        $request->OrderMasterId, // OrderId
                        $tokenNo, // tokenNo
                        $qd['ProductCode'],
                        $qd['ProductName'],
                        $qd['Product_description'],
                        $qd['Qty'],
                        $qd['UnitId'],
                        $qd['PurchaseCost'],
                        $qd['SalesRate'],
                        $qd['ExcludeRate'],
                        $qd['Subtotal'],
                        $qd['VatId'],
                        $qd['VatAmount'],
                        $qd['TotalAmount'],
                        $request->branchId,
                        now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                        $request->CreatedUser,
                        NULL, // ModifiedDate
                        NULL // ModifiedUser
                    ]);
                }
            }

            DB::select('SELECT update_table_status(?, ?, ?)', [
                $request->table_id, // table_id
                1, // status
                $request->branchId
            ]);

			DB::commit();

			return response()->json([
				'status' => 201,
				'error' => false,
				'message' => 'Order Master and Details Inserted Successfully',
                'details' => [
                    'OrderMasterId' => $request->OrderMasterId,
                    'OrderNo' => $request->OrderNo,
                ]
			], 201);

		} catch (\Throwable $e) {
			DB::rollBack();
			return response()->json([
				'status' => 500,
				'error' => true,
				'message' => $e->getMessage(),
			], 500);
		}
	}

    public function CancelOrderMaster(Request $request)
    {
        DB::beginTransaction();
		try {

            DB::select('SELECT update_bill_status_in_order(?, ?)', [
                $request->orderMasterId, // OrderMasterId
                'C'                       // BillStatus
            ]);

            DB::select('SELECT update_table_status(?, ?, ?)', [
                $request->table_id, // table_id
                0, // status
                $request->branchId
            ]);

            DB::commit();

            return response()->json([
                'status' => 201,
                'error' => false,
                'message' => 'Cancelled successfully'
            ], 201);
        } catch (\Throwable $e) {
			DB::rollBack();
			return response()->json([
				'status' => 500,
				'error' => true,
				'message' => $e->getMessage(),
			], 500);
		}
    }
}
