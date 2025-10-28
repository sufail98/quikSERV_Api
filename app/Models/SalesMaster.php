<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class SalesMaster extends Model
{
    protected $table = 'tbl_salesmaster';
    protected $primaryKey = 'SalesMasterId';
    public $timestamps = false;

    protected $fillable = [
        'InvoiceNo',
        'InvoiceDate',
        'InvoiceTime',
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
        'table_id',
        'supplierId',
        'cashierId',
        'orderMasterId',
        'BillStatus',
        'salesType',
        'billTokenNo',
        'branchId',
        'CreatedDate',
        'CreatedUser',
        'ModifiedDate',
        'ModifiedUser',
    ];
}
