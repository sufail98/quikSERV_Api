<?php

namespace App\Http\Controllers;

use App\Models\Table;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class TableController extends Controller
{
    public function index($id)
    {
        try {
            $tables = DB::select('SELECT * FROM public.get_tables_by_branchid(?)', [$id]);

            // If no tables found
            if (empty($tables)) {
                return response()->json([
                    'status' => 404,
                    'error' => true,
                    'message' => 'No tables found for this branch',
                    'tables' => []
                ], 404);
            }

            // Group tables by table_group
            $groupedTables = [];
            foreach ($tables as $table) {
                $groupedTables[$table->table_group][] = $table;
            }

            // Success response
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Tables retrieved successfully',
                'tables' => $groupedTables
            ], 200);

        } catch (\Throwable $e) {
            // Handle any unexpected errors
            return response()->json([
                'status' => 500,
                'error' => true,
                'message' => $e->getMessage(),
                'tables' => []
            ], 500);
        }
    }

    public function store(Request $request)
    {
        DB::beginTransaction();
		try {
            $maxId = (Table::max('table_id') ?? 0) + 1;

            $tablesId = DB::select('SELECT public.insert_table(?, ?, ?, ?, ?, ?, ?, ?)', [
                $maxId,
                $request->table_number,
                $request->number_of_seat,
                $request->status,
                $request->table_group,
                $request->branchId,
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
            $tables = Table::find($id);
            
            if (!$tables) {
                return response()->json([
                    'status' => 404,
                    'error' => true,
                    'message' => 'Table Not Found',
                ], 404);
            }

            $result = DB::select('SELECT * FROM public.update_table(?, ?, ?, ?, ?, ?, ?, ?)', [
                $id,
                $request->table_number,
                $request->number_of_seat,
                $request->status,
                $request->table_group,
                $request->branchId,
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), 
                $request->ModifiedUser,
            ]);

            DB::commit();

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
            $tables = Table::find($id);
            
            if (!$tables) {
                return response()->json([
                    'status' => 404,
                    'error' => true,
                    'message' => 'Table Not Found',
                ], 404);
            }

            DB::select('SELECT delete_table_byid(?)', [$id]);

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

    public function AllTableCategories($id)
    {
        try {
            $tables = DB::select('SELECT DISTINCT table_group FROM public.get_tables_by_branchid(?)', [$id]);

            // If no tables found
            if (empty($tables)) {
                return response()->json([
                    'status' => 404,
                    'error' => true,
                    'message' => 'No tables found for this branch',
                    'tables' => []
                ], 404);
            }

            // Success response
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Table Category Details',
                'table_categoryDetails' => $tables
            ], 200);

        } catch (\Throwable $e) {
            // Handle any unexpected errors
            return response()->json([
                'status' => 500,
                'error' => true,
                'message' => $e->getMessage(),
                'tables' => []
            ], 500);
        }
    }

    public function TablesBytableOrders($id)
    {
        try {
            $tables = DB::select('SELECT * FROM public.get_open_table_orders_by_branch(?)', [$id]);

            // If no tables found
            if (empty($tables)) {
                return response()->json([
                    'status' => 404,
                    'error' => true,
                    'message' => 'No tables found for this branch',
                    'tables' => []
                ], 404);
            }

            // Group tables by table_group
            $groupedTables = [];
            foreach ($tables as $table) {
                $groupedTables[$table->table_group][] = $table;
            }

            // Success response
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Tables',
                'tables' => $groupedTables
            ], 200);

        } catch (\Throwable $e) {
            // Handle any unexpected errors
            return response()->json([
                'status' => 500,
                'error' => true,
                'message' => $e->getMessage(),
                'tables' => []
            ], 500);
        }
    }

    public function TablesBytableOrdersByUser(Request $request)
    {
        try {
            $tables = DB::select('SELECT * FROM public.get_table_orders_by_user_branch(?, ?)', [
                $request->user_id,
                $request->branchId,]);

            // If no tables found
            if (empty($tables)) {
                return response()->json([
                    'status' => 404,
                    'error' => true,
                    'message' => 'No tables found for this branch',
                    'tables' => []
                ], 404);
            }

            // Group tables by table_group
            $groupedTables = [];
            foreach ($tables as $table) {
                $groupedTables[$table->table_group][] = $table;
            }

            // Success response
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Tables',
                'tables' => $groupedTables
            ], 200);

        } catch (\Throwable $e) {
            // Handle any unexpected errors
            return response()->json([
                'status' => 500,
                'error' => true,
                'message' => $e->getMessage(),
                'tables' => []
            ], 500);
        }
    }

    public function RunningTablesByUserId($id)
    {
        try {
            $tables = DB::select('SELECT * FROM public.get_open_table_orders(?)', [$id]);

            // If no tables found
            if (empty($tables)) {
                return response()->json([
                    'status' => 404,
                    'error' => true,
                    'message' => 'No tables found for this branch',
                    'tables' => []
                ], 404);
            }

            // Group tables by table_group
            $groupedTables = [];
            foreach ($tables as $table) {
                $groupedTables[$table->table_group][] = $table;
            }

            // Success response
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Tables',
                'tables' => $groupedTables
            ], 200);

        } catch (\Throwable $e) {
            // Handle any unexpected errors
            return response()->json([
                'status' => 500,
                'error' => true,
                'message' => $e->getMessage(),
                'tables' => []
            ], 500);
        }
    }

    public function AllRunningTables($id)
    {
        try {
            $tables = DB::select('SELECT * FROM public.get_all_running_tables(?)', [$id]);

            // If no tables found
            if (empty($tables)) {
                return response()->json([
                    'status' => 404,
                    'error' => true,
                    'message' => 'No tables found for this branch',
                    'tables' => []
                ], 404);
            }

            // Group tables by table_group
            $groupedTables = [];
            foreach ($tables as $table) {
                $groupedTables[$table->table_group][] = $table;
            }

            // Success response
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Tables',
                'tables' => $groupedTables
            ], 200);

        } catch (\Throwable $e) {
            // Handle any unexpected errors
            return response()->json([
                'status' => 500,
                'error' => true,
                'message' => $e->getMessage(),
                'tables' => []
            ], 500);
        }
    }

    public function InvoiceTablesByUserAndDate(Request $request)
    {
        try {
            $tables = DB::select('SELECT * FROM public.get_invoice_tables_by_user_and_date(?, ?, ? , ?)', [
                $request->branchId,
                $request->FromDate,
                $request->ToDate,
                $request->userId,
            ]);

            // If no tables found
            if (empty($tables)) {
                return response()->json([
                    'status' => 404,
                    'error' => true,
                    'message' => 'No tables found for this branch',
                    'tables' => []
                ], 404);
            }

            // Group tables by table_group
            $groupedTables = [];
            foreach ($tables as $table) {
                $groupedTables[$table->table_group][] = $table;
            }

            // Success response
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Tables',
                'tables' => $groupedTables
            ], 200);

        } catch (\Throwable $e) {
            // Handle any unexpected errors
            return response()->json([
                'status' => 500,
                'error' => true,
                'message' => $e->getMessage(),
                'tables' => []
            ], 500);
        }
    }

    public function PrintedTablesByUserId($id)
    {
        try {
            $tables = DB::select('SELECT * FROM public.get_printed_tables_by_userid(?)', [$id]);

            // If no tables found
            if (empty($tables)) {
                return response()->json([
                    'status' => 404,
                    'error' => true,
                    'message' => 'No tables found for this branch',
                    'tables' => []
                ], 404);
            }

            // Group tables by table_group
            $groupedTables = [];
            foreach ($tables as $table) {
                $groupedTables[$table->table_group][] = $table;
            }

            // Success response
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Tables',
                'tables' => $groupedTables
            ], 200);

        } catch (\Throwable $e) {
            // Handle any unexpected errors
            return response()->json([
                'status' => 500,
                'error' => true,
                'message' => $e->getMessage(),
                'tables' => []
            ], 500);
        }
    }

    public function TakeawayRunningByUserId($id)
    {
        try {
            $takeawayOrders = DB::select('SELECT * FROM public.get_takeaway_running_tables_by_branchid(?)', [$id]);

            // If no tables found
            if (empty($takeawayOrders)) {
                return response()->json([
                    'status' => 404,
                    'error' => true,
                    'message' => 'No Data Found!',
                    'takeawayOrders' => []
                ], 404);
            }

            // Success response
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'orderList',
                'takeawayOrders' => $takeawayOrders
            ], 200);

        } catch (\Throwable $e) {
            // Handle any unexpected errors
            return response()->json([
                'status' => 500,
                'error' => true,
                'message' => $e->getMessage(),
                'tables' => []
            ], 500);
        }
    }
}
