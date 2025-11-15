<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class MergeDetails extends Model
{
    protected $table = 'tbl_mergedetails';
    protected $primaryKey = 'mergeDetailsId';
    public $timestamps = false;

    protected $fillable = [
        'mergeId',
        'tableId',
        'branchId',
        'CreatedDate',
        'CreatedUser',
        'ModifiedDate',
        'ModifiedUser',
    ];
}
