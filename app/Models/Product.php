<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Product extends Model
{
    protected $table = 'tbl_product';
    protected $primaryKey = 'ProductCode';
    public $timestamps = false;

    protected $fillable = [
        'ProductName',
        'ProductNameFL',
        'BaseUnitId',
        'GroupId',
        'CategoryId',
        'VatId',
        'PurchaseRate',
        'ProductImage',
        'isActive',
        'descriptionStatus',
        'branchId',
        'CreatedDate',
        'CreatedUser',
        'ModifiedDate',
        'ModifiedUser',
    ];


    public function getProductImageAttribute($value)
    {
        if ($value) {
            return asset('storage/' . $value);
        }
        return null;
    }
}
