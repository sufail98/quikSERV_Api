<?php

namespace App\Http\Controllers;

use App\Models\Branch;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class BranchController extends Controller
{
    public function index()
    {
        $branch = DB::select('SELECT * FROM get_all_branches()');

        if (!empty($branch)) {
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Branches',
                'branch_details' => $branch,
            ], 200);
        } else {
            return response()->json([
                'status' => 404,
                'error' => true,
                'message' => 'No Data Found!',
                'branch_details' => [],
            ], 404);
        }
    }
}
