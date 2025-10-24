<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use App\Services\DatabaseService;
use Symfony\Component\HttpFoundation\Response;
use Illuminate\Support\Facades\Config;
use Illuminate\Support\Facades\DB;


class DatabaseSwitcher
{
    /**
     * Handle an incoming request.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle(Request $request, Closure $next): Response
    {
        if ($request->is('api/company/get-company')) {
            return $next($request); // Skip DB switch for no X-Database-Name required
        }
        // Get the encrypted database name from the request header
        $encryptedDbName = $request->header('X-Database-Name');
        
        if (!$encryptedDbName) {
            return response()->json([
                'status' => 400,
                'error' => true,
                'message' => 'Database name header is required (X-Database-Name)',
            ], 400);
        }

        // Use the database service to switch databases
        $result = DatabaseService::switchToDatabase($encryptedDbName);
        
        
        
        if (!$result['success']) {
            return response()->json([
                'status' => 400,
                'error' => true,
                'message' => $result['message'],
            ], 400);
        }

        // Store the connection information in the request for later use
        $request->attributes->set('current_database_connection', $result['connection_name']);
        $request->attributes->set('current_database_name', $result['database_name']);

        // Set default DB connection to dynamic one (so Sanctum uses it)
        Config::set('database.default', $result['connection_name']);
        // Optional: purge connection so queries use latest config
        DB::purge($result['connection_name']);

        
        return $next($request);
    }
}
