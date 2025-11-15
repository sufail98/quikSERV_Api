<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class TokenWiseOrderDetails extends Model
{
    protected $table = 'tbl_tokenwiseOrder_details';
    protected $primaryKey = 'tokedetailsId';
    public $timestamps = false;

    protected $fillable = [
        'tokenId',
        'OrderId',
        'tokenNo',
        'ProductCode',
        'ProductName',
        'Product_description',
        'Qty',
        'UnitId',
        'PurchaseCost',
        'SalesRate',
        'ExcludeRate',
        'Subtotal',
        'VatId',
        'VatAmount',
        'TotalAmount',
        'branchId',
        'CreatedDate',
        'CreatedUser',
        'ModifiedDate',
        'ModifiedUser',
    ];
}
