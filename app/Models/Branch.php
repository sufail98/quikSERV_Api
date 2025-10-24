<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Branch extends Model
{
    protected $table = 'tbl_Branch';
    protected $primaryKey = 'branchId';
    public $timestamps = false;

    protected $fillable = [
        'branchName',
        'branchNameFL',
        'Address1',
        'Address2',
        'Address3',
        'phone',
        'email',
        'Web',
        'currencyId',
        'SerialNumber',
        'VATNumber',
        'VatEnable',
        'VatType',
        'isVatincluded',
        'ExpiryDate',
        'branch_logo',
        'sale',
        'receipt',
        'payment',
        'CreatedDate',
        'CreatedUser',
        'ModifiedDate',
        'ModifiedUser',
    ];
}
