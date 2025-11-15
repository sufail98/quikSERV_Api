<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class TokenWiseOrder extends Model
{
    protected $table = 'tbl_tokenwiseorder';
    protected $primaryKey = 'tokenId';
    public $timestamps = false;

    protected $fillable = [
        'OrderId',
        'OrderNo',
        'tokenNo',
        'grand_total',
        'billStatus',
        'salesMasterId',
        'branchId',
        'CreatedDate',
        'CreatedUser',
        'ModifiedDate',
        'ModifiedUser',
    ];
}
