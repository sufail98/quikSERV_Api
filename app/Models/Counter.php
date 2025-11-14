<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Counter extends Model
{
    protected $table = 'tbl_counter';
    protected $primaryKey = 'counterId';
    public $timestamps = false;

    protected $fillable = [
        'counterCode',
        'counterName',
        'machineName',
        'counterYear',
        'branchId',
        'CreatedDate',
        'CreatedUser',
        'ModifiedDate',
        'ModifiedUser',
    ];
}
