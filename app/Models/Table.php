<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Table extends Model
{
    protected $table = 'tbl_table';
    protected $primaryKey = 'table_id';
    public $timestamps = false;

    protected $fillable = [
        'table_number',
        'number_of_seat',
        'status',
        'table_group',
        'branchId',
        'CreatedDate',
        'CreatedUser',
        'ModifiedDate',
        'ModifiedUser',
    ];
}
