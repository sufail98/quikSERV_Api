<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class GroupPrinters extends Model
{
    protected $table = 'tbl_group_printers';
    protected $primaryKey = 'groupPrinterId';
    public $timestamps = false;

    protected $fillable = [
        'groupId',
        'groupName',
        'printerName',
        'branchId',
        'CreatedDate',
        'CreatedUser',
        'ModifiedDate',
        'ModifiedUser',
    ];
}
