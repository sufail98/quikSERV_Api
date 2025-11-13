<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class CounterBillNo extends Model
{
    protected $table = 'tbl_counterBillNo';
    protected $primaryKey = 'counterBillId';
    public $timestamps = false;

    protected $fillable = [
        'counterId',
        'counterCode',
        'lastBillNo',
        'voucherType',
        'lastInvoiceNo',
        'branchId',
        'CreatedDate',
        'CreatedUser',
        'ModifiedDate',
        'ModifiedUser',
    ];
}
