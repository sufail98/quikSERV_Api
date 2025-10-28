<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class SalesDetails extends Model
{
    protected $table = 'tbl_salesdetails';
    protected $primaryKey = 'SalesDetailsId';
    public $timestamps = false;

    protected $fillable = [
        'SalesMasterId',
        'ProductCode',
        'ProductName',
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
