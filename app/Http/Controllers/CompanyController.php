<?php

namespace App\Http\Controllers;

use App\Models\Company;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Crypt;

class CompanyController extends Controller
{
    public function GetCompany(Request $request)
	{
        $slno = $request->slno;
		$companies = DB::select('SELECT * FROM public.get_company_by_serial(?)', [$slno]);

		// Check if found
		if (empty($companies)) {
			return response()->json([
				'status' => 404,
				'error' => true,
				'messages' => 'Company Not Found',
			], 404);
		}

		// Encrypt DatabaseName for each company
        $companies = array_map(function($company) {
            // Convert stdClass to array first if needed
            $company = (array) $company;

            if (!empty($company['DatabaseName'])) {
                $company['DatabaseName'] = Crypt::encryptString($company['DatabaseName']);
            }

            return $company;
        }, $companies);

		return response()->json([
			'status' => 200,
			'error' => false,
			'messages' => 'Company Retrieved Successfully',
			'company_details' => $companies,
		], 200);
	}
}
