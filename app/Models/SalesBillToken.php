<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class SalesBillToken extends Model
{
    protected $table = 'tbl_salesbilltoken';
    protected $primaryKey = 'billTokenId';
    public $timestamps = false;

    protected $fillable = [
        'billDate',
        'billTokenNo',
        'userId',
        'branchId',
        'CreatedDate',
        'CreatedUser',
        'ModifiedDate',
        'ModifiedUser',
    ];
}
