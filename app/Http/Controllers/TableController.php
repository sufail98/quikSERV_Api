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
}
