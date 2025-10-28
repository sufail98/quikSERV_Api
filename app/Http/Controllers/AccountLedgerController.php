<?php

namespace App\Http\Controllers;

use App\Models\AccountLedger;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class AccountLedgerController extends Controller
{
    public function index()
    {
        $accountledger = DB::select('SELECT * FROM get_all_account_ledgers()');

        if (!empty($accountledger)) {
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'AccountLedgers',
                'details' => $accountledger,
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

    public function show($id)
    {
        $accountledgers = DB::select('SELECT * FROM get_account_ledger_by_id(?)', [$id]);
        
        if (!$accountledgers) {
            return response()->json([
                'status' => 404,
                'error' => true,
                'message' => 'No Data Found!',
            ], 404);
        }

        return response()->json([
            'status' => 200,
            'error' => false,
            'message' => 'AccountLedgers',
            'details' => $accountledgers,
        ]);
    }

    public function store(Request $request)
    {
        DB::beginTransaction();
		try {
            // Check if name already exists
            if ($request->has('ledger_name') && 
				AccountLedger::whereRaw('LOWER("ledger_name") = ?', [strtolower($request->ledger_name)])->exists()) {
                return response()->json([
                    'status' => 409,
                    'error' => true,
                    'message' => 'Account Ledger name already exists.',
                ], 409);
            }

            if ($request->has('ledger_code') && 
				AccountLedger::whereRaw('LOWER("ledger_code") = ?', [strtolower($request->ledger_code)])->exists()) {
                return response()->json([
                    'status' => 409,
                    'error' => true,
                    'message' => 'Ledger Code Already Exists !',
                ], 409);
            }

            $maxId = (AccountLedger::max('ledger_id') ?? 0) + 1;

            $result = DB::select('SELECT * FROM public.insert_accountledger(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)', [
                $maxId,
                $request->ledger_code,
                $request->ledger_name,
                $request->accountgroupid,
                $request->address,
                $request->mobile,
                $request->whatsapp,
                $request->email,
                $request->ledger_type,
                $request->opening_balance,
                $request->vat_no,
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                $request->CreatedUser
            ]);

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

    public function update(Request $request, $id)
    {
        DB::beginTransaction();
		try {
            $accountledger = AccountLedger::find($id);
            
            if (!$accountledger) {
                return response()->json([
                    'status' => 404,
                    'error' => true,
                    'message' => 'Not Found',
                ], 404);
            }

            if ($request->has('ledgerName') && 
				AccountLedger::whereRaw('LOWER("ledgerName") = ?', [strtolower($request->ledgerName)])
                ->where('ledger_id', '!=', $id)
                ->exists()) {
                return response()->json([
                    'status' => 409,
                    'error' => true,
                    'message' => 'Ledger Name Already Exists !',
                ], 409);
            }

            if ($request->has('ledger_code') && 
				AccountLedger::whereRaw('LOWER("ledger_code") = ?', [strtolower($request->ledger_code)])
                ->where('ledger_id', '!=', $id)
                ->exists()) {
                return response()->json([
                    'status' => 409,
                    'error' => true,
                    'message' => 'Ledger Code Already Exists !',
                ], 409);
            }

            $result = DB::select('SELECT * FROM public.update_account_ledger(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)', [
                $id,
                $request->ledger_code,
                $request->ledger_name,
                $request->accountgroupid,
                $request->address,
                $request->mobile,
                $request->whatsapp,
                $request->email,
                $request->ledger_type,
                $request->opening_balance,
                $request->vat_no,
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                $request->ModifiedUser
            ]);

            DB::commit();
            $accountledger->refresh();

            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Updated Successfully'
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

    public function destroy($id)
    {
        DB::beginTransaction();
		try {
            $accountledger = AccountLedger::find($id);
            
            if (!$accountledger) {
                return response()->json([
                    'status' => 404,
                    'error' => true,
                    'message' => 'Not Found',
                ], 404);
            }

            DB::select('SELECT delete_accountledger_byid(?)', [$id]);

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

    public function WithoutCustomerVendor()
    {
        $accountledger = DB::select('SELECT * FROM get_account_ledgers_without_customer_vendor()');

        if (!empty($accountledger)) {
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Without Customer & Vendor AccountLedgers',
                'details' => $accountledger,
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

    public function cashAndBankLedgers()
    {
        $accountledger = DB::select('SELECT * FROM get_cash_and_bank_ledgers()');

        if (!empty($accountledger)) {
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Cash And Bank Ledgers',
                'details' => $accountledger,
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

    public function cashLedgers()
    {
        $accountledger = DB::select('SELECT * FROM get_cash_ledgers()');

        if (!empty($accountledger)) {
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Cash Ledgers',
                'details' => $accountledger,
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

    public function BankLedgers()
    {
        $accountledger = DB::select('SELECT * FROM get_bank_ledgers()');

        if (!empty($accountledger)) {
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Bank Ledgers',
                'details' => $accountledger,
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
}
