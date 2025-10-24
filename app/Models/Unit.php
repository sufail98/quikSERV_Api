<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Unit extends Model
{
    protected $table = 'tbl_unit';
    protected $primaryKey = 'unit_id';
    public $timestamps = false;

    protected $fillable = [
        'unit_name',
        'branchId',
        'CreatedDate',
        'CreatedUser',
        'modified_time',
        'modified_user',
    ];
}
