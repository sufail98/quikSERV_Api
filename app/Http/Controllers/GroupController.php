<?php

namespace App\Http\Controllers;

use App\Models\Group;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class GroupController extends Controller
{
    public function index()
    {
        $Group = DB::select('SELECT * FROM get_all_groups()');

        if (!empty($Group)) {
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Groups',
                'group_details' => $Group,
            ], 200);
        } else {
            return response()->json([
                'status' => 404,
                'error' => true,
                'message' => 'No Data Found!',
                'group_details' => [],
            ], 404);
        }
    }

    public function show($id)
    {
        $Groups = DB::select('SELECT * FROM get_group_by_id(?)', [$id]);
        
        if (!$Groups) {
            return response()->json([
                'status' => 404,
                'error' => true,
                'message' => 'Group Not Found',
            ], 404);
        }

        return response()->json([
            'status' => 200,
            'error' => false,
            'message' => 'Groups',
            'group_details' => $Groups,
        ]);
    }

    public function store(Request $request)
    {
        DB::beginTransaction();
		try {
            // Check if Group name already exists
            $existingunit = Group::whereRaw('LOWER("group_name") = ?', [strtolower($request->group_name)])->first();
            if ($existingunit) {
                return response()->json([
                    'status' => 409,
                    'error' => true,
                    'message' => 'Group name already exists.',
                ], 409);
            }

            $maxId = (Group::max('group_id') ?? 0) + 1;

            $result = DB::select('SELECT * FROM public.insert_group(?, ?, ?, ?, ?)', [
                $maxId,
                $request->group_name,
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                $request->CreatedUser,
                $request->branchId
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
            $group = Group::find($id);
            
            if (!$group) {
                return response()->json([
                    'status' => 404,
                    'error' => true,
                    'message' => 'Group Not Found',
                ], 404);
            }

            // Check if new unit name already exists (excluding current unit)
            if ($request->has('group_name') && $request->group_name !== $group->group_name) {
                $existingunit = Group::whereRaw('LOWER("group_name") = ?', [strtolower($request->group_name)])
                    ->where('group_id', '!=', $id)
                    ->first();
                    
                if ($existingunit) {
                    return response()->json([
                        'status' => 409,
                        'error' => true,
                        'message' => 'Group Name Already Exists !',
                    ], 409);
                }
            }

            $result = DB::select('SELECT * FROM public.update_group(?, ?, ?, ?, ?)', [
                $id,
                $request->group_name,
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                $request->modified_user,
                $request->branchId,
            ]);

            DB::commit();
            $group->refresh();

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
            $Group = Group::find($id);
            
            if (!$Group) {
                return response()->json([
                    'status' => 404,
                    'error' => true,
                    'message' => 'Group Not Found',
                ], 404);
            }

            DB::select('SELECT delete_group_byid(?)', [$id]);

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
