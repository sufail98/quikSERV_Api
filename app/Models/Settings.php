<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Settings extends Model
{
    protected $table = 'tbl_settings';
    protected $primaryKey = 'settings_id';
    public $timestamps = false;

    protected $fillable = [
        'cash_ledger_id',
        'card_ledger_id',
        'bank_ledger_id',
        'default_ledger',
        'auto_sync',
        'manual_sync',
        'sync_duration',
        'isDirectSale',
        'isOrderAndSale',
        'isKOT',
        'isTable_setup',
        'isSalesrate_editable',
        'branchId',
        'CreatedDate',
        'CreatedUser',
        'ModifiedDate',
        'ModifiedUser',
    ];
}
