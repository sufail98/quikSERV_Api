<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class AccountLedger extends Model
{
    protected $table = 'tbl_accountledger';
    protected $primaryKey = 'ledger_id';
    public $timestamps = false;

    protected $fillable = [
        'ledger_code',
        'ledger_name',
        'accountgroupId',
        'address',
        'mobile',
        'whatsapp',
        'email',
        'ledger_type',
        'opening_balance',
        'vat_no',
        'CreatedDate',
        'CreatedUser',
        'ModifiedDate',
        'ModifiedUser',
    ];
}
