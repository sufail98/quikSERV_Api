<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class TakeAwayDetails extends Model
{
    protected $table = 'tbl_takeawaydetails';
    protected $primaryKey = 'takeawayId';
    public $timestamps = false;

    protected $fillable = [
        'user_id',
        'orderId',
        'orderDate',
        'customerName',
        'address',
        'phoneNo',
        'remarks',
        'branchId',
        'CreatedDate',
        'CreatedUser',
        'ModifiedDate',
        'ModifiedUser',
    ];
}
