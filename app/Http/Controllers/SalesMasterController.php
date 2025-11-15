<?php

namespace App\Http\Controllers;

use App\Models\SalesMaster;
use App\Models\SalesDetails;
use App\Models\StockPosting;
use App\Models\LedgerPosting;
use App\Models\AccountLedger;
use App\Models\SalesBillToken;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class SalesMasterController extends Controller
{
    public function index($id)
    {
        $sales = DB::select('SELECT * FROM get_all_sales_masters(?)', [$id]);

        if (!empty($sales)) {
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Sales Masters',
                'Salesmasters' => $sales,
            ], 200);
        } else {
            return response()->json([
                'status' => 404,
                'error' => true,
                'message' => 'No Data Found!',
                'Salesmasters' => [],
            ], 404);
        }
    }
    public function show(Request $request)
    {
        // Fetch Sales Master data
        $sales = DB::select('SELECT * FROM get_all_sales_masters_byid(?, ?)', [
            $request->SalesMasterId,
            $request->branchId,
        ]);

        if (!empty($sales)) {
            // Since DB::select() returns an array of objects, access the first record using [0]
            $salesMaster = $sales[0];

            // Fetch Sales Details for the given master
            $salesDetails = DB::select('SELECT * FROM get_sales_details_by_masterid(?)', [
                $salesMaster->SalesMasterId,
            ]);

            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Sales data retrieved successfully',
                'sales_master' => $salesMaster,
                'sales_details' => $salesDetails
            ], 200);

        } else {
            return response()->json([
                'status' => 404,
                'error' => true,
                'message' => 'No Data Found!',
                'sales_master' => [],
                'sales_details' => []
            ], 404);
        }
    }

    public function store(Request $request)
	{
		DB::beginTransaction();
		try {
            // Insert 
            $prefix_zeros = 5;
            $maxInvoice = (int) (SalesMaster::max(DB::raw('CAST("InvoiceNo" AS INTEGER)')) ?? 0);
            $nextInvoice = $maxInvoice + 1;

            $formattedInvoiceNo = str_pad($nextInvoice, $prefix_zeros, '0', STR_PAD_LEFT);

            $result = DB::select('SELECT * FROM insert_sales_master(
                ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?
            ) AS out_SalesMasterId', [
                (SalesMaster::max('SalesMasterId') ?? 0) + 1,
                $formattedInvoiceNo, // InvoiceNo
                $request->InvoiceDate,
                $request->InvoiceTime,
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
                $request->table_id,
                $request->supplierId,
                $request->cashierId,
                $request->orderMasterId,
                $request->BillStatus,
                $request->salesType,
                $request->billTokenNo,
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                $request->CreatedUser,
                $request->branchId,
                NULL, // billNo
                NULL,  // counterId
                NULL // CounterInvoiceNo
            ]);
            
            // dd($result);
            $insertedId = $result[0]->out_salesmasterid ?? null;

            if (!$insertedId) {
                return response()->json([
                    'status' => 500,
                    'error' => true,
                    'message' => 'Failed to Insert Sales Data',
                ], 500);
            }

            $sales = SalesMaster::find($insertedId);

            // Insert into tbl_SalesDetails
            if ($request->has('SalesDetails')) {
                foreach ($request->SalesDetails as $sd) {
        
                    $result = DB::select('SELECT insert_sales_details(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "SalesDetailsId"', [
                        (SalesDetails::max('SalesDetailsId') ?? 0) + 1,
                        $sales->SalesMasterId,
                        $sd['ProductCode'],
                        $sd['ProductName'],
                        $sd['Qty'],
                        $sd['UnitId'],
                        $sd['PurchaseCost'],
                        $sd['SalesRate'],
                        $sd['ExcludeRate'],
                        $sd['Subtotal'],
                        $sd['VatId'],
                        $sd['VatAmount'],
                        $sd['TotalAmount'],
                        $request->branchId,
                        now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                        $request->CreatedUser,
                        NULL, // ModifiedDate
                        NULL // ModifiedUser
                    ]);


                    // Stock Posting
                    $result = DB::select('SELECT insert_stock_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "stockPostingId"', [
                        (StockPosting::max('stockPostingId') ?? 0) + 1,
                        $sales->InvoiceDate,        // stock_date
                        'Sales Invoice',            // voucher_type
                        $sales->SalesMasterId,      // voucherNo
                        $sd['ProductCode'],         // productCode
                        $sd['Qty'],                 // Voucher_Qty
                        $sd['UnitId'],              // Voucher_UnitId
                        0,                          // inward_Qty
                        ($sd['Qty'] ?? 0) * ($sd['conversion_rate'] ?? 1), // outward_Qty
                        $sd['PurchaseCost'],        // rate
                        $sd['UnitId'],              // unit_id
                        $sd['ExcludeRate'],         // voucher_rate
                        NULL,                       // reference_No
                        NULL,                       // reference_Type
                        $request->branchId,         // branchId
                        now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                        $request->CreatedUser       // CreatedUser
                    ]);
                }
            }

            // Ledger Posting
            $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                $sales->InvoiceDate,                                    // ledger_date
                'Sales Invoice',                                        // voucher_type
                $sales->SalesMasterId,                                  // voucherNo
                AccountLedger::where('ledger_name', 'Sales Account')->first()->ledger_id ?? null,         // ledgerId
                0,                                                      // debit
                ($request->GrandTotal - $request->totalTax),            // credit
                $sales->InvoiceNo,                                      // InvoiceNo
                NULL,                                                   // Narration
                'Sales Invoice',                                        // PostingType
                $request->branchId,                                     // branchId
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                $request->CreatedUser                                   // CreatedUser
            ]);


			if ($sales->creditAmount > 0) {
                // Ledger Posting
                $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                    (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                    $sales->InvoiceDate,                                    // ledger_date
                    'Sales Invoice',                                        // voucher_type
                    $sales->SalesMasterId,                                  // voucherNo
                    $sales->LedgerId,                                      // ledgerId
                    $sales->GrandTotal,                                     // debit
                    0,                                                      // credit
                    $sales->InvoiceNo,                                      // InvoiceNo
                    NULL,                                                   // Narration
                    'Sales Invoice',                                        // PostingType
                    $request->branchId,                                     // branchId
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                    $request->CreatedUser                                   // CreatedUser
                ]);
            }

            if ($sales->CashAmount > 0) {
                // Ledger Posting
                $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                    (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                    $sales->InvoiceDate,                                    // ledger_date
                    'Sales Invoice',                                        // voucher_type
                    $sales->SalesMasterId,                                  // voucherNo
                    $sales->CashLedgerId,                                   // ledgerId
                    $sales->CashAmount,                                     // debit
                    0,                                                      // credit
                    $sales->InvoiceNo,                                      // InvoiceNo
                    NULL,                                                   // Narration
                    'Sales Invoice',                                        // PostingType
                    $request->branchId,                                     // branchId
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                    $request->CreatedUser                                   // CreatedUser
                ]);
            }

            if ($sales->CardAmount > 0) {
                // Ledger Posting
                $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                    (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                    $sales->InvoiceDate,                                    // ledger_date
                    'Sales Invoice',                                        // voucher_type
                    $sales->SalesMasterId,                                  // voucherNo
                    $sales->CardLedgerID,                                   // ledgerId
                    $sales->CardAmount,                                     // debit
                    0,                                                      // credit
                    $sales->InvoiceNo,                                      // InvoiceNo
                    NULL,                                                   // Narration
                    'Sales Invoice',                                        // PostingType
                    $request->branchId,                                     // branchId
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                    $request->CreatedUser                                   // CreatedUser
                ]);
            }

            if ($request->totalTax > 0) {
                // Ledger Posting
                $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                    (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                    $sales->InvoiceDate,                                    // ledger_date
                    'Sales Invoice',                                        // voucher_type
                    $sales->SalesMasterId,                                  // voucherNo
                    AccountLedger::where('ledger_name', 'Tax on Sales')->first()->ledger_id ?? null,                                   // ledgerId
                    0,                                                      // debit
                    $request->totalTax,                                     // credit
                    $sales->InvoiceNo,                                      // InvoiceNo
                    NULL,                                                   // Narration
                    'Sales Invoice',                                        // PostingType
                    $request->branchId,                                     // branchId
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                    $request->CreatedUser                                   // CreatedUser
                ]);
            }

			DB::commit();

			return response()->json([
				'status' => 201,
				'error' => false,
				'message' => 'Sales Master and Details inserted successfully',
                'details' => [
                    'SalesMasterId' => $sales->SalesMasterId,
                    'InvoiceNo' => $sales->InvoiceNo,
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


    public function update(Request $request, $id)
	{
        $sales = SalesMaster::find($id);

		if (!$sales) {
			return response()->json([
				'status' => 404,
				'error' => true,
				'message' => 'Sales Not Found',
			], 404);
		}
        
		DB::beginTransaction();
		try {
            DB::select('SELECT update_sales_master(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)', [
                $id,
                $sales->InvoiceNo,
                $request->InvoiceDate,
                $request->InvoiceTime,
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
                $request->table_id,
                $request->supplierId,
                $request->cashierId,
                $request->orderMasterId,
                $request->BillStatus,
                $request->salesType,
                $request->billTokenNo,
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                $request->ModifiedUser,
                $request->branchId
            ]);

            // Insert into tbl_SalesDetails
            if ($request->has('SalesDetails')) {
                DB::select('SELECT delete_sales_details_byid(?)', [$sales->SalesMasterId]);

                DB::select('SELECT delete_stock_posting(?, ?)', [
                    'Sales Invoice', // voucher_type
                    $sales->SalesMasterId // voucherNo
                ]);

                foreach ($request->SalesDetails as $sd) {
        
                    $result = DB::select('SELECT insert_sales_details(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "SalesDetailsId"', [
                        (SalesDetails::max('SalesDetailsId') ?? 0) + 1,
                        $sales->SalesMasterId,
                        $sd['ProductCode'],
                        $sd['ProductName'],
                        $sd['Qty'],
                        $sd['UnitId'],
                        $sd['PurchaseCost'],
                        $sd['SalesRate'],
                        $sd['ExcludeRate'],
                        $sd['Subtotal'],
                        $sd['VatId'],
                        $sd['VatAmount'],
                        $sd['TotalAmount'],
                        $request->branchId,
                        $sales->CreatedDate,
                        $sales->CreatedUser,
                        now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // ModifiedDate
                        $request->ModifiedUser // ModifiedUser
                    ]);


                    // Stock Posting
                    $result = DB::select('SELECT insert_stock_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "stockPostingId"', [
                        (StockPosting::max('stockPostingId') ?? 0) + 1,
                        $sales->InvoiceDate,        // stock_date
                        'Sales Invoice',            // voucher_type
                        $sales->SalesMasterId,      // voucherNo
                        $sd['ProductCode'],         // productCode
                        $sd['Qty'],                 // Voucher_Qty
                        $sd['UnitId'],              // Voucher_UnitId
                        0,                          // inward_Qty
                        ($sd['Qty'] ?? 0) * ($sd['conversion_rate'] ?? 1), // outward_Qty
                        $sd['PurchaseCost'],        // rate
                        $sd['UnitId'],              // unit_id
                        $sd['ExcludeRate'],         // voucher_rate
                        NULL,                       // reference_No
                        NULL,                       // reference_Type
                        $request->branchId,         // branchId
                        now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                        $request->ModifiedUser       // CreatedUser
                    ]);
                }
            }

            DB::select('SELECT delete_ledger_posting(?, ?)', [
                'Sales Invoice', // voucher_type
                $sales->SalesMasterId // voucherNo
            ]);
            // Ledger Posting
            $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                $sales->InvoiceDate,                                    // ledger_date
                'Sales Invoice',                                        // voucher_type
                $sales->SalesMasterId,                                  // voucherNo
                AccountLedger::where('ledger_name', 'Sales Account')->first()->ledger_id ?? null,         // ledgerId
                0,                                                      // debit
                ($request->GrandTotal - $request->totalTax),            // credit
                $sales->InvoiceNo,                                      // InvoiceNo
                NULL,                                                   // Narration
                'Sales Invoice',                                        // PostingType
                $request->branchId,                                     // branchId
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                $request->ModifiedUser                                   // CreatedUser
            ]);


			if ($sales->creditAmount > 0) {
                // Ledger Posting
                $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                    (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                    $sales->InvoiceDate,                                    // ledger_date
                    'Sales Invoice',                                        // voucher_type
                    $sales->SalesMasterId,                                  // voucherNo
                    $sales->LedgerId,                                      // ledgerId
                    $sales->GrandTotal,                                     // debit
                    0,                                                      // credit
                    $sales->InvoiceNo,                                      // InvoiceNo
                    NULL,                                                   // Narration
                    'Sales Invoice',                                        // PostingType
                    $request->branchId,                                     // branchId
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                    $request->ModifiedUser                                   // CreatedUser
                ]);
            }

            if ($sales->CashAmount > 0) {
                // Ledger Posting
                $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                    (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                    $sales->InvoiceDate,                                    // ledger_date
                    'Sales Invoice',                                        // voucher_type
                    $sales->SalesMasterId,                                  // voucherNo
                    $sales->CashLedgerId,                                   // ledgerId
                    $sales->CashAmount,                                     // debit
                    0,                                                      // credit
                    $sales->InvoiceNo,                                      // InvoiceNo
                    NULL,                                                   // Narration
                    'Sales Invoice',                                        // PostingType
                    $request->branchId,                                     // branchId
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                    $request->ModifiedUser                                   // CreatedUser
                ]);
            }

            if ($sales->CardAmount > 0) {
                // Ledger Posting
                $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                    (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                    $sales->InvoiceDate,                                    // ledger_date
                    'Sales Invoice',                                        // voucher_type
                    $sales->SalesMasterId,                                  // voucherNo
                    $sales->CardLedgerID,                                   // ledgerId
                    $sales->CardAmount,                                     // debit
                    0,                                                      // credit
                    $sales->InvoiceNo,                                      // InvoiceNo
                    NULL,                                                   // Narration
                    'Sales Invoice',                                        // PostingType
                    $request->branchId,                                     // branchId
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                    $request->ModifiedUser                                   // CreatedUser
                ]);
            }

            if ($request->totalTax > 0) {
                // Ledger Posting
                $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                    (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                    $sales->InvoiceDate,                                    // ledger_date
                    'Sales Invoice',                                        // voucher_type
                    $sales->SalesMasterId,                                  // voucherNo
                    AccountLedger::where('ledger_name', 'Tax on Sales')->first()->ledger_id ?? null,                                   // ledgerId
                    0,                                                      // debit
                    $request->totalTax,                                     // credit
                    $sales->InvoiceNo,                                      // InvoiceNo
                    NULL,                                                   // Narration
                    'Sales Invoice',                                        // PostingType
                    $request->branchId,                                     // branchId
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                    $request->ModifiedUser                                   // CreatedUser
                ]);
            }

			DB::commit();

			return response()->json([
				'status' => 201,
				'error' => false,
				'message' => 'Sales Master and Details updated successfully'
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

    public function destroy($id)
	{
        $sales = SalesMaster::find($id);

        if (!$sales) {
			return response()->json([
				'status' => 404,
				'error' => true,
				'message' => 'Sales Not Found',
			], 404);
		}

		DB::beginTransaction();
		try {

            DB::select('SELECT delete_sales_details_byid(?)', [$id]);
			DB::statement('SELECT public.delete_sales_master_byid(?)', [$id]);

            DB::select('SELECT delete_stock_posting(?, ?)', [
                'Sales Invoice', // voucher_type
                $sales->SalesMasterId // voucherNo
            ]);
			
			DB::select('SELECT delete_ledger_posting(?, ?)', [
                'Sales Invoice', // voucher_type
                $sales->SalesMasterId // voucherNo
            ]);
			
			DB::commit();

			return response()->json([
				'status' => 200,
				'error' => false,
				'message' => 'Deleted',
			]);
		} catch (\Throwable $e) {
			DB::rollBack();
			return response()->json([
				'status' => 500,
				'error' => true,
				'message' => $e->getMessage(),
			], 500);
		}
	}

    public function ItemWiseSalesSummary(Request $request)
    {
        DB::beginTransaction();
		try {
            $fromDate = $request->FromDate;
            $toDate = $request->ToDate;
            $branchId = $request->branchId;

            $result = DB::select('SELECT * FROM public.get_itemwise_sales_summary(?, ?, ?)', [$fromDate, $toDate, $branchId]);

            DB::commit();

            return response()->json([
                'status' => 201,
                'error' => false,
                'message' => 'Item Wise Summary',
                'summary_report' => $result,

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

    public function getClosedBillsByDate(Request $request)
    {
        DB::beginTransaction();
		try {
            $fromDate = $request->from_date;
            $toDate = $request->to_date;
            $userid = $request->user_id;
            $branchId = $request->branchId;

            $result = DB::select('SELECT * FROM public.get_all_closed_bills_by_date(?, ?, ?, ?)',[$fromDate, $toDate, $userid, $branchId]);

            DB::commit();

            return response()->json([
                'status' => 201,
                'error' => false,
                'message' => 'Closed Bills retrieved successfully',
                'closedBills' => $result,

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

    public function getPendingBillsByDate(Request $request)
    {
        DB::beginTransaction();
		try {
            $result = DB::select('SELECT * FROM public.get_pending_bills_by_token_list_by_date(
                ?, ?, ?, ?, ?
            )', [
                $request->from_date,
                $request->to_date,
                $request->user_id,
                $request->table_id,
                $request->branchId,
            ]);

            DB::commit();

            return response()->json([
                'status' => 201,
                'error' => false,
                'message' => 'Pending Bills retrieved successfully',
                'Pending_bills' => $result,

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

    public function getSalesMasterDate(Request $request)
    {
        DB::beginTransaction();
		try {
            $result = DB::select('SELECT * FROM public.get_all_sales_masters_bydate(
                ?, ?, ?, ?
            )', [
                $request->from_date,
                $request->to_date,
                $request->user_id,
                $request->branchId,
            ]);

            DB::commit();

            return response()->json([
                'status' => 201,
                'error' => false,
                'message' => 'Sales data retrieved successfully',
                'sales_master' => $result,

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

    public function SummaryReportPaymentMode(Request $request)
    {
        DB::beginTransaction();
		try {
            $validated = $request->validate([
                'from_date' => 'required|date',
                'to_date' => 'required|date',
                'branchId' => 'required|integer',
            ]);

            $fromDate = $validated['from_date'];
            $toDate = $validated['to_date'];
            $branchId = $validated['branchId'];

            $summary_report = DB::select('SELECT * FROM public.get_summary_report_payment_mode(?, ?, ?)',[$fromDate, $toDate, $branchId]);
            $expense_details = DB::select('SELECT * FROM public.get_expense_details(?, ?, ?)',[$fromDate, $toDate, $branchId]);
            DB::commit();

            // Format invoice date
            foreach ($summary_report as &$summary) {
                if (!empty($summary->invoicedate)) {
                    $summary->invoicedate = date('d-m-Y', strtotime($summary->invoicedate));
                }
            }

            // Expense totals
            $expense_total = 0;
            $cash_expense = 0;
            $bank_expense = 0;

            foreach ($expense_details as $expense) {
                $amount = (float) $expense->amount;
                $expense_total += $amount;

                if (strtolower($expense->ledger_type ?? '') === 'cash') {
                    $cash_expense += $amount;
                } elseif (strtolower($expense->ledger_type ?? '') === 'bank') {
                    $bank_expense += $amount;
                }
            }

            // Sales summary totals
            $cash_amount = 0;
            $card_amount = 0;

            // foreach ($summary_report as $report) {
            //     $cash_amount += (float) $report->cashamount ?? 0;
            //     $card_amount += (float) $report->cardamount ?? 0;
            // }

            foreach ($summary_report as $report) {
                $cash_amount += (float) ($report->cashamount ?? $report->cash ?? 0);
                $card_amount += (float) ($report->cardamount ?? $report->card ?? 0);
            }


            $cash_balance = $cash_amount - $cash_expense;
            $bank_balance = $card_amount - $bank_expense;

            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Summary Report',
                'summary_report' => $summary_report,
                'expense_details' => $expense_details,
                'expense_total' => number_format($expense_total, 2, '.', ''),
                'cash_balance' => number_format($cash_balance, 2, '.', ''),
                'bank_balance' => number_format($bank_balance, 2, '.', ''),
            ]);
        } catch (\Throwable $e) {
			DB::rollBack();
			return response()->json([
				'status' => 500,
				'error' => true,
				'message' => $e->getMessage(),
			], 500);
		}
    }

    public function saveSalesFromTableOrderMaster(Request $request)
	{
		DB::beginTransaction();
		try {
            // Insert 
            $prefix_zeros = 5;
            $maxInvoice = (int) (SalesMaster::max(DB::raw('CAST("InvoiceNo" AS INTEGER)')) ?? 0);
            $nextInvoice = $maxInvoice + 1;

            $formattedInvoiceNo = str_pad($nextInvoice, $prefix_zeros, '0', STR_PAD_LEFT);

            $result = DB::select('SELECT * FROM insert_sales_master(
                ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?
            ) AS out_SalesMasterId', [
                (SalesMaster::max('SalesMasterId') ?? 0) + 1,
                $formattedInvoiceNo, // InvoiceNo
                $request->InvoiceDate,
                $request->InvoiceTime,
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
                $request->table_id,
                $request->supplierId,
                $request->cashierId,
                $request->orderMasterId,
                $request->BillStatus,
                $request->salesType,
                $request->billTokenNo,
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                $request->CreatedUser,
                $request->branchId,
                NULL, // billNo
                NULL,  // counterId
                NULL // CounterInvoiceNo

            ]);
            
            // dd($result);
            $insertedId = $result[0]->out_salesmasterid ?? null;

            if (!$insertedId) {
                return response()->json([
                    'status' => 500,
                    'error' => true,
                    'message' => 'Failed to Insert Sales Data',
                ], 500);
            }

            $sales = SalesMaster::find($insertedId);

            // Insert into tbl_SalesDetails
            if ($request->has('SalesDetails')) {
                foreach ($request->SalesDetails as $sd) {
        
                    $result = DB::select('SELECT insert_sales_details(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "SalesDetailsId"', [
                        (SalesDetails::max('SalesDetailsId') ?? 0) + 1,
                        $sales->SalesMasterId,
                        $sd['ProductCode'],
                        $sd['ProductName'],
                        $sd['Qty'],
                        $sd['UnitId'],
                        $sd['PurchaseCost'],
                        $sd['SalesRate'],
                        $sd['ExcludeRate'],
                        $sd['Subtotal'],
                        $sd['VatId'],
                        $sd['VatAmount'],
                        $sd['TotalAmount'],
                        $request->branchId,
                        now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                        $request->CreatedUser,
                        NULL, // ModifiedDate
                        NULL // ModifiedUser
                    ]);


                    // Stock Posting
                    $result = DB::select('SELECT insert_stock_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "stockPostingId"', [
                        (StockPosting::max('stockPostingId') ?? 0) + 1,
                        $sales->InvoiceDate,        // stock_date
                        'Sales Invoice',            // voucher_type
                        $sales->SalesMasterId,      // voucherNo
                        $sd['ProductCode'],         // productCode
                        $sd['Qty'],                 // Voucher_Qty
                        $sd['UnitId'],              // Voucher_UnitId
                        0,                          // inward_Qty
                        ($sd['Qty'] ?? 0) * ($sd['conversion_rate'] ?? 1), // outward_Qty
                        $sd['PurchaseCost'],        // rate
                        $sd['UnitId'],              // unit_id
                        $sd['ExcludeRate'],         // voucher_rate
                        NULL,                       // reference_No
                        NULL,                       // reference_Type
                        $request->branchId,         // branchId
                        now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                        $request->CreatedUser       // CreatedUser
                    ]);
                }
            }

            // Ledger Posting
            $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                $sales->InvoiceDate,                                    // ledger_date
                'Sales Invoice',                                        // voucher_type
                $sales->SalesMasterId,                                  // voucherNo
                AccountLedger::where('ledger_name', 'Sales Account')->first()->ledger_id ?? null,         // ledgerId
                0,                                                      // debit
                ($request->GrandTotal - $request->totalTax),            // credit
                $sales->InvoiceNo,                                      // InvoiceNo
                NULL,                                                   // Narration
                'Sales Invoice',                                        // PostingType
                $request->branchId,                                     // branchId
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                $request->CreatedUser                                   // CreatedUser
            ]);


			if ($sales->creditAmount > 0) {
                // Ledger Posting
                $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                    (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                    $sales->InvoiceDate,                                    // ledger_date
                    'Sales Invoice',                                        // voucher_type
                    $sales->SalesMasterId,                                  // voucherNo
                    $sales->LedgerId,                                      // ledgerId
                    $sales->GrandTotal,                                     // debit
                    0,                                                      // credit
                    $sales->InvoiceNo,                                      // InvoiceNo
                    NULL,                                                   // Narration
                    'Sales Invoice',                                        // PostingType
                    $request->branchId,                                     // branchId
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                    $request->CreatedUser                                   // CreatedUser
                ]);
            }

            if ($sales->CashAmount > 0) {
                // Ledger Posting
                $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                    (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                    $sales->InvoiceDate,                                    // ledger_date
                    'Sales Invoice',                                        // voucher_type
                    $sales->SalesMasterId,                                  // voucherNo
                    $sales->CashLedgerId,                                   // ledgerId
                    $sales->CashAmount,                                     // debit
                    0,                                                      // credit
                    $sales->InvoiceNo,                                      // InvoiceNo
                    NULL,                                                   // Narration
                    'Sales Invoice',                                        // PostingType
                    $request->branchId,                                     // branchId
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                    $request->CreatedUser                                   // CreatedUser
                ]);
            }

            if ($sales->CardAmount > 0) {
                // Ledger Posting
                $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                    (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                    $sales->InvoiceDate,                                    // ledger_date
                    'Sales Invoice',                                        // voucher_type
                    $sales->SalesMasterId,                                  // voucherNo
                    $sales->CardLedgerID,                                   // ledgerId
                    $sales->CardAmount,                                     // debit
                    0,                                                      // credit
                    $sales->InvoiceNo,                                      // InvoiceNo
                    NULL,                                                   // Narration
                    'Sales Invoice',                                        // PostingType
                    $request->branchId,                                     // branchId
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                    $request->CreatedUser                                   // CreatedUser
                ]);
            }

            if ($request->totalTax > 0) {
                // Ledger Posting
                $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                    (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                    $sales->InvoiceDate,                                    // ledger_date
                    'Sales Invoice',                                        // voucher_type
                    $sales->SalesMasterId,                                  // voucherNo
                    AccountLedger::where('ledger_name', 'Tax on Sales')->first()->ledger_id ?? null,                                   // ledgerId
                    0,                                                      // debit
                    $request->totalTax,                                     // credit
                    $sales->InvoiceNo,                                      // InvoiceNo
                    NULL,                                                   // Narration
                    'Sales Invoice',                                        // PostingType
                    $request->branchId,                                     // branchId
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                    $request->CreatedUser                                   // CreatedUser
                ]);
            }

            DB::select('SELECT update_merged_table_status_bysale(?)', [$request->orderMasterId]);
            DB::select('SELECT update_table_status(?, ?, ?)', [
                $request->table_id, // table_id
                0, // status
                $request->branchId
            ]);
            DB::select('SELECT update_bill_status_in_order(?, ?)', [
                $request->orderMasterId, // OrderMasterId
                1                       // BillStatus
            ]);

            DB::commit();

            return response()->json([
                'status' => 201,
                'error' => false,
                'message' => 'Sales Master and Details inserted successfully',
                'details' => [
                    'SalesMasterId' => $sales->SalesMasterId,
                    'InvoiceNo' => $sales->InvoiceNo,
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

    public function CloseBill(Request $request)
    {
        try {
            $sales = DB::select('SELECT * FROM update_bill_status_in_sales_master(?, ?)', [
                $request->SalesMasterId, // SalesMasterId
                $request->BillStatus, // BillStatus
            ]);

            if ($sales) {
                return response()->json([
                    'status' => 200,
                    'error' => false,
                    'message' => 'Bill Status Updated Successfully'
                ], 200);

            } else {
                return response()->json([
                    'status' => 404,
                    'error' => true,
                    'message' => 'No Data Found!'
                ], 404);
            }
        } catch (\Throwable $e) {
            return response()->json([
                'status' => 500,
                'error' => true,
                'message' => $e->getMessage()
            ], 500);
        }
    }

    public function saveSalesFromTableOrderMasterNew(Request $request)
	{
		DB::beginTransaction();
		try {
            // Insert 
            $prefix_zeros = 5;
            $maxInvoice = (int) (SalesMaster::max(DB::raw('CAST("InvoiceNo" AS INTEGER)')) ?? 0);
            $nextInvoice = $maxInvoice + 1;

            $formattedInvoiceNo = str_pad($nextInvoice, $prefix_zeros, '0', STR_PAD_LEFT);

            if($request->BillStatus === 'Completed'){

                $salesMasterUpdate =  DB::select('SELECT * FROM update_bill_status_in_sales_master(?, ?)', [
                    $request->SalesMasterId, // SalesMasterId
                    $request->BillStatus, // BillStatus
                ]);

                $orderMasterUpdate = DB::select('SELECT update_bill_status_in_order(?, ?)', [
                    $request->orderMasterId, // OrderMasterId
                    1                       // BillStatus
                ]);

                if ($orderMasterUpdate) {
                    $salesDetailsDelete = DB::select('SELECT delete_sales_details_byid(?)', [$request->SalesMasterId]);
                }

                if ($request->has('SalesDetails')) {
                    foreach ($request->SalesDetails as $sd) {
            
                        $result = DB::select('SELECT insert_sales_details(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "SalesDetailsId"', [
                            (SalesDetails::max('SalesDetailsId') ?? 0) + 1,
                            $request->SalesMasterId,
                            $sd['ProductCode'],
                            $sd['ProductName'],
                            $sd['Qty'],
                            $sd['UnitId'],
                            $sd['PurchaseCost'],
                            $sd['SalesRate'],
                            $sd['ExcludeRate'],
                            $sd['Subtotal'],
                            $sd['VatId'],
                            $sd['VatAmount'],
                            $sd['TotalAmount'],
                            $request->branchId,
                            now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                            $request->CreatedUser,
                            NULL, // ModifiedDate
                            NULL // ModifiedUser
                        ]);


                        // Stock Posting
                        $result = DB::select('SELECT insert_stock_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "stockPostingId"', [
                            (StockPosting::max('stockPostingId') ?? 0) + 1,
                            $request->InvoiceDate,        // stock_date
                            'Sales Invoice',            // voucher_type
                            $request->SalesMasterId,      // voucherNo
                            $sd['ProductCode'],         // productCode
                            $sd['Qty'],                 // Voucher_Qty
                            $sd['UnitId'],              // Voucher_UnitId
                            0,                          // inward_Qty
                            ($sd['Qty'] ?? 0) * ($sd['conversion_rate'] ?? 1), // outward_Qty
                            $sd['PurchaseCost'],        // rate
                            $sd['UnitId'],              // unit_id
                            $sd['ExcludeRate'],         // voucher_rate
                            NULL,                       // reference_No
                            NULL,                       // reference_Type
                            $request->branchId,         // branchId
                            now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                            $request->CreatedUser       // CreatedUser
                        ]);
                    }
                }

                // Ledger Posting
                $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                    (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                    $request->InvoiceDate,                                    // ledger_date
                    'Sales Invoice',                                        // voucher_type
                    $request->SalesMasterId,                                  // voucherNo
                    AccountLedger::where('ledger_name', 'Sales Account')->first()->ledger_id ?? null,         // ledgerId
                    0,                                                      // debit
                    ($request->GrandTotal - $request->totalTax),            // credit
                    $formattedInvoiceNo,                                      // InvoiceNo
                    NULL,                                                   // Narration
                    'Sales Invoice',                                        // PostingType
                    $request->branchId,                                     // branchId
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                    $request->CreatedUser                                   // CreatedUser
                ]);


                if ($request->creditAmount > 0) {
                    // Ledger Posting
                    $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                        (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                        $request->InvoiceDate,                                    // ledger_date
                        'Sales Invoice',                                        // voucher_type
                        $request->SalesMasterId,                                  // voucherNo
                        $request->LedgerId,                                      // ledgerId
                        $request->GrandTotal,                                     // debit
                        0,                                                      // credit
                        $formattedInvoiceNo,                                      // InvoiceNo
                        NULL,                                                   // Narration
                        'Sales Invoice',                                        // PostingType
                        $request->branchId,                                     // branchId
                        now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                        $request->CreatedUser                                   // CreatedUser
                    ]);
                }

                if ($request->CashAmount > 0) {
                    // Ledger Posting
                    $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                        (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                        $request->InvoiceDate,                                    // ledger_date
                        'Sales Invoice',                                        // voucher_type
                        $request->SalesMasterId,                                  // voucherNo
                        $request->CashLedgerId,                                   // ledgerId
                        $request->CashAmount,                                     // debit
                        0,                                                      // credit
                        $formattedInvoiceNo,                                      // InvoiceNo
                        NULL,                                                   // Narration
                        'Sales Invoice',                                        // PostingType
                        $request->branchId,                                     // branchId
                        now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                        $request->CreatedUser                                   // CreatedUser
                    ]);
                }

                if ($request->CardAmount > 0) {
                    // Ledger Posting
                    $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                        (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                        $request->InvoiceDate,                                    // ledger_date
                        'Sales Invoice',                                        // voucher_type
                        $request->SalesMasterId,                                  // voucherNo
                        $request->CardLedgerID,                                   // ledgerId
                        $request->CardAmount,                                     // debit
                        0,                                                      // credit
                        $formattedInvoiceNo,                                      // InvoiceNo
                        NULL,                                                   // Narration
                        'Sales Invoice',                                        // PostingType
                        $request->branchId,                                     // branchId
                        now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                        $request->CreatedUser                                   // CreatedUser
                    ]);
                }

                if ($request->totalTax > 0) {
                    // Ledger Posting
                    $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                        (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                        $request->InvoiceDate,                                    // ledger_date
                        'Sales Invoice',                                        // voucher_type
                        $request->SalesMasterId,                                  // voucherNo
                        AccountLedger::where('ledger_name', 'Tax on Sales')->first()->ledger_id ?? null,                                   // ledgerId
                        0,                                                      // debit
                        $request->totalTax,                                     // credit
                        $formattedInvoiceNo,                                      // InvoiceNo
                        NULL,                                                   // Narration
                        'Sales Invoice',                                        // PostingType
                        $request->branchId,                                     // branchId
                        now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                        $request->CreatedUser                                   // CreatedUser
                    ]);
                }

                DB::select('SELECT update_merged_table_status_bysale(?)', [$request->orderMasterId]);

                DB::select('SELECT update_tokenwise_order_bill_status(?, ?, ?) AS success', [
                    $request->orderMasterId,   // orderMasterId
                    $request->BillStatus,      // BillStatus
                    $request->SalesMasterId    // SalesMasterId
                ]);

                DB::select('SELECT update_table_status(?, ?, ?)', [
                    $request->table_id, // table_id
                    0, // status
                    $request->branchId
                ]);

                DB::select('SELECT update_bill_status_in_order(?, ?)', [
                    $request->orderMasterId, // OrderMasterId
                    1                       // BillStatus
                ]);

                DB::commit();

                return response()->json([
                    'status' => 201,
                    'error' => false,
                    'message' => 'Sales Master and Details inserted successfully',
                    'details' => [
                        'SalesMasterId' => $request->SalesMasterId,
                        'InvoiceNo' => $request->invoiceNoUpdate,
                    ]
                ], 201);
                
            }else{

                DB::select('SELECT update_bill_status_in_order(?, ?)', [
                    $request->orderMasterId, // OrderMasterId
                    'P'                       // BillStatus
                ]);

                $result = DB::select('SELECT * FROM insert_sales_master(
                    ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?
                ) AS out_SalesMasterId', [
                    (SalesMaster::max('SalesMasterId') ?? 0) + 1,
                    $formattedInvoiceNo, // InvoiceNo
                    $request->InvoiceDate,
                    $request->InvoiceTime,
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
                    $request->table_id,
                    $request->supplierId,
                    $request->cashierId,
                    $request->orderMasterId,
                    $request->BillStatus,
                    $request->salesType,
                    $request->billTokenNo,
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                    $request->CreatedUser,
                    $request->branchId,
                    NULL, // billNo
                    NULL,  // counterId
                    NULL // CounterInvoiceNo
                ]);
                
                // dd($result);
                $insertedId = $result[0]->out_salesmasterid ?? null;
                $sales = SalesMaster::find($insertedId);

                $productDetails = DB::select('SELECT * FROM get_product_details_from_order(?)', [$request->orderMasterId]);

                if ($productDetails) {
                    foreach ($productDetails as $sd) {
                        $result = DB::select('SELECT insert_sales_details(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "SalesDetailsId"', [
                            (SalesDetails::max('SalesDetailsId') ?? 0) + 1,
                            $sales->SalesMasterId,
                            $sd->ProductCode,
                            $sd->ProductName,
                            $sd->Qty,
                            $sd->UnitId,
                            $sd->PurchaseCost,
                            $sd->SalesRate,
                            $sd->ExcludeRate,
                            $sd->Subtotal,
                            $sd->VatId,
                            $sd->VatAmount,
                            $sd->TotalAmount,
                            $request->branchId,
                            now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                            $request->CreatedUser,
                            NULL, // ModifiedDate
                            NULL // ModifiedUser
                        ]);
                    }
                }

                DB::select('SELECT update_tokenwise_order_bill_status(?, ?, ?) AS success', [
                    $request->orderMasterId,   // orderMasterId
                    $request->BillStatus,      // BillStatus
                    $sales->SalesMasterId    // SalesMasterId
                ]);

                DB::commit();

                return response()->json([
                    'status' => 201,
                    'error' => false,
                    'message' => 'Sales Master and Details inserted successfully',
                    'details' => [
                        'SalesMasterId' => $sales->SalesMasterId,
                        'InvoiceNo' => $sales->InvoiceNo,
                    ]
                ], 201);

            }
           
		} catch (\Throwable $e) {
			DB::rollBack();
			return response()->json([
				'status' => 500,
				'error' => true,
				'message' => $e->getMessage(),
			], 500);
		}
	}

    public function DeleteToken(Request $request)
    {
        DB::beginTransaction();
		try {
            DB::select('SELECT delete_token_details_by_tokenid(?, ?, ?) AS success', [
                $request->tokenId,
                $request->OrderId,
                $request->branchId
            ]);

            DB::select('SELECT delete_token_by_tokenid(?, ?, ?) AS success', [
                $request->tokenId,
                $request->OrderId,
                $request->branchId
            ]);

            DB::commit();

            return response()->json([
                'status' => 201,
                'error' => false,
                'message' => 'Token Deleted Successfully'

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

    public function getSalesItems($id)
    {
        $sales = DB::select('SELECT * FROM get_sales_details_by_masterid(?)', [$id]);

        if (!empty($sales)) {
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Sales Details retrieved successfully',
                'Sales_Details' => $sales,
            ], 200);
        } else {
            return response()->json([
                'status' => 404,
                'error' => true,
                'message' => 'No Data Found!',
                'Sales_Details' => [],
            ], 404);
        }
    }

    public function DeleteSalesDetailsById(Request $request)
    {
        DB::beginTransaction();
		try {
            DB::select('SELECT delete_sales_item_byid(?, ?) AS success', [
                $request->SalesDetailsId,
                $request->branchId
            ]);

            DB::commit();

            return response()->json([
                'status' => 201,
                'error' => false,
                'message' => 'Sales Item Deleted Successfully'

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

    public function AddSalesItem(Request $request)
	{
		DB::beginTransaction();
		try {
            // Insert into tbl_SalesDetails

            $prefix_zeros = 5;
            $maxInvoice = (int) (SalesMaster::max(DB::raw('CAST("InvoiceNo" AS INTEGER)')) ?? 0);
            $nextInvoice = $maxInvoice + 1;

            $formattedInvoiceNo = str_pad($nextInvoice, $prefix_zeros, '0', STR_PAD_LEFT);

            if ($request->has('SalesDetails')) {
                DB::select('SELECT delete_sales_details_byid(?)', [$request->SalesMasterId]);

                DB::select('SELECT delete_stock_posting(?, ?)', [
                    'Sales Invoice', // voucher_type
                    $request->SalesMasterId // voucherNo
                ]);

                foreach ($request->SalesDetails as $sd) {
        
                    $result = DB::select('SELECT insert_sales_details(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "SalesDetailsId"', [
                        (SalesDetails::max('SalesDetailsId') ?? 0) + 1,
                        $request->SalesMasterId,
                        $sd['ProductCode'],
                        $sd['ProductName'],
                        $sd['Qty'],
                        $sd['UnitId'],
                        $sd['PurchaseCost'],
                        $sd['SalesRate'],
                        $sd['ExcludeRate'],
                        $sd['Subtotal'],
                        $sd['VatId'],
                        $sd['VatAmount'],
                        $sd['TotalAmount'],
                        $request->branchId,
                        now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                        $request->CreatedUser,
                        NULL, // ModifiedDate
                        NULL // ModifiedUser
                    ]);


                    // Stock Posting
                    $result = DB::select('SELECT insert_stock_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "stockPostingId"', [
                        (StockPosting::max('stockPostingId') ?? 0) + 1,
                        $request->InvoiceDate,        // stock_date
                        'Sales Invoice',            // voucher_type
                        $request->SalesMasterId,      // voucherNo
                        $sd['ProductCode'],         // productCode
                        $sd['Qty'],                 // Voucher_Qty
                        $sd['UnitId'],              // Voucher_UnitId
                        0,                          // inward_Qty
                        ($sd['Qty'] ?? 0) * ($sd['conversion_rate'] ?? 1), // outward_Qty
                        $sd['PurchaseCost'],        // rate
                        $sd['UnitId'],              // unit_id
                        $sd['ExcludeRate'],         // voucher_rate
                        NULL,                       // reference_No
                        NULL,                       // reference_Type
                        $request->branchId,         // branchId
                        now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                        $request->CreatedUser       // CreatedUser
                    ]);
                }
            }

            DB::select('SELECT delete_ledger_posting(?, ?)', [
                'Sales Invoice', // voucher_type
                $request->SalesMasterId // voucherNo
            ]);
            // Ledger Posting
            $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                $request->InvoiceDate,                                    // ledger_date
                'Sales Invoice',                                        // voucher_type
                $request->SalesMasterId,                                  // voucherNo
                AccountLedger::where('ledger_name', 'Sales Account')->first()->ledger_id ?? null,         // ledgerId
                0,                                                      // debit
                ($request->GrandTotal - $request->totalTax),            // credit
                $formattedInvoiceNo,                                      // InvoiceNo
                NULL,                                                   // Narration
                'Sales Invoice',                                        // PostingType
                $request->branchId,                                     // branchId
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                $request->CreatedUser                                   // CreatedUser
            ]);


			if ($request->creditAmount > 0) {
                // Ledger Posting
                $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                    (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                    $request->InvoiceDate,                                    // ledger_date
                    'Sales Invoice',                                        // voucher_type
                    $request->SalesMasterId,                                  // voucherNo
                    $request->LedgerId,                                      // ledgerId
                    $request->GrandTotal,                                     // debit
                    0,                                                      // credit
                    $formattedInvoiceNo,                                      // InvoiceNo
                    NULL,                                                   // Narration
                    'Sales Invoice',                                        // PostingType
                    $request->branchId,                                     // branchId
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                    $request->CreatedUser                                   // CreatedUser
                ]);
            }

            if ($request->CashAmount > 0) {
                // Ledger Posting
                $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                    (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                    $request->InvoiceDate,                                    // ledger_date
                    'Sales Invoice',                                        // voucher_type
                    $request->SalesMasterId,                                  // voucherNo
                    $request->CashLedgerId,                                   // ledgerId
                    $request->CashAmount,                                     // debit
                    0,                                                      // credit
                    $formattedInvoiceNo,                                      // InvoiceNo
                    NULL,                                                   // Narration
                    'Sales Invoice',                                        // PostingType
                    $request->branchId,                                     // branchId
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                    $request->CreatedUser                                   // CreatedUser
                ]);
            }

            if ($request->CardAmount > 0) {
                // Ledger Posting
                $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                    (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                    $request->InvoiceDate,                                    // ledger_date
                    'Sales Invoice',                                        // voucher_type
                    $request->SalesMasterId,                                  // voucherNo
                    $request->CardLedgerID,                                   // ledgerId
                    $request->CardAmount,                                     // debit
                    0,                                                      // credit
                    $formattedInvoiceNo,                                      // InvoiceNo
                    NULL,                                                   // Narration
                    'Sales Invoice',                                        // PostingType
                    $request->branchId,                                     // branchId
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                    $request->CreatedUser                                   // CreatedUser
                ]);
            }

            if ($request->totalTax > 0) {
                // Ledger Posting
                $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                    (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                    $request->InvoiceDate,                                    // ledger_date
                    'Sales Invoice',                                        // voucher_type
                    $request->SalesMasterId,                                  // voucherNo
                    AccountLedger::where('ledger_name', 'Tax on Sales')->first()->ledger_id ?? null,                                   // ledgerId
                    0,                                                      // debit
                    $request->totalTax,                                     // credit
                    $formattedInvoiceNo,                                      // InvoiceNo
                    NULL,                                                   // Narration
                    'Sales Invoice',                                        // PostingType
                    $request->branchId,                                     // branchId
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                    $request->CreatedUser                                   // CreatedUser
                ]);
            }

			DB::commit();

			return response()->json([
				'status' => 201,
				'error' => false,
				'message' => 'Sales Details Added Successfully'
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

    public function saveSalesMasterNew(Request $request)
	{
		DB::beginTransaction();
		try {
            // Insert 
            $prefix_zeros = 5;
            $maxInvoice = (int) (SalesMaster::max(DB::raw('CAST("InvoiceNo" AS INTEGER)')) ?? 0);
            $nextInvoice = $maxInvoice + 1;

            $formattedInvoiceNo = str_pad($nextInvoice, $prefix_zeros, '0', STR_PAD_LEFT);

            $result = DB::select('SELECT * FROM insert_sales_master(
                ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?
            ) AS out_SalesMasterId', [
                (SalesMaster::max('SalesMasterId') ?? 0) + 1,
                $formattedInvoiceNo, // InvoiceNo
                $request->InvoiceDate,
                $request->InvoiceTime,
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
                $request->table_id,
                $request->supplierId,
                $request->cashierId,
                $request->orderMasterId,
                $request->BillStatus,
                $request->salesType,
                $request->billTokenNo,
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                $request->CreatedUser,
                $request->branchId,
                NULL, // billNo
                NULL,  // counterId
                NULL // CounterInvoiceNo
            ]);
            
            // dd($result);
            $insertedId = $result[0]->out_salesmasterid ?? null;

            if (!$insertedId) {
                return response()->json([
                    'status' => 500,
                    'error' => true,
                    'message' => 'Failed to Insert Sales Data',
                ], 500);
            }

            $sales = SalesMaster::find($insertedId);

            $SalesBillToken = (int) (SalesBillToken::max(DB::raw('CAST("billTokenNo" AS INTEGER)')) ?? 0);
            $tokenNo = $SalesBillToken + 1;

            $updateToken = DB::select('SELECT update_token_no(?, ?) AS success', [
                $tokenNo,
                $request->branchId
            ]);

            if (empty($updateToken) || !$updateToken[0]->success) {
                return response()->json([
                    'status' => 500,
                    'error' => true,
                    'message' => 'Failed to update token number',
                ], 500);
            }

            $updateSalesToken = DB::select('SELECT update_sales_token_no(?, ?, ?) AS success', [
                $tokenNo,
                $sales->SalesMasterId,
                $request->branchId
            ]);

            if (empty($updateSalesToken) || !$updateSalesToken[0]->success) {
                return response()->json([
                    'status' => 500,
                    'error' => true,
                    'message' => 'Failed to update token number In SalesMaster',
                ], 500);
            }

            // Insert into tbl_SalesDetails
            if ($request->has('SalesDetails')) {
                foreach ($request->SalesDetails as $sd) {
        
                    $result = DB::select('SELECT insert_sales_details(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "SalesDetailsId"', [
                        (SalesDetails::max('SalesDetailsId') ?? 0) + 1,
                        $sales->SalesMasterId,
                        $sd['ProductCode'],
                        $sd['ProductName'],
                        $sd['Qty'],
                        $sd['UnitId'],
                        $sd['PurchaseCost'],
                        $sd['SalesRate'],
                        $sd['ExcludeRate'],
                        $sd['Subtotal'],
                        $sd['VatId'],
                        $sd['VatAmount'],
                        $sd['TotalAmount'],
                        $request->branchId,
                        now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                        $request->CreatedUser,
                        NULL, // ModifiedDate
                        NULL // ModifiedUser
                    ]);


                    // Stock Posting
                    $result = DB::select('SELECT insert_stock_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "stockPostingId"', [
                        (StockPosting::max('stockPostingId') ?? 0) + 1,
                        $sales->InvoiceDate,        // stock_date
                        'Sales Invoice',            // voucher_type
                        $sales->SalesMasterId,      // voucherNo
                        $sd['ProductCode'],         // productCode
                        $sd['Qty'],                 // Voucher_Qty
                        $sd['UnitId'],              // Voucher_UnitId
                        0,                          // inward_Qty
                        ($sd['Qty'] ?? 0) * ($sd['conversion_rate'] ?? 1), // outward_Qty
                        $sd['PurchaseCost'],        // rate
                        $sd['UnitId'],              // unit_id
                        $sd['ExcludeRate'],         // voucher_rate
                        NULL,                       // reference_No
                        NULL,                       // reference_Type
                        $request->branchId,         // branchId
                        now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                        $request->CreatedUser       // CreatedUser
                    ]);
                }
            }

            // Ledger Posting
            $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                $sales->InvoiceDate,                                    // ledger_date
                'Sales Invoice',                                        // voucher_type
                $sales->SalesMasterId,                                  // voucherNo
                AccountLedger::where('ledger_name', 'Sales Account')->first()->ledger_id ?? null,         // ledgerId
                0,                                                      // debit
                ($request->GrandTotal - $request->totalTax),            // credit
                $sales->InvoiceNo,                                      // InvoiceNo
                NULL,                                                   // Narration
                'Sales Invoice',                                        // PostingType
                $request->branchId,                                     // branchId
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                $request->CreatedUser                                   // CreatedUser
            ]);


			if ($sales->creditAmount > 0) {
                // Ledger Posting
                $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                    (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                    $sales->InvoiceDate,                                    // ledger_date
                    'Sales Invoice',                                        // voucher_type
                    $sales->SalesMasterId,                                  // voucherNo
                    $sales->LedgerId,                                      // ledgerId
                    $sales->GrandTotal,                                     // debit
                    0,                                                      // credit
                    $sales->InvoiceNo,                                      // InvoiceNo
                    NULL,                                                   // Narration
                    'Sales Invoice',                                        // PostingType
                    $request->branchId,                                     // branchId
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                    $request->CreatedUser                                   // CreatedUser
                ]);
            }

            if ($sales->CashAmount > 0) {
                // Ledger Posting
                $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                    (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                    $sales->InvoiceDate,                                    // ledger_date
                    'Sales Invoice',                                        // voucher_type
                    $sales->SalesMasterId,                                  // voucherNo
                    $sales->CashLedgerId,                                   // ledgerId
                    $sales->CashAmount,                                     // debit
                    0,                                                      // credit
                    $sales->InvoiceNo,                                      // InvoiceNo
                    NULL,                                                   // Narration
                    'Sales Invoice',                                        // PostingType
                    $request->branchId,                                     // branchId
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                    $request->CreatedUser                                   // CreatedUser
                ]);
            }

            if ($sales->CardAmount > 0) {
                // Ledger Posting
                $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                    (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                    $sales->InvoiceDate,                                    // ledger_date
                    'Sales Invoice',                                        // voucher_type
                    $sales->SalesMasterId,                                  // voucherNo
                    $sales->CardLedgerID,                                   // ledgerId
                    $sales->CardAmount,                                     // debit
                    0,                                                      // credit
                    $sales->InvoiceNo,                                      // InvoiceNo
                    NULL,                                                   // Narration
                    'Sales Invoice',                                        // PostingType
                    $request->branchId,                                     // branchId
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                    $request->CreatedUser                                   // CreatedUser
                ]);
            }

            if ($request->totalTax > 0) {
                // Ledger Posting
                $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                    (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                    $sales->InvoiceDate,                                    // ledger_date
                    'Sales Invoice',                                        // voucher_type
                    $sales->SalesMasterId,                                  // voucherNo
                    AccountLedger::where('ledger_name', 'Tax on Sales')->first()->ledger_id ?? null,                                   // ledgerId
                    0,                                                      // debit
                    $request->totalTax,                                     // credit
                    $sales->InvoiceNo,                                      // InvoiceNo
                    NULL,                                                   // Narration
                    'Sales Invoice',                                        // PostingType
                    $request->branchId,                                     // branchId
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                    $request->CreatedUser                                   // CreatedUser
                ]);
            }

			DB::commit();

			return response()->json([
				'status' => 201,
				'error' => false,
				'message' => 'Sales Master and Details inserted successfully',
                'details' => [
                    'SalesMasterId' => $sales->SalesMasterId,
                    'InvoiceNo' => $sales->InvoiceNo,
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

    public function ResetSalesToken($id)
    {
        $sales = DB::select('SELECT * FROM reset_sales_token(?)', [$id]);

        if (!empty($sales)) {
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Token Reseted'
            ], 200);
        } else {
            return response()->json([
                'status' => 404,
                'error' => true,
                'message' => 'No Data Found!'
            ], 404);
        }
    }

    public function ItemWiseSalesSummaryNew(Request $request)
    {
        DB::beginTransaction();
		try {
            $fromDate = $request->FromDate;
            $toDate = $request->ToDate;
            $branchId = $request->branchId;

            $result = DB::select('SELECT * FROM public.get_itemwise_sales_summary(?, ?, ?)', [$fromDate, $toDate, $branchId]);

            $reportByCategory = [];
            foreach ($result as $itemwise) {
                $reportByCategory[$itemwise->category_name][] = $itemwise;
            }
            DB::commit();

            return response()->json([
                'status' => 201,
                'error' => false,
                'message' => 'Item Wise Summary',
                'summary_report' => $reportByCategory,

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

    public function saveSalesMasterByCounter(Request $request)
	{
		DB::beginTransaction();
		try {
            $prefix_zeros = 5;
            $maxInvoice = (int) (SalesMaster::max(DB::raw('CAST("InvoiceNo" AS INTEGER)')) ?? 0);
            $nextInvoice = $maxInvoice + 1;

            $formattedInvoiceNo = str_pad($nextInvoice, $prefix_zeros, '0', STR_PAD_LEFT);
            // Insert 
            $result = DB::select('SELECT * FROM insert_sales_master(
                ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?
            ) AS out_SalesMasterId', [
                (SalesMaster::max('SalesMasterId') ?? 0) + 1,
                $formattedInvoiceNo, // InvoiceNo
                $request->InvoiceDate,
                $request->InvoiceTime,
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
                $request->table_id,
                $request->supplierId,
                $request->cashierId,
                $request->orderMasterId,
                $request->BillStatus,
                $request->salesType,
                $request->billTokenNo,
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                $request->CreatedUser,
                $request->branchId,
                $request->billNo,
                $request->counterId,
                $request->CounterInvoiceNo
            ]);
            
            // dd($result);
            $insertedId = $result[0]->out_salesmasterid ?? null;

            if (!$insertedId) {
                return response()->json([
                    'status' => 500,
                    'error' => true,
                    'message' => 'Failed to Insert Sales Data',
                ], 500);
            }

            $sales = SalesMaster::find($insertedId);

            $SalesBillToken = (int) (SalesBillToken::max(DB::raw('CAST("billTokenNo" AS INTEGER)')) ?? 0);
            $tokenNo = $SalesBillToken + 1;

            $updateToken = DB::select('SELECT update_token_no(?, ?) AS success', [
                $tokenNo,
                $request->branchId
            ]);

            if (empty($updateToken) || !$updateToken[0]->success) {
                return response()->json([
                    'status' => 500,
                    'error' => true,
                    'message' => 'Failed to update token number',
                ], 500);
            }

            $updateSalesToken = DB::select('SELECT update_sales_token_no(?, ?, ?) AS success', [
                $tokenNo,
                $sales->SalesMasterId,
                $request->branchId
            ]);

            if (empty($updateSalesToken) || !$updateSalesToken[0]->success) {
                return response()->json([
                    'status' => 500,
                    'error' => true,
                    'message' => 'Failed to update token number In SalesMaster',
                ], 500);
            }

            // Insert into tbl_SalesDetails
            if ($request->has('SalesDetails')) {
                foreach ($request->SalesDetails as $sd) {
        
                    $result = DB::select('SELECT insert_sales_details(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "SalesDetailsId"', [
                        (SalesDetails::max('SalesDetailsId') ?? 0) + 1,
                        $sales->SalesMasterId,
                        $sd['ProductCode'],
                        $sd['ProductName'],
                        $sd['Qty'],
                        $sd['UnitId'],
                        $sd['PurchaseCost'],
                        $sd['SalesRate'],
                        $sd['ExcludeRate'],
                        $sd['Subtotal'],
                        $sd['VatId'],
                        $sd['VatAmount'],
                        $sd['TotalAmount'],
                        $request->branchId,
                        now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                        $request->CreatedUser,
                        NULL, // ModifiedDate
                        NULL // ModifiedUser
                    ]);


                    // Stock Posting
                    $result = DB::select('SELECT insert_stock_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "stockPostingId"', [
                        (StockPosting::max('stockPostingId') ?? 0) + 1,
                        $sales->InvoiceDate,        // stock_date
                        'Sales Invoice',            // voucher_type
                        $sales->SalesMasterId,      // voucherNo
                        $sd['ProductCode'],         // productCode
                        $sd['Qty'],                 // Voucher_Qty
                        $sd['UnitId'],              // Voucher_UnitId
                        0,                          // inward_Qty
                        ($sd['Qty'] ?? 0) * ($sd['conversion_rate'] ?? 1), // outward_Qty
                        $sd['PurchaseCost'],        // rate
                        $sd['UnitId'],              // unit_id
                        $sd['ExcludeRate'],         // voucher_rate
                        NULL,                       // reference_No
                        NULL,                       // reference_Type
                        $request->branchId,         // branchId
                        now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                        $request->CreatedUser       // CreatedUser
                    ]);
                }
            }

            // Ledger Posting
            $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                $sales->InvoiceDate,                                    // ledger_date
                'Sales Invoice',                                        // voucher_type
                $sales->SalesMasterId,                                  // voucherNo
                AccountLedger::where('ledger_name', 'Sales Account')->first()->ledger_id ?? null,         // ledgerId
                0,                                                      // debit
                ($request->GrandTotal - $request->totalTax),            // credit
                $sales->InvoiceNo,                                      // InvoiceNo
                NULL,                                                   // Narration
                'Sales Invoice',                                        // PostingType
                $request->branchId,                                     // branchId
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                $request->CreatedUser                                   // CreatedUser
            ]);


			if ($sales->creditAmount > 0) {
                // Ledger Posting
                $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                    (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                    $sales->InvoiceDate,                                    // ledger_date
                    'Sales Invoice',                                        // voucher_type
                    $sales->SalesMasterId,                                  // voucherNo
                    $sales->LedgerId,                                      // ledgerId
                    $sales->GrandTotal,                                     // debit
                    0,                                                      // credit
                    $sales->InvoiceNo,                                      // InvoiceNo
                    NULL,                                                   // Narration
                    'Sales Invoice',                                        // PostingType
                    $request->branchId,                                     // branchId
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                    $request->CreatedUser                                   // CreatedUser
                ]);
            }

            if ($sales->CashAmount > 0) {
                // Ledger Posting
                $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                    (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                    $sales->InvoiceDate,                                    // ledger_date
                    'Sales Invoice',                                        // voucher_type
                    $sales->SalesMasterId,                                  // voucherNo
                    $sales->CashLedgerId,                                   // ledgerId
                    $sales->CashAmount,                                     // debit
                    0,                                                      // credit
                    $sales->InvoiceNo,                                      // InvoiceNo
                    NULL,                                                   // Narration
                    'Sales Invoice',                                        // PostingType
                    $request->branchId,                                     // branchId
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                    $request->CreatedUser                                   // CreatedUser
                ]);
            }

            if ($sales->CardAmount > 0) {
                // Ledger Posting
                $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                    (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                    $sales->InvoiceDate,                                    // ledger_date
                    'Sales Invoice',                                        // voucher_type
                    $sales->SalesMasterId,                                  // voucherNo
                    $sales->CardLedgerID,                                   // ledgerId
                    $sales->CardAmount,                                     // debit
                    0,                                                      // credit
                    $sales->InvoiceNo,                                      // InvoiceNo
                    NULL,                                                   // Narration
                    'Sales Invoice',                                        // PostingType
                    $request->branchId,                                     // branchId
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                    $request->CreatedUser                                   // CreatedUser
                ]);
            }

            if ($request->totalTax > 0) {
                // Ledger Posting
                $result = DB::select('SELECT insert_ledger_posting(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS "ledgerPostingId"', [
                    (LedgerPosting::max('ledgerPostingId') ?? 0) + 1,
                    $sales->InvoiceDate,                                    // ledger_date
                    'Sales Invoice',                                        // voucher_type
                    $sales->SalesMasterId,                                  // voucherNo
                    AccountLedger::where('ledger_name', 'Tax on Sales')->first()->ledger_id ?? null,                                   // ledgerId
                    0,                                                      // debit
                    $request->totalTax,                                     // credit
                    $sales->InvoiceNo,                                      // InvoiceNo
                    NULL,                                                   // Narration
                    'Sales Invoice',                                        // PostingType
                    $request->branchId,                                     // branchId
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                    $request->CreatedUser                                   // CreatedUser
                ]);
            }

            $update_counterBill = DB::select('SELECT update_counter_billno_by_voucher(?, ?, ?, ?, ?, ?) AS success', [
                $request->counterId,
                $request->voucherType,
                $request->CreatedUser,
                $request->lastInvoiceNo,
                $request->lastBillNo,
                $request->branchId
            ]);

            if (empty($update_counterBill) || !$update_counterBill[0]->success) {
                return response()->json([
                    'status' => 500,
                    'error' => true,
                    'message' => 'Failed to update counter bill number',
                ], 500);
            }

			DB::commit();

			return response()->json([
				'status' => 201,
				'error' => false,
				'message' => 'Sales Master and Details inserted successfully',
                'details' => [
                    'SalesMasterId' => $sales->SalesMasterId,
                    'InvoiceNo' => $sales->InvoiceNo,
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
}
