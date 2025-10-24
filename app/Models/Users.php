<?php

namespace App\Models;

use Illuminate\Foundation\Auth\User as Authenticatable;
use Laravel\Sanctum\HasApiTokens;
use Illuminate\Notifications\Notifiable;

class Users extends Authenticatable
{
    use HasApiTokens, Notifiable;

    protected $table = 'tbl_user';
    protected $primaryKey = 'id';
    public $timestamps = false;

    protected $fillable = [
        'user_type',
        'username',
        'password',
        'isactive',
        'name',
        'branchId',
        'CreatedDate',
        'CreatedUser',
        'ModifiedDate',
        'ModifiedUser',
    ];

    // If passwords are hashed, tell Laravel
    protected $hidden = [
        'password',
    ];
}
