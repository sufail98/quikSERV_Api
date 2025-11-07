<?php

namespace App\Http\Controllers;

use App\Models\Product;
use App\Models\Unitconversion;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;

class ProductController extends Controller
{
    public function index()
    {
        $products = DB::select('SELECT * FROM get_all_products()');

        $qty = 0;
        $cart_status = false;
        $cartQty = 1.0;
        $vegStatus = true;
            
        if (!empty($products)) {

            foreach ($products as &$product) {

                $product->ProductImageByte = '';

                // Add static fields
                $product->qty = $qty;
                $product->cart_status = $cart_status;
                $product->cartQty = $cartQty;
                $product->vegStatus = $vegStatus;
                $product->OriginalPrice = $product->PurchaseRate ?? 0;
                $product->vat_id = $product->VatId ?? '';
                $product->vatName = $product->vatName ?? '';
                $product->vatPercentage = $product->vatPercentage ?? '';
            }

            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'products',
                'product_details' => $products,
            ], 200);
        } else {
            return response()->json([
                'status' => 404,
                'error' => true,
                'message' => 'No Data Found!',
                'product_details' => [],
            ], 404);
        }
    }

    public function show($id)
    {
        $products = DB::select('SELECT * FROM get_product_by_id(?)', [$id]);
        
        if (!$products) {
            return response()->json([
                'status' => 404,
                'error' => true,
                'message' => 'Not Found',
            ], 404);
        }

        return response()->json([
            'status' => 200,
            'error' => false,
            'message' => 'product',
            'product_details' => $products,
        ]);
    }

    public function store(Request $request)
    {
        DB::beginTransaction();
		try {
            // Check if name already exists
            $existing = Product::whereRaw('LOWER("ProductName") = ?', [strtolower($request->ProductName)])->first();
            if ($existing) {
                return response()->json([
                    'status' => 409,
                    'error' => true,
                    'message' => 'Product name already exists.',
                ], 409);
            }

            // $maxId = (Product::max('ProductCode') ?? 0) + 1;
            $maxId = (Product::selectRaw('MAX("ProductCode"::int) as max_code')->value('max_code') ?? 0) + 1;

            $imagePath = null;
            if ($request->hasFile('ProductImage')) {
                $imagePath = $request->file('ProductImage')->store('product', 'public');
            }

            $result = DB::select('SELECT * FROM public.insert_product(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)', [
                $maxId,
                $request->ProductName,
                $request->ProductNameFL,
                $request->BaseUnitId,
                $request->GroupId,
                $request->CategoryId,
                $request->VatId,
                $request->PurchaseRate,
                $imagePath,
                $request->isActive,
                $request->branchId,
                $request->descriptionStatus,
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                $request->CreatedUser
            ]);

            $insertId = $result[0]->out_productcode ?? null;

			if (!$insertId) {
                DB::rollBack();
				return response()->json([
					'status' => 500,
					'error' => true,
					'message' => 'Failed to insert Product data',
				], 500);
			}

			// Get Eloquent instance
            $Product = Product::where('ProductCode', $insertId)->first();

            // Insert into conversionDetails
            if ($request->has('conversionDetails')) {
                foreach ($request->conversionDetails as $qd) {
                    $result = DB::select(
                        'SELECT insert_unit_conversion(?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS conversionDetailsId',
                        [
                            (Unitconversion::max('ConversionId') ?? 0) + 1,
                            $Product->ProductCode,
                            $qd['UnitId'],
                            $qd['barcode'],
                            $qd['conversionRate'],
                            $qd['MRP'],
                            $qd['SalesPrice'],
                            $qd['branchId'],
                            now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                            $request->CreatedUser
                        ]
                    );
                }
            }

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
            $products = Product::find($id);
            
            if (!$products) {
                return response()->json([
                    'status' => 404,
                    'error' => true,
                    'message' => 'Not Found',
                ], 404);
            }

            // Check if new unit name already exists (excluding current unit)
            if ($request->has('ProductName') && $request->ProductName !== $products->ProductName) {
                $existing = Product::whereRaw('LOWER("ProductName") = ?', [strtolower($request->ProductName)])
                    ->where('ProductCode', '!=', $id)
                    ->first();
                    
                if ($existing) {
                    return response()->json([
                        'status' => 409,
                        'error' => true,
                        'message' => 'Product name already exists.',
                    ], 409);
                }
            }

            // Handle image upload safely
            $imagePath = $products->ProductImage;
            // Handle logo upload and delete old file if exists
            if ($request->hasFile('ProductImage')) {
                $oldLogoPath = $products->getRawOriginal('ProductImage');
                if ($oldLogoPath && Storage::disk('public')->exists($oldLogoPath)) {
                    Storage::disk('public')->delete($oldLogoPath);
                }

                $imagePath = $request->file('ProductImage')->store('product', 'public');
            }

            $result = DB::select('SELECT * FROM public.update_product(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)', [
                $id,
                $request->ProductName,
                $request->ProductNameFL,
                $request->BaseUnitId,
                $request->GroupId,
                $request->CategoryId,
                $request->VatId,
                $request->PurchaseRate,
                $imagePath,
                $request->isActive,
                $request->branchId,
                $request->descriptionStatus,
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                $request->ModifiedUser
            ]);


            // Insert into conversionDetails
            if ($request->has('conversionDetails')) {
                DB::select('SELECT delete_unit_conversion_byid(?)', [$products->ProductCode]);

                foreach ($request->conversionDetails as $qd) {
                    $result = DB::select(
                        'SELECT insert_unit_conversion(?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS conversionDetailsId',
                        [
                            (Unitconversion::max('ConversionId') ?? 0) + 1,
                            $products->ProductCode,
                            $qd['UnitId'],
                            $qd['barcode'],
                            $qd['conversionRate'],
                            $qd['MRP'],
                            $qd['SalesPrice'],
                            $qd['branchId'],
                            now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                            $request->CreatedUser
                        ]
                    );
                }
            }

            DB::commit();
            $products->refresh();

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
            $products = Product::find($id);
            
            if (!$products) {
                return response()->json([
                    'status' => 404,
                    'error' => true,
                    'message' => 'Not Found',
                ], 404);
            }
            DB::select('SELECT delete_unit_conversion_byid(?)', [$id]);
            DB::select('SELECT delete_product_byid(?)', [$id]);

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


    public function productsNew()
    {
        $products = DB::select('SELECT * FROM get_all_products()');

        $qty = 0;
        $cart_status = false;
        $cartQty = 1.0;
        $vegStatus = true;
            
        if (!empty($products)) {
            $baseURL = url('/');

            foreach ($products as &$product) {

                $product->ProductImageByte = '';

                // Add static fields
                $product->qty = $qty;
                $product->cart_status = $cart_status;
                $product->cartQty = $cartQty;
                $product->vegStatus = $vegStatus;
                $product->OriginalPrice = $product->PurchaseRate ?? 0;
                $product->vat_id = $product->VatId ?? '';
                $product->vatName = $product->vatName ?? '';
                $product->vatPercentage = $product->vatPercentage ?? '';

                if (!empty($product->ProductImage)) {
                    $imagePath = public_path('product/' . $product->ProductImage);

                    if (file_exists($imagePath)) {
                        try {
                            $imageData = file_get_contents($imagePath);
                            $compressed = $this->compressImageData($imageData, 70, 800);
                            $product->ProductImage = $baseURL . 'product/' . $product->ProductImage;
                            $product->ProductImageByte = 'data:image/jpeg;base64,' . base64_encode($compressed);
                        } catch (\Exception $e) {
                            $product->ProductImageByte = '';
                        }
                    }
                }
            }

            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'products',
                'product_details' => $products,
            ], 200);
        } else {
            return response()->json([
                'status' => 404,
                'error' => true,
                'message' => 'No Data Found!',
                'product_details' => [],
            ], 404);
        }
    }



    private function compressImageData($imageData, $quality = 70, $maxWidth = 800)
    {
        $tmpFile = tempnam(sys_get_temp_dir(), 'img_');
        if ($tmpFile === false) {
            return $imageData;
        }

        file_put_contents($tmpFile, $imageData);

        $info = @getimagesize($tmpFile);
        if ($info === false) {
            @unlink($tmpFile);
            return $imageData;
        }

        list($width, $height) = $info;
        $mime = $info['mime'];

        // Resize if needed
        if ($width > $maxWidth) {
            $ratio = $maxWidth / $width;
            $newWidth = $maxWidth;
            $newHeight = intval($height * $ratio);
        } else {
            $newWidth = $width;
            $newHeight = $height;
        }

        switch ($mime) {
            case 'image/jpeg':
                $src = @imagecreatefromjpeg($tmpFile);
                break;
            case 'image/png':
                $src = @imagecreatefrompng($tmpFile);
                imagealphablending($src, true);
                imagesavealpha($src, true);
                break;
            case 'image/webp':
                $src = @imagecreatefromwebp($tmpFile);
                break;
            default:
                @unlink($tmpFile);
                return $imageData;
        }

        if (!$src) {
            @unlink($tmpFile);
            return $imageData;
        }

        $dst = imagecreatetruecolor($newWidth, $newHeight);
        imagecopyresampled($dst, $src, 0, 0, 0, 0, $newWidth, $newHeight, $width, $height);

        $compressedTmp = tempnam(sys_get_temp_dir(), 'cmp_');
        imagejpeg($dst, $compressedTmp, $quality);

        $compressedData = @file_get_contents($compressedTmp) ?: $imageData;

        imagedestroy($src);
        imagedestroy($dst);
        @unlink($tmpFile);
        @unlink($compressedTmp);

        return (string)$compressedData;
    }

}
