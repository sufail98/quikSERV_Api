<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class LedgerPosting extends Model
{
    protected $table = 'tbl_ledgerposting';
    protected $primaryKey = 'ledgerPostingId';
    public $timestamps = false;

    protected $fillable = [
        'ledger_date',
        'voucher_type',
        'voucherNo',
        'ledgerId',
        'debit',
        'credit',
        'InvoiceNo',
        'Narration',
        'PostingType',
        'branchId',
        'CreatedDate',
        'CreatedUser',
    ];
}
