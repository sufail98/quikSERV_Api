<?php

namespace App\Http\Controllers;

use App\Models\Settings;
use App\Models\GroupPrinters;
use App\Models\PrinterSettings;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class SettingsController extends Controller
{
    public function index()
    {
        $settings = DB::select('SELECT * FROM get_all_settings()');

        if (!empty($settings)) {
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Settings',
                'settings' => $settings,
            ], 200);
        } else {
            return response()->json([
                'status' => 404,
                'error' => true,
                'message' => 'No Data Found!',
                'settings' => [],
            ], 404);
        }
    }
    public function update(Request $request, $id)
    {
        DB::beginTransaction();
		try {
            $settings = Settings::find($id);
            
            if (!$settings) {
                return response()->json([
                    'status' => 404,
                    'error' => true,
                    'message' => 'Not Found',
                ], 404);
            }

            $result = DB::select('SELECT public.update_settings(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) AS updated_id', [
                $id,
                $request->cash_ledger_id,
                $request->card_ledger_id,
                $request->bank_ledger_id,
                $request->default_ledger,
                $request->auto_sync,
                $request->manual_sync,
                $request->sync_duration,
                $request->isDirectSale,
                $request->isOrderAndSale,
                $request->isKOT,
                $request->isTable_setup,
                $request->isSalesrate_editable,
                $request->branchId,
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                $request->ModifiedUser,
                $request->isSingleCounter
            ]);

            DB::commit();
            $settings->refresh();

            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Updated Successfully'
            ]);
        } catch (\Throwable $e) {
			DB::rollBack();
			return response()->json([
				'status' => 500,
				'error' => true,
				'message' => $e->getMessage(),
			], 500);
		}
    }

    public function AllGroupPrinters()
    {
        $settings = DB::select('SELECT * FROM get_all_group_printers()');

        if (!empty($settings)) {
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Group Printers',
                'groupPrinters' => $settings,
            ], 200);
        } else {
            return response()->json([
                'status' => 404,
                'error' => true,
                'message' => 'No Data Found!',
                'groupPrinters' => [],
            ], 404);
        }
    }

    public function SaveGroupPrinters(Request $request)
    {
        DB::beginTransaction();
		try {
            $maxId = (GroupPrinters::max('groupPrinterId') ?? 0) + 1;

            $unitId = DB::select('SELECT public.insert_group_printer(?, ?, ?, ?, ?, ?, ?)', [
                $maxId,
                $request->groupId,
                $request->groupName,
                $request->printerName,
                $request->branchId,
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                $request->CreatedUser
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

    public function SavePrinterSettings(Request $request)
    {
        DB::beginTransaction();
		try {
            $maxId = (PrinterSettings::max('printerSettingsId') ?? 0) + 1;

            $result = DB::select('SELECT public.insert_printer_settings(
                ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?
            ) AS out_printerSettingsId', [
                $maxId,                                // printerSettingsId
                $request->printType,                   // printType
                $request->IpAddress_withPort,          // IpAddress_withPort
                $request->mainPrinter,                 // mainPrinter
                $request->kitchenPrinter,              // kitchenPrinter
                $request->KitchenPrintStatus,          // KitchenPrintStatus
                $request->paperSize,                   // paperSize
                $request->printFooterText,             // printFooterText
                $request->branchId,                    // branchId
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'), // CreatedDate
                $request->CreatedUser                  // CreatedUser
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

    public function FetchPrinterSettings()
    {
        $settings = DB::select('SELECT * FROM get_all_printer_settings()');

        if (!empty($settings)) {
            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Printer Settings',
                'printerSettings' => $settings,
            ], 200);
        } else {
            return response()->json([
                'status' => 404,
                'error' => true,
                'message' => 'No Data Found!',
                'printerSettings' => [],
            ], 404);
        }
    }

    public function FetchSalesBillToken($id)
    {
        $bill = DB::select('SELECT * FROM get_salesbilltoken_by_branchid(?)', [$id]);
        
        if (!$bill) {
            return response()->json([
                'status' => 404,
                'error' => true,
                'message' => 'SalesBillToken',
            ], 404);
        }

        return response()->json([
            'status' => 200,
            'error' => false,
            'message' => 'Sales Bill Token',
            'SalesBillToken' => $bill,
        ]);
    }

    public function UpdateSalesBillToken(Request $request)
    {
        DB::beginTransaction();
		try {

            $result = DB::select('SELECT * FROM public.update_salesbilltoken(?, ?, ?, ?)', [
                $request->branchId,
                $request->billTokenNo,
                now()->setTimezone('Asia/Kolkata')->format('Y-m-d H:i:s'),
                $request->ModifiedUser
            ]);

            DB::commit();

            return response()->json([
                'status' => 200,
                'error' => false,
                'message' => 'Updated Successfully'
            ]);
        } catch (\Throwable $e) {
			DB::rollBack();
			return response()->json([
				'status' => 500,
				'error' => true,
				'message' => $e->getMessage(),
			], 500);
		}
    }
}
