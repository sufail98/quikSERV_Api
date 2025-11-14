<?php

namespace App\Http\Controllers;

use App\Models\Counter;
use App\Models\CounterBillNo;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class CounterController extends Controller
{
    public function fetchCounterDetailsByMachine(Request $request)
    {
        $details = DB::select('SELECT * FROM get_counter_details_by_machinename(?)', [$request->machineName]);
        
        if (!$details) {
            return response()->json([
                'status' => 404,
                'error' => true,
                'message' => 'Counter Not Found',
            ], 404);
        }

        return response()->json([
            'status' => 200,
            'error' => false,
            'message' => 'Counter Details',
            'details' => $details,
        ]);
    }
    public function store(Request $request)
    {
        DB::beginTransaction();
		try {
            // Check if unit name already exists
            $counter_exists = DB::select('SELECT check_counter_exists(?, ?, ?, ?) AS isexists', [
                $request->counterName,
                $request->counterCode,
                $request->machineName,
                $request->branchId
            ]);

            if (!empty($counter_exists) && $counter_exists[0]->isexists) {
                return response()->json([
                    'status' => 500,
                    'error' => true,
                    'message' => 'Counter details already exist.',
                ], 500);
            }

            $checkCounterStatus = DB::select('SELECT is_single_counter_active() AS counterstatus');
            $CounterStatus = $checkCounterStatus[0]->counterstatus ?? 0;

            if ($CounterStatus == 1) {
                return response()->json([
                    'status' => 500,
                    'error' => true,
                    'message' => 'Adding extra cashiers is not allowed. Single cashier mode is set by the admin',
                ], 500);
            } 

            $maxId = (Counter::max('counterId') ?? 0) + 1;

            $counterId = (DB::select('SELECT insert_counter(?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS id', [
                $maxId,
                $request->counterCode,
                $request->counterName,
                $request->machineName,
                date('d-m-Y'),  // counterYear
                $request->branchId,
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),     // CreatedDate
                $request->CreatedUser,        
                null,                  // ModifiedDate
                null                   // ModifiedUser
            ]))[0]->id;

            DB::commit();

            return response()->json([
                'status' => 201,
                'error' => false,
                'message' => 'Inserted Successfully'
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

    public function SaveCounterBillDetails(Request $request)
    {
        DB::beginTransaction();
		try {
            // Check if details already exists
            $counter_exists = DB::select('SELECT check_counter_bill_details_exist(?, ?, ?) AS isexists', [
                $request->counterCode,
                $request->counterId,
                $request->branchId
            ]);

            if (!empty($counter_exists) && $counter_exists[0]->isexists) {
                return response()->json([
                    'status' => 500,
                    'error' => true,
                    'message' => 'CounterBill details already exist.',
                ], 500);
            }

            $maxId = (CounterBillNo::max('counterBillId') ?? 0) + 1;

            $insertedId = DB::select(
                'SELECT insert_counter_billno(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS id',
                [
                    $maxId,
                    $request->counterId,
                    $request->counterCode,
                    $request->lastBillNo,
                    $request->voucherType,
                    $request->lastInvoiceNo,
                    $request->branchId,
                    now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),    // CreatedDate
                    $request->CreatedUser,
                    null,                    // ModifiedDate
                    null                     // ModifiedUser
                ]
            )[0]->id;

            DB::commit();

            return response()->json([
                'status' => 201,
                'error' => false,
                'message' => 'Inserted Successfully'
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

    public function fetchCounterBillByIdAndVoucherType(Request $request)
    {
        $details = DB::select(
            'SELECT * FROM get_counter_billdeatils_by_id_and_vouchertype(?, ?)',
            [
                $request->counterId,
                $request->voucherType
            ]
        );

        if (!$details) {
            return response()->json([
                'status' => 404,
                'error' => true,
                'message' => 'Counter Not Found',
            ], 404);
        }

        return response()->json([
            'status' => 200,
            'error' => false,
            'message' => 'Counter Bill Details',
            'details' => $details,
        ]);
    }
}
