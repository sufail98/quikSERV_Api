<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class PrinterSettings extends Model
{
    protected $table = 'tbl_printersettings';
    protected $primaryKey = 'printerSettingsId';
    public $timestamps = false;

    protected $fillable = [
        'printType',
        'IpAddress_withPort',
        'mainPrinter',
        'kitchenPrinter',
        'KitchenPrintStatus',
        'paperSize',
        'printFooterText',
        'branchId',
        'CreatedDate',
        'CreatedUser',
        'ModifiedDate',
        'ModifiedUser',
    ];
}
