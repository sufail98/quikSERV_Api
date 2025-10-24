<?php

namespace App\Http\Controllers;

use App\Models\Vat;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class VatController extends Controller
{
    public function index()
    {
        $Vat = DB::select('SELECT * FROM get_all_vat()');

        if (!empty($Vat)) {
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Vat',
                'vat_details' => $Vat,
            ], 200);
        } else {
            return response()->json([
                'status' => 404,
                'error' => true,
                'message' => 'No Data Found!',
                'vat_details' => [],
            ], 404);
        }
    }

    public function show($id)
    {
        $Vats = DB::select('SELECT * FROM get_vat_by_id(?)', [$id]);
        
        if (!$Vats) {
            return response()->json([
                'status' => 404,
                'error' => true,
                'message' => 'Vat Not Found',
            ], 404);
        }

        return response()->json([
            'status' => 200,
            'error' => false,
            'message' => 'Vat',
            'vat_details' => $Vats,
        ]);
    }

    public function store(Request $request)
    {
        DB::beginTransaction();
		try {
            // Check if name already exists
            $existingunit = Vat::whereRaw('LOWER("vatName") = ?', [strtolower($request->vatName)])->first();
            if ($existingunit) {
                return response()->json([
                    'status' => 409,
                    'error' => true,
                    'message' => 'Vat name already exists.',
                ], 409);
            }

            $maxId = (Vat::max('vat_id') ?? 0) + 1;

            $result = DB::select('SELECT * FROM public.insert_vat(?, ?, ?, ?, ?, ?)', [
                $maxId,
                $request->vatName,
                $request->vatPercentage,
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
            $Vat = Vat::find($id);
            
            if (!$Vat) {
                return response()->json([
                    'status' => 404,
                    'error' => true,
                    'message' => 'Vat Not Found',
                ], 404);
            }

            // Check if new name already exists (excluding current unit)
            if ($request->has('vatName') && $request->vatName !== $Vat->vatName) {
                $existingunit = Vat::whereRaw('LOWER("vatName") = ?', [strtolower($request->vatName)])
                    ->where('vat_id', '!=', $id)
                    ->first();
                    
                if ($existingunit) {
                    return response()->json([
                        'status' => 409,
                        'error' => true,
                        'message' => 'Vat name already exists. !',
                    ], 409);
                }
            }

            $result = DB::select('SELECT * FROM public.update_vat(?, ?, ?, ?, ?, ?)', [
                $id,
                $request->vatName,
                $request->vatPercentage,
                $request->branchId,
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                $request->ModifiedUser
            ]);

            DB::commit();
            $Vat->refresh();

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
            $Vat = Vat::find($id);
            
            if (!$Vat) {
                return response()->json([
                    'status' => 404,
                    'error' => true,
                    'message' => 'Vat Not Found',
                ], 404);
            }

            DB::select('SELECT delete_vat_byid(?)', [$id]);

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
}
