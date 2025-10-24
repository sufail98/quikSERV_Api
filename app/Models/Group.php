<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Group extends Model
{
    protected $table = 'tbl_group';
    protected $primaryKey = 'group_id';
    public $timestamps = false;

    protected $fillable = [
        'group_name',
        'branchId',
        'CreatedDate',
        'CreatedUser',
        'modified_time',
        'modified_user',
    ];
}
