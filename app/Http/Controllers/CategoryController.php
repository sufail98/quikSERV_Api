<?php

namespace App\Http\Controllers;

use App\Models\Category;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;

class CategoryController extends Controller
{
    public function index()
    {
        $Categories = DB::select('SELECT * FROM get_all_categories()');

        if (!empty($Categories)) {

            $Categories = array_map(function ($cat) {
                if (!empty($cat->categoryimage)) {
                    $cat->categoryimage = asset('storage/' . $cat->categoryimage);
                }
                return $cat;
            }, $Categories);
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Categories',
                'categories' => $Categories,
            ], 200);
        } else {
            return response()->json([
                'status' => 404,
                'error' => true,
                'message' => 'No Data Found!',
                'categories' => [],
            ], 404);
        }
    }

    public function show($id)
    {
        $Categories = DB::select('SELECT * FROM get_category_by_id(?)', [$id]);
        
        if (!$Categories) {
            return response()->json([
                'status' => 404,
                'error' => true,
                'message' => 'Not Found',
            ], 404);
        }

        return response()->json([
            'status' => 200,
            'error' => false,
            'message' => 'Categories',
            'categories' => $Categories,
        ]);
    }

    public function store(Request $request)
    {
        DB::beginTransaction();
		try {
            // Check if name already exists
            $existing = Category::whereRaw('LOWER("category_name") = ?', [strtolower($request->category_name)])->first();
            if ($existing) {
                return response()->json([
                    'status' => 409,
                    'error' => true,
                    'message' => 'Category name already exists.',
                ], 409);
            }

            $maxId = (Category::max('category_id') ?? 0) + 1;
            $imagePath = null;

            if ($request->hasFile('CategoryImage')) {
                $imagePath = $request->file('CategoryImage')->store('category', 'public');
            }

            $result = DB::select('SELECT * FROM public.insert_category(?, ?, ?, ?, ?, ?)', [
                $maxId,
                $request->category_name,
                $imagePath,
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
            $Categories = Category::find($id);
            
            if (!$Categories) {
                return response()->json([
                    'status' => 404,
                    'error' => true,
                    'message' => 'Not Found',
                ], 404);
            }

            // Check if new unit name already exists (excluding current unit)
            if ($request->has('category_name') && $request->category_name !== $Categories->category_name) {
                $existingunit = Category::whereRaw('LOWER("category_name") = ?', [strtolower($request->category_name)])
                    ->where('category_id', '!=', $id)
                    ->first();
                    
                if ($existingunit) {
                    return response()->json([
                        'status' => 409,
                        'error' => true,
                        'message' => 'Category name already exists.',
                    ], 409);
                }
            }

            $imagePath = $Categories->CategoryImage;
            // Handle logo upload and delete old file if exists
            if ($request->hasFile('CategoryImage')) {
                $oldLogoPath = $Categories->getRawOriginal('CategoryImage');
                if ($oldLogoPath && Storage::disk('public')->exists($oldLogoPath)) {
                    Storage::disk('public')->delete($oldLogoPath);
                }

                $imagePath = $request->file('CategoryImage')->store('category', 'public');
            }

            $result = DB::select('SELECT * FROM public.update_category(?, ?, ?, ?, ?, ?)', [
                $id,
                $request->category_name,
                $imagePath,
                $request->branchId,
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                $request->ModifiedUser
            ]);

            DB::commit();
            $Categories->refresh();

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
            $Categories = Category::find($id);
            
            if (!$Categories) {
                return response()->json([
                    'status' => 404,
                    'error' => true,
                    'message' => 'Not Found',
                ], 404);
            }

            DB::select('SELECT delete_category_byid(?)', [$id]);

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
