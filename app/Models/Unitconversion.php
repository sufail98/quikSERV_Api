<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Unitconversion extends Model
{
    protected $table = 'tbl_unitconversion';
    protected $primaryKey = 'ConversionId';
    public $timestamps = false;

    protected $fillable = [
        'ProductCode',
        'UnitId',
        'barcode',
        'conversionRate',
        'MRP',
        'SalesPrice',
        'branchId',
        'CreatedDate',
        'CreatedUser',
        'ModifiedDate',
        'ModifiedUser',
    ];
}
