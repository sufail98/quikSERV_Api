<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

use App\Http\Controllers\CompanyController;
use App\Http\Controllers\UserController;
use App\Http\Controllers\UnitController;
use App\Http\Controllers\GroupController;
use App\Http\Controllers\CategoryController;
use App\Http\Controllers\VatController;
use App\Http\Controllers\BranchController;
use App\Http\Controllers\ProductController;
use App\Http\Controllers\SalesMasterController;
use App\Http\Controllers\AccountLedgerController;
use App\Http\Controllers\SettingsController;
use App\Http\Controllers\TableController;
use App\Http\Controllers\CounterController;
use App\Http\Controllers\OrderMasterController;

Route::get('/user', function (Request $request) {
    return $request->user();
})->middleware('auth:sanctum');



Route::prefix('company')->group(function () {
    Route::post('/get-company', [CompanyController::class, 'GetCompany']);
});
Route::get('/check-auth', [UserController::class, 'checkAuth']);

Route::middleware(['database.switcher'])->group(function () {
    Route::post('/login', [UserController::class, 'login']);
});



Route::middleware(['database.switcher', 'auth:sanctum'])->group(function () {

    // User
    Route::prefix('user')->group(function () {
        Route::post('/logout', [UserController::class, 'logout']);
        Route::post('/save-user', [UserController::class, 'store']);
    });

    // Branch
    Route::prefix('branch')->group(function () {
        Route::get('/branches', [BranchController::class, 'index']);
    });

    // Unit
    Route::prefix('unit')->group(function () {
        Route::get('/units', [UnitController::class, 'index']);
        Route::get('/get-unit/{id}', [UnitController::class, 'show']);
        Route::post('/save-unit', [UnitController::class, 'store']);
        Route::post('/update-unit/{id}', [UnitController::class, 'update']);
        Route::get('/delete-unit/{id}', [UnitController::class, 'destroy']);
        Route::get('/usertypes', [UnitController::class, 'usertypes']);
        Route::get('/get-suppliers', [UnitController::class, 'getSuppliers']);
        Route::get('/get-cashiers', [UnitController::class, 'getCashiers']);
    });

    // Group
    Route::prefix('group')->group(function () {
        Route::get('/groups', [GroupController::class, 'index']);
        Route::get('/get-group/{id}', [GroupController::class, 'show']);
        Route::post('/save-group', [GroupController::class, 'store']);
        Route::post('/update-group/{id}', [GroupController::class, 'update']);
        Route::get('/delete-group/{id}', [GroupController::class, 'destroy']);
    });

    // category
    Route::prefix('category')->group(function () {
        Route::get('/categories', [CategoryController::class, 'index']);
        Route::get('/get-category/{id}', [CategoryController::class, 'show']);
        Route::post('/save-category', [CategoryController::class, 'store']);
        Route::post('/update-category/{id}', [CategoryController::class, 'update']);
        Route::get('/delete-category/{id}', [CategoryController::class, 'destroy']);
    });

    // vat
    Route::prefix('vat')->group(function () {
        Route::get('/vat', [VatController::class, 'index']);
        Route::get('/get-vat/{id}', [VatController::class, 'show']);
        Route::post('/save-vat', [VatController::class, 'store']);
        Route::post('/update-vat/{id}', [VatController::class, 'update']);
        Route::get('/delete-vat/{id}', [VatController::class, 'destroy']);
    });

    // product
    Route::prefix('product')->group(function () {
        Route::get('/products', [ProductController::class, 'index']);
        Route::get('/get-product/{id}', [ProductController::class, 'show']);
        Route::post('/save-product', [ProductController::class, 'store']);
        Route::post('/update-product/{id}', [ProductController::class, 'update']);
        Route::get('/delete-product/{id}', [ProductController::class, 'destroy']);
        Route::post('/productsNew', [ProductController::class, 'productsNew']);
    });

    // accountledger
    Route::prefix('accountledger')->group(function () {
        Route::get('/accountledger', [AccountLedgerController::class, 'index']);
        Route::get('/get-accountledger/{id}', [AccountLedgerController::class, 'show']);
        Route::post('/save-accountledger', [AccountLedgerController::class, 'store']);
        Route::post('/update-accountledger/{id}', [AccountLedgerController::class, 'update']);
        Route::get('/delete-accountledger/{id}', [AccountLedgerController::class, 'destroy']);
        Route::get('/without-customer-accountledgers', [AccountLedgerController::class, 'WithoutCustomerVendor']);
        Route::get('/cashBank-ledgers', [AccountLedgerController::class, 'cashAndBankLedgers']);
        Route::get('/cash-ledgers', [AccountLedgerController::class, 'cashLedgers']);
        Route::get('/Bank-ledgers', [AccountLedgerController::class, 'BankLedgers']);
    });

    // SalesMaster
    Route::prefix('salesmaster')->group(function () {
        Route::get('/salesmaster/{id}', [SalesMasterController::class, 'index']);
        Route::post('/get-salesmaster', [SalesMasterController::class, 'show']);
        Route::post('/save-salesmaster', [SalesMasterController::class, 'store']);
        Route::post('/update-salesmaster/{id}', [SalesMasterController::class, 'update']);
        Route::get('/delete-salesmaster/{id}', [SalesMasterController::class, 'destroy']);
        Route::post('/item-wise-sales-summary', [SalesMasterController::class, 'ItemWiseSalesSummary']);
        Route::post('/get-closedBills', [SalesMasterController::class, 'getClosedBillsByDate']);
        Route::post('/pendingBills-ByDate', [SalesMasterController::class, 'getPendingBillsByDate']);
        Route::post('/get-salesmaster-date', [SalesMasterController::class, 'getSalesMasterDate']);
        Route::post('/summary-report-payment-mode', [SalesMasterController::class, 'SummaryReportPaymentMode']);
        Route::post('/save-salesfromorder', [SalesMasterController::class, 'saveSalesFromTableOrderMaster']);
        Route::post('/close-bill', [SalesMasterController::class, 'CloseBill']);
        Route::post('/save-salesfromorderNew', [SalesMasterController::class, 'saveSalesFromTableOrderMasterNew']);
        Route::post('/delete-token', [SalesMasterController::class, 'DeleteToken']);
        Route::get('/get-salesItems/{id}', [SalesMasterController::class, 'getSalesItems']);
        Route::post('/delete-salesItem', [SalesMasterController::class, 'DeleteSalesDetailsById']);
        Route::post('/add-salesItem', [SalesMasterController::class, 'AddSalesItem']);
        Route::post('/save-salesmasterNew', [SalesMasterController::class, 'saveSalesMasterNew']);
        Route::get('/reset-sales-token/{id}', [SalesMasterController::class, 'ResetSalesToken']);
        Route::post('/item-wise-sales-summaryNew', [SalesMasterController::class, 'ItemWiseSalesSummaryNew']);
        Route::post('/save-salesCountermaster', [SalesMasterController::class, 'saveSalesMasterByCounter']);
    });

    // settings
    Route::prefix('settings')->group(function () {
        Route::get('/all-settings', [SettingsController::class, 'index']);
        Route::post('/update-settings/{id}', [SettingsController::class, 'update']);
        Route::get('/all-groupPrinters', [SettingsController::class, 'AllGroupPrinters']);
        Route::post('/save-groupPrinters', [SettingsController::class, 'SaveGroupPrinters']);
        Route::post('/save-printerSettings', [SettingsController::class, 'SavePrinterSettings']);
        Route::get('/fetch-printerSettings', [SettingsController::class, 'FetchPrinterSettings']);
        Route::get('/fetch-salesToken/{id}', [SettingsController::class, 'FetchSalesBillToken']);
        Route::post('/update-salesToken', [SettingsController::class, 'UpdateSalesBillToken']);
    });

    // table
    Route::prefix('table')->group(function () {
        Route::get('/all-tables/{id}', [TableController::class, 'index']);
        Route::post('/save-tables', [TableController::class, 'store']);
        Route::post('/update-tables/{id}', [TableController::class, 'update']);
        Route::get('/delete-tables/{id}', [TableController::class, 'destroy']);
        Route::get('/all-tableGroups/{id}', [TableController::class, 'AllTableCategories']);
        Route::get('/tablesbytableorders/{id}', [TableController::class, 'TablesBytableOrders']);
        Route::post('/tablesbytableordersByUserId', [TableController::class, 'TablesBytableOrdersByUser']);
        Route::get('/runningtablesByUserId/{id}', [TableController::class, 'RunningTablesByUserId']);
        Route::get('/all-runningtables/{id}', [TableController::class, 'AllRunningTables']);
        Route::post('/invoicetablesByDate', [TableController::class, 'InvoiceTablesByUserAndDate']);
        Route::get('/printed-table/{id}', [TableController::class, 'PrintedTablesByUserId']);
        Route::get('/takeaway-runningOrders/{id}', [TableController::class, 'TakeawayRunningByUserId']);

    });

    // table
    Route::prefix('counter')->group(function () {
        Route::post('/fetch-counter-details', [CounterController::class, 'fetchCounterDetailsByMachine']);
        Route::post('/save-counter-details', [CounterController::class, 'store']);
        Route::post('/save-counter-bill-details', [CounterController::class, 'SaveCounterBillDetails']);
        Route::post('/fetch-counter-bill-details', [CounterController::class, 'fetchCounterBillByIdAndVoucherType']);
    });

    // ordermaster
    Route::prefix('ordermaster')->group(function () {
        Route::get('/ordermaster/{id}', [OrderMasterController::class, 'index']);
        Route::post('/get-ordermaster', [OrderMasterController::class, 'getOrderMaster']);
        Route::post('/save-ordermaster', [OrderMasterController::class, 'store']);
        Route::post('/update-ordermaster', [OrderMasterController::class, 'update']);
        Route::post('/get-ordermaster-date', [OrderMasterController::class, 'getOrderMasterDate']);
        Route::post('/move-table', [OrderMasterController::class, 'MoveTableOrder']);
        Route::post('/merge-table', [OrderMasterController::class, 'MergeTableOrder']);
        Route::post('/get-orderlistbytokenbydate', [OrderMasterController::class, 'getOrderByTokenListByDate']);
        Route::post('/get-orderdetailsbytoken', [OrderMasterController::class, 'getOrderDetailsByToken']);
        Route::post('/update-ordermasterwithtoken', [OrderMasterController::class, 'updateOrderwithToken']);
        Route::post('/cancel-ordermaster', [OrderMasterController::class, 'CancelOrderMaster']);
    });

});





// Route::get('/debug-token', function (\Illuminate\Http\Request $request) {
//     $default = config('database.default');
//     $connections = config('database.connections');

//     $tokenModel = new \App\Models\DynamicPersonalAccessToken();
//     $tokenConnection = $tokenModel->getConnectionName();

//     return response()->json([
//         'default_db' => $default,
//         'token_connection' => $tokenConnection,
//         'all_connections' => array_keys($connections),
//         'header_db' => $request->header('X-Database-Name'),
//     ]);
// })->middleware('database.switcher');

