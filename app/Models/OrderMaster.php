<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class OrderMaster extends Model
{
    protected $table = 'tbl_ordermaster';
    protected $primaryKey = 'OrderMasterId';
    public $timestamps = false;

    protected $fillable = [
        'OrderNo',
        'OrderDate',
        'OrderTime',
        'LedgerId',
        'SubTotal',
        'DiscountAmount',
        'VatAmount',
        'GrandTotal',
        'CashLedgerId',
        'CashAmount',
        'CardLedgerID',
        'CardAmount',
        'creditAmount',
        'BillStatus',
        'table_id',
        'userId',
        'mergeStatus',
        'mergeId',
        'orderType',
        'branchId',
        'CreatedDate',
        'CreatedUser',
        'ModifiedDate',
        'ModifiedUser',
    ];
}
