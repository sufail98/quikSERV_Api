<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Company extends Model
{
    protected $table = 'tbl_company';
    protected $primaryKey = 'CompanyId';
    public $timestamps = false;

    protected $fillable = [
        'CompanyName',
        'CompanyNameFL',
        'Address1',
        'Address2',
        'Address3',
        'Phone',
        'email',
        'Web',
        'Currency',
        'CurrencySymbol',
        'SerialNumber',
        'DatabaseName',
        'VATNumber',
        'VatEnable',
        'VATType',
        'isVatIncluded',
        'ExpiryDate',
        'company_logo',
        'sale',
        'receipt',
        'payment',
        'CreatedDate',
        'CreatedUser',
        'ModifiedDate',
        'ModifiedUser',
    ];
}
