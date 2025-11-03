<?php

namespace App\Http\Controllers;

use App\Models\SalesMaster;
use App\Models\SalesDetails;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class SalesMasterController extends Controller
{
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
}
