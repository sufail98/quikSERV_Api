<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class MergeMaster extends Model
{
    protected $table = 'tbl_mergemaster';
    protected $primaryKey = 'mergeId';
    public $timestamps = false;

    protected $fillable = [
        'tableId',
        'orderId',
        'mergestatus',
        'branchId',
        'CreatedDate',
        'CreatedUser',
        'ModifiedDate',
        'ModifiedUser',
    ];
}
