<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Vat extends Model
{
    protected $table = 'tbl_vat';
    protected $primaryKey = 'vat_id';
    public $timestamps = false;

    protected $fillable = [
        'vatName',
        'vatPercentage',
        'branchId',
        'CreatedDate',
        'CreatedUser',
        'ModifiedDate',
        'ModifiedUser',
    ];
}
