<?php

namespace App\Http\Controllers;

use App\Models\Users;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Validator;


class UserController extends Controller
{
    public function login(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'username' => 'required|string',
            'password' => 'required|string',
        ]);
        if ($validator->fails()) {
            return response()->json([
                'status' => 422,
                'error' => true,
                'message' => 'Validation failed',
                'errors' => $validator->errors(),
            ], 422);
        }

        $users = DB::select(
            'SELECT * FROM public.get_login_user(?, ?)',
            [$request->username, $request->password]
        );

        if (!$users) {
            return response()->json([
                'status' => 401,
                'error' => true,
                'message' => 'Invalid credentials',
            ], 401);
        }
        
        $user = Users::where('username', $request->username)->where('password', $request->password)->first();
        $token = $user->createToken('authToken')->plainTextToken;
        $connection = $request->attributes->get('current_database_name');

        return response()->json([
            'status' => 200,
            'error' => false,
            'message' => 'Login successful',
            'data' => [
                'token' => $token,
                'data' => $users,
                'current_database_name' => $connection,

            ],
        ]);
    }

    public function store(Request $request)
    {
        DB::beginTransaction();
		try {
            // Check if username  already exists
            $existinguser = Users::whereRaw('LOWER("username") = ?', [strtolower($request->username)])->first();
            if ($existinguser) {
                return response()->json([
                    'status' => 409,
                    'error' => true,
                    'message' => 'user name already exists.',
                ], 409);
            }

            $maxId = (Users::max('id') ?? 0) + 1;

            $result = DB::select('SELECT * FROM public.insert_user(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)', [
                $maxId,                           // id 
                $request->user_type,            // user_type
                $request->username,             // username
                $request->password,     // password
                $request->isactive,             // isactive
                $request->name,                 // name
                $request->branchId,             // branchId
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),         // CreatedDate
                $request->CreatedUser,          // CreatedUser
                null,                           // ModifiedDate
                null                            // ModifiedUser
            ]);

            DB::commit();

            return response()->json([
                'status' => 201,
                'error' => false,
                'message' => 'Inserted Successfully'
            ], 201);
        } catch (\Throwable $e) {
			DB::rollBack();
			return response()->json([
				'status' => 500,
				'error' => true,
				'message' => $e->getMessage(),
			], 500);
		}
    }


    public function checkAuth(Request $request)
    {
        // Check if user is authenticated via token
        if ($request->user()) {
            $user = $request->user();     
        }

        // Check if Authorization header exists
        $token = $request->bearerToken();
        if ($token) {
            // Try to find the token in database
            $personalAccessToken = \Laravel\Sanctum\PersonalAccessToken::findToken($token);
            if ($personalAccessToken && !$personalAccessToken->expires_at) {
                // Token exists and is not expired, get the user
                $user = $personalAccessToken->tokenable;
                if ($user) {
                    return response()->json([
                        'status' => 200,
                        'error' => false,
                        'message' => 'User is logged in',
                        'data' => [
                            'isLoggedIn' => true,
                            'user' => $user,
                        ]
                    ]);
                }
            }
        }

        // User is not logged in
        return response()->json([
            'status' => 401,
            'error' => true,
            'message' => 'User is not logged in',
            'data' => [
                'isLoggedIn' => false,
                'message' => 'No valid authentication found'
            ]
        ], 401);
    }


    public function logout(Request $request)
    {
        $user = $request->user();
        if ($user) {
            $user->currentAccessToken()?->delete();
        }
        return response()->json([
            'status' => 200,
            'error' => false,
            'message' => 'Logged out',
        ]);
    }
}
