<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class StockPosting extends Model
{
    protected $table = 'tbl_stockposting';
    protected $primaryKey = 'stockPostingId';
    public $timestamps = false;

    protected $fillable = [
        'stockPostingId',
        'stock_date',
        'voucher_type',
        'voucherNo',
        'productCode',
        'Voucher_Qty',
        'Voucher_UnitId',
        'inward_Qty',
        'outward_Qty',
        'rate',
        'unit_id',
        'voucher_rate',
        'reference_No',
        'reference_Type',
        'branchId',
        'CreatedDate',
        'CreatedUser',
    ];
}
