<?php

namespace App\Http\Controllers;

use App\Models\Unit;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class UnitController extends Controller
{
    public function index()
    {
        $units = DB::select('SELECT * FROM get_all_units()');

        if (!empty($units)) {
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Units',
                'details' => $units,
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

     /**
     * Display the specified unitt
     */
    public function show($id)
    {
        $Units = DB::select('SELECT * FROM get_unit_by_id(?)', [$id]);
        
        if (!$Units) {
            return response()->json([
                'status' => 404,
                'error' => true,
                'message' => 'Unit Not Found',
            ], 404);
        }

        return response()->json([
            'status' => 200,
            'error' => false,
            'message' => 'Units',
            'details' => $Units,
        ]);
    }

    public function store(Request $request)
    {
        DB::beginTransaction();
		try {
            // Check if unit name already exists
            $existingunit = Unit::whereRaw('LOWER("unit_name") = ?', [strtolower($request->unit_name)])->first();
            if ($existingunit) {
                return response()->json([
                    'status' => 409,
                    'error' => true,
                    'message' => 'Unit name already exists.',
                ], 409);
            }

            $maxId = (Unit::max('unit_id') ?? 0) + 1;

            $unitId = DB::select('SELECT public.insert_unit(?, ?, ?, ?, ?, ?, ?)', [
                $maxId,
                $request->unit_name,
                $request->branchId,
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                $request->createdUser,
                null,
                null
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
            $unit = Unit::find($id);
            
            if (!$unit) {
                return response()->json([
                    'status' => 404,
                    'error' => true,
                    'message' => 'Unit Not Found',
                ], 404);
            }

            // Check if new unit name already exists (excluding current unit)
            if ($request->has('unit_name') && $request->unit_name !== $unit->unit_name) {
                $existingunit = Unit::whereRaw('LOWER("unit_name") = ?', [strtolower($request->unit_name)])
                    ->where('unit_id', '!=', $id)
                    ->first();
                    
                if ($existingunit) {
                    return response()->json([
                        'status' => 409,
                        'error' => true,
                        'message' => 'Unit Name Already Exists !',
                    ], 409);
                }
            }

            $result = DB::select('SELECT * FROM public.update_unit(?, ?, ?, ?, ?)', [
                $request->unit_id,
                $request->unit_name,
                $request->branchId,
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), 
                $request->modified_user,
            ]);

            DB::commit();
            $unit->refresh();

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
            $unit = Unit::find($id);
            
            if (!$unit) {
                return response()->json([
                    'status' => 404,
                    'error' => true,
                    'message' => 'Unit Not Found',
                ], 404);
            }

            DB::select('SELECT delete_unit_byid(?)', [$id]);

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


    public function getUserTypes()
    {
        $UserTypes = DB::select('SELECT * FROM get_all_usertypes');

        if (!empty($UserTypes)) {
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'UserTypes',
                'details' => $UserTypes,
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

    public function getSuppliers()
    {
        $Suppliers = DB::select('SELECT * FROM get_all_suppliers');

        if (!empty($Suppliers)) {
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Suppliers',
                'details' => $Suppliers,
            ], 200);
        } else {
            return response()->json([
                'status' => 404,
                'error' => true,
                'message' => 'No Suppliers Found!',
                'details' => [],
            ], 404);
        }
    }

    public function getCashiers()
    {
        $Cashiers = DB::select('SELECT * FROM get_all_cashiers');

        if (!empty($Cashiers)) {
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Cashiers',
                'details' => $Cashiers,
            ], 200);
        } else {
            return response()->json([
                'status' => 404,
                'error' => true,
                'message' => 'No Cashiers Found!',
                'details' => [],
            ], 404);
        }
    }
}
