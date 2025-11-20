--
-- rashidpppmna_finac_dbQL database dump
--


-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

-- Started on 2025-11-17 11:27:39

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
-- SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 379 (class 1255 OID 119940)
-- Name: check_counter_bill_details_exist(character varying, bigint, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.check_counter_bill_details_exist(countercode character varying, counterid bigint, branchid integer) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_exists BOOLEAN;
BEGIN
    SELECT EXISTS (
        SELECT 1
        FROM public."tbl_counterBillNo"
        WHERE "branchId" = branchId
          AND (
                "counterId" = counterId
             OR "counterCode" = counterCode
          )
    )
    INTO v_exists;

    RETURN v_exists;
END;
$$;


ALTER FUNCTION public.check_counter_bill_details_exist(countercode character varying, counterid bigint, branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 380 (class 1255 OID 119923)
-- Name: check_counter_exists(character varying, character varying, character varying, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.check_counter_exists(countername character varying, countercode character varying, machinename character varying, branchid integer) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
DECLARE
    record_exists BOOLEAN;
BEGIN
    SELECT EXISTS (
        SELECT 1
        FROM public."tbl_counter"
        WHERE "branchId" = branchId
          AND (
              "counterName" = counterName
              OR "counterCode" = counterCode
              OR "machineName" = machineName
          )
    )
    INTO record_exists;

    RETURN record_exists;
END;
$$;


ALTER FUNCTION public.check_counter_exists(countername character varying, countercode character varying, machinename character varying, branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 365 (class 1255 OID 54263)
-- Name: delete_accountledger_byid(bigint); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.delete_accountledger_byid(p_ledger_id bigint) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
    DELETE FROM public."tbl_accountledger"
    WHERE "ledger_id" = p_ledger_id;

    RAISE NOTICE 'Account ledger Deleted . p_ledger_id: %', p_ledger_id;
END;
$$;


ALTER FUNCTION public.delete_accountledger_byid(p_ledger_id bigint) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 333 (class 1255 OID 54173)
-- Name: delete_category_byid(bigint); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.delete_category_byid(p_category_id bigint) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
    DELETE FROM public."tbl_category"
    WHERE "category_id" = p_category_id;

    RAISE NOTICE 'Category Deleted . p_category_id: %', p_category_id;
END;
$$;


ALTER FUNCTION public.delete_category_byid(p_category_id bigint) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 338 (class 1255 OID 54169)
-- Name: delete_group_byid(bigint); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.delete_group_byid(p_group_id bigint) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
    DELETE FROM public."tbl_group"
    WHERE "group_id" = p_group_id;

    RAISE NOTICE 'Group Deleted . p_group_id: %', p_group_id;
END;
$$;


ALTER FUNCTION public.delete_group_byid(p_group_id bigint) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 348 (class 1255 OID 119749)
-- Name: delete_ledger_posting(character varying, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.delete_ledger_posting(voucher_type character varying, "voucherNo" integer) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
    DELETE FROM public."tbl_ledgerposting" AS s
    WHERE s."voucher_type" = delete_ledger_posting."voucher_type"
      AND s."voucherNo" = delete_ledger_posting."voucherNo";

    RAISE NOTICE 'Ledger Deleted - voucherNo: %, voucher_type: %', 
        delete_ledger_posting."voucherNo", 
        delete_ledger_posting."voucher_type";
END;
$$;


ALTER FUNCTION public.delete_ledger_posting(voucher_type character varying, "voucherNo" integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 320 (class 1255 OID 53942)
-- Name: delete_product_byid(character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.delete_product_byid(productcode character varying) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
    DELETE FROM public."tbl_product"
    WHERE "ProductCode" = ProductCode;

    RAISE NOTICE 'Product Deleted . ProductCode: %', ProductCode;
END;
$$;


ALTER FUNCTION public.delete_product_byid(productcode character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 358 (class 1255 OID 119740)
-- Name: delete_sales_details_byid(bigint); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.delete_sales_details_byid(salesmasterid bigint) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
    DELETE FROM public."tbl_salesdetails"
    WHERE "SalesMasterId" = SalesMasterId;

    RAISE NOTICE 'Sales Details Deleted . SalesMasterId: %', SalesMasterId;
END;
$$;


ALTER FUNCTION public.delete_sales_details_byid(salesmasterid bigint) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 344 (class 1255 OID 119861)
-- Name: delete_sales_item_byid(bigint, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.delete_sales_item_byid(salesdetailsid bigint, branchid integer) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
BEGIN
    DELETE FROM tbl_salesdetails
    WHERE "SalesDetailsId" = SalesDetailsId
	AND "branchId" = branchId;

    IF FOUND THEN
        RETURN TRUE;  -- Deletion successful
    ELSE
        RETURN FALSE; -- No matching record found
    END IF;
END;
$$;


ALTER FUNCTION public.delete_sales_item_byid(salesdetailsid bigint, branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 322 (class 1255 OID 119752)
-- Name: delete_sales_master_byid(bigint); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.delete_sales_master_byid(salesmasterid bigint) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
    DELETE FROM public."tbl_salesmaster"
    WHERE "SalesMasterId" = SalesMasterId;

    RAISE NOTICE 'Sales Deleted . SalesMasterId: %', SalesMasterId;
END;
$$;


ALTER FUNCTION public.delete_sales_master_byid(salesmasterid bigint) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 295 (class 1255 OID 119748)
-- Name: delete_stock_posting(character varying, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.delete_stock_posting(voucher_type character varying, "voucherNo" integer) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
    DELETE FROM public."tbl_stockposting" AS s
    WHERE s."voucher_type" = delete_stock_posting."voucher_type"
      AND s."voucherNo" = delete_stock_posting."voucherNo";

    RAISE NOTICE 'Stock Deleted - voucherNo: %, voucher_type: %', 
        delete_stock_posting."voucherNo", 
        delete_stock_posting."voucher_type";
END;
$$;


ALTER FUNCTION public.delete_stock_posting(voucher_type character varying, "voucherNo" integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 367 (class 1255 OID 119518)
-- Name: delete_table_byid(bigint); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.delete_table_byid(p_table_id bigint) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
    DELETE FROM public."tbl_table"
    WHERE "table_id" = p_table_id;

    RAISE NOTICE 'Table Deleted . table_id: %', p_table_id;
END;
$$;


ALTER FUNCTION public.delete_table_byid(p_table_id bigint) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 288 (class 1255 OID 119856)
-- Name: delete_token_by_tokenid(integer, integer, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.delete_token_by_tokenid(tokenid integer, orderid integer, branchid integer) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
BEGIN
    DELETE FROM tbl_tokenwiseorder
    WHERE "tokenId" = tokenId
      AND "OrderId" = OrderId
      AND "branchId" = branchId;

    IF FOUND THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;


ALTER FUNCTION public.delete_token_by_tokenid(tokenid integer, orderid integer, branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 327 (class 1255 OID 119858)
-- Name: delete_token_details_by_tokenid(integer, integer, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.delete_token_details_by_tokenid(tokenid integer, orderid integer, branchid integer) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
BEGIN
    DELETE FROM public."tbl_tokenwiseOrder_details"
    WHERE "tokenId" = tokenId
      AND "OrderId" = OrderId
      AND "branchId" = branchId;

    IF FOUND THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;


ALTER FUNCTION public.delete_token_details_by_tokenid(tokenid integer, orderid integer, branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 260 (class 1255 OID 119980)
-- Name: delete_tokenwise_order(integer, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.delete_tokenwise_order(ordermasterid integer, orderno integer) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
    DELETE FROM public."tbl_tokenwiseorder"
    WHERE "OrderId" = OrderMasterId
      AND "OrderNo" = OrderNo;
END;
$$;


ALTER FUNCTION public.delete_tokenwise_order(ordermasterid integer, orderno integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 305 (class 1255 OID 119982)
-- Name: delete_tokenwiseorder_details(integer, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.delete_tokenwiseorder_details(ordermasterid integer, tokenid integer) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
    DELETE FROM public."tbl_tokenwiseOrder_details"
    WHERE "OrderId" = OrderMasterId
      AND "tokenId" = tokenId;
END;
$$;


ALTER FUNCTION public.delete_tokenwiseorder_details(ordermasterid integer, tokenid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 273 (class 1255 OID 54167)
-- Name: delete_unit_byid(bigint); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.delete_unit_byid(p_unit_id bigint) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
    DELETE FROM public."tbl_unit"
    WHERE "unit_id" = p_unit_id;

    IF NOT FOUND THEN
        RAISE NOTICE 'No unit found with ID: %', p_unit_id;
    ELSE
        RAISE NOTICE 'Unit deleted. unit_id: %', p_unit_id;
    END IF;
END;
$$;


ALTER FUNCTION public.delete_unit_byid(p_unit_id bigint) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 353 (class 1255 OID 53941)
-- Name: delete_unit_conversion_byid(character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.delete_unit_conversion_byid(productcode character varying) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
    DELETE FROM public."tbl_unitconversion"
    WHERE "ProductCode" = ProductCode;

    RAISE NOTICE 'Unit Conversion Deleted . ProductCode: %', ProductCode;
END;
$$;


ALTER FUNCTION public.delete_unit_conversion_byid(productcode character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 347 (class 1255 OID 54171)
-- Name: delete_vat_byid(bigint); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.delete_vat_byid(p_vat_id bigint) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
    DELETE FROM public."tbl_vat"
    WHERE "vat_id" = p_vat_id;

    RAISE NOTICE 'Vat Deleted . p_vat_id: %', p_vat_id;
END;
$$;


ALTER FUNCTION public.delete_vat_byid(p_vat_id bigint) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 275 (class 1255 OID 54259)
-- Name: get_account_ledger_by_id(bigint); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_account_ledger_by_id(p_ledger_id bigint) RETURNS TABLE(ledger_id bigint, ledger_code character varying, ledger_name character varying, "accountgroupId" integer, address text, mobile character varying, whatsapp character varying, email character varying, ledger_type character varying, opening_balance numeric, vat_no character varying, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        l."ledger_id",
        l."ledger_code",
        l."ledger_name",
        l."accountgroupId",
        l."address",
        l."mobile",
        l."whatsapp",
        l."email",
        l."ledger_type",
        COALESCE(l."opening_balance", 0) AS "opening_balance",
        l."vat_no",
        l."CreatedDate",
        l."CreatedUser",
        l."ModifiedDate",
        l."ModifiedUser"
    FROM public."tbl_accountledger" l
    WHERE l."ledger_id" = p_ledger_id;
END;
$$;


ALTER FUNCTION public.get_account_ledger_by_id(p_ledger_id bigint) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 268 (class 1255 OID 54264)
-- Name: get_account_ledgers_without_customer_vendor(); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_account_ledgers_without_customer_vendor() RETURNS TABLE(ledger_id bigint, ledger_code character varying, ledger_name character varying, "accountgroupId" integer, address text, mobile character varying, whatsapp character varying, email character varying, ledger_type character varying, opening_balance numeric, vat_no character varying, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        l."ledger_id",
        l."ledger_code",
        l."ledger_name",
        l."accountgroupId",
        l."address",
        l."mobile",
        l."whatsapp",
        l."email",
        l."ledger_type",
        COALESCE(l."opening_balance", 0) AS "opening_balance",
        l."vat_no",
        l."CreatedDate",
        l."CreatedUser",
        l."ModifiedDate",
        l."ModifiedUser"
    FROM public."tbl_accountledger" l
    WHERE l."accountgroupId" NOT IN (17, 18)
    ORDER BY l."ledger_name" ASC;
END;
$$;


ALTER FUNCTION public.get_account_ledgers_without_customer_vendor() OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 321 (class 1255 OID 54258)
-- Name: get_all_account_ledgers(); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_all_account_ledgers() RETURNS TABLE(ledger_id bigint, ledger_code character varying, ledger_name character varying, "accountgroupId" integer, address text, mobile character varying, whatsapp character varying, email character varying, ledger_type character varying, opening_balance numeric, vat_no character varying, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        l."ledger_id",
        l."ledger_code",
        l."ledger_name",
        l."accountgroupId",
        l."address",
        l."mobile",
        l."whatsapp",
        l."email",
        l."ledger_type",
        COALESCE(l."opening_balance", 0) AS "opening_balance",
        l."vat_no",
        l."CreatedDate",
        l."CreatedUser",
        l."ModifiedDate",
        l."ModifiedUser"
    FROM public."tbl_accountledger" l
    ORDER BY l."ledger_name" ASC;
END;
$$;


ALTER FUNCTION public.get_all_account_ledgers() OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 301 (class 1255 OID 53872)
-- Name: get_all_branches(); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_all_branches() RETURNS TABLE("branchId" bigint, "branchName" character varying, "branchNameFL" character varying, "Address1" text, "Address2" text, "Address3" text, phone character varying, email character varying, "Web" character varying, "currencyId" integer, "SerialNumber" character varying, "VATNumber" text, "VatEnable" integer, "VatType" character varying, "isVatincluded" integer, "ExpiryDate" timestamp without time zone, branch_logo character varying, sale integer, receipt integer, payment integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        b."branchId",
        b."branchName",
        b."branchNameFL",
        b."Address1",
        b."Address2",
        b."Address3",
        b.phone,
        b.email,
        b."Web",
        b."currencyId",
        b."SerialNumber",
        b."VATNumber",
        b."VatEnable",
        b."VatType",
        b."isVatincluded",
        b."ExpiryDate",
        b.branch_logo,
        b.sale,
        b.receipt,
        b.payment,
        b."CreatedDate",
        b."CreatedUser",
        b."ModifiedDate",
        b."ModifiedUser"
    FROM public."tbl_Branch" b
    ORDER BY b."branchId";
END;
$$;


ALTER FUNCTION public.get_all_branches() OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 385 (class 1255 OID 45967)
-- Name: get_all_cashiers(); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_all_cashiers() RETURNS TABLE(id bigint, user_type integer, username character varying, password character varying, isactive integer, name text, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        u.id,
        u."user_type ",
        u.username,
        u.password,
        u.isactive,
        u.name,
        u."branchId",
        u."CreatedDate",
        u."CreatedUser",
        u."ModifiedDate",
        u."ModifiedUser"
    FROM public."tbl_user" u
    WHERE "user_type " = 1
    ORDER BY id ASC;
END;
$$;


ALTER FUNCTION public.get_all_cashiers() OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 364 (class 1255 OID 53837)
-- Name: get_all_categories(); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_all_categories() RETURNS TABLE(category_id bigint, category_name character varying, categoryimage character varying, branchid integer, createddate timestamp without time zone, createduser character varying, modifieddate timestamp without time zone, modifieduser character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        c.category_id,
        c.category_name,
        c."CategoryImage",
        c."branchId",
        c."CreatedDate",
        c."CreatedUser",
        c."ModifiedDate",
        c."ModifiedUser"
    FROM public.tbl_category c;
END;
$$;


ALTER FUNCTION public.get_all_categories() OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 297 (class 1255 OID 54181)
-- Name: get_all_closed_bills_by_date(date, date, character varying, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_all_closed_bills_by_date(from_date date DEFAULT NULL::date, to_date date DEFAULT NULL::date, user_id character varying DEFAULT NULL::character varying, branchid integer DEFAULT NULL::integer) RETURNS TABLE("SalesMasterId" bigint, "InvoiceNo" character varying, "InvoiceDate" date, "GrandTotal" numeric, "branchId" integer)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        s."SalesMasterId",
        s."InvoiceNo",
        s."InvoiceDate",
        s."GrandTotal",
        s."branchId"
    FROM public."tbl_salesmaster" s
    WHERE
        (
            (from_date IS NULL OR to_date IS NULL)
            OR (s."InvoiceDate" BETWEEN from_date AND to_date)
        )

        AND (
            (
                user_id IS NOT NULL 
                AND TRIM(user_id) <> '' 
                AND s."ModifiedUser" = user_id
            )
            OR (
                (user_id IS NULL OR TRIM(user_id) = '') 
                AND s."ModifiedUser" IS NOT NULL 
                AND s."ModifiedUser" <> '0'
            )
        )

        AND (
            branchId IS NULL OR s."branchId" = branchId
        )
    ORDER BY s."InvoiceDate" DESC;
END;
$$;


ALTER FUNCTION public.get_all_closed_bills_by_date(from_date date, to_date date, user_id character varying, branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 289 (class 1255 OID 119432)
-- Name: get_all_group_printers(); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_all_group_printers() RETURNS TABLE("groupPrinterId" bigint, "groupId" integer, "groupName" character varying, "printerName" text, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        gp."groupPrinterId",
        gp."groupId",
        gp."groupName",
        gp."printerName",
        gp."branchId",
        gp."CreatedDate",
        gp."CreatedUser",
        gp."ModifiedDate",
        gp."ModifiedUser"
    FROM public.tbl_group_printers gp
    ORDER BY gp."groupPrinterId" DESC;
END;
$$;


ALTER FUNCTION public.get_all_group_printers() OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 291 (class 1255 OID 45982)
-- Name: get_all_groups(); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_all_groups() RETURNS TABLE(group_id bigint, group_name character varying, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, modified_time timestamp without time zone, modified_user character varying, "branchId" integer)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        g.group_id,
        g.group_name,
        g."CreatedDate",
        g."CreatedUser",
        g.modified_time,
        g.modified_user,
        g."branchId"
    FROM public."tbl_group" g
    ORDER BY g."group_id" ASC;
END;
$$;


ALTER FUNCTION public.get_all_groups() OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 311 (class 1255 OID 119949)
-- Name: get_all_order_masters(integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_all_order_masters(branchid integer DEFAULT NULL::integer) RETURNS TABLE("OrderMasterId" bigint, "OrderNo" character varying, "OrderDate" timestamp without time zone, "OrderTime" time without time zone, "LedgerId" integer, "SubTotal" numeric, "DiscountAmount" numeric, "VatAmount" numeric, "GrandTotal" numeric, "CashLedgerId" integer, "CashAmount" numeric, "CardLedgerID" integer, "CardAmount" numeric, "creditAmount" numeric, "BillStatus" character varying, table_id integer, "userId" integer, "mergeStatus" integer, "mergeId" integer, "orderType" character varying, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying, ledger_name character varying, cashledgername character varying, cardledgername character varying, tokengrandtotal numeric)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        s."OrderMasterId",
        s."OrderNo",
        s."OrderDate",
        s."OrderTime",
        s."LedgerId",
        s."SubTotal",
        s."DiscountAmount",
        s."VatAmount",
        s."GrandTotal",
        s."CashLedgerId",
        s."CashAmount",
        s."CardLedgerID",
        s."CardAmount",
        s."creditAmount",
        s."BillStatus",
        s.table_id,
        s."userId",
        s."mergeStatus",
        s."mergeId",
        s."orderType",
        s."branchId",
        s."CreatedDate",
        s."CreatedUser",
        s."ModifiedDate",
        s."ModifiedUser",

        a.ledger_name,
        c.ledger_name AS cashLedgerName,
        d.ledger_name AS cardLedgerName,

        COALESCE(SUM(t.grand_total), 0) AS tokenGrandTotal

    FROM public.tbl_ordermaster s
    LEFT JOIN public.tbl_tokenwiseOrder t ON t."OrderId" = s."OrderMasterId"
    LEFT JOIN public.tbl_accountledger a ON a.ledger_id = s."LedgerId"
    LEFT JOIN public.tbl_accountledger c ON c.ledger_id = s."CashLedgerId"
    LEFT JOIN public.tbl_accountledger d ON d.ledger_id = s."CardLedgerID"

    WHERE 
        (branchId IS NULL OR s."branchId" = branchId)

    GROUP BY 
        s."OrderMasterId", s."OrderNo", s."OrderDate", s."OrderTime",
        s."LedgerId", s."SubTotal", s."DiscountAmount", s."VatAmount",
        s."GrandTotal", s."CashLedgerId", s."CashAmount",
        s."CardLedgerID", s."CardAmount", s."creditAmount",
        s."BillStatus", s.table_id, s."userId", s."mergeStatus", 
        s."mergeId", s."orderType", s."branchId",
        s."CreatedDate", s."CreatedUser", s."ModifiedDate", s."ModifiedUser",
        a.ledger_name,c.ledger_name,d.ledger_name;
END;
$$;


ALTER FUNCTION public.get_all_order_masters(branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 337 (class 1255 OID 119951)
-- Name: get_all_order_masters_byid(bigint, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_all_order_masters_byid(ordermasterid bigint, branchid integer DEFAULT NULL::integer) RETURNS TABLE("OrderMasterId" bigint, "OrderNo" character varying, "OrderDate" timestamp without time zone, "OrderTime" time without time zone, "LedgerId" integer, "SubTotal" numeric, "DiscountAmount" numeric, "VatAmount" numeric, "GrandTotal" numeric, "CashLedgerId" integer, "CashAmount" numeric, "CardLedgerID" integer, "CardAmount" numeric, "creditAmount" numeric, "BillStatus" character varying, table_id integer, "userId" integer, "mergeStatus" integer, "mergeId" integer, "orderType" character varying, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying, ledger_name character varying, cashledgername character varying, cardledgername character varying, tokengrandtotal numeric)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        s."OrderMasterId",
        s."OrderNo",
        s."OrderDate",
        s."OrderTime",
        s."LedgerId",
        s."SubTotal",
        s."DiscountAmount",
        s."VatAmount",
        s."GrandTotal",
        s."CashLedgerId",
        s."CashAmount",
        s."CardLedgerID",
        s."CardAmount",
        s."creditAmount",
        s."BillStatus",
        s.table_id,
        s."userId",
        s."mergeStatus",
        s."mergeId",
        s."orderType",
        s."branchId",
        s."CreatedDate",
        s."CreatedUser",
        s."ModifiedDate",
        s."ModifiedUser",

        a.ledger_name,
        c.ledger_name AS cashLedgerName,
        d.ledger_name AS cardLedgerName,

        COALESCE(SUM(t.grand_total), 0) AS tokenGrandTotal

    FROM public.tbl_ordermaster s
    LEFT JOIN public.tbl_tokenwiseOrder t ON t."OrderId" = s."OrderMasterId"
    LEFT JOIN public.tbl_accountledger a ON a.ledger_id = s."LedgerId"
    LEFT JOIN public.tbl_accountledger c ON c.ledger_id = s."CashLedgerId"
    LEFT JOIN public.tbl_accountledger d ON d.ledger_id = s."CardLedgerID"

    WHERE 
        (OrderMasterId IS NULL OR s."OrderMasterId" = OrderMasterId)
        AND 
        (branchId IS NULL OR s."branchId" = branchId)

    GROUP BY 
        s."OrderMasterId", s."OrderNo", s."OrderDate", s."OrderTime",
        s."LedgerId", s."SubTotal", s."DiscountAmount", s."VatAmount",
        s."GrandTotal", s."CashLedgerId", s."CashAmount",
        s."CardLedgerID", s."CardAmount", s."creditAmount",
        s."BillStatus", s.table_id, s."userId", s."mergeStatus", 
        s."mergeId", s."orderType", s."branchId",
        s."CreatedDate", s."CreatedUser", s."ModifiedDate", s."ModifiedUser",
        a.ledger_name,c.ledger_name,d.ledger_name;
END;
$$;


ALTER FUNCTION public.get_all_order_masters_byid(ordermasterid bigint, branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 309 (class 1255 OID 119994)
-- Name: get_all_order_masters_date(date, date, character varying, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_all_order_masters_date(fromdate date DEFAULT NULL::date, todate date DEFAULT NULL::date, userid character varying DEFAULT NULL::character varying, branchid integer DEFAULT NULL::integer) RETURNS TABLE("OrderMasterId" bigint, "OrderNo" character varying, "OrderDate" timestamp without time zone, "OrderTime" time without time zone, "LedgerId" integer, "SubTotal" numeric, "DiscountAmount" numeric, "VatAmount" numeric, "GrandTotal" numeric, "CashLedgerId" integer, "CashAmount" numeric, "CardLedgerId" integer, "CardAmount" numeric, "creditAmount" numeric, "BillStatus" character varying, table_id integer, "userId" integer, "mergeStatus" integer, "mergeId" integer, "orderType" character varying, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying, ledger_name character varying, cashledgername character varying, cardledgername character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        o.*,
        a.ledger_name,
        c.ledger_name AS cashLedgerName,
        d.ledger_name AS cardLedgerName
    FROM tbl_ordermaster o
    LEFT JOIN public.tbl_accountledger a ON a.ledger_id = o."LedgerId"
	LEFT JOIN public.tbl_accountledger c ON c.ledger_id = o."CashLedgerId"
    LEFT JOIN public.tbl_accountledger d ON d.ledger_id = o."CardLedgerID"
    WHERE
        (FromDate IS NULL OR ToDate IS NULL OR o."OrderDate" BETWEEN FromDate AND ToDate)
        AND (userId IS NULL OR o."CreatedUser" = userId)
        AND (branchId IS NULL OR o."branchId" = branchId);
END;
$$;


ALTER FUNCTION public.get_all_order_masters_date(fromdate date, todate date, userid character varying, branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 263 (class 1255 OID 119473)
-- Name: get_all_printer_settings(); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_all_printer_settings() RETURNS TABLE("printerSettingsId" bigint, "printType" character varying, "IpAddress_withPort" character varying, "mainPrinter" character varying, "kitchenPrinter" character varying, "KitchenPrintStatus" integer, "paperSize" character varying, "printFooterText" character varying, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        ps."printerSettingsId",
        ps."printType",
        ps."IpAddress_withPort",
        ps."mainPrinter",
        ps."kitchenPrinter",
        ps."KitchenPrintStatus",
        ps."paperSize",
        ps."printFooterText",
        ps."branchId",
        ps."CreatedDate",
        ps."CreatedUser",
        ps."ModifiedDate",
        ps."ModifiedUser"
    FROM public.tbl_printersettings ps
    ORDER BY ps."printerSettingsId" ASC;
END;
$$;


ALTER FUNCTION public.get_all_printer_settings() OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 354 (class 1255 OID 53906)
-- Name: get_all_products(); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_all_products() RETURNS TABLE("ProductCode" character varying, "ProductName" character varying, "ProductNameFL" character varying, "BaseUnitId" integer, "GroupId" integer, "CategoryId" integer, "VatId" integer, "PurchaseRate" numeric, "ProductImage" character varying, "isActive" integer, "branchId" integer, "descriptionStatus" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        p."ProductCode",
        p."ProductName",
        p."ProductNameFL",
        p."BaseUnitId",
        p."GroupId",
        p."CategoryId",
        p."VatId",
        p."PurchaseRate",
        p."ProductImage",
        p."isActive",
        p."branchId",
        p."descriptionStatus",
        p."CreatedDate",
        p."CreatedUser",
        p."ModifiedDate",
        p."ModifiedUser"
    FROM public.tbl_product p
    ORDER BY p."ProductCode";
END;
$$;


ALTER FUNCTION public.get_all_products() OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 265 (class 1255 OID 119621)
-- Name: get_all_running_tables(integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_all_running_tables(branchid integer) RETURNS TABLE(table_id bigint, table_number character varying, number_of_seat integer, status integer, table_group character varying, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying, "BillStatus" character varying, "GrandTotal" numeric, "OrderMasterId" bigint, "OrderNo" character varying, "mergeId" integer, "mergedTables" text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        t."table_id",
        t."table_number",
        t."number_of_seat",
        t."status",
        t."table_group",
        t."branchId",
        t."CreatedDate",
        t."CreatedUser",
        t."ModifiedDate",
        t."ModifiedUser",
        o."BillStatus",
        o."GrandTotal",
        o."OrderMasterId",
        o."OrderNo",
        o."mergeId",
        (
            SELECT string_agg(tt."table_number", ', ')
            FROM public."tbl_mergedetails" d
            JOIN public."tbl_mergemaster" m ON m."mergeId" = d."mergeId"
            JOIN public."tbl_table" tt ON tt."table_id" = d."tableId"
            WHERE o."OrderMasterId" = m."orderId"
              AND o."mergeStatus" = 1
              AND o."mergeId" = m."mergeId"
        ) AS "mergedTables"
    FROM public."tbl_table" t
    JOIN public."tbl_ordermaster" o ON t."table_id" = o."table_id"
    WHERE o."BillStatus" = 'O'
      AND LOWER(COALESCE(o."orderType", '')) <> 'takeaway'
      AND t."branchId" = branchId;
END;
$$;


ALTER FUNCTION public.get_all_running_tables(branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 323 (class 1255 OID 119666)
-- Name: get_all_sales_masters(integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_all_sales_masters(branchid integer DEFAULT NULL::integer) RETURNS TABLE("SalesMasterId" bigint, "InvoiceNo" character varying, "InvoiceDate" date, "InvoiceTime" character varying, "LedgerId" integer, "SubTotal" numeric, "DiscountAmount" numeric, "VatAmount" numeric, "GrandTotal" numeric, "CashLedgerId" integer, "CashAmount" numeric, "CardLedgerID" integer, "CardAmount" numeric, "creditAmount" numeric, table_id integer, "supplierId" integer, "cashierId" integer, "orderMasterId" integer, "BillStatus" character varying, "salesType" character varying, "billTokenNo" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying, "branchId" integer, ledger_name character varying, "cashLedgerName" character varying, "cardLedgerName" character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        s."SalesMasterId",
        s."InvoiceNo",
        s."InvoiceDate",
        s."InvoiceTime",
        s."LedgerId",
        s."SubTotal",
        s."DiscountAmount",
        s."VatAmount",
        s."GrandTotal",
        s."CashLedgerId",
        s."CashAmount",
        s."CardLedgerID",
        s."CardAmount",
        s."creditAmount",
        s."table_id",
        s."supplierId",
        s."cashierId",
        s."orderMasterId",
        s."BillStatus",
        s."salesType",
        s."billTokenNo",
        s."CreatedDate",
        s."CreatedUser",
        s."ModifiedDate",
        s."ModifiedUser",
        s."branchId",
        a."ledger_name" AS "ledger_name",
        ca."ledger_name" AS "cashLedgerName",
        cd."ledger_name" AS "cardLedgerName"
    FROM public."tbl_salesmaster" s
    LEFT JOIN public."tbl_accountledger" a
        ON a."ledger_id" = s."LedgerId"
    LEFT JOIN public."tbl_accountledger" ca
        ON ca."ledger_id" = s."CashLedgerId"
    LEFT JOIN public."tbl_accountledger" cd
        ON cd."ledger_id" = s."CardLedgerID"
    WHERE 
         (branchId IS NULL OR s."branchId" = branchId)
    ORDER BY s."SalesMasterId" DESC;
END;
$$;


ALTER FUNCTION public.get_all_sales_masters(branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 308 (class 1255 OID 54209)
-- Name: get_all_sales_masters_bydate(date, date, integer, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_all_sales_masters_bydate(from_date date DEFAULT NULL::date, to_date date DEFAULT NULL::date, user_id integer DEFAULT NULL::integer, branchid integer DEFAULT NULL::integer) RETURNS TABLE("SalesMasterId" bigint, "InvoiceNo" character varying, "InvoiceDate" date, "InvoiceTime" character varying, "LedgerId" integer, "SubTotal" numeric, "DiscountAmount" numeric, "VatAmount" numeric, "GrandTotal" numeric, "CashLedgerId" integer, "CashAmount" numeric, "CardLedgerID" integer, "CardAmount" numeric, "creditAmount" numeric, table_id integer, "supplierId" integer, "cashierId" integer, "orderMasterId" integer, "BillStatus" character varying, "salesType" character varying, "billTokenNo" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying, "branchId" integer, ledger_name character varying, "cashLedgerName" character varying, "cardLedgerName" character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        s."SalesMasterId",
        s."InvoiceNo",
        s."InvoiceDate",
        s."InvoiceTime",
        s."LedgerId",
        s."SubTotal",
        s."DiscountAmount",
        s."VatAmount",
        s."GrandTotal",
        s."CashLedgerId",
        s."CashAmount",
        s."CardLedgerID",
        s."CardAmount",
        s."creditAmount",
        s."table_id",
        s."supplierId",
        s."cashierId",
        s."orderMasterId",
        s."BillStatus",
        s."salesType",
        s."billTokenNo",
        s."CreatedDate",
        s."CreatedUser",
        s."ModifiedDate",
        s."ModifiedUser",
        s."branchId",
        a."ledger_name",
        d."ledger_name" AS "cashLedgerName",
        c."ledger_name" AS "cardLedgerName"
    FROM public."tbl_salesmaster" s
    LEFT JOIN public."tbl_accountledger" a 
        ON a."ledger_id" = s."LedgerId"
    LEFT JOIN public."tbl_accountledger" c 
        ON c."ledger_id" = s."CardLedgerID"
    LEFT JOIN public."tbl_accountledger" d 
        ON d."ledger_id" = s."CashLedgerId"
    WHERE
        (
            (from_date IS NULL OR to_date IS NULL)
            OR (s."InvoiceDate" BETWEEN from_date AND to_date)
        )
        AND (
            (user_id IS NOT NULL AND user_id > 0 AND s."ModifiedUser" = user_id::varchar)
            OR ((user_id IS NULL OR user_id = 0) AND s."ModifiedUser" <> '0')
        )
        AND (
            branchId IS NULL OR s."branchId" = branchId
        )
    ORDER BY s."InvoiceDate";
END;
$$;


ALTER FUNCTION public.get_all_sales_masters_bydate(from_date date, to_date date, user_id integer, branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 377 (class 1255 OID 119667)
-- Name: get_all_sales_masters_byid(bigint, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_all_sales_masters_byid(salesmasterid bigint DEFAULT NULL::bigint, branchid integer DEFAULT NULL::integer) RETURNS TABLE("SalesMasterId" bigint, "InvoiceNo" character varying, "InvoiceDate" date, "InvoiceTime" character varying, "LedgerId" integer, "SubTotal" numeric, "DiscountAmount" numeric, "VatAmount" numeric, "GrandTotal" numeric, "CashLedgerId" integer, "CashAmount" numeric, "CardLedgerID" integer, "CardAmount" numeric, "creditAmount" numeric, table_id integer, "supplierId" integer, "cashierId" integer, "orderMasterId" integer, "BillStatus" character varying, "salesType" character varying, "billTokenNo" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying, "branchId" integer, ledger_name character varying, "cashLedgerName" character varying, "cardLedgerName" character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        s."SalesMasterId",
        s."InvoiceNo",
        s."InvoiceDate",
        s."InvoiceTime",
        s."LedgerId",
        s."SubTotal",
        s."DiscountAmount",
        s."VatAmount",
        s."GrandTotal",
        s."CashLedgerId",
        s."CashAmount",
        s."CardLedgerID",
        s."CardAmount",
        s."creditAmount",
        s."table_id",
        s."supplierId",
        s."cashierId",
        s."orderMasterId",
        s."BillStatus",
        s."salesType",
        s."billTokenNo",
        s."CreatedDate",
        s."CreatedUser",
        s."ModifiedDate",
        s."ModifiedUser",
        s."branchId",
        a."ledger_name" AS "ledger_name",
        ca."ledger_name" AS "cashLedgerName",
        cd."ledger_name" AS "cardLedgerName"
    FROM public."tbl_salesmaster" s
    LEFT JOIN public."tbl_accountledger" a
        ON a."ledger_id" = s."LedgerId"
    LEFT JOIN public."tbl_accountledger" ca
        ON ca."ledger_id" = s."CashLedgerId"
    LEFT JOIN public."tbl_accountledger" cd
        ON cd."ledger_id" = s."CardLedgerID"
    WHERE 
        (SalesMasterId IS NULL OR s."SalesMasterId" = SalesMasterId)
        AND (branchId IS NULL OR s."branchId" = branchId)
    ORDER BY s."SalesMasterId" DESC;
END;
$$;


ALTER FUNCTION public.get_all_sales_masters_byid(salesmasterid bigint, branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 345 (class 1255 OID 119926)
-- Name: get_all_settings(); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_all_settings() RETURNS TABLE(settings_id bigint, cash_ledger_id integer, card_ledger_id integer, bank_ledger_id integer, default_ledger character varying, auto_sync integer, manual_sync integer, sync_duration character varying, "isDirectSale" integer, "isOrderAndSale" integer, "isKOT" integer, "isTable_setup" integer, "isSalesrate_editable" integer, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying, cash_ledger_name character varying, card_ledger_name character varying, bank_ledger_name character varying, issinglecounter boolean)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        s.settings_id,
        s.cash_ledger_id,
        s.card_ledger_id,
        s.bank_ledger_id,
        s.default_ledger,
        s.auto_sync,
        s.manual_sync,
        s.sync_duration,
        s."isDirectSale",
        s."isOrderAndSale",
        s."isKOT",
        s."isTable_setup",
        s."isSalesrate_editable",
        s."branchId",
        s."CreatedDate",
        s."CreatedUser",
        s."ModifiedDate",
        s."ModifiedUser",
        cl.ledger_name AS cash_ledger_name,
        rl.ledger_name AS card_ledger_name,
        bl.ledger_name AS bank_ledger_name,
		s."isSingleCounter"
    FROM public.tbl_settings s
    LEFT JOIN public.tbl_accountledger cl ON cl.ledger_id = s.cash_ledger_id
    LEFT JOIN public.tbl_accountledger rl ON rl.ledger_id = s.card_ledger_id
    LEFT JOIN public.tbl_accountledger bl ON bl.ledger_id = s.bank_ledger_id;
END;
$$;


ALTER FUNCTION public.get_all_settings() OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 324 (class 1255 OID 45965)
-- Name: get_all_suppliers(); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_all_suppliers() RETURNS TABLE(id bigint, user_type integer, username character varying, password character varying, isactive integer, name text, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        u.id,
        u."user_type ",
        u.username,
        u.password,
        u.isactive,
        u.name,
        u."branchId",
        u."CreatedDate",
        u."CreatedUser",
        u."ModifiedDate",
        u."ModifiedUser"
    FROM public."tbl_user" u
    WHERE "user_type " = 2
    ORDER BY id ASC;
END;
$$;


ALTER FUNCTION public.get_all_suppliers() OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 332 (class 1255 OID 45905)
-- Name: get_all_units(); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_all_units() RETURNS TABLE(unit_id bigint, unit_name character varying, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, modified_time timestamp without time zone, modified_user character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        u.unit_id,
        u.unit_name,
        u."branchId",
        u."CreatedDate",
        u."CreatedUser",
        u.modified_time,
        u."modified_user"
    FROM public.tbl_unit u
    ORDER BY u.unit_id;
END;
$$;


ALTER FUNCTION public.get_all_units() OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 372 (class 1255 OID 45963)
-- Name: get_all_usertypes(); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_all_usertypes() RETURNS TABLE("typeId" bigint, "userType" text, active_status integer, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        u."typeId ",
        u."userType",
        u.active_status,
        u."branchId",
        u."CreatedDate",
        u."CreatedUser",
        u."ModifiedDate",
        u."ModifiedUser"
    FROM public."tbl_usertypes" u
    ORDER BY "typeId " ASC;
END;
$$;


ALTER FUNCTION public.get_all_usertypes() OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 378 (class 1255 OID 53860)
-- Name: get_all_vat(); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_all_vat() RETURNS TABLE(vat_id bigint, vatname character varying, vatpercentage integer, branchid integer, createddate timestamp without time zone, createduser character varying, modifieddate timestamp without time zone, modifieduser character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        v.vat_id,
        v."vatName",
        v."vatPercentage",
        v."branchId",
        v."CreatedDate",
        v."CreatedUser",
        v."ModifiedDate",
        v."ModifiedUser"
    FROM public.tbl_vat v
    ORDER BY v.vat_id ASC;
END;
$$;


ALTER FUNCTION public.get_all_vat() OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 313 (class 1255 OID 54268)
-- Name: get_bank_ledgers(); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_bank_ledgers() RETURNS TABLE(ledger_id bigint, ledger_code character varying, ledger_name character varying, "accountgroupId" integer, address text, mobile character varying, whatsapp character varying, email character varying, ledger_type character varying, opening_balance numeric, vat_no character varying, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        l."ledger_id",
        l."ledger_code",
        l."ledger_name",
        l."accountgroupId",
        l."address",
        l."mobile",
        l."whatsapp",
        l."email",
        l."ledger_type",
        COALESCE(l."opening_balance", 0) AS "opening_balance",
        l."vat_no",
        l."CreatedDate",
        l."CreatedUser",
        l."ModifiedDate",
        l."ModifiedUser"
    FROM public."tbl_accountledger" l
    WHERE l."accountgroupId" = 19
    ORDER BY l."ledger_name" ASC;
END;
$$;


ALTER FUNCTION public.get_bank_ledgers() OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 356 (class 1255 OID 54265)
-- Name: get_cash_and_bank_ledgers(); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_cash_and_bank_ledgers() RETURNS TABLE(ledger_id bigint, ledger_code character varying, ledger_name character varying, "accountgroupId" integer, address text, mobile character varying, whatsapp character varying, email character varying, ledger_type character varying, opening_balance numeric, vat_no character varying, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        l."ledger_id",
        l."ledger_code",
        l."ledger_name",
        l."accountgroupId",
        l."address",
        l."mobile",
        l."whatsapp",
        l."email",
        l."ledger_type",
        COALESCE(l."opening_balance", 0) AS "opening_balance",
        l."vat_no",
        l."CreatedDate",
        l."CreatedUser",
        l."ModifiedDate",
        l."ModifiedUser"
    FROM public."tbl_accountledger" l
    WHERE l."accountgroupId" IN (19, 22)
    ORDER BY l."ledger_name" ASC;
END;
$$;


ALTER FUNCTION public.get_cash_and_bank_ledgers() OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 329 (class 1255 OID 54266)
-- Name: get_cash_ledgers(); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_cash_ledgers() RETURNS TABLE(ledger_id bigint, ledger_code character varying, ledger_name character varying, "accountgroupId" integer, address text, mobile character varying, whatsapp character varying, email character varying, ledger_type character varying, opening_balance numeric, vat_no character varying, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        l."ledger_id",
        l."ledger_code",
        l."ledger_name",
        l."accountgroupId",
        l."address",
        l."mobile",
        l."whatsapp",
        l."email",
        l."ledger_type",
        COALESCE(l."opening_balance", 0) AS "opening_balance",
        l."vat_no",
        l."CreatedDate",
        l."CreatedUser",
        l."ModifiedDate",
        l."ModifiedUser"
    FROM public."tbl_accountledger" l
    WHERE l."accountgroupId" = 22
    ORDER BY l."ledger_name" ASC;
END;
$$;


ALTER FUNCTION public.get_cash_ledgers() OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 319 (class 1255 OID 53844)
-- Name: get_category_by_id(bigint); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_category_by_id(p_category_id bigint) RETURNS TABLE(category_id bigint, category_name character varying, "CategoryImage" character varying, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        c.category_id,
        c.category_name,
        c."CategoryImage",
        c."branchId",
        c."CreatedDate",
        c."CreatedUser",
        c."ModifiedDate",
        c."ModifiedUser"
    FROM public.tbl_category c
    WHERE c.category_id = p_category_id;
END;
$$;


ALTER FUNCTION public.get_category_by_id(p_category_id bigint) OWNER TO rashidpppmna_finac_db;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 259 (class 1259 OID 119888)
-- Name: tbl_counterBillNo; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public."tbl_counterBillNo" (
    "counterBillId" bigint NOT NULL,
    "counterId" integer,
    "counterCode" character varying(255),
    "lastBillNo" character varying(255),
    "voucherType" character varying(255),
    "lastInvoiceNo" character varying(255),
    "branchId" integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    "ModifiedDate" timestamp without time zone,
    "ModifiedUser" character varying(100)
);


ALTER TABLE public."tbl_counterBillNo" OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 368 (class 1255 OID 119944)
-- Name: get_counter_billdeatils_by_id_and_vouchertype(integer, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_counter_billdeatils_by_id_and_vouchertype(counterid integer, vouchertype character varying) RETURNS public."tbl_counterBillNo"
    LANGUAGE plpgsql
    AS $$
DECLARE
    result_record public."tbl_counterBillNo"%ROWTYPE;
BEGIN
    SELECT *
    INTO result_record
    FROM public."tbl_counterBillNo"
    WHERE "counterId" = counterId
      AND "voucherType" = voucherType
    LIMIT 1;

    RETURN result_record; -- returns NULL if no row found
END;
$$;


ALTER FUNCTION public.get_counter_billdeatils_by_id_and_vouchertype(counterid integer, vouchertype character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 258 (class 1259 OID 119881)
-- Name: tbl_counter; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_counter (
    "counterId" bigint NOT NULL,
    "counterCode" character varying(255),
    "counterName" character varying(255),
    "machineName" character varying(255),
    "counterYear" date,
    "branchId" integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    "ModifiedDate" timestamp without time zone,
    "ModifiedUser" character varying(100)
);


ALTER TABLE public.tbl_counter OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 264 (class 1255 OID 119939)
-- Name: get_counter_details_by_machinename(character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_counter_details_by_machinename(machinename character varying) RETURNS SETOF public.tbl_counter
    LANGUAGE plpgsql
    AS $$
BEGIN
    -- If machineName is provided
    IF machineName IS NOT NULL AND machineName <> '' THEN
        RETURN QUERY
        SELECT *
        FROM public."tbl_counter"
        WHERE "machineName" = machineName;
    ELSE
        -- If machineName not provided, return all rows
        RETURN QUERY
        SELECT *
        FROM public."tbl_counter";
    END IF;
END;
$$;


ALTER FUNCTION public.get_counter_details_by_machinename(machinename character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 334 (class 1255 OID 54235)
-- Name: get_expense_details(date, date, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_expense_details(from_date date DEFAULT NULL::date, to_date date DEFAULT NULL::date, branchid integer DEFAULT NULL::integer) RETURNS TABLE("paymentMasterId" bigint, "PaymentNo" character varying, "PaymentDate" date, "CashBankLedgerId" integer, "LedgerId" integer, ledger_type character varying, "Amount" numeric, "Narration" text, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying, ledger_name character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        p."paymentMasterId",
        p."PaymentNo",
        p."PaymentDate",
        p."CashBankLedgerId",
        p."LedgerId",
        p."ledger_type",
        p."Amount",
        p."Narration",
        p."branchId",
        p."CreatedDate",
        p."CreatedUser",
        p."ModifiedDate",
        p."ModifiedUser",
        l."ledger_name"
    FROM public."tbl_paymentvoucher" p
    LEFT JOIN public."tbl_accountledger" l
        ON l."ledger_id" = p."LedgerId"
    WHERE
        (from_date IS NULL OR to_date IS NULL)
        OR (p."PaymentDate" BETWEEN from_date AND to_date)
		AND p."branchId" = branchId
    ORDER BY p."PaymentDate";
END;
$$;


ALTER FUNCTION public.get_expense_details(from_date date, to_date date, branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 326 (class 1255 OID 45984)
-- Name: get_group_by_id(bigint); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_group_by_id(p_group_id bigint) RETURNS TABLE(group_id bigint, group_name character varying, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, modified_time timestamp without time zone, modified_user character varying, "branchId" integer)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        g.group_id,
        g.group_name,
        g."CreatedDate",
        g."CreatedUser",
        g.modified_time,
        g.modified_user,
        g."branchId"
    FROM public.tbl_group g
    WHERE g.group_id = p_group_id;
END;
$$;


ALTER FUNCTION public.get_group_by_id(p_group_id bigint) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 277 (class 1255 OID 119633)
-- Name: get_invoice_tables_by_user_and_date(integer, date, date, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_invoice_tables_by_user_and_date(branchid integer, fromdate date DEFAULT NULL::date, todate date DEFAULT NULL::date, userid character varying DEFAULT NULL::character varying) RETURNS TABLE(table_id bigint, table_number character varying, number_of_seat integer, status integer, table_group character varying, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying, "BillStatus" character varying, "GrandTotal" numeric, "orderMasterId" integer, "billNo" character varying, "SalesMasterId" bigint, "InvoiceDate" date)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        t."table_id",
        t."table_number",
        t."number_of_seat",
        t."status",
        t."table_group",
        t."branchId",
        t."CreatedDate",
        t."CreatedUser",
        t."ModifiedDate",
        t."ModifiedUser",
        s."BillStatus",
        s."GrandTotal",
        s."orderMasterId",
        s."InvoiceNo" AS "billNo",
        s."SalesMasterId",
        s."InvoiceDate"
    FROM public."tbl_table" t
    INNER JOIN public."tbl_salesmaster" s 
        ON t."table_id" = s."table_id"
    WHERE 
        t."branchId" = branchId
        AND s."branchId" = branchId
        AND (
            FromDate IS NULL 
            OR ToDate IS NULL 
            OR s."InvoiceDate" BETWEEN FromDate AND ToDate
        )
        AND (userId IS NULL OR s."CreatedUser" = userId)
    ORDER BY s."InvoiceNo" ASC;
END;
$$;


ALTER FUNCTION public.get_invoice_tables_by_user_and_date(branchid integer, fromdate date, todate date, userid character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 292 (class 1255 OID 119874)
-- Name: get_itemwise_sales_summary(date, date, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_itemwise_sales_summary(from_date date, to_date date, branchid integer) RETURNS TABLE("ProductCode" character varying, "ProductName" character varying, "Qty" bigint, "SubTotal" numeric, "TaxAmount" numeric, "TotalAmount" numeric, "PurchaseCost" numeric, category_name character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        d."ProductCode",
        d."ProductName",
        SUM(d."Qty") AS "Qty",
        SUM(d."Subtotal") AS "SubTotal",
        SUM(d."VatAmount") AS "TaxAmount",
        SUM(d."TotalAmount") AS "TotalAmount",
        SUM(d."Qty" * d."PurchaseCost") AS "PurchaseCost",
		c."category_name"
    FROM public."tbl_salesmaster" m
    JOIN public."tbl_salesdetails" d
        ON d."SalesMasterId" = m."SalesMasterId"
	JOIN public."tbl_product" p ON d."ProductCode" = p."ProductCode"
	JOIN public."tbl_category" c ON c."category_id" = p."CategoryId"
    WHERE 
        ((from_date IS NULL OR to_date IS NULL)
         OR (m."InvoiceDate" BETWEEN from_date AND to_date))
        AND m."branchId" = branchId
    GROUP BY d."ProductCode", d."ProductName", c."category_name"
    ORDER BY c."category_name", d."ProductName";
END;
$$;


ALTER FUNCTION public.get_itemwise_sales_summary(from_date date, to_date date, branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 330 (class 1255 OID 45707)
-- Name: get_login_user(character varying, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_login_user(p_username character varying, p_password character varying) RETURNS TABLE(id bigint, user_type integer, username character varying, password character varying, isactive integer, name text, branchid integer, createddate timestamp without time zone, createduser character varying, modifieddate timestamp without time zone, modifieduser character varying, usertype text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        u.id,
        u."user_type",
        u.username,
        u.password,
        u.isactive,
        u.name,
        u."branchId",
        u."CreatedDate",
        u."CreatedUser",
        u."ModifiedDate",
        u."ModifiedUser",
        t."userType"
    FROM public."tbl_user" u
    LEFT JOIN public."tbl_usertypes" t
        ON t."typeId " = u."user_type"
    WHERE u.username = p_username
      AND u.password = p_password;
END;
$$;


ALTER FUNCTION public.get_login_user(p_username character varying, p_password character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 279 (class 1255 OID 119620)
-- Name: get_open_table_orders(integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_open_table_orders(branchid integer) RETURNS TABLE(table_id bigint, table_number character varying, number_of_seat integer, status integer, table_group character varying, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying, "BillStatus" character varying, "GrandTotal" numeric, "OrderMasterId" bigint, "OrderNo" character varying, "mergeId" integer, "mergedTables" text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        t."table_id",
        t."table_number",
        t."number_of_seat",
        t."status",
        t."table_group",
        t."branchId",
        t."CreatedDate",
        t."CreatedUser",
        t."ModifiedDate",
        t."ModifiedUser",
        o."BillStatus",
        SUM(w."grand_total") AS "GrandTotal",
        o."OrderMasterId",
        o."OrderNo",
        o."mergeId",
        (
            SELECT string_agg(tt."table_number", ', ')
            FROM public."tbl_mergedetails" d
            JOIN public."tbl_mergemaster" m ON m."mergeId" = d."mergeId"
            JOIN public."tbl_table" tt ON tt."table_id" = d."tableId"
            WHERE o."OrderMasterId" = m."orderId"
              AND o."mergeStatus" = 1
              AND o."mergeId" = m."mergeId"
        ) AS "mergedTables"
    FROM public."tbl_table" t
    JOIN public."tbl_ordermaster" o ON t."table_id" = o."table_id"
    JOIN public."tbl_tokenwiseorder" w ON w."OrderId" = o."OrderMasterId"
    WHERE o."BillStatus" = 'O'
      AND COALESCE(o."orderType", 'Dining') <> 'Takeaway'
      AND t."branchId" = branchId
    GROUP BY 
        t."table_id", t."table_number", t."number_of_seat", 
        t."status", t."table_group", t."branchId",
        t."CreatedDate", t."CreatedUser", t."ModifiedDate", t."ModifiedUser",
        o."BillStatus", o."OrderMasterId", o."OrderNo", o."mergeId";
END;
$$;


ALTER FUNCTION public.get_open_table_orders(branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 274 (class 1255 OID 119616)
-- Name: get_open_table_orders_by_branch(integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_open_table_orders_by_branch(branchid integer) RETURNS TABLE(table_id bigint, table_number character varying, number_of_seat integer, status integer, table_group character varying, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying, "BillStatus" character varying, "OrderMasterId" bigint, "OrderNo" character varying, "mergeId" integer, "GrandTotal" numeric, "mergedTables" text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        t."table_id",
        t."table_number",
        t."number_of_seat",
        t."status",
        t."table_group",
        t."branchId",
        t."CreatedDate",
        t."CreatedUser",
        t."ModifiedDate",
        t."ModifiedUser",
        o."BillStatus",
        o."OrderMasterId",
        o."OrderNo",
        o."mergeId",
        (
            SELECT COALESCE(SUM(w2."grand_total"), 0)
            FROM public."tbl_tokenwiseorder" w2
            WHERE w2."OrderId" = o."OrderMasterId"
        ) AS "GrandTotal",
        (
            SELECT string_agg(tt."table_number", ', ')
            FROM public."tbl_mergedetails" d
            JOIN public."tbl_mergemaster" m ON m."mergeId" = d."mergeId"
            JOIN public."tbl_table" tt ON tt."table_id" = d."tableId"
            WHERE o."OrderMasterId" = m."orderId"
              AND o."mergeStatus" = 1
              AND o."mergeId" = m."mergeId"
        ) AS "mergedTables"
    FROM public."tbl_table" t
    JOIN public."tbl_ordermaster" o 
        ON t."table_id" = o."table_id"
    JOIN public."tbl_tokenwiseorder" w 
        ON w."OrderId" = o."OrderMasterId"
    WHERE o."BillStatus" = 'O'
      AND t."branchId" = branchId;
END;
$$;


ALTER FUNCTION public.get_open_table_orders_by_branch(branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 318 (class 1255 OID 120015)
-- Name: get_order_details_by_token(integer, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_order_details_by_token(tokenid integer, branchid integer) RETURNS TABLE(tokedetailsid bigint, tokenid_out integer, orderid integer, tokenno integer, productcode character varying, productname character varying, product_description text, qty integer, unitid integer, purchasecost numeric, salesrate numeric, excluderate numeric, subtotal numeric, vatid integer, vatamount numeric, totalamount numeric, branchid_out integer, createddate timestamp without time zone, createduser character varying, modifieddate timestamp without time zone, modifieduser character varying, ordermasterid bigint, unit_id bigint, unit_name character varying, vat_id bigint, vatname character varying, vatpercentage integer)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        sd."tokedetailsId",
        sd."tokenId",
        sd."OrderId",
        sd."tokenNo",
        sd."ProductCode",
        sd."ProductName",
        sd."Product_description",
        sd."Qty",
        sd."UnitId",
        sd."PurchaseCost",
        sd."SalesRate",
        sd."ExcludeRate",
        sd."Subtotal",
        sd."VatId",
        sd."VatAmount",
        sd."TotalAmount",
        sd."branchId",
        sd."CreatedDate",
        sd."CreatedUser",
        sd."ModifiedDate",
        sd."ModifiedUser",

        -- From tbl_ordermaster
        sm."OrderMasterId",

        -- From tbl_unit
        u."unit_id",
        u."unit_name",

        -- From tbl_vat
        v."vat_id",
        v."vatName",
        v."vatPercentage"

    FROM public."tbl_tokenwiseOrder_details" sd
    LEFT JOIN public.tbl_ordermaster sm 
        ON sm."OrderMasterId" = sd."OrderId"
    LEFT JOIN public.tbl_unit u 
        ON u."unit_id" = sd."UnitId"
    LEFT JOIN public.tbl_vat v 
        ON v."vat_id" = sd."VatId"
    WHERE
        sd."tokenId" = tokenId
        AND (branchId IS NULL OR sd."branchId" = branchId);
END;
$$;


ALTER FUNCTION public.get_order_details_by_token(tokenid integer, branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 302 (class 1255 OID 54193)
-- Name: get_pending_bills_by_token_list_by_date(timestamp without time zone, timestamp without time zone, character varying, integer, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_pending_bills_by_token_list_by_date(from_date timestamp without time zone DEFAULT NULL::timestamp without time zone, to_date timestamp without time zone DEFAULT NULL::timestamp without time zone, user_id character varying DEFAULT NULL::character varying, tableid integer DEFAULT NULL::integer, branchid integer DEFAULT NULL::integer) RETURNS TABLE(tokennos text, "orderMasterId" integer, "salesMasterId" bigint, "GrandTotal" numeric, "InvoiceNo" character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        (
            SELECT STRING_AGG(t2."tokenNo"::TEXT, ',' ORDER BY t2."tokenNo")
            FROM (
                SELECT DISTINCT t."tokenNo"
                FROM public."tbl_tokenwiseorder" t
                WHERE t."OrderNo" = s."orderMasterId"
                  AND t."billStatus" = 'Pending'
            ) AS t2
        ) AS tokenNos,
        s."orderMasterId",
        s."SalesMasterId",
        s."GrandTotal",
        s."InvoiceNo"
    FROM public."tbl_salesmaster" s
    WHERE
        (
            (from_date IS NULL OR to_date IS NULL)
            OR (s."InvoiceDate" BETWEEN from_date::DATE AND to_date::DATE)
        )
        AND (tableId IS NULL OR s."table_id" = tableId)
        AND s."BillStatus" = 'Pending'
        AND (branchId IS NULL OR s."branchId" = branchId)
    GROUP BY s."orderMasterId", s."SalesMasterId", s."GrandTotal", s."InvoiceNo"
    ORDER BY s."InvoiceNo";
END;
$$;


ALTER FUNCTION public.get_pending_bills_by_token_list_by_date(from_date timestamp without time zone, to_date timestamp without time zone, user_id character varying, tableid integer, branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 341 (class 1255 OID 119637)
-- Name: get_printed_tables_by_userid(integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_printed_tables_by_userid(branchid integer) RETURNS TABLE(table_id bigint, table_number character varying, number_of_seat integer, status integer, table_group character varying, "BillStatus" character varying, "GrandTotal" numeric, "orderMasterId" integer, "OrderNo" character varying, "invoiceNo" character varying, "mergeId" integer, "salesMasterId" bigint, "mergedTables" text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        t."table_id",
        t."table_number",
        t."number_of_seat",
        t."status",
        t."table_group",
        s."BillStatus",
        s."GrandTotal",
        s."orderMasterId",
        o."OrderNo",
        s."InvoiceNo",
        o."mergeId",
        s."SalesMasterId",
        (
            SELECT STRING_AGG(tt."table_number", ',')
            FROM public."tbl_mergedetails" d
            JOIN public."tbl_mergemaster" m ON m."mergeId" = d."mergeId"
            JOIN public."tbl_table" tt ON tt."table_id" = d."tableId"
            WHERE o."OrderMasterId" = m."orderId"
              AND o."mergeStatus" = 1
              AND o."mergeId" = m."mergeId"
        ) AS mergedTables
    FROM public."tbl_table" t
    INNER JOIN public."tbl_salesmaster" s ON t."table_id" = s."table_id"
    INNER JOIN public."tbl_ordermaster" o ON o."OrderMasterId" = s."orderMasterId"
    WHERE 
        s."BillStatus" = 'Pending'
        AND t."branchId" = branchId
        AND s."branchId" = branchId
    ORDER BY s."SalesMasterId" DESC;
END;
$$;


ALTER FUNCTION public.get_printed_tables_by_userid(branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 270 (class 1255 OID 53908)
-- Name: get_product_by_id(character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_product_by_id(productcode character varying) RETURNS TABLE("ProductCode" character varying, "ProductName" character varying, "ProductNameFL" character varying, "BaseUnitId" integer, "GroupId" integer, "CategoryId" integer, "VatId" integer, "PurchaseRate" numeric, "ProductImage" character varying, "isActive" integer, "branchId" integer, "descriptionStatus" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        p."ProductCode",
        p."ProductName",
        p."ProductNameFL",
        p."BaseUnitId",
        p."GroupId",
        p."CategoryId",
        p."VatId",
        p."PurchaseRate",
        p."ProductImage",
        p."isActive",
        p."branchId",
        p."descriptionStatus",
        p."CreatedDate",
        p."CreatedUser",
        p."ModifiedDate",
        p."ModifiedUser"
    FROM public.tbl_product p
    WHERE p."ProductCode" = ProductCode;
END;
$$;


ALTER FUNCTION public.get_product_by_id(productcode character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 293 (class 1255 OID 119855)
-- Name: get_product_details_from_order(integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_product_details_from_order(ordermasterid integer DEFAULT NULL::integer) RETURNS TABLE("ProductCode" character varying, "ProductName" character varying, "Qty" integer, "UnitId" integer, "PurchaseCost" numeric, "SalesRate" numeric, "ExcludeRate" numeric, "Subtotal" numeric, "VatId" integer, "VatAmount" numeric, "TotalAmount" numeric, "CreatedUser" character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        d."ProductCode",
        d."ProductName",
        d."Qty",
        d."UnitId",
        d."PurchaseCost",
        d."SalesRate",
        d."ExcludeRate",
        d."Subtotal",
        d."VatId",
        d."VatAmount",
        d."TotalAmount",
        d."CreatedUser"
    FROM public."tbl_tokenwiseOrder_details" AS d
    WHERE (orderMasterId IS NULL OR d."OrderId" = orderMasterId);
END;
$$;


ALTER FUNCTION public.get_product_details_from_order(ordermasterid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 346 (class 1255 OID 119675)
-- Name: get_sales_details_by_masterid(bigint); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_sales_details_by_masterid(salesmasterid bigint DEFAULT NULL::bigint) RETURNS TABLE("SalesDetailsId" bigint, "SalesMasterId" integer, "ProductCode" character varying, "Qty" integer, "UnitId" integer, "PurchaseCost" numeric, "SalesRate" numeric, "ExcludeRate" numeric, "Subtotal" numeric, "VatId" integer, "VatAmount" numeric, "TotalAmount" numeric, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying, "SalesMasterRefId" bigint, "SalesMasterId_ref" bigint, "ProductName" character varying, unit_id bigint, unit_name character varying, vat_id bigint, "vatName" character varying, "vatPercentage" integer, "ProductCode_ref" character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        sd."SalesDetailsId",
        sd."SalesMasterId",
        sd."ProductCode",
        sd."Qty",
        sd."UnitId",
		sd."PurchaseCost",
		sd."SalesRate",
		sd."ExcludeRate",
        sd."Subtotal",
        sd."VatId",
        sd."VatAmount",
		sd."TotalAmount",
        sd."branchId",
        sd."CreatedDate",
        sd."CreatedUser",
        sd."ModifiedDate",
        sd."ModifiedUser",
        sm."SalesMasterId" AS "SalesMasterRefId",
        sm."SalesMasterId" AS "SalesMasterId_ref",
        p."ProductName",
        u."unit_id",
        u."unit_name",
        v."vat_id",
        v."vatName",
        v."vatPercentage",
        p."ProductCode" AS "ProductCode_ref"
    FROM public."tbl_salesdetails" sd
    LEFT JOIN public."tbl_salesmaster" sm 
        ON sm."SalesMasterId" = sd."SalesMasterId"
    LEFT JOIN public."tbl_product" p 
        ON p."ProductCode" = sd."ProductCode"
    LEFT JOIN public."tbl_unit" u 
        ON u."unit_id" = sd."UnitId"
    LEFT JOIN public."tbl_vat" v 
        ON v."vat_id" = sd."VatId"
    WHERE 
        SalesMasterId IS NULL OR sd."SalesMasterId" = SalesMasterId
    ORDER BY sd."SalesDetailsId" ASC;
END;
$$;


ALTER FUNCTION public.get_sales_details_by_masterid(salesmasterid bigint) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 373 (class 1255 OID 119487)
-- Name: get_salesbilltoken_by_branchid(integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_salesbilltoken_by_branchid(branchid integer) RETURNS TABLE("billTokenId" bigint, "billDate" date, "billTokenNo" character varying, "userId" integer, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        s."billTokenId",
        s."billDate",
        s."billTokenNo",
        s."userId",
        s."branchId",
        s."CreatedDate",
        s."CreatedUser",
        s."ModifiedDate",
        s."ModifiedUser"
    FROM public.tbl_salesbilltoken s
    WHERE s."branchId" = branchId
    ORDER BY s."billTokenId" ASC;
END;
$$;


ALTER FUNCTION public.get_salesbilltoken_by_branchid(branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 285 (class 1255 OID 54236)
-- Name: get_summary_report_payment_mode(date, date, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_summary_report_payment_mode(from_date date DEFAULT NULL::date, to_date date DEFAULT NULL::date, branchid integer DEFAULT NULL::integer) RETURNS TABLE("InvoiceDate" date, "CashAmount" numeric, "CardAmount" numeric, "CreditAmount" numeric)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        s."InvoiceDate",
        COALESCE(SUM(s."CashAmount"), 0) AS "CashAmount",
        COALESCE(SUM(s."CardAmount"), 0) AS "CardAmount",
        COALESCE(SUM(s."creditAmount"), 0) AS "CreditAmount"
    FROM public."tbl_salesmaster" s
    WHERE
        (from_date IS NULL OR to_date IS NULL)
        OR (s."InvoiceDate" BETWEEN from_date AND to_date)
		AND s."branchId" = branchId
    GROUP BY s."InvoiceDate"
    ORDER BY s."InvoiceDate";
END;
$$;


ALTER FUNCTION public.get_summary_report_payment_mode(from_date date, to_date date, branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 325 (class 1255 OID 119618)
-- Name: get_table_orders_by_user_branch(character varying, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_table_orders_by_user_branch(user_id character varying, branchid integer) RETURNS TABLE(table_id bigint, table_number character varying, number_of_seat integer, status integer, table_group character varying, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying, "BillStatus" character varying, "GrandTotal" numeric, "OrderMasterId" bigint, "OrderNo" character varying, "mergeId" integer, "mergedTables" text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        t."table_id",
        t."table_number",
        t."number_of_seat",
        t."status",
        t."table_group",
        t."branchId",
        t."CreatedDate",
        t."CreatedUser",
        t."ModifiedDate",
        t."ModifiedUser",
        o."BillStatus",
        o."GrandTotal",
        o."OrderMasterId",
        o."OrderNo",
        o."mergeId",
        (
            SELECT string_agg(tt."table_number", ', ')
            FROM public."tbl_mergedetails" d
            JOIN public."tbl_mergemaster" m ON m."mergeId" = d."mergeId"
            JOIN public."tbl_table" tt ON tt."table_id" = d."tableId"
            WHERE o."OrderMasterId" = m."orderId"
              AND o."mergeStatus" = 1
              AND o."mergeId" = m."mergeId"
        ) AS "mergedTables"
    FROM public."tbl_table" t
    JOIN public."tbl_ordermaster" o 
        ON t."table_id" = o."table_id"
    WHERE o."ModifiedUser" = user_id
      AND t."branchId" = branchId;
END;
$$;


ALTER FUNCTION public.get_table_orders_by_user_branch(user_id character varying, branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 374 (class 1255 OID 119512)
-- Name: get_tables_by_branchid(integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_tables_by_branchid(branchid integer) RETURNS TABLE(table_id bigint, table_number character varying, number_of_seat integer, status integer, table_group character varying, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        t."table_id",
        t."table_number",
        t."number_of_seat",
        t."status",
        t."table_group",
        t."branchId",
        t."CreatedDate",
        t."CreatedUser",
        t."ModifiedDate",
        t."ModifiedUser"
    FROM public.tbl_table t
    WHERE t."branchId" = branchId
    ORDER BY t."table_number";
END;
$$;


ALTER FUNCTION public.get_tables_by_branchid(branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 343 (class 1255 OID 120010)
-- Name: get_takeaway_order_by_token_list_by_date(timestamp without time zone, timestamp without time zone, character varying, integer, integer, character varying, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_takeaway_order_by_token_list_by_date(fromdate timestamp without time zone DEFAULT NULL::timestamp without time zone, todate timestamp without time zone DEFAULT NULL::timestamp without time zone, userid character varying DEFAULT NULL::character varying, tableid integer DEFAULT NULL::integer, ordermasterid integer DEFAULT NULL::integer, ordertype character varying DEFAULT NULL::character varying, branchid integer DEFAULT NULL::integer) RETURNS TABLE("tokenId" bigint, "tokenNo" integer, "orderMasterId" bigint, "orderNo" character varying, grand_total numeric)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        t."tokenId",
        t."tokenNo",
        o."OrderMasterId",
        o."OrderNo",
        t."grand_total"
    FROM public."tbl_ordermaster" o
    JOIN public."tbl_tokenwiseorder" t
        ON t."OrderNo" = o."OrderMasterId"
    WHERE
        -- Date filter (optional)
        (FromDate IS NULL OR ToDate IS NULL OR o."OrderDate" BETWEEN FromDate AND ToDate)

        -- Optional user filter
        AND (userId IS NULL OR o."CreatedUser" = userId)

        -- Optional table filter
        AND (tableId IS NULL OR o."table_id" = tableId)

        -- Optional order filter
        AND (OrderMasterId IS NULL OR o."OrderMasterId" = OrderMasterId)

        -- Optional order type filter
        AND (orderType IS NULL OR o."orderType" = orderType)

        -- BranchId filter
        AND (branchId IS NULL OR o."branchId" = branchId)

        -- Only open bills
        AND o."BillStatus" = 'O';
END;
$$;


ALTER FUNCTION public.get_takeaway_order_by_token_list_by_date(fromdate timestamp without time zone, todate timestamp without time zone, userid character varying, tableid integer, ordermasterid integer, ordertype character varying, branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 384 (class 1255 OID 119663)
-- Name: get_takeaway_running_tables_by_branchid(integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_takeaway_running_tables_by_branchid(branchid integer) RETURNS TABLE("BillStatus" character varying, "OrderMasterId" bigint, "OrderNo" character varying, "mergeId" integer, "CreatedDate" timestamp without time zone, "GrandTotal" numeric, "customerName" character varying, "phoneNo" character varying, address integer, remarks text, "tokenNo" text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        o."BillStatus",
        o."OrderMasterId",
        o."OrderNo",
        o."mergeId",
        o."CreatedDate",
        SUM(w."grand_total") AS "GrandTotal",
        d."customerName",
        d."phoneNo",
        d."address",
        d."remarks",
        (
            SELECT STRING_AGG(x."tokenNo"::TEXT, ',')
            FROM (
                SELECT DISTINCT w2."tokenNo"
                FROM public."tbl_tokenwiseorder" w2
                WHERE w2."OrderId" = o."OrderMasterId"
                ORDER BY w2."tokenNo" ASC
            ) x
        ) AS "tokenNo"
    FROM public."tbl_ordermaster" o
    INNER JOIN public."tbl_tokenwiseorder" w 
        ON w."OrderId" = o."OrderMasterId"
    INNER JOIN public."tbl_takeawaydetails" d 
        ON d."orderId" = o."OrderMasterId"
    WHERE 
        o."BillStatus" = 'O'
        AND o."orderType" = 'takeaway'
        AND o."branchId" = branchId
    GROUP BY 
        o."OrderMasterId",
        o."BillStatus",
        o."OrderNo",
        o."mergeId",
        o."CreatedDate",
        d."customerName",
        d."phoneNo",
        d."address",
        d."remarks"
    ORDER BY o."OrderMasterId" DESC;
END;
$$;


ALTER FUNCTION public.get_takeaway_running_tables_by_branchid(branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 355 (class 1255 OID 119963)
-- Name: get_tokenwiseorder_details(integer, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_tokenwiseorder_details("OrderMasterId" integer, "branchId" integer) RETURNS TABLE("tokedetailsId" bigint, "tokenId" integer, "OrderId" integer, "tokenNo" integer, "ProductCode" character varying, "ProductName" character varying, "Product_description" text, "Qty" integer, "UnitId" integer, "PurchaseCost" numeric, "SalesRate" numeric, "ExcludeRate" numeric, "Subtotal" numeric, "VatId" integer, "VatAmount" numeric, "TotalAmount" numeric, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying, unit_id integer, unit_name character varying, vat_id integer, "vatName" character varying, "vatPercentage" numeric)
    LANGUAGE sql
    AS $_$
    SELECT
        sd."tokedetailsId",
        sd."tokenId",
        sd."OrderId",
        sd."tokenNo",
        sd."ProductCode",
        sd."ProductName",
        sd."Product_description",
        sd."Qty",
        sd."UnitId",
        sd."PurchaseCost",
        sd."SalesRate",
        sd."ExcludeRate",
        sd."Subtotal",
        sd."VatId",
        sd."VatAmount",
        sd."TotalAmount",
        sd."branchId",
        sd."CreatedDate",
        sd."CreatedUser",
        sd."ModifiedDate",
        sd."ModifiedUser",
        u."unit_id",
        u."unit_name",
        v."vat_id",
        v."vatName",
        v."vatPercentage"
    FROM public."tbl_tokenwiseOrder_details" sd
    LEFT JOIN public."tbl_unit" u ON u."unit_id" = sd."UnitId"
    LEFT JOIN public."tbl_vat" v ON v."vat_id" = sd."VatId"
    WHERE
        ($1 IS NULL OR sd."OrderId" = $1)
        AND ($2 IS NULL OR sd."branchId" = $2);
$_$;


ALTER FUNCTION public.get_tokenwiseorder_details("OrderMasterId" integer, "branchId" integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 284 (class 1255 OID 45928)
-- Name: get_unit_by_id(bigint); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_unit_by_id(p_unit_id bigint) RETURNS TABLE(unit_id bigint, unit_name character varying, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, modified_time timestamp without time zone, modified_user character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        u.unit_id,
        u.unit_name,
        u."branchId",
        u."CreatedDate",
        u."CreatedUser",
        u."modified_time",
        u."modified_user"
    FROM public.tbl_unit u
    WHERE u."unit_id" = p_unit_id;
END;
$$;


ALTER FUNCTION public.get_unit_by_id(p_unit_id bigint) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 306 (class 1255 OID 53861)
-- Name: get_vat_by_id(bigint); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_vat_by_id(p_vat_id bigint) RETURNS TABLE(vat_id bigint, vatname character varying, vatpercentage integer, branchid integer, createddate timestamp without time zone, createduser character varying, modifieddate timestamp without time zone, modifieduser character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        v.vat_id,
        v."vatName",
        v."vatPercentage",
        v."branchId",
        v."CreatedDate",
        v."CreatedUser",
        v."ModifiedDate",
        v."ModifiedUser"
    FROM public.tbl_vat v
    WHERE v.vat_id = p_vat_id;
END;
$$;


ALTER FUNCTION public.get_vat_by_id(p_vat_id bigint) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 352 (class 1255 OID 54256)
-- Name: insert_accountledger(bigint, character varying, character varying, integer, text, character varying, character varying, character varying, character varying, numeric, character varying, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.insert_accountledger(ledger_id bigint, ledger_code character varying, ledger_name character varying, accountgroupid integer, address text, mobile character varying, whatsapp character varying, email character varying, ledger_type character varying, opening_balance numeric, vat_no character varying, createddate timestamp without time zone, createduser character varying) RETURNS TABLE(out_ledger_id integer, message text)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_new_id INTEGER;
BEGIN
    -- Get next ledger_id
    IF ledger_id IS NULL THEN
        SELECT COALESCE(MAX(ledger_id), 0) + 1 INTO v_new_id FROM public.tbl_accountledger;
    ELSE
        v_new_id := ledger_id;
    END IF;

    -- Insert record
    INSERT INTO public.tbl_accountledger (
        ledger_id,
        ledger_code,
        ledger_name,
        "accountgroupId",
        address,
        mobile,
        whatsapp,
        email,
        ledger_type,
        opening_balance,
        vat_no,
        "CreatedDate",
        "CreatedUser"
    )
    VALUES (
        v_new_id,
        ledger_code,
        ledger_name,
        accountgroupid,
        address,
        mobile,
        whatsapp,
        email,
        ledger_type,
        opening_balance,
        vat_no,
        createddate,
        createduser
    );

    RETURN QUERY
    SELECT v_new_id AS out_ledger_id, 'Ledger inserted successfully'::TEXT AS message;

END;
$$;


ALTER FUNCTION public.insert_accountledger(ledger_id bigint, ledger_code character varying, ledger_name character varying, accountgroupid integer, address text, mobile character varying, whatsapp character varying, email character varying, ledger_type character varying, opening_balance numeric, vat_no character varying, createddate timestamp without time zone, createduser character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 280 (class 1255 OID 53842)
-- Name: insert_category(bigint, character varying, character varying, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.insert_category(category_id bigint, category_name character varying, categoryimage character varying, branchid integer, createddate timestamp without time zone, createduser character varying) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
DECLARE
    new_id BIGINT;
BEGIN

    IF category_id IS NULL THEN
        SELECT COALESCE(MAX(category_id), 0) + 1 INTO new_id FROM public.tbl_category;
    ELSE
        new_id := category_id;
    END IF;

    INSERT INTO public.tbl_category(
        category_id,
        category_name,
        "CategoryImage",
        "branchId",
        "CreatedDate",
        "CreatedUser"
    )
    VALUES (
        new_id,
        category_name,
        CategoryImage,
        branchId,
        CreatedDate,
        createdUser
    );

    RETURN new_id;

END;
$$;


ALTER FUNCTION public.insert_category(category_id bigint, category_name character varying, categoryimage character varying, branchid integer, createddate timestamp without time zone, createduser character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 375 (class 1255 OID 119937)
-- Name: insert_counter(bigint, character varying, character varying, character varying, date, integer, timestamp without time zone, character varying, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.insert_counter(counterid bigint, countercode character varying, countername character varying, machinename character varying, counteryear date, branchid integer, createddate timestamp without time zone, createduser character varying, modifieddate timestamp without time zone, modifieduser character varying) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
DECLARE
    out_counterId BIGINT;
BEGIN
    INSERT INTO public.tbl_counter (
        "counterId",
        "counterCode",
        "counterName",
        "machineName",
        "counterYear",
        "branchId",
        "CreatedDate",
        "CreatedUser",
        "ModifiedDate",
        "ModifiedUser"
    )
    VALUES (
        counterId,
        counterCode,
        counterName,
        machineName,
        counterYear,
        branchId,
        CreatedDate,
        CreatedUser,
        ModifiedDate,
        ModifiedUser
    )

    RETURNING "counterId" INTO out_counterId;

    RETURN out_counterId;
END;
$$;


ALTER FUNCTION public.insert_counter(counterid bigint, countercode character varying, countername character varying, machinename character varying, counteryear date, branchid integer, createddate timestamp without time zone, createduser character varying, modifieddate timestamp without time zone, modifieduser character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 267 (class 1255 OID 119942)
-- Name: insert_counter_billno(bigint, integer, character varying, character varying, character varying, character varying, integer, timestamp without time zone, character varying, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.insert_counter_billno(counterbillid bigint, counterid integer, countercode character varying, lastbillno character varying, vouchertype character varying, lastinvoiceno character varying, branchid integer, createddate timestamp without time zone, createduser character varying, modifieddate timestamp without time zone, modifieduser character varying) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
DECLARE
    out_counterBillId BIGINT;
BEGIN
    INSERT INTO public."tbl_counterBillNo" (
        "counterBillId",
        "counterId",
        "counterCode",
        "lastBillNo",
        "voucherType",
        "lastInvoiceNo",
        "branchId",
        "CreatedDate",
        "CreatedUser",
        "ModifiedDate",
        "ModifiedUser"
    )
    VALUES (
        counterBillId,
        counterId,
        counterCode,
        lastBillNo,
        voucherType,
        lastInvoiceNo,
        branchId,
        CreatedDate,
        CreatedUser,
        ModifiedDate,
        ModifiedUser
    )

    RETURNING "counterBillId" INTO out_counterBillId;

    RETURN out_counterBillId;
END;
$$;


ALTER FUNCTION public.insert_counter_billno(counterbillid bigint, counterid integer, countercode character varying, lastbillno character varying, vouchertype character varying, lastinvoiceno character varying, branchid integer, createddate timestamp without time zone, createduser character varying, modifieddate timestamp without time zone, modifieduser character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 351 (class 1255 OID 45985)
-- Name: insert_group(bigint, character varying, timestamp without time zone, character varying, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.insert_group(group_id bigint, group_name character varying, createddate timestamp without time zone, createduser character varying, branchid integer) RETURNS TABLE(out_group_id bigint, message text)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_new_id bigint;
BEGIN
    -- Generate new ID if not provided
    IF group_id IS NULL THEN
        SELECT COALESCE(MAX(group_id), 0) + 1 INTO v_new_id FROM public.tbl_group;
    ELSE
        v_new_id := group_id;
    END IF;

    -- Insert into table
    INSERT INTO public.tbl_group (
        group_id,
        group_name,
        "CreatedDate",
        "CreatedUser",
        "branchId"
    )
    VALUES (
        v_new_id,
        group_name,
        CreatedDate,
        CreatedUser,
        branchId
    );

    -- Return success message
    RETURN QUERY
    SELECT v_new_id, 'Group inserted successfully'::text;
END;
$$;


ALTER FUNCTION public.insert_group(group_id bigint, group_name character varying, createddate timestamp without time zone, createduser character varying, branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 350 (class 1255 OID 119437)
-- Name: insert_group_printer(bigint, integer, character varying, text, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.insert_group_printer("groupPrinterId" bigint, "groupId" integer, "groupName" character varying, "printerName" text, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
DECLARE
    out_groupPrinterId BIGINT;
BEGIN
    INSERT INTO public.tbl_group_printers (
        "groupPrinterId",
        "groupId",
        "groupName",
        "printerName",
        "branchId",
        "CreatedDate",
        "CreatedUser"
    )
    VALUES (
        insert_group_printer."groupPrinterId",   -- use function parameter explicitly
        insert_group_printer."groupId",
        insert_group_printer."groupName",
        insert_group_printer."printerName",
        insert_group_printer."branchId",
        insert_group_printer."CreatedDate",
        insert_group_printer."CreatedUser"
    )
    RETURNING tbl_group_printers."groupPrinterId" INTO out_groupPrinterId;

    RETURN out_groupPrinterId;
END;
$$;


ALTER FUNCTION public.insert_group_printer("groupPrinterId" bigint, "groupId" integer, "groupName" character varying, "printerName" text, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 299 (class 1255 OID 119731)
-- Name: insert_ledger_posting(bigint, date, character varying, integer, integer, numeric, numeric, integer, text, character varying, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.insert_ledger_posting(ledgerpostingid bigint, ledger_date date, voucher_type character varying, voucherno integer, ledgerid integer, debit numeric, credit numeric, invoiceno integer, narration text, postingtype character varying, branchid integer, createddate timestamp without time zone, createduser character varying) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
DECLARE
    out_ledgerPostingId BIGINT;
BEGIN

    INSERT INTO public.tbl_ledgerposting(
        "ledgerPostingId",
        ledger_date,
        voucher_type,
        "voucherNo",
        "ledgerId",
        debit,
        credit,
        "InvoiceNo",
        "Narration",
        "PostingType",
        "branchId",
        "CreatedDate",
        "CreatedUser"
    )
    VALUES (
        ledgerPostingId,
        ledger_date,
        voucher_type,
        voucherNo,
        ledgerId,
        debit,
        credit,
        InvoiceNo,
        Narration,
        PostingType,
        branchId,
        CreatedDate,
        CreatedUser
    )

    RETURNING "ledgerPostingId" INTO out_ledgerPostingId;

    RETURN out_ledgerPostingId;
END;
$$;


ALTER FUNCTION public.insert_ledger_posting(ledgerpostingid bigint, ledger_date date, voucher_type character varying, voucherno integer, ledgerid integer, debit numeric, credit numeric, invoiceno integer, narration text, postingtype character varying, branchid integer, createddate timestamp without time zone, createduser character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 382 (class 1255 OID 120005)
-- Name: insert_merge_details(bigint, integer, integer, integer, timestamp without time zone, character varying, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.insert_merge_details(mergedetailsid bigint, mergeid integer, tableid integer, branchid integer, createddate timestamp without time zone, createduser character varying, modifieddate timestamp without time zone, modifieduser character varying) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
DECLARE
    out_mergeDetailsId BIGINT;
BEGIN
    INSERT INTO public.tbl_mergedetails(
        "mergeDetailsId",
        "mergeId",
        "tableId",
        "branchId",
        "CreatedDate",
        "CreatedUser",
        "ModifiedDate",
        "ModifiedUser"
    )
    VALUES (
        insert_merge_details.mergeDetailsId,
        insert_merge_details.mergeId,
        insert_merge_details.tableId,
        insert_merge_details.branchId,
        insert_merge_details.CreatedDate,
        insert_merge_details.CreatedUser,
        insert_merge_details.ModifiedDate,
        insert_merge_details.ModifiedUser
    )

    RETURNING "mergeDetailsId" INTO out_mergeDetailsId;

    RETURN out_mergeDetailsId;
END;
$$;


ALTER FUNCTION public.insert_merge_details(mergedetailsid bigint, mergeid integer, tableid integer, branchid integer, createddate timestamp without time zone, createduser character varying, modifieddate timestamp without time zone, modifieduser character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 357 (class 1255 OID 120000)
-- Name: insert_merge_master(bigint, integer, integer, integer, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.insert_merge_master(mergeid bigint, tableid integer, orderid integer, mergestatus integer, branchid integer, createddate timestamp without time zone, createduser character varying) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
DECLARE
    out_mergeId BIGINT;
BEGIN
    INSERT INTO public.tbl_mergemaster(
        "mergeId",
        "tableId",
        "orderId",
        mergeStatus,
        "branchId",
        "CreatedDate",
        "CreatedUser"
    )
    VALUES (
        mergeId,
        tableId,
        orderId,
        mergeStatus,
        branchId,
        CreatedDate,
        CreatedUser
    )

    RETURNING "mergeId" INTO out_mergeId;

    RETURN out_mergeId;
END;
$$;


ALTER FUNCTION public.insert_merge_master(mergeid bigint, tableid integer, orderid integer, mergestatus integer, branchid integer, createddate timestamp without time zone, createduser character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 300 (class 1255 OID 119965)
-- Name: insert_order_master(bigint, character varying, timestamp without time zone, time without time zone, integer, numeric, numeric, numeric, numeric, integer, numeric, integer, numeric, numeric, character varying, integer, integer, integer, integer, character varying, integer, timestamp without time zone, character varying, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.insert_order_master("OrderMasterId" bigint, "OrderNo" character varying, "OrderDate" timestamp without time zone, "OrderTime" time without time zone, "LedgerId" integer, "SubTotal" numeric, "DiscountAmount" numeric, "VatAmount" numeric, "GrandTotal" numeric, "CashLedgerId" integer, "CashAmount" numeric, "CardLedgerID" integer, "CardAmount" numeric, "creditAmount" numeric, "BillStatus" character varying, table_id integer, "userId" integer, "mergeStatus" integer, "mergeId" integer, "orderType" character varying, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
DECLARE
    out_OrderMasterId BIGINT;
BEGIN
    INSERT INTO public."tbl_ordermaster" (
        "OrderMasterId",
        "OrderNo",
        "OrderDate",
        "OrderTime",
        "LedgerId",
        "SubTotal",
        "DiscountAmount",
        "VatAmount",
        "GrandTotal",
        "CashLedgerId",
        "CashAmount",
        "CardLedgerID",
        "CardAmount",
        "creditAmount",
        "BillStatus",
        table_id,
        "userId",
        "mergeStatus",
        "mergeId",
        "orderType",
        "branchId",
        "CreatedDate",
        "CreatedUser",
        "ModifiedDate",
        "ModifiedUser"
    )
    VALUES (
        "OrderMasterId",
        "OrderNo",
        "OrderDate",
        "OrderTime",
        "LedgerId",
        "SubTotal",
        "DiscountAmount",
        "VatAmount",
        "GrandTotal",
        "CashLedgerId",
        "CashAmount",
        "CardLedgerID",
        "CardAmount",
        "creditAmount",
        "BillStatus",
        table_id,
        "userId",
        "mergeStatus",
        "mergeId",
        "orderType",
        "branchId",
        "CreatedDate",
        "CreatedUser",
        "ModifiedDate",
        "ModifiedUser"
    )

    RETURNING insert_order_master."OrderMasterId" INTO out_OrderMasterId;

    RETURN out_OrderMasterId;
END;
$$;


ALTER FUNCTION public.insert_order_master("OrderMasterId" bigint, "OrderNo" character varying, "OrderDate" timestamp without time zone, "OrderTime" time without time zone, "LedgerId" integer, "SubTotal" numeric, "DiscountAmount" numeric, "VatAmount" numeric, "GrandTotal" numeric, "CashLedgerId" integer, "CashAmount" numeric, "CardLedgerID" integer, "CardAmount" numeric, "creditAmount" numeric, "BillStatus" character varying, table_id integer, "userId" integer, "mergeStatus" integer, "mergeId" integer, "orderType" character varying, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 266 (class 1255 OID 119471)
-- Name: insert_printer_settings(bigint, character varying, character varying, character varying, character varying, integer, character varying, character varying, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.insert_printer_settings("printerSettingsId" bigint, "printType" character varying, "IpAddress_withPort" character varying, "mainPrinter" character varying, "kitchenPrinter" character varying, "KitchenPrintStatus" integer, "paperSize" character varying, "printFooterText" character varying, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
DECLARE
    out_printerSettingsId BIGINT;
BEGIN
    INSERT INTO public.tbl_printersettings (
        "printerSettingsId",
        "printType",
        "IpAddress_withPort",
        "mainPrinter",
        "kitchenPrinter",
        "KitchenPrintStatus",
        "paperSize",
        "printFooterText",
        "branchId",
        "CreatedDate",
        "CreatedUser"
    )
    VALUES (
        insert_printer_settings."printerSettingsId",
        insert_printer_settings."printType",
        insert_printer_settings."IpAddress_withPort",
        insert_printer_settings."mainPrinter",
        insert_printer_settings."kitchenPrinter",
        insert_printer_settings."KitchenPrintStatus",
        insert_printer_settings."paperSize",
        insert_printer_settings."printFooterText",
        insert_printer_settings."branchId",
        insert_printer_settings."CreatedDate",
        insert_printer_settings."CreatedUser"
    )
    RETURNING tbl_printersettings."printerSettingsId" INTO out_printerSettingsId;

    RETURN out_printerSettingsId;
END;
$$;


ALTER FUNCTION public.insert_printer_settings("printerSettingsId" bigint, "printType" character varying, "IpAddress_withPort" character varying, "mainPrinter" character varying, "kitchenPrinter" character varying, "KitchenPrintStatus" integer, "paperSize" character varying, "printFooterText" character varying, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 296 (class 1255 OID 53910)
-- Name: insert_product(character varying, character varying, character varying, integer, integer, integer, integer, numeric, character varying, integer, integer, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.insert_product(productcode character varying, productname character varying, productnamefl character varying, baseunitid integer, groupid integer, categoryid integer, vatid integer, purchaserate numeric, productimage character varying, isactive integer, branchid integer, descriptionstatus integer, createddate timestamp without time zone, createduser character varying) RETURNS TABLE(out_productcode character varying, message text)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_ProductCode VARCHAR;
BEGIN
    -- Generate new ID if not provided
    IF ProductCode IS NULL THEN
        SELECT COALESCE(MAX(ProductCode), 0) + 1 INTO v_ProductCode FROM public.tbl_product;
    ELSE
        v_ProductCode := ProductCode;
    END IF;


    INSERT INTO public.tbl_product (
        "ProductCode",
        "ProductName",
        "ProductNameFL",
        "BaseUnitId",
        "GroupId",
        "CategoryId",
        "VatId",
        "PurchaseRate",
        "ProductImage",
        "isActive",
        "branchId",
        "descriptionStatus",
        "CreatedDate",
        "CreatedUser"
    )
    VALUES (
        v_ProductCode,
        ProductName,
        ProductNameFL,
        BaseUnitId,
        GroupId,
        CategoryId,
        VatId,
        PurchaseRate,
        ProductImage,
        isActive,
        branchId,
        descriptionStatus,
        CreatedDate,
        CreatedUser
    );

    RETURN QUERY
    SELECT v_ProductCode, 'Product inserted successfully'::text;

END;
$$;


ALTER FUNCTION public.insert_product(productcode character varying, productname character varying, productnamefl character varying, baseunitid integer, groupid integer, categoryid integer, vatid integer, purchaserate numeric, productimage character varying, isactive integer, branchid integer, descriptionstatus integer, createddate timestamp without time zone, createduser character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 369 (class 1255 OID 119684)
-- Name: insert_sales_details(bigint, integer, character varying, character varying, integer, integer, numeric, numeric, numeric, numeric, integer, numeric, numeric, integer, timestamp without time zone, character varying, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.insert_sales_details(salesdetailsid bigint, salesmasterid integer, productcode character varying, productname character varying, qty integer, unitid integer, purchasecost numeric, salesrate numeric, excluderate numeric, subtotal numeric, vatid integer, vatamount numeric, totalamount numeric, branchid integer, createddate timestamp without time zone, createduser character varying, modifieddate timestamp without time zone, modifieduser character varying) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
DECLARE
    out_SalesDetailsId BIGINT;
BEGIN
    INSERT INTO public.tbl_salesdetails(
        "SalesDetailsId",
        "SalesMasterId",
        "ProductCode",
        "ProductName",
        "Qty",
        "UnitId",
        "PurchaseCost",
        "SalesRate",
        "ExcludeRate",
        "Subtotal",
        "VatId",
        "VatAmount",
        "TotalAmount",
        "branchId",
        "CreatedDate",
        "CreatedUser",
        "ModifiedDate",
        "ModifiedUser"
    )
    VALUES (
        SalesDetailsId,
        SalesMasterId,
        ProductCode,
        ProductName,
        Qty,
        UnitId,
        PurchaseCost,
        SalesRate,
        ExcludeRate,
        Subtotal,
        VatId,
        VatAmount,
        TotalAmount,
        branchId,
        CreatedDate,
        CreatedUser,
        ModifiedDate,
        ModifiedUser
    )
    RETURNING "SalesDetailsId" INTO out_SalesDetailsId;

    RETURN out_SalesDetailsId;
END;
$$;


ALTER FUNCTION public.insert_sales_details(salesdetailsid bigint, salesmasterid integer, productcode character varying, productname character varying, qty integer, unitid integer, purchasecost numeric, salesrate numeric, excluderate numeric, subtotal numeric, vatid integer, vatamount numeric, totalamount numeric, branchid integer, createddate timestamp without time zone, createduser character varying, modifieddate timestamp without time zone, modifieduser character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 283 (class 1255 OID 119878)
-- Name: insert_sales_master(bigint, character varying, date, character varying, integer, numeric, numeric, numeric, numeric, integer, numeric, integer, numeric, numeric, integer, integer, integer, integer, character varying, character varying, integer, timestamp without time zone, character varying, integer, integer, integer, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.insert_sales_master(salesmasterid bigint, invoiceno character varying, invoicedate date, invoicetime character varying, ledgerid integer, subtotal numeric, discountamount numeric, vatamount numeric, grandtotal numeric, cashledgerid integer, cashamount numeric, cardledgerid integer, cardamount numeric, creditamount numeric, table_id integer, supplierid integer, cashierid integer, ordermasterid integer, billstatus character varying, salestype character varying, billtokenno integer, createddate timestamp without time zone, createduser character varying, branchid integer, billno integer, counterid integer, counterinvoiceno character varying) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
DECLARE
    out_SalesMasterId BIGINT;
BEGIN
    INSERT INTO public.tbl_salesmaster(
        "SalesMasterId",
        "InvoiceNo",
        "InvoiceDate",
        "InvoiceTime",
        "LedgerId",
        "SubTotal",
        "DiscountAmount",
        "VatAmount",
        "GrandTotal",
        "CashLedgerId",
        "CashAmount",
        "CardLedgerID",
        "CardAmount",
        "creditAmount",
        table_id,
        "supplierId",
        "cashierId",
        "orderMasterId",
        "BillStatus",
        "salesType",
        "billTokenNo",
        "CreatedDate",
        "CreatedUser",
        "branchId",
		"billNo",
		"counterId",
		"CounterInvoiceNo"
    )
    VALUES (
        SalesMasterId,
        InvoiceNo,
        InvoiceDate,
        InvoiceTime,
        LedgerId,
        SubTotal,
        DiscountAmount,
        VatAmount,
        GrandTotal,
        CashLedgerId,
        CashAmount,
        CardLedgerID,
        CardAmount,
        creditAmount,
        table_id,
        supplierId,
        cashierId,
        orderMasterId,
        BillStatus,
        salesType,
        billTokenNo,
        CreatedDate,
        CreatedUser,
        branchId,
		billNo,
		counterId,
		CounterInvoiceNo
    )
 RETURNING "SalesMasterId" INTO out_SalesMasterId;

    RETURN out_SalesMasterId;
END;
$$;


ALTER FUNCTION public.insert_sales_master(salesmasterid bigint, invoiceno character varying, invoicedate date, invoicetime character varying, ledgerid integer, subtotal numeric, discountamount numeric, vatamount numeric, grandtotal numeric, cashledgerid integer, cashamount numeric, cardledgerid integer, cardamount numeric, creditamount numeric, table_id integer, supplierid integer, cashierid integer, ordermasterid integer, billstatus character varying, salestype character varying, billtokenno integer, createddate timestamp without time zone, createduser character varying, branchid integer, billno integer, counterid integer, counterinvoiceno character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 371 (class 1255 OID 119708)
-- Name: insert_stock_posting(bigint, date, character varying, integer, character varying, integer, integer, integer, integer, numeric, integer, numeric, integer, character varying, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.insert_stock_posting(stockpostingid bigint, stock_date date, voucher_type character varying, voucherno integer, productcode character varying, voucher_qty integer, voucher_unitid integer, inward_qty integer, outward_qty integer, rate numeric, unit_id integer, voucher_rate numeric, reference_no integer, reference_type character varying, branchid integer, createddate timestamp without time zone, createduser character varying) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
DECLARE
    out_stockPostingId BIGINT;
BEGIN
    INSERT INTO public.tbl_stockposting(
        "stockPostingId",
        stock_date,
        voucher_type,
        "voucherNo",
        "productCode",
        "Voucher_Qty",
        "Voucher_UnitId",
        "inward_Qty",
        "outward_Qty",
        rate,
        unit_id,
        voucher_rate,
        "reference_No",
        "reference_Type",
        "branchId",
        "CreatedDate",
        "CreatedUser"
    )
    VALUES (
        stockPostingId,
        stock_date,
        voucher_type,
        voucherNo,
        productCode,
        Voucher_Qty,
        Voucher_UnitId,
        inward_Qty,
        outward_Qty,
        rate,
        unit_id,
        voucher_rate,
        reference_No,
        reference_Type,
        branchId,
        CreatedDate,
        CreatedUser
    )
    RETURNING "stockPostingId" INTO out_stockPostingId;

    RETURN out_stockPostingId;
END;
$$;


ALTER FUNCTION public.insert_stock_posting(stockpostingid bigint, stock_date date, voucher_type character varying, voucherno integer, productcode character varying, voucher_qty integer, voucher_unitid integer, inward_qty integer, outward_qty integer, rate numeric, unit_id integer, voucher_rate numeric, reference_no integer, reference_type character varying, branchid integer, createddate timestamp without time zone, createduser character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 386 (class 1255 OID 119513)
-- Name: insert_table(bigint, character varying, integer, integer, character varying, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.insert_table(table_id bigint, table_number character varying, number_of_seat integer, status integer, table_group character varying, branchid integer, createddate timestamp without time zone, createduser character varying) RETURNS TABLE(message text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    INSERT INTO public.tbl_table(
        table_id,
        table_number,
        number_of_seat,
        status,
        table_group,
        "branchId",
        "CreatedDate",
        "CreatedUser"
    )
    VALUES (
        table_id,
        table_number,
        number_of_seat,
        status,
        table_group,
        branchId,
        CreatedDate,
        CreatedUser
    );

    RETURN QUERY SELECT 'Table inserted successfully'::TEXT AS message;
END;
$$;


ALTER FUNCTION public.insert_table(table_id bigint, table_number character varying, number_of_seat integer, status integer, table_group character varying, branchid integer, createddate timestamp without time zone, createduser character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 304 (class 1255 OID 119975)
-- Name: insert_takeawaydetails(bigint, integer, integer, timestamp without time zone, character varying, integer, character varying, text, integer, timestamp without time zone, character varying, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.insert_takeawaydetails("takeawayId" bigint, user_id integer, "orderId" integer, "OrderDate" timestamp without time zone, "customerName" character varying, address integer, "phoneNo" character varying, remarks text, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
DECLARE
    out_takeawayId BIGINT;
BEGIN
    INSERT INTO public."tbl_takeawaydetails" (
        "takeawayId",
        user_id,
        "orderId",
        "OrderDate",
        "customerName",
        address,
        "phoneNo",
        remarks,
        "branchId",
        "CreatedDate",
        "CreatedUser",
        "ModifiedDate",
        "ModifiedUser"
    )
    VALUES (
        "takeawayId",
        user_id,
        "orderId",
        "OrderDate",
        "customerName",
        address,
        "phoneNo",
        remarks,
        "branchId",
        "CreatedDate",
        "CreatedUser",
        "ModifiedDate",
        "ModifiedUser"
    )

    RETURNING insert_takeawaydetails."takeawayId" INTO out_takeawayId;

    RETURN out_takeawayId;
END;
$$;


ALTER FUNCTION public.insert_takeawaydetails("takeawayId" bigint, user_id integer, "orderId" integer, "OrderDate" timestamp without time zone, "customerName" character varying, address integer, "phoneNo" character varying, remarks text, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 349 (class 1255 OID 119968)
-- Name: insert_tokenwiseorder(bigint, integer, integer, integer, numeric, character varying, integer, integer, timestamp without time zone, character varying, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.insert_tokenwiseorder("tokenId" bigint, "OrderId" integer, "OrderNo" integer, "tokenNo" integer, grand_total numeric, "billStatus" character varying, "salesMasterId" integer, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
DECLARE
    out_tokenId BIGINT;
BEGIN
    INSERT INTO public."tbl_tokenwiseorder" (
        "tokenId",
        "OrderId",
        "OrderNo",
        "tokenNo",
        grand_total,
        "billStatus",
        "salesMasterId",
        "branchId",
        "CreatedDate",
        "CreatedUser",
        "ModifiedDate",
        "ModifiedUser"
    ) VALUES (
        "tokenId",
        "OrderId",
        "OrderNo",
        "tokenNo",
        grand_total,
        "billStatus",
        "salesMasterId",
        "branchId",
        "CreatedDate",
        "CreatedUser",
        "ModifiedDate",
        "ModifiedUser"
    )

    RETURNING insert_tokenwiseorder."tokenId" INTO out_tokenId;

    RETURN out_tokenId;
END;
$$;


ALTER FUNCTION public.insert_tokenwiseorder("tokenId" bigint, "OrderId" integer, "OrderNo" integer, "tokenNo" integer, grand_total numeric, "billStatus" character varying, "salesMasterId" integer, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 312 (class 1255 OID 119969)
-- Name: insert_tokenwiseorder_details(bigint, integer, integer, integer, character varying, character varying, text, integer, integer, numeric, numeric, numeric, numeric, integer, numeric, numeric, integer, timestamp without time zone, character varying, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.insert_tokenwiseorder_details("tokedetailsId" bigint, "tokenId" integer, "OrderId" integer, "tokenNo" integer, "ProductCode" character varying, "ProductName" character varying, "Product_description" text, "Qty" integer, "UnitId" integer, "PurchaseCost" numeric, "SalesRate" numeric, "ExcludeRate" numeric, "Subtotal" numeric, "VatId" integer, "VatAmount" numeric, "TotalAmount" numeric, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
DECLARE
    out_tokedetailsId BIGINT;
BEGIN
    INSERT INTO public."tbl_tokenwiseOrder_details" (
        "tokedetailsId",
        "tokenId",
        "OrderId",
        "tokenNo",
        "ProductCode",
        "ProductName",
        "Product_description",
        "Qty",
        "UnitId",
        "PurchaseCost",
        "SalesRate",
        "ExcludeRate",
        "Subtotal",
        "VatId",
        "VatAmount",
        "TotalAmount",
        "branchId",
        "CreatedDate",
        "CreatedUser",
        "ModifiedDate",
        "ModifiedUser"
    ) VALUES (
        "tokedetailsId",
        "tokenId",
        "OrderId",
        "tokenNo",
        "ProductCode",
        "ProductName",
        "Product_description",
        "Qty",
        "UnitId",
        "PurchaseCost",
        "SalesRate",
        "ExcludeRate",
        "Subtotal",
        "VatId",
        "VatAmount",
        "TotalAmount",
        "branchId",
        "CreatedDate",
        "CreatedUser",
        "ModifiedDate",
        "ModifiedUser"
    )

    RETURNING insert_tokenwiseorder_details."tokedetailsId" INTO out_tokedetailsId;

    RETURN out_tokedetailsId;
END;
$$;


ALTER FUNCTION public.insert_tokenwiseorder_details("tokedetailsId" bigint, "tokenId" integer, "OrderId" integer, "tokenNo" integer, "ProductCode" character varying, "ProductName" character varying, "Product_description" text, "Qty" integer, "UnitId" integer, "PurchaseCost" numeric, "SalesRate" numeric, "ExcludeRate" numeric, "Subtotal" numeric, "VatId" integer, "VatAmount" numeric, "TotalAmount" numeric, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 342 (class 1255 OID 45933)
-- Name: insert_unit(bigint, character varying, integer, timestamp without time zone, character varying, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.insert_unit(unit_id bigint, unit_name character varying, branchid integer, createddate timestamp without time zone, createduser character varying, modified_time timestamp without time zone, modified_user character varying) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_new_id BIGINT;
BEGIN
    -- Auto-generate new ID if not provided
    IF unit_id IS NULL THEN
        SELECT COALESCE(MAX(unit_id), 0) + 1 INTO v_new_id FROM public.tbl_unit;
    ELSE
        v_new_id := unit_id;
    END IF;

    -- Insert new record
    INSERT INTO public.tbl_unit (
        unit_id,
        unit_name,
        "branchId",
        "CreatedDate",
        "CreatedUser",
        modified_time,
        modified_user
    )
    VALUES (
        v_new_id,
        unit_name,
        branchid,
        createddate,
        createduser,
        modified_time,
        modified_user
    );

    -- Return the generated unit_id
    RETURN v_new_id;
END;
$$;


ALTER FUNCTION public.insert_unit(unit_id bigint, unit_name character varying, branchid integer, createddate timestamp without time zone, createduser character varying, modified_time timestamp without time zone, modified_user character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 331 (class 1255 OID 53938)
-- Name: insert_unit_conversion(bigint, character varying, integer, text, numeric, numeric, numeric, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.insert_unit_conversion(conversionid bigint, productcode character varying, unitid integer, barcode text, conversionrate numeric, mrp numeric, salesprice numeric, branchid integer, createddate timestamp without time zone, createduser character varying) RETURNS TABLE(out_conversionid bigint, message text)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_ConversionId BIGINT;
BEGIN
    -- Generate new ConversionId if not provided
    IF ConversionId IS NULL THEN
        SELECT COALESCE(MAX("ConversionId"), 0) + 1 INTO v_ConversionId FROM public.tbl_unitconversion;
    ELSE
        v_ConversionId := ConversionId;
    END IF;

    -- Insert into table
    INSERT INTO public.tbl_unitconversion (
        "ConversionId",
        "ProductCode",
        "UnitId",
        barcode,
        "conversionRate",
        "MRP",
        "SalesPrice",
        "branchId",
        "CreatedDate",
        "CreatedUser"
    )
    VALUES (
        v_ConversionId,
        ProductCode,
        UnitId,
        barcode,
        conversionRate,
        MRP,
        SalesPrice,
        branchId,
        CreatedDate,
        CreatedUser
    );

    RETURN QUERY
    SELECT v_ConversionId, 'Unit conversion inserted successfully'::text;

END;
$$;


ALTER FUNCTION public.insert_unit_conversion(conversionid bigint, productcode character varying, unitid integer, barcode text, conversionrate numeric, mrp numeric, salesprice numeric, branchid integer, createddate timestamp without time zone, createduser character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 294 (class 1255 OID 45964)
-- Name: insert_user(bigint, integer, character varying, character varying, integer, text, integer, timestamp without time zone, character varying, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.insert_user(id bigint, user_type integer, username character varying, password character varying, isactive integer, name text, branchid integer, createddate timestamp without time zone, createduser character varying, modifieddate timestamp without time zone, modifieduser character varying) RETURNS TABLE(out_user_id bigint, message text)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_new_id BIGINT;
BEGIN
    -- Auto-generate new ID if not provided
    IF id IS NULL THEN
        SELECT COALESCE(MAX(id), 0) + 1 INTO v_new_id FROM public.tbl_user;
    ELSE
        v_new_id := id;
    END IF;

    -- Insert record
    INSERT INTO public.tbl_user (
        id,
        "user_type",
        username,
        password,
        isactive,
        name,
        "branchId",
        "CreatedDate",
        "CreatedUser",
        "ModifiedDate",
        "ModifiedUser"
    ) VALUES (
        v_new_id,
        user_type,
        username,
        password,
        isactive,
        name,
        branchId,
        CreatedDate,
        CreatedUser,
        ModifiedDate,
        ModifiedUser
    );

    -- Return the new user ID and message
    RETURN QUERY
    SELECT v_new_id, 'User inserted successfully'::text;
END;
$$;


ALTER FUNCTION public.insert_user(id bigint, user_type integer, username character varying, password character varying, isactive integer, name text, branchid integer, createddate timestamp without time zone, createduser character varying, modifieddate timestamp without time zone, modifieduser character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 307 (class 1255 OID 53862)
-- Name: insert_vat(bigint, character varying, integer, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.insert_vat(vat_id bigint, vatname character varying, vatpercentage integer, branchid integer, createddate timestamp without time zone, createduser character varying) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
DECLARE
    new_id BIGINT;
BEGIN
    -- Generate next vat_id
    IF vat_id IS NULL THEN
        SELECT COALESCE(MAX(vat_id), 0) + 1 INTO new_id FROM public.tbl_vat;
    ELSE
        new_id := vat_id;
    END IF;

    -- Insert new record
    INSERT INTO public.tbl_vat(
        vat_id,
        "vatName",
        "vatPercentage",
        "branchId",
        "CreatedDate",
        "CreatedUser"
    )
    VALUES (
        new_id,
        vatName,
        vatPercentage,
        branchId,
        CreatedDate,
        CreatedUser
    );

    -- Return the new ID
    RETURN new_id;
END;
$$;


ALTER FUNCTION public.insert_vat(vat_id bigint, vatname character varying, vatpercentage integer, branchid integer, createddate timestamp without time zone, createduser character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 370 (class 1255 OID 119936)
-- Name: is_single_counter_active(); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.is_single_counter_active() RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_is_single_counter BOOLEAN := FALSE;
    v_counter_count INTEGER := 0;
BEGIN
    -- Fetch isSingleCounter from tbl_settings (take first row)
    SELECT "isSingleCounter"
    INTO v_is_single_counter
    FROM tbl_settings
    LIMIT 1;

    -- If settings value is NULL, treat as false
    v_is_single_counter := COALESCE(v_is_single_counter, FALSE);

    -- If setting is disabled, return 0
    IF NOT v_is_single_counter THEN
        RETURN 0;
    END IF;

    -- Count rows from tbl_counter
    SELECT COUNT(*) INTO v_counter_count
    FROM tbl_counter;

    -- Return 1 only if settings is TRUE AND counter table has > 0 rows
    IF v_is_single_counter AND v_counter_count > 0 THEN
        RETURN 1;
    END IF;

    RETURN 0;
END;
$$;


ALTER FUNCTION public.is_single_counter_active() OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 287 (class 1255 OID 119872)
-- Name: reset_sales_token(integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.reset_sales_token(branchid integer) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
BEGIN
    UPDATE tbl_salesbilltoken
    SET "billTokenNo" = 0
    WHERE "branchId" = branchId;

    IF FOUND THEN
        RETURN TRUE;   -- Reset successful
    ELSE
        RETURN FALSE;  -- No matching record found
    END IF;
END;
$$;


ALTER FUNCTION public.reset_sales_token(branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 281 (class 1255 OID 54262)
-- Name: update_account_ledger(bigint, character varying, character varying, integer, text, character varying, character varying, character varying, character varying, numeric, character varying, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.update_account_ledger(p_ledger_id bigint, p_ledger_code character varying, p_ledger_name character varying, p_accountgroupid integer, p_address text, p_mobile character varying, p_whatsapp character varying, p_email character varying, p_ledger_type character varying, p_opening_balance numeric, p_vat_no character varying, p_modifieddate timestamp without time zone, p_modifieduser character varying) RETURNS TABLE(out_ledger_id bigint, message text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    -- Perform update
    UPDATE public."tbl_accountledger"
    SET
        "ledger_code" = COALESCE(p_ledger_code, "ledger_code"),
        "ledger_name" = COALESCE(p_ledger_name, "ledger_name"),
        "accountgroupId" = COALESCE(p_accountgroupId, "accountgroupId"),
        "address" = COALESCE(p_address, "address"),
        "mobile" = COALESCE(p_mobile, "mobile"),
        "whatsapp" = COALESCE(p_whatsapp, "whatsapp"),
        "email" = COALESCE(p_email, "email"),
        "ledger_type" = COALESCE(p_ledger_type, "ledger_type"),
        "opening_balance" = COALESCE(p_opening_balance, "opening_balance"),
        "vat_no" = COALESCE(p_vat_no, "vat_no"),
        "ModifiedDate" = COALESCE(p_ModifiedDate, "ModifiedDate"),
        "ModifiedUser" = COALESCE(p_ModifiedUser, "ModifiedUser")
    WHERE "ledger_id" = p_ledger_id;

     IF NOT FOUND THEN
        RAISE EXCEPTION 'Ledger with ID % not found', p_ledger_id;
    END IF;

    RETURN QUERY SELECT p_ledger_id, 'Ledger updated successfully'::text;
END;
$$;


ALTER FUNCTION public.update_account_ledger(p_ledger_id bigint, p_ledger_code character varying, p_ledger_name character varying, p_accountgroupid integer, p_address text, p_mobile character varying, p_whatsapp character varying, p_email character varying, p_ledger_type character varying, p_opening_balance numeric, p_vat_no character varying, p_modifieddate timestamp without time zone, p_modifieduser character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 298 (class 1255 OID 119779)
-- Name: update_bill_status_in_order(integer, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.update_bill_status_in_order("OrderMasterId" integer, "BillStatus" character varying) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
    UPDATE public."tbl_ordermaster" AS o
    SET "BillStatus" = update_bill_status_in_order."BillStatus"
    WHERE o."OrderMasterId" = update_bill_status_in_order."OrderMasterId";

    RAISE NOTICE 'BillStatus updated to % for OrderMasterId: %', "BillStatus", "OrderMasterId";
END;
$$;


ALTER FUNCTION public.update_bill_status_in_order("OrderMasterId" integer, "BillStatus" character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 328 (class 1255 OID 119773)
-- Name: update_bill_status_in_sales_master(bigint, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.update_bill_status_in_sales_master("SalesMasterId" bigint, "BillStatus" character varying) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
    UPDATE public."tbl_salesmaster" AS o
    SET "BillStatus" = update_bill_status_in_sales_master."BillStatus"
    WHERE o."SalesMasterId" = update_bill_status_in_sales_master."SalesMasterId";

    RAISE NOTICE 'BillStatus updated to % for SalesMasterId: %', "BillStatus", "SalesMasterId";
END;
$$;


ALTER FUNCTION public.update_bill_status_in_sales_master("SalesMasterId" bigint, "BillStatus" character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 362 (class 1255 OID 54172)
-- Name: update_category(bigint, character varying, character varying, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.update_category(p_category_id bigint, p_category_name character varying, p_categoryimage character varying, p_branchid integer, p_modifieddate timestamp without time zone, p_modifieduser character varying) RETURNS TABLE(out_category_id bigint, message text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    -- Perform the update
    UPDATE public.tbl_category
    SET
        "category_name" = COALESCE(p_category_name, "category_name"),
        "CategoryImage" = COALESCE(p_CategoryImage, "CategoryImage"),
        "branchId" = COALESCE(p_branchid, "branchId"),
        "ModifiedDate" = COALESCE(p_ModifiedDate, "ModifiedDate"),
        "ModifiedUser" = COALESCE(p_ModifiedUser, "ModifiedUser")
    WHERE category_id = p_category_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Category with ID % not found', p_category_id;
    END IF;

    RETURN QUERY
    SELECT p_category_id, 'Category updated successfully'::TEXT;
END;
$$;


ALTER FUNCTION public.update_category(p_category_id bigint, p_category_name character varying, p_categoryimage character varying, p_branchid integer, p_modifieddate timestamp without time zone, p_modifieduser character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 366 (class 1255 OID 119917)
-- Name: update_counter_billno_by_voucher(integer, character varying, character varying, character varying, character varying, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.update_counter_billno_by_voucher(counterid integer, vouchertype character varying, createduser character varying, lastinvoiceno character varying, lastbillno character varying, branchid integer) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
BEGIN
    UPDATE public."tbl_counterBillNo"
    SET 
        "CreatedUser" = CreatedUser,
        "lastInvoiceNo" = lastInvoiceNo,
        "lastBillNo" = lastBillNo
    WHERE 
        "counterId" = counterId
        AND "voucherType" = voucherType
        AND "branchId" = branchId;

    IF FOUND THEN
        RETURN TRUE;  -- Update successful
    ELSE
        RETURN FALSE; -- No matching record found
    END IF;
END;
$$;


ALTER FUNCTION public.update_counter_billno_by_voucher(counterid integer, vouchertype character varying, createduser character varying, lastinvoiceno character varying, lastbillno character varying, branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 272 (class 1255 OID 54168)
-- Name: update_group(bigint, character varying, timestamp without time zone, character varying, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.update_group(p_group_id bigint, p_group_name character varying, p_modified_time timestamp without time zone, p_modified_user character varying, p_branchid integer) RETURNS TABLE(out_group_id bigint, message text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    -- Update record
    UPDATE public.tbl_group
    SET
        "group_name" = COALESCE(p_group_name, "group_name"),
        "branchId" = COALESCE(p_branchid, "branchId"),
        "modified_time" = COALESCE(p_modified_time, "modified_time"),
        "modified_user" = COALESCE(p_modified_user, "modified_user")

    WHERE "group_id" = p_group_id;

    -- If no rows affected, raise an error
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Group with ID % not found', p_group_id;
    END IF;

    -- Return confirmation
    RETURN QUERY
    SELECT p_group_id, 'Group updated successfully'::text;
END;
$$;


ALTER FUNCTION public.update_group(p_group_id bigint, p_group_name character varying, p_modified_time timestamp without time zone, p_modified_user character varying, p_branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 383 (class 1255 OID 119754)
-- Name: update_merged_table_status_bysale(integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.update_merged_table_status_bysale(ordermasterid integer) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
    UPDATE public."tbl_table"
    SET status = 0
    WHERE "table_id" IN (
        SELECT d."tableId"
        FROM public."tbl_mergedetails" d
        INNER JOIN public."tbl_mergemaster" m ON m."mergeId" = d."mergeId"
        INNER JOIN public."tbl_ordermaster" o ON o."OrderMasterId" = m."orderId"
        WHERE m."orderId" = orderMasterId
          AND o."mergeStatus" = 1
    );

    RAISE NOTICE 'Merged Table Status updated for orderMasterId: %', orderMasterId;
END;
$$;


ALTER FUNCTION public.update_merged_table_status_bysale(ordermasterid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 316 (class 1255 OID 119978)
-- Name: update_order_master(bigint, character varying, timestamp without time zone, time without time zone, integer, numeric, numeric, numeric, numeric, integer, numeric, integer, numeric, numeric, character varying, integer, integer, integer, integer, character varying, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.update_order_master(ordermasterid bigint, orderno character varying, orderdate timestamp without time zone, ordertime time without time zone, ledgerid integer, subtotal numeric, discountamount numeric, vatamount numeric, grandtotal numeric, cashledgerid integer, cashamount numeric, cardledgerid integer, cardamount numeric, creditamount numeric, billstatus character varying, table_id integer, userid integer, mergestatus integer, mergeid integer, ordertype character varying, branchid integer, modifieddate timestamp without time zone, modifieduser character varying) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
BEGIN
    UPDATE public."tbl_ordermaster"
    SET
        "OrderNo"        = OrderNo,
        "OrderDate"      = OrderDate,
        "OrderTime"      = OrderTime,
        "LedgerId"       = LedgerId,
        "SubTotal"       = SubTotal,
        "DiscountAmount" = DiscountAmount,
        "VatAmount"      = VatAmount,
        "GrandTotal"     = GrandTotal,
        "CashLedgerId"   = CashLedgerId,
        "CashAmount"     = CashAmount,
        "CardLedgerID"   = CardLedgerID,
        "CardAmount"     = CardAmount,
        "creditAmount"   = creditAmount,
        "BillStatus"     = BillStatus,
        table_id         = table_id,
        "userId"         = userId,
        "mergeStatus"    = mergeStatus,
        "mergeId"        = mergeId,
        "orderType"      = orderType,
        "branchId"       = branchId,
        "ModifiedDate"   = ModifiedDate,
        "ModifiedUser"   = ModifiedUser
    WHERE update_order_master."OrderMasterId" = OrderMasterId;

    RETURN FOUND;
END;
$$;


ALTER FUNCTION public.update_order_master(ordermasterid bigint, orderno character varying, orderdate timestamp without time zone, ordertime time without time zone, ledgerid integer, subtotal numeric, discountamount numeric, vatamount numeric, grandtotal numeric, cashledgerid integer, cashamount numeric, cardledgerid integer, cardamount numeric, creditamount numeric, billstatus character varying, table_id integer, userid integer, mergestatus integer, mergeid integer, ordertype character varying, branchid integer, modifieddate timestamp without time zone, modifieduser character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 261 (class 1255 OID 119997)
-- Name: update_order_master_by_move(bigint, integer, integer, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.update_order_master_by_move(ordermasterid bigint, table_id integer, userid integer, branchid integer) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
BEGIN
    UPDATE public."tbl_ordermaster"
    SET
        "table_id" = update_order_master_by_move.table_id,
        "ModifiedUser" = update_order_master_by_move.userId
    WHERE "OrderMasterId" = OrderMasterId
      AND branchId = branchId;

    IF FOUND THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;


ALTER FUNCTION public.update_order_master_by_move(ordermasterid bigint, table_id integer, userid integer, branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 286 (class 1255 OID 120004)
-- Name: update_order_merge_status(bigint, integer, integer, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.update_order_merge_status(ordermasterid bigint, mergeid integer, mergestatus integer, branchid integer) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
BEGIN
    UPDATE public.tbl_ordermaster
    SET
        "mergeStatus" = mergeStatus,
        "mergeId" = mergeId
    WHERE "OrderMasterId" = OrderMasterId
	AND "branchId" = branchId;

    IF FOUND THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;


ALTER FUNCTION public.update_order_merge_status(ordermasterid bigint, mergeid integer, mergestatus integer, branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 359 (class 1255 OID 53939)
-- Name: update_product(character varying, character varying, character varying, integer, integer, integer, integer, numeric, character varying, integer, integer, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.update_product(productcode character varying, productname character varying, productnamefl character varying, baseunitid integer, groupid integer, categoryid integer, vatid integer, purchaserate numeric, productimage character varying, isactive integer, branchid integer, descriptionstatus integer, modifieddate timestamp without time zone, modifieduser character varying) RETURNS TABLE(out_productcode character varying, message text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    UPDATE public.tbl_product
    SET 
        "ProductName" = ProductName,
        "ProductNameFL" = ProductNameFL,
        "BaseUnitId" = BaseUnitId,
        "GroupId" = GroupId,
        "CategoryId" = CategoryId,
        "VatId" = VatId,
        "PurchaseRate" = PurchaseRate,
        "ProductImage" = ProductImage,
        "isActive" = isActive,
        "branchId" = branchId,
        "descriptionStatus" = descriptionStatus,
        "ModifiedDate" = ModifiedDate,
        "ModifiedUser" = ModifiedUser
    WHERE "ProductCode" = ProductCode;

    IF FOUND THEN
        RETURN QUERY SELECT ProductCode, 'Product updated successfully'::TEXT;
    ELSE
        RETURN QUERY SELECT ProductCode, 'No product found to update'::TEXT;
    END IF;
END;
$$;


ALTER FUNCTION public.update_product(productcode character varying, productname character varying, productnamefl character varying, baseunitid integer, groupid integer, categoryid integer, vatid integer, purchaserate numeric, productimage character varying, isactive integer, branchid integer, descriptionstatus integer, modifieddate timestamp without time zone, modifieduser character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 339 (class 1255 OID 119747)
-- Name: update_sales_master(bigint, character varying, date, time without time zone, integer, numeric, numeric, numeric, numeric, integer, numeric, integer, numeric, numeric, integer, integer, integer, integer, character varying, character varying, integer, timestamp without time zone, character varying, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.update_sales_master(salesmasterid bigint, invoiceno character varying, invoicedate date, invoicetime time without time zone, ledgerid integer, subtotal numeric, discountamount numeric, vatamount numeric, grandtotal numeric, cashledgerid integer, cashamount numeric, cardledgerid integer, cardamount numeric, creditamount numeric, tableid integer, supplierid integer, cashierid integer, ordermasterid integer, billstatus character varying, salestype character varying, billtokenno integer, modifieddate timestamp without time zone, modifieduser character varying, branchid integer) RETURNS TABLE(out_salesmasterid bigint, message text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    UPDATE public."tbl_salesmaster"
    SET
        "InvoiceNo" = InvoiceNo,
        "InvoiceDate" = InvoiceDate,
        "InvoiceTime" = InvoiceTime,
        "LedgerId" = LedgerId,
        "SubTotal" = SubTotal,
        "DiscountAmount" = DiscountAmount,
        "VatAmount" = VatAmount,
        "GrandTotal" = GrandTotal,
        "CashLedgerId" = CashLedgerId,
        "CashAmount" = CashAmount,
        "CardLedgerID" = CardLedgerID,
        "CardAmount" = CardAmount,
        "creditAmount" = CreditAmount,
        "table_id" = TableId,
        "supplierId" = SupplierId,
        "cashierId" = CashierId,
        "orderMasterId" = OrderMasterId,
        "BillStatus" = BillStatus,
        "salesType" = SalesType,
        "billTokenNo" = BillTokenNo,
        "ModifiedDate" = ModifiedDate,
        "ModifiedUser" = ModifiedUser,
        "branchId" = BranchId
    WHERE "SalesMasterId" = SalesMasterId;

    RETURN QUERY
    SELECT SalesMasterId AS "out_SalesMasterId",
           'Sales updated successfully'::TEXT AS "message";
END;
$$;


ALTER FUNCTION public.update_sales_master(salesmasterid bigint, invoiceno character varying, invoicedate date, invoicetime time without time zone, ledgerid integer, subtotal numeric, discountamount numeric, vatamount numeric, grandtotal numeric, cashledgerid integer, cashamount numeric, cardledgerid integer, cardamount numeric, creditamount numeric, tableid integer, supplierid integer, cashierid integer, ordermasterid integer, billstatus character varying, salestype character varying, billtokenno integer, modifieddate timestamp without time zone, modifieduser character varying, branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 335 (class 1255 OID 119870)
-- Name: update_sales_token_no(integer, bigint, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.update_sales_token_no(billtokenno integer, salesmasterid bigint, branchid integer) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
BEGIN
    UPDATE tbl_salesmaster
    SET "billTokenNo" = billTokenNo
    WHERE "SalesMasterId" = SalesMasterId
      AND "branchId" = branchId;

    IF FOUND THEN
        RETURN TRUE;  -- Successfully updated
    ELSE
        RETURN FALSE; -- No record matched
    END IF;
END;
$$;


ALTER FUNCTION public.update_sales_token_no(billtokenno integer, salesmasterid bigint, branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 361 (class 1255 OID 119494)
-- Name: update_salesbilltoken(integer, character varying, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.update_salesbilltoken(branchid integer, billtokenno character varying, modifieddate timestamp without time zone, modifieduser character varying) RETURNS text
    LANGUAGE plpgsql
    AS $$
DECLARE
    rows_updated INTEGER;
BEGIN
    UPDATE public.tbl_salesbilltoken
    SET
        "billTokenNo" = billTokenNo,
        "ModifiedDate" = ModifiedDate,
        "ModifiedUser" = ModifiedUser
    WHERE "branchId" = branchId;

    GET DIAGNOSTICS rows_updated = ROW_COUNT;

    IF rows_updated > 0 THEN
        RETURN 'Bill token updated successfully';
    ELSE
        RETURN 'No record found for the given branchId';
    END IF;
END;
$$;


ALTER FUNCTION public.update_salesbilltoken(branchid integer, billtokenno character varying, modifieddate timestamp without time zone, modifieduser character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 262 (class 1255 OID 119935)
-- Name: update_settings(bigint, integer, integer, integer, character varying, integer, integer, character varying, integer, integer, integer, integer, integer, integer, timestamp without time zone, character varying, boolean); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.update_settings(settings_id bigint, cash_ledger_id integer, card_ledger_id integer, bank_ledger_id integer, default_ledger character varying, auto_sync integer, manual_sync integer, sync_duration character varying, isdirectsale integer, isorderandsale integer, iskot integer, istable_setup integer, issalesrate_editable integer, branchid integer, modifieddate timestamp without time zone, modifieduser character varying, issinglecounter boolean) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
BEGIN
    UPDATE public."tbl_settings" AS s
    SET
        cash_ledger_id = update_settings.cash_ledger_id,
        card_ledger_id = update_settings.card_ledger_id,
        bank_ledger_id = update_settings.bank_ledger_id,
        default_ledger = update_settings.default_ledger,
        auto_sync = update_settings.auto_sync,
        manual_sync = update_settings.manual_sync,
        sync_duration = update_settings.sync_duration,
        "isDirectSale" = update_settings.isDirectSale,
        "isOrderAndSale" = update_settings.isOrderAndSale,
        "isKOT" = update_settings.isKOT,
        "isTable_setup" = update_settings.isTable_setup,
        "isSalesrate_editable" = update_settings.isSalesrate_editable,
        "branchId" = update_settings.branchId,
        "ModifiedDate" = update_settings.ModifiedDate,
        "ModifiedUser" = update_settings.ModifiedUser,
        "isSingleCounter" = update_settings.isSingleCounter
    WHERE s."settings_id" = update_settings.settings_id;

    RETURN update_settings.settings_id;
END;
$$;


ALTER FUNCTION public.update_settings(settings_id bigint, cash_ledger_id integer, card_ledger_id integer, bank_ledger_id integer, default_ledger character varying, auto_sync integer, manual_sync integer, sync_duration character varying, isdirectsale integer, isorderandsale integer, iskot integer, istable_setup integer, issalesrate_editable integer, branchid integer, modifieddate timestamp without time zone, modifieduser character varying, issinglecounter boolean) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 278 (class 1255 OID 119514)
-- Name: update_table(bigint, character varying, integer, integer, character varying, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.update_table(table_id bigint, table_number character varying, number_of_seat integer, status integer, table_group character varying, branchid integer, modifieddate timestamp without time zone, modifieduser character varying) RETURNS TABLE(out_table_id bigint, message text)
    LANGUAGE plpgsql
    AS $$
DECLARE
    _table_id        ALIAS FOR table_id;
    _table_number    ALIAS FOR table_number;
    _number_of_seat  ALIAS FOR number_of_seat;
    _status          ALIAS FOR status;
    _table_group     ALIAS FOR table_group;
    _branchId        ALIAS FOR branchId;
    _ModifiedDate    ALIAS FOR ModifiedDate;
    _ModifiedUser    ALIAS FOR ModifiedUser;
BEGIN
    UPDATE public."tbl_table" AS t
    SET
        table_number   = _table_number,
        number_of_seat = _number_of_seat,
        status         = _status,
        table_group    = _table_group,
        "branchId"     = _branchId,
        "ModifiedDate" = _ModifiedDate,
        "ModifiedUser" = _ModifiedUser
    WHERE t."table_id" = _table_id;

    RETURN QUERY
    SELECT _table_id AS out_table_id,
           'Table updated successfully'::TEXT AS message;
END;
$$;


ALTER FUNCTION public.update_table(table_id bigint, table_number character varying, number_of_seat integer, status integer, table_group character varying, branchid integer, modifieddate timestamp without time zone, modifieduser character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 315 (class 1255 OID 119998)
-- Name: update_table_status(integer, integer, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.update_table_status(table_id integer, status integer, branchid integer) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
    UPDATE public."tbl_table" AS t
    SET status = update_table_status.status
    WHERE t."table_id" = update_table_status.table_id
	AND t."branchId" = update_table_status.branchId;

    RAISE NOTICE 'Table status updated to 0 for table_id: %', table_id;
END;
$$;


ALTER FUNCTION public.update_table_status(table_id integer, status integer, branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 340 (class 1255 OID 119867)
-- Name: update_token_no(character varying, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.update_token_no(billtokenno character varying, branchid integer) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
BEGIN
    UPDATE tbl_salesbilltoken
    SET "billTokenNo" = billTokenNo
    WHERE "branchId" = branchId;

    IF FOUND THEN
        RETURN TRUE;   -- Update successful
    ELSE
        RETURN FALSE;  -- No record matched
    END IF;
END;
$$;


ALTER FUNCTION public.update_token_no(billtokenno character varying, branchid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 360 (class 1255 OID 119806)
-- Name: update_tokenwise_order_bill_status(integer, character varying, integer); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.update_tokenwise_order_bill_status(ordermasterid integer, billstatus character varying, salesmasterid integer) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
DECLARE
    updated_count INTEGER;
BEGIN
    UPDATE public."tbl_tokenwiseorder"
    SET 
        "billStatus" = BillStatus,
        "salesMasterId" = SalesMasterId
    WHERE "OrderId" = orderMasterId;

    GET DIAGNOSTICS updated_count = ROW_COUNT;

    IF updated_count > 0 THEN
        RAISE NOTICE 'Updated billStatus = %, SalesMasterId = % for OrderId = %', 
            BillStatus, SalesMasterId, orderMasterId;
        RETURN TRUE;
    ELSE
        RAISE NOTICE 'No rows updated for OrderId = %', orderMasterId;
        RETURN FALSE;
    END IF;
END;
$$;


ALTER FUNCTION public.update_tokenwise_order_bill_status(ordermasterid integer, billstatus character varying, salesmasterid integer) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 363 (class 1255 OID 54166)
-- Name: update_unit(bigint, character varying, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.update_unit(p_unit_id bigint, p_unit_name character varying DEFAULT NULL::character varying, p_branchid integer DEFAULT NULL::integer, p_modified_time timestamp without time zone DEFAULT NULL::timestamp without time zone, p_modified_user character varying DEFAULT NULL::character varying) RETURNS TABLE(out_unit_id bigint, out_unit_name character varying, out_branchid integer, out_modified_time timestamp without time zone, out_modified_user character varying, message text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    UPDATE public."tbl_unit"
    SET
        "unit_name" = COALESCE(p_unit_name, "unit_name"),
        "branchId" = COALESCE(p_branchid, "branchId"),
        "modified_time" = COALESCE(p_modified_time, "modified_time"),
        "modified_user" = COALESCE(p_modified_user, "modified_user")
    WHERE "unit_id" = p_unit_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Unit with ID % not found', p_unit_id;
    END IF;

    RETURN QUERY
    SELECT 
        u."unit_id",
        u."unit_name",
        u."branchId",
        u."modified_time",
        u."modified_user",
        'Unit updated successfully'::TEXT
    FROM public."tbl_unit" u
    WHERE u."unit_id" = p_unit_id;
END;
$$;


ALTER FUNCTION public.update_unit(p_unit_id bigint, p_unit_name character varying, p_branchid integer, p_modified_time timestamp without time zone, p_modified_user character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 310 (class 1255 OID 54170)
-- Name: update_vat(bigint, character varying, integer, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.update_vat(p_vat_id bigint, p_vatname character varying, p_vatpercentage integer, p_branchid integer, p_modifieddate timestamp without time zone, p_modifieduser character varying) RETURNS TABLE(out_vat_id bigint, message text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    UPDATE public.tbl_vat
    SET
        "vatName" = COALESCE(p_vatName, "vatName"),
        "vatPercentage" = COALESCE(p_vatPercentage, "vatPercentage"),
        "branchId" = COALESCE(p_branchid, "branchId"),
        "ModifiedDate" = COALESCE(p_ModifiedDate, "ModifiedDate"),
        "ModifiedUser" = COALESCE(p_ModifiedUser, "ModifiedUser")
    WHERE "vat_id" = p_vat_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Vat with ID % not found', p_vat_id;
    END IF;

    RETURN QUERY
    SELECT p_vat_id, 'Vat updated successfully'::TEXT;
END;
$$;


ALTER FUNCTION public.update_vat(p_vat_id bigint, p_vatname character varying, p_vatpercentage integer, p_branchid integer, p_modifieddate timestamp without time zone, p_modifieduser character varying) OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 233 (class 1259 OID 45878)
-- Name: cache; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.cache (
    key character varying(255) NOT NULL,
    value text NOT NULL,
    expiration integer NOT NULL
);


ALTER TABLE public.cache OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 234 (class 1259 OID 45885)
-- Name: cache_locks; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.cache_locks (
    key character varying(255) NOT NULL,
    owner character varying(255) NOT NULL,
    expiration integer NOT NULL
);


ALTER TABLE public.cache_locks OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 220 (class 1259 OID 45800)
-- Name: failed_jobs; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.failed_jobs (
    id bigint NOT NULL,
    uuid character varying(255) NOT NULL,
    connection text NOT NULL,
    queue text NOT NULL,
    payload text NOT NULL,
    exception text NOT NULL,
    failed_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.failed_jobs OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 221 (class 1259 OID 45806)
-- Name: failed_jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE SEQUENCE public.failed_jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.failed_jobs_id_seq OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 5337 (class 0 OID 0)
-- Dependencies: 221
-- Name: failed_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER SEQUENCE public.failed_jobs_id_seq OWNED BY public.failed_jobs.id;


--
-- TOC entry 222 (class 1259 OID 45812)
-- Name: job_batches; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.job_batches (
    id character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    total_jobs integer NOT NULL,
    pending_jobs integer NOT NULL,
    failed_jobs integer NOT NULL,
    failed_job_ids text NOT NULL,
    options text,
    cancelled_at integer,
    created_at integer NOT NULL,
    finished_at integer
);


ALTER TABLE public.job_batches OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 223 (class 1259 OID 45819)
-- Name: jobs; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.jobs (
    id bigint NOT NULL,
    queue character varying(255) NOT NULL,
    payload text NOT NULL,
    attempts smallint NOT NULL,
    reserved_at integer,
    available_at integer NOT NULL,
    created_at integer NOT NULL
);


ALTER TABLE public.jobs OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 224 (class 1259 OID 45824)
-- Name: jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE SEQUENCE public.jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.jobs_id_seq OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 5338 (class 0 OID 0)
-- Dependencies: 224
-- Name: jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER SEQUENCE public.jobs_id_seq OWNED BY public.jobs.id;


--
-- TOC entry 225 (class 1259 OID 45829)
-- Name: migrations; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    migration character varying(255) NOT NULL,
    batch integer NOT NULL
);


ALTER TABLE public.migrations OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 226 (class 1259 OID 45832)
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE SEQUENCE public.migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.migrations_id_seq OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 5339 (class 0 OID 0)
-- Dependencies: 226
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- TOC entry 227 (class 1259 OID 45836)
-- Name: password_reset_tokens; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.password_reset_tokens (
    email character varying(255) NOT NULL,
    token character varying(255) NOT NULL,
    created_at timestamp(0) without time zone
);


ALTER TABLE public.password_reset_tokens OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 228 (class 1259 OID 45843)
-- Name: personal_access_tokens; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.personal_access_tokens (
    id bigint NOT NULL,
    tokenable_type character varying(255) NOT NULL,
    tokenable_id bigint NOT NULL,
    name text NOT NULL,
    token character varying(64) NOT NULL,
    abilities text,
    last_used_at timestamp(0) without time zone,
    expires_at timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.personal_access_tokens OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 229 (class 1259 OID 45848)
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE SEQUENCE public.personal_access_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.personal_access_tokens_id_seq OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 5340 (class 0 OID 0)
-- Dependencies: 229
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER SEQUENCE public.personal_access_tokens_id_seq OWNED BY public.personal_access_tokens.id;


--
-- TOC entry 230 (class 1259 OID 45857)
-- Name: sessions; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.sessions (
    id character varying(255) NOT NULL,
    user_id bigint,
    ip_address character varying(45),
    user_agent text,
    payload text NOT NULL,
    last_activity integer NOT NULL
);


ALTER TABLE public.sessions OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 218 (class 1259 OID 45667)
-- Name: tbl_Branch; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public."tbl_Branch" (
    "branchId" bigint NOT NULL,
    "branchName" character varying(255),
    "branchNameFL" character varying(255),
    "Address1" text,
    "Address2" text,
    "Address3" text,
    phone character varying(255),
    email character varying(255),
    "Web" character varying(255),
    "currencyId" integer,
    "SerialNumber" character varying(255),
    "VATNumber" text,
    "VatEnable" integer,
    "VatType" character varying(255),
    "isVatincluded" integer,
    "ExpiryDate" timestamp without time zone,
    branch_logo character varying(255),
    sale integer,
    receipt integer,
    payment integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    "ModifiedDate" timestamp without time zone,
    "ModifiedUser" character varying(100)
);


ALTER TABLE public."tbl_Branch" OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 244 (class 1259 OID 54194)
-- Name: tbl_accountledger; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_accountledger (
    ledger_id bigint NOT NULL,
    ledger_code character varying(255),
    ledger_name character varying(255),
    "accountgroupId" integer,
    address text,
    mobile character varying(255),
    whatsapp character varying(255),
    email character varying(100),
    ledger_type character varying(100),
    opening_balance numeric(18,2),
    vat_no character varying(255),
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    "ModifiedDate" timestamp without time zone,
    "ModifiedUser" character varying(100)
);


ALTER TABLE public.tbl_accountledger OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 237 (class 1259 OID 53822)
-- Name: tbl_category; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_category (
    category_id bigint NOT NULL,
    category_name character varying(255),
    "CategoryImage" character varying(255),
    "branchId" integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    "ModifiedDate" timestamp without time zone,
    "ModifiedUser" character varying(100)
);


ALTER TABLE public.tbl_category OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 236 (class 1259 OID 45968)
-- Name: tbl_group; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_group (
    group_id bigint NOT NULL,
    group_name character varying(255),
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    modified_time timestamp without time zone,
    modified_user character varying(100),
    "branchId" integer
);


ALTER TABLE public.tbl_group OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 247 (class 1259 OID 119422)
-- Name: tbl_group_printers; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_group_printers (
    "groupPrinterId" bigint NOT NULL,
    "groupId" integer,
    "groupName" character varying(255),
    "printerName" text,
    "branchId" integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    "ModifiedDate" timestamp without time zone,
    "ModifiedUser" character varying(100)
);


ALTER TABLE public.tbl_group_printers OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 256 (class 1259 OID 119710)
-- Name: tbl_ledgerposting; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_ledgerposting (
    "ledgerPostingId" bigint NOT NULL,
    ledger_date date,
    voucher_type character varying(255),
    "voucherNo" integer,
    "ledgerId" integer,
    debit numeric(18,2),
    credit numeric(18,2),
    "InvoiceNo" integer,
    "Narration" text,
    "PostingType" character varying(255),
    "branchId" integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100)
);


ALTER TABLE public.tbl_ledgerposting OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 251 (class 1259 OID 119520)
-- Name: tbl_mergedetails; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_mergedetails (
    "mergeDetailsId" bigint NOT NULL,
    "mergeId" integer,
    "tableId" integer,
    "branchId" integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    "ModifiedDate" timestamp without time zone,
    "ModifiedUser" character varying(100)
);


ALTER TABLE public.tbl_mergedetails OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 252 (class 1259 OID 119527)
-- Name: tbl_mergemaster; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_mergemaster (
    "mergeId" bigint NOT NULL,
    "tableId" integer,
    "orderId" integer,
    mergestatus integer,
    "branchId" integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    "ModifiedDate" timestamp without time zone,
    "ModifiedUser" character varying(100)
);


ALTER TABLE public.tbl_mergemaster OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 253 (class 1259 OID 119532)
-- Name: tbl_ordermaster; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_ordermaster (
    "OrderMasterId" bigint NOT NULL,
    "OrderNo" character varying(50),
    "OrderDate" timestamp without time zone,
    "OrderTime" time without time zone,
    "LedgerId" integer,
    "SubTotal" numeric(18,2),
    "DiscountAmount" numeric(18,2),
    "VatAmount" numeric(18,2),
    "GrandTotal" numeric(18,2),
    "CashLedgerId" integer,
    "CashAmount" numeric(18,2),
    "CardLedgerID" integer,
    "CardAmount" numeric(18,2),
    "creditAmount" numeric(18,2),
    "BillStatus" character varying(200),
    table_id integer,
    "userId" integer,
    "mergeStatus" integer,
    "mergeId" integer,
    "orderType" character varying(255),
    "branchId" integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    "ModifiedDate" timestamp without time zone,
    "ModifiedUser" character varying(100)
);


ALTER TABLE public.tbl_ordermaster OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 245 (class 1259 OID 54211)
-- Name: tbl_paymentvoucher; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_paymentvoucher (
    "paymentMasterId" bigint NOT NULL,
    "PaymentNo" character varying(255),
    "PaymentDate" date,
    "CashBankLedgerId" integer,
    "LedgerId" integer,
    ledger_type character varying(255),
    "Amount" numeric(18,2),
    "Narration" text,
    "branchId" integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    "ModifiedDate" timestamp without time zone,
    "ModifiedUser" character varying(100)
);


ALTER TABLE public.tbl_paymentvoucher OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 248 (class 1259 OID 119457)
-- Name: tbl_printersettings; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_printersettings (
    "printerSettingsId" bigint NOT NULL,
    "printType" character varying(255),
    "IpAddress_withPort" character varying(255),
    "mainPrinter" character varying(255),
    "kitchenPrinter" character varying(255),
    "KitchenPrintStatus" integer,
    "paperSize" character varying(255),
    "printFooterText" character varying,
    "branchId" integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(255),
    "ModifiedDate" timestamp without time zone,
    "ModifiedUser" character varying(255)
);


ALTER TABLE public.tbl_printersettings OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 239 (class 1259 OID 53865)
-- Name: tbl_product; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_product (
    "ProductCode" character varying(255) NOT NULL,
    "ProductName" character varying(255),
    "ProductNameFL" character varying(255),
    "BaseUnitId" integer,
    "GroupId" integer,
    "CategoryId" integer,
    "VatId" integer,
    "PurchaseRate" numeric(18,2),
    "ProductImage" character varying(255),
    "isActive" integer,
    "branchId" integer,
    "descriptionStatus" integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    "ModifiedDate" timestamp without time zone,
    "ModifiedUser" character varying(100)
);


ALTER TABLE public.tbl_product OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 249 (class 1259 OID 119474)
-- Name: tbl_salesbilltoken; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_salesbilltoken (
    "billTokenId" bigint NOT NULL,
    "billDate" date,
    "billTokenNo" character varying(255),
    "userId" integer,
    "branchId" integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    "ModifiedDate" timestamp without time zone,
    "ModifiedUser" character varying(100)
);


ALTER TABLE public.tbl_salesbilltoken OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 242 (class 1259 OID 54101)
-- Name: tbl_salesdetails; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_salesdetails (
    "SalesDetailsId" bigint NOT NULL,
    "SalesMasterId" integer,
    "ProductCode" character varying(255),
    "ProductName" character varying(255),
    "Qty" integer,
    "UnitId" integer,
    "PurchaseCost" numeric(18,2),
    "SalesRate" numeric(18,2),
    "ExcludeRate" numeric(18,2),
    "Subtotal" numeric(18,2),
    "VatId" integer,
    "VatAmount" numeric(18,2),
    "TotalAmount" numeric(18,2),
    "branchId" integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    "ModifiedDate" timestamp without time zone,
    "ModifiedUser" character varying(100)
);


ALTER TABLE public.tbl_salesdetails OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 241 (class 1259 OID 54079)
-- Name: tbl_salesmaster; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_salesmaster (
    "SalesMasterId" bigint NOT NULL,
    "InvoiceNo" character varying(255),
    "InvoiceDate" date,
    "InvoiceTime" character varying,
    "LedgerId" integer,
    "SubTotal" numeric(18,2),
    "DiscountAmount" numeric(18,2),
    "VatAmount" numeric(18,2),
    "GrandTotal" numeric(18,2),
    "CashLedgerId" integer,
    "CashAmount" numeric(18,2),
    "CardLedgerID" integer,
    "CardAmount" numeric(18,2),
    "creditAmount" numeric(18,2),
    table_id integer,
    "supplierId" integer,
    "cashierId" integer,
    "orderMasterId" integer,
    "BillStatus" character varying(255),
    "salesType" character varying(255),
    "billTokenNo" integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    "ModifiedDate" timestamp without time zone,
    "ModifiedUser" character varying(100),
    "branchId" integer,
    "billNo" integer,
    "counterId" integer,
    "CounterInvoiceNo" character varying(255)
);


ALTER TABLE public.tbl_salesmaster OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 246 (class 1259 OID 119377)
-- Name: tbl_settings; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_settings (
    settings_id bigint NOT NULL,
    cash_ledger_id integer,
    card_ledger_id integer,
    bank_ledger_id integer,
    default_ledger character varying(200),
    auto_sync integer,
    manual_sync integer,
    sync_duration character varying(255),
    "isDirectSale" integer,
    "isOrderAndSale" integer,
    "isKOT" integer,
    "isTable_setup" integer,
    "isSalesrate_editable" integer,
    "branchId" integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    "ModifiedDate" timestamp without time zone,
    "ModifiedUser" character varying(100),
    "isSingleCounter" boolean
);


ALTER TABLE public.tbl_settings OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 255 (class 1259 OID 119688)
-- Name: tbl_stockposting; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_stockposting (
    "stockPostingId" bigint NOT NULL,
    stock_date date,
    voucher_type character varying(255),
    "voucherNo" integer,
    "productCode" character varying(255),
    "Voucher_Qty" integer,
    "Voucher_UnitId" integer,
    "inward_Qty" integer,
    "outward_Qty" integer,
    rate numeric(18,2),
    unit_id integer,
    voucher_rate numeric(18,2),
    "reference_No" integer,
    "reference_Type" character varying(255),
    "branchId" integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100)
);


ALTER TABLE public.tbl_stockposting OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 250 (class 1259 OID 119496)
-- Name: tbl_table; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_table (
    table_id bigint NOT NULL,
    table_number character varying(255),
    number_of_seat integer,
    status integer,
    table_group character varying(255),
    "branchId" integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    "ModifiedDate" timestamp without time zone,
    "ModifiedUser" character varying(100)
);


ALTER TABLE public.tbl_table OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 254 (class 1259 OID 119638)
-- Name: tbl_takeawaydetails; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_takeawaydetails (
    "takeawayId" bigint NOT NULL,
    user_id integer,
    "orderId" integer,
    "OrderDate" timestamp without time zone,
    "customerName" character varying(255),
    address integer,
    "phoneNo" character varying(255),
    remarks text,
    "branchId" integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    "ModifiedDate" timestamp without time zone,
    "ModifiedUser" character varying(100)
);


ALTER TABLE public.tbl_takeawaydetails OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 257 (class 1259 OID 119808)
-- Name: tbl_tokenwiseOrder_details; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public."tbl_tokenwiseOrder_details" (
    "tokedetailsId" bigint NOT NULL,
    "tokenId" integer,
    "OrderId" integer,
    "tokenNo" integer,
    "ProductCode" character varying(100),
    "ProductName" character varying(255),
    "Product_description" text,
    "Qty" integer,
    "UnitId" integer,
    "PurchaseCost" numeric(18,2),
    "SalesRate" numeric(18,2),
    "ExcludeRate" numeric(18,2),
    "Subtotal" numeric(18,2),
    "VatId" integer,
    "VatAmount" numeric(18,2),
    "TotalAmount" numeric(18,2),
    "branchId" integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    "ModifiedDate" timestamp without time zone,
    "ModifiedUser" character varying(100)
);


ALTER TABLE public."tbl_tokenwiseOrder_details" OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 243 (class 1259 OID 54183)
-- Name: tbl_tokenwiseorder; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_tokenwiseorder (
    "tokenId" bigint NOT NULL,
    "OrderId" integer,
    "OrderNo" integer,
    "tokenNo" integer,
    grand_total numeric(18,2),
    "billStatus" character varying(255),
    "salesMasterId" integer,
    "branchId" integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    "ModifiedDate" timestamp without time zone,
    "ModifiedUser" character varying(100)
);


ALTER TABLE public.tbl_tokenwiseorder OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 235 (class 1259 OID 45892)
-- Name: tbl_unit; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_unit (
    unit_id bigint NOT NULL,
    unit_name character varying(255),
    "branchId" integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    modified_time timestamp without time zone,
    modified_user character varying(100)
);


ALTER TABLE public.tbl_unit OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 240 (class 1259 OID 53911)
-- Name: tbl_unitconversion; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_unitconversion (
    "ConversionId" bigint NOT NULL,
    "ProductCode" character varying(255),
    "UnitId" integer,
    barcode text,
    "conversionRate" numeric(18,2),
    "MRP" numeric(18,2),
    "SalesPrice" numeric(18,2),
    "branchId" integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    "ModifiedDate" timestamp without time zone,
    "ModifiedUser" character varying(100)
);


ALTER TABLE public.tbl_unitconversion OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 217 (class 1259 OID 45654)
-- Name: tbl_user; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_user (
    id bigint NOT NULL,
    user_type integer,
    username character varying(255),
    password character varying(255),
    isactive integer,
    name text,
    "branchId" integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    "ModifiedDate" timestamp without time zone,
    "ModifiedUser" character varying(100)
);


ALTER TABLE public.tbl_user OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 219 (class 1259 OID 45683)
-- Name: tbl_usertypes; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_usertypes (
    "typeId " bigint NOT NULL,
    "userType" text,
    active_status integer,
    "branchId" integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    "ModifiedDate" timestamp without time zone,
    "ModifiedUser" character varying(100)
);


ALTER TABLE public.tbl_usertypes OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 238 (class 1259 OID 53847)
-- Name: tbl_vat; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_vat (
    vat_id bigint NOT NULL,
    "vatName" character varying(255),
    "vatPercentage" integer,
    "branchId" integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    "ModifiedDate" timestamp without time zone,
    "ModifiedUser" character varying(100)
);


ALTER TABLE public.tbl_vat OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 231 (class 1259 OID 45866)
-- Name: users; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    email_verified_at timestamp(0) without time zone,
    password character varying(255) NOT NULL,
    remember_token character varying(100),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.users OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 232 (class 1259 OID 45871)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 5341 (class 0 OID 0)
-- Dependencies: 232
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 4909 (class 2604 OID 45807)
-- Name: failed_jobs id; Type: DEFAULT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.failed_jobs ALTER COLUMN id SET DEFAULT nextval('public.failed_jobs_id_seq'::regclass);


--
-- TOC entry 4911 (class 2604 OID 45825)
-- Name: jobs id; Type: DEFAULT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.jobs ALTER COLUMN id SET DEFAULT nextval('public.jobs_id_seq'::regclass);


--
-- TOC entry 4912 (class 2604 OID 45833)
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- TOC entry 4913 (class 2604 OID 45849)
-- Name: personal_access_tokens id; Type: DEFAULT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.personal_access_tokens ALTER COLUMN id SET DEFAULT nextval('public.personal_access_tokens_id_seq'::regclass);


--
-- TOC entry 4914 (class 2604 OID 45872)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 4958 (class 2606 OID 45891)
-- Name: cache_locks cache_locks_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.cache_locks
    ADD CONSTRAINT cache_locks_pkey PRIMARY KEY (key);


--
-- TOC entry 4956 (class 2606 OID 45884)
-- Name: cache cache_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.cache
    ADD CONSTRAINT cache_pkey PRIMARY KEY (key);


--
-- TOC entry 4929 (class 2606 OID 45809)
-- Name: failed_jobs failed_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_pkey PRIMARY KEY (id);


--
-- TOC entry 4931 (class 2606 OID 45811)
-- Name: failed_jobs failed_jobs_uuid_unique; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_uuid_unique UNIQUE (uuid);


--
-- TOC entry 4933 (class 2606 OID 45818)
-- Name: job_batches job_batches_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.job_batches
    ADD CONSTRAINT job_batches_pkey PRIMARY KEY (id);


--
-- TOC entry 4935 (class 2606 OID 45827)
-- Name: jobs jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.jobs
    ADD CONSTRAINT jobs_pkey PRIMARY KEY (id);


--
-- TOC entry 4938 (class 2606 OID 45835)
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- TOC entry 4940 (class 2606 OID 45842)
-- Name: password_reset_tokens password_reset_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_pkey PRIMARY KEY (email);


--
-- TOC entry 4943 (class 2606 OID 45851)
-- Name: personal_access_tokens personal_access_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_pkey PRIMARY KEY (id);


--
-- TOC entry 4945 (class 2606 OID 45853)
-- Name: personal_access_tokens personal_access_tokens_token_unique; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_token_unique UNIQUE (token);


--
-- TOC entry 4949 (class 2606 OID 45863)
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- TOC entry 4922 (class 2606 OID 45673)
-- Name: tbl_Branch tbl_Branch_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public."tbl_Branch"
    ADD CONSTRAINT "tbl_Branch_pkey" PRIMARY KEY ("branchId");


--
-- TOC entry 5026 (class 2606 OID 54239)
-- Name: tbl_accountledger tbl_accountledger_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_accountledger
    ADD CONSTRAINT tbl_accountledger_pkey PRIMARY KEY (ledger_id);


--
-- TOC entry 4973 (class 2606 OID 53828)
-- Name: tbl_category tbl_category_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_category
    ADD CONSTRAINT tbl_category_pkey PRIMARY KEY (category_id);


--
-- TOC entry 5121 (class 2606 OID 119894)
-- Name: tbl_counterBillNo tbl_counterBillNo_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public."tbl_counterBillNo"
    ADD CONSTRAINT "tbl_counterBillNo_pkey" PRIMARY KEY ("counterBillId");


--
-- TOC entry 5116 (class 2606 OID 119887)
-- Name: tbl_counter tbl_counter_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_counter
    ADD CONSTRAINT tbl_counter_pkey PRIMARY KEY ("counterId");


--
-- TOC entry 4968 (class 2606 OID 45972)
-- Name: tbl_group tbl_group_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_group
    ADD CONSTRAINT tbl_group_pkey PRIMARY KEY (group_id);


--
-- TOC entry 5050 (class 2606 OID 119428)
-- Name: tbl_group_printers tbl_groupprinters_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_group_printers
    ADD CONSTRAINT tbl_groupprinters_pkey PRIMARY KEY ("groupPrinterId");


--
-- TOC entry 5103 (class 2606 OID 119716)
-- Name: tbl_ledgerposting tbl_ledgerposting_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_ledgerposting
    ADD CONSTRAINT tbl_ledgerposting_pkey PRIMARY KEY ("ledgerPostingId");


--
-- TOC entry 5070 (class 2606 OID 119524)
-- Name: tbl_mergedetails tbl_mergedetails_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_mergedetails
    ADD CONSTRAINT tbl_mergedetails_pkey PRIMARY KEY ("mergeDetailsId");


--
-- TOC entry 5076 (class 2606 OID 119531)
-- Name: tbl_mergemaster tbl_mergemaster_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_mergemaster
    ADD CONSTRAINT tbl_mergemaster_pkey PRIMARY KEY ("mergeId");


--
-- TOC entry 5087 (class 2606 OID 119538)
-- Name: tbl_ordermaster tbl_ordermaster_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_ordermaster
    ADD CONSTRAINT tbl_ordermaster_pkey PRIMARY KEY ("OrderMasterId");


--
-- TOC entry 5033 (class 2606 OID 54217)
-- Name: tbl_paymentvoucher tbl_paymentvoucher_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_paymentvoucher
    ADD CONSTRAINT tbl_paymentvoucher_pkey PRIMARY KEY ("paymentMasterId");


--
-- TOC entry 5054 (class 2606 OID 119463)
-- Name: tbl_printersettings tbl_printersettings_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_printersettings
    ADD CONSTRAINT tbl_printersettings_pkey PRIMARY KEY ("printerSettingsId");


--
-- TOC entry 4987 (class 2606 OID 53871)
-- Name: tbl_product tbl_product_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_product
    ADD CONSTRAINT tbl_product_pkey PRIMARY KEY ("ProductCode");


--
-- TOC entry 5058 (class 2606 OID 119478)
-- Name: tbl_salesbilltoken tbl_salesbilltoken_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_salesbilltoken
    ADD CONSTRAINT tbl_salesbilltoken_pkey PRIMARY KEY ("billTokenId");


--
-- TOC entry 5011 (class 2606 OID 54107)
-- Name: tbl_salesdetails tbl_salesdetails_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_salesdetails
    ADD CONSTRAINT tbl_salesdetails_pkey PRIMARY KEY ("SalesDetailsId");


--
-- TOC entry 5003 (class 2606 OID 54088)
-- Name: tbl_salesmaster tbl_salesmaster_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_salesmaster
    ADD CONSTRAINT tbl_salesmaster_pkey PRIMARY KEY ("SalesMasterId");


--
-- TOC entry 5043 (class 2606 OID 119383)
-- Name: tbl_settings tbl_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_settings
    ADD CONSTRAINT tbl_settings_pkey PRIMARY KEY (settings_id);


--
-- TOC entry 5097 (class 2606 OID 119694)
-- Name: tbl_stockposting tbl_stockposting_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_stockposting
    ADD CONSTRAINT tbl_stockposting_pkey PRIMARY KEY ("stockPostingId");


--
-- TOC entry 5064 (class 2606 OID 119502)
-- Name: tbl_table tbl_table_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_table
    ADD CONSTRAINT tbl_table_pkey PRIMARY KEY (table_id);


--
-- TOC entry 5092 (class 2606 OID 119644)
-- Name: tbl_takeawaydetails tbl_takeawaydetails_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_takeawaydetails
    ADD CONSTRAINT tbl_takeawaydetails_pkey PRIMARY KEY ("takeawayId");


--
-- TOC entry 5112 (class 2606 OID 119814)
-- Name: tbl_tokenwiseOrder_details tbl_tokenwiseOrder_details_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public."tbl_tokenwiseOrder_details"
    ADD CONSTRAINT "tbl_tokenwiseOrder_details_pkey" PRIMARY KEY ("tokedetailsId");


--
-- TOC entry 5020 (class 2606 OID 54187)
-- Name: tbl_tokenwiseorder tbl_tokenwiseorder_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_tokenwiseorder
    ADD CONSTRAINT tbl_tokenwiseorder_pkey PRIMARY KEY ("tokenId");


--
-- TOC entry 4963 (class 2606 OID 45896)
-- Name: tbl_unit tbl_unit_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_unit
    ADD CONSTRAINT tbl_unit_pkey PRIMARY KEY (unit_id);


--
-- TOC entry 4994 (class 2606 OID 53917)
-- Name: tbl_unitconversion tbl_unitconversion_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_unitconversion
    ADD CONSTRAINT tbl_unitconversion_pkey PRIMARY KEY ("ConversionId");


--
-- TOC entry 4920 (class 2606 OID 45660)
-- Name: tbl_user tbl_user_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_user
    ADD CONSTRAINT tbl_user_pkey PRIMARY KEY (id);


--
-- TOC entry 4927 (class 2606 OID 45689)
-- Name: tbl_usertypes tbl_usertypes_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_usertypes
    ADD CONSTRAINT tbl_usertypes_pkey PRIMARY KEY ("typeId ");


--
-- TOC entry 4978 (class 2606 OID 53851)
-- Name: tbl_vat tbl_vat_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_vat
    ADD CONSTRAINT tbl_vat_pkey PRIMARY KEY (vat_id);


--
-- TOC entry 4952 (class 2606 OID 45874)
-- Name: users users_email_unique; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_unique UNIQUE (email);


--
-- TOC entry 4954 (class 2606 OID 45876)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 4969 (class 1259 OID 53836)
-- Name: fki_tbl_category_fk_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_category_fk_branchId" ON public.tbl_category USING btree ("branchId");


--
-- TOC entry 5117 (class 1259 OID 119915)
-- Name: fki_tbl_counterBillNo_fk_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_counterBillNo_fk_branchId" ON public."tbl_counterBillNo" USING btree ("branchId");


--
-- TOC entry 5118 (class 1259 OID 119909)
-- Name: fki_tbl_counterBillNo_fk_counterId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_counterBillNo_fk_counterId" ON public."tbl_counterBillNo" USING btree ("counterId");


--
-- TOC entry 5113 (class 1259 OID 119901)
-- Name: fki_tbl_counter_fk_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_counter_fk_branchId" ON public.tbl_counter USING btree ("branchId");


--
-- TOC entry 4964 (class 1259 OID 45981)
-- Name: fki_tbl_group_fk_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_group_fk_branchId" ON public.tbl_group USING btree ("branchId");


--
-- TOC entry 5044 (class 1259 OID 119455)
-- Name: fki_tbl_groupprinters_fk_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_groupprinters_fk_branchId" ON public.tbl_group_printers USING btree ("branchId");


--
-- TOC entry 5045 (class 1259 OID 119449)
-- Name: fki_tbl_groupprinters_fk_groupId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_groupprinters_fk_groupId" ON public.tbl_group_printers USING btree ("groupId");


--
-- TOC entry 5098 (class 1259 OID 119730)
-- Name: fki_tbl_ledgerposting_fk_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_ledgerposting_fk_branchId" ON public.tbl_ledgerposting USING btree ("branchId");


--
-- TOC entry 5099 (class 1259 OID 119724)
-- Name: fki_tbl_ledgerposting_fk_ledgerId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_ledgerposting_fk_ledgerId" ON public.tbl_ledgerposting USING btree ("ledgerId");


--
-- TOC entry 5065 (class 1259 OID 119615)
-- Name: fki_tbl_mergedetails_fk_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_mergedetails_fk_branchId" ON public.tbl_mergedetails USING btree ("branchId");


--
-- TOC entry 5066 (class 1259 OID 119603)
-- Name: fki_tbl_mergedetails_fk_mergeId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_mergedetails_fk_mergeId" ON public.tbl_mergedetails USING btree ("mergeId");


--
-- TOC entry 5067 (class 1259 OID 119609)
-- Name: fki_tbl_mergedetails_fk_tableId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_mergedetails_fk_tableId" ON public.tbl_mergedetails USING btree ("tableId");


--
-- TOC entry 5071 (class 1259 OID 119597)
-- Name: fki_tbl_mergemaster_fk_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_mergemaster_fk_branchId" ON public.tbl_mergemaster USING btree ("branchId");


--
-- TOC entry 5072 (class 1259 OID 119591)
-- Name: fki_tbl_mergemaster_fk_orderId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_mergemaster_fk_orderId" ON public.tbl_mergemaster USING btree ("orderId");


--
-- TOC entry 5073 (class 1259 OID 119585)
-- Name: fki_tbl_mergemaster_fk_tableId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_mergemaster_fk_tableId" ON public.tbl_mergemaster USING btree ("tableId");


--
-- TOC entry 5077 (class 1259 OID 119560)
-- Name: fki_tbl_ordermaster_fk_CardLedgerID; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_ordermaster_fk_CardLedgerID" ON public.tbl_ordermaster USING btree ("CardLedgerID");


--
-- TOC entry 5078 (class 1259 OID 119554)
-- Name: fki_tbl_ordermaster_fk_CashLedgerId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_ordermaster_fk_CashLedgerId" ON public.tbl_ordermaster USING btree ("CashLedgerId");


--
-- TOC entry 5079 (class 1259 OID 119548)
-- Name: fki_tbl_ordermaster_fk_LedgerId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_ordermaster_fk_LedgerId" ON public.tbl_ordermaster USING btree ("LedgerId");


--
-- TOC entry 5080 (class 1259 OID 119578)
-- Name: fki_tbl_ordermaster_fk_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_ordermaster_fk_branchId" ON public.tbl_ordermaster USING btree ("branchId");


--
-- TOC entry 5081 (class 1259 OID 119572)
-- Name: fki_tbl_ordermaster_fk_mergeId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_ordermaster_fk_mergeId" ON public.tbl_ordermaster USING btree ("mergeId");


--
-- TOC entry 5082 (class 1259 OID 119566)
-- Name: fki_tbl_ordermaster_fk_table_id; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX fki_tbl_ordermaster_fk_table_id ON public.tbl_ordermaster USING btree (table_id);


--
-- TOC entry 5027 (class 1259 OID 54226)
-- Name: fki_tbl_paymentvoucher_fk_LedgerId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_paymentvoucher_fk_LedgerId" ON public.tbl_paymentvoucher USING btree ("LedgerId");


--
-- TOC entry 5028 (class 1259 OID 54232)
-- Name: fki_tbl_paymentvoucher_fk_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_paymentvoucher_fk_branchId" ON public.tbl_paymentvoucher USING btree ("branchId");


--
-- TOC entry 5051 (class 1259 OID 119470)
-- Name: fki_tbl_printersettings_fk_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_printersettings_fk_branchId" ON public.tbl_printersettings USING btree ("branchId");


--
-- TOC entry 4979 (class 1259 OID 53880)
-- Name: fki_tbl_product_fk_BaseUnitId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_product_fk_BaseUnitId" ON public.tbl_product USING btree ("BaseUnitId");


--
-- TOC entry 4980 (class 1259 OID 53892)
-- Name: fki_tbl_product_fk_CategoryId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_product_fk_CategoryId" ON public.tbl_product USING btree ("CategoryId");


--
-- TOC entry 4981 (class 1259 OID 53886)
-- Name: fki_tbl_product_fk_GroupId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_product_fk_GroupId" ON public.tbl_product USING btree ("GroupId");


--
-- TOC entry 4982 (class 1259 OID 53898)
-- Name: fki_tbl_product_fk_VatId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_product_fk_VatId" ON public.tbl_product USING btree ("VatId");


--
-- TOC entry 4983 (class 1259 OID 53904)
-- Name: fki_tbl_product_fk_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_product_fk_branchId" ON public.tbl_product USING btree ("branchId");


--
-- TOC entry 5055 (class 1259 OID 119486)
-- Name: fki_tbl_salesbilltoken_fk_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_salesbilltoken_fk_branchId" ON public.tbl_salesbilltoken USING btree ("branchId");


--
-- TOC entry 5004 (class 1259 OID 54126)
-- Name: fki_tbl_salesdetails_fk_ProductCode; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_salesdetails_fk_ProductCode" ON public.tbl_salesdetails USING btree ("ProductCode");


--
-- TOC entry 5005 (class 1259 OID 54120)
-- Name: fki_tbl_salesdetails_fk_SalesMasterId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_salesdetails_fk_SalesMasterId" ON public.tbl_salesdetails USING btree ("SalesMasterId");


--
-- TOC entry 5006 (class 1259 OID 54132)
-- Name: fki_tbl_salesdetails_fk_UnitId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_salesdetails_fk_UnitId" ON public.tbl_salesdetails USING btree ("UnitId");


--
-- TOC entry 5007 (class 1259 OID 54139)
-- Name: fki_tbl_salesdetails_fk_VatId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_salesdetails_fk_VatId" ON public.tbl_salesdetails USING btree ("VatId");


--
-- TOC entry 5008 (class 1259 OID 54145)
-- Name: fki_tbl_salesdetails_fk_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_salesdetails_fk_branchId" ON public.tbl_salesdetails USING btree ("branchId");


--
-- TOC entry 4995 (class 1259 OID 54113)
-- Name: fki_tbl_salesmaster_fk_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_salesmaster_fk_branchId" ON public.tbl_salesmaster USING btree ("branchId");


--
-- TOC entry 4996 (class 1259 OID 54100)
-- Name: fki_tbl_salesmaster_fk_cashierId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_salesmaster_fk_cashierId" ON public.tbl_salesmaster USING btree ("cashierId");


--
-- TOC entry 4997 (class 1259 OID 54094)
-- Name: fki_tbl_salesmaster_fk_supplierId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_salesmaster_fk_supplierId" ON public.tbl_salesmaster USING btree ("supplierId");


--
-- TOC entry 4998 (class 1259 OID 119769)
-- Name: fki_tbl_salesmaster_fk_table_id; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX fki_tbl_salesmaster_fk_table_id ON public.tbl_salesmaster USING btree (table_id);


--
-- TOC entry 5034 (class 1259 OID 119405)
-- Name: fki_tbl_settings_fk_bank_ledger_id; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX fki_tbl_settings_fk_bank_ledger_id ON public.tbl_settings USING btree (bank_ledger_id);


--
-- TOC entry 5035 (class 1259 OID 119411)
-- Name: fki_tbl_settings_fk_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_settings_fk_branchId" ON public.tbl_settings USING btree ("branchId");


--
-- TOC entry 5036 (class 1259 OID 119399)
-- Name: fki_tbl_settings_fk_card_ledger_id; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX fki_tbl_settings_fk_card_ledger_id ON public.tbl_settings USING btree (card_ledger_id);


--
-- TOC entry 5037 (class 1259 OID 119393)
-- Name: fki_tbl_settings_fk_cash_ledger_id; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX fki_tbl_settings_fk_cash_ledger_id ON public.tbl_settings USING btree (cash_ledger_id);


--
-- TOC entry 5093 (class 1259 OID 119701)
-- Name: fki_tbl_stockposting_fk_productCode; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_stockposting_fk_productCode" ON public.tbl_stockposting USING btree ("productCode");


--
-- TOC entry 5094 (class 1259 OID 119707)
-- Name: fki_tbl_stockposting_fk_unit_id; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX fki_tbl_stockposting_fk_unit_id ON public.tbl_stockposting USING btree (unit_id);


--
-- TOC entry 5059 (class 1259 OID 119511)
-- Name: fki_tbl_table_fk_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_table_fk_branchId" ON public.tbl_table USING btree ("branchId");


--
-- TOC entry 5088 (class 1259 OID 119657)
-- Name: fki_tbl_takeawaydetails_fk_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_takeawaydetails_fk_branchId" ON public.tbl_takeawaydetails USING btree ("branchId");


--
-- TOC entry 5089 (class 1259 OID 119651)
-- Name: fki_tbl_takeawaydetails_fk_orderId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_takeawaydetails_fk_orderId" ON public.tbl_takeawaydetails USING btree ("orderId");


--
-- TOC entry 5104 (class 1259 OID 119828)
-- Name: fki_tbl_tokenwiseOrder_details_fk_OrderId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_tokenwiseOrder_details_fk_OrderId" ON public."tbl_tokenwiseOrder_details" USING btree ("OrderId");


--
-- TOC entry 5105 (class 1259 OID 119834)
-- Name: fki_tbl_tokenwiseOrder_details_fk_ProductCode; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_tokenwiseOrder_details_fk_ProductCode" ON public."tbl_tokenwiseOrder_details" USING btree ("ProductCode");


--
-- TOC entry 5106 (class 1259 OID 119840)
-- Name: fki_tbl_tokenwiseOrder_details_fk_UnitId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_tokenwiseOrder_details_fk_UnitId" ON public."tbl_tokenwiseOrder_details" USING btree ("UnitId");


--
-- TOC entry 5107 (class 1259 OID 119846)
-- Name: fki_tbl_tokenwiseOrder_details_fk_VatId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_tokenwiseOrder_details_fk_VatId" ON public."tbl_tokenwiseOrder_details" USING btree ("VatId");


--
-- TOC entry 5108 (class 1259 OID 119852)
-- Name: fki_tbl_tokenwiseOrder_details_fk_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_tokenwiseOrder_details_fk_branchId" ON public."tbl_tokenwiseOrder_details" USING btree ("branchId");


--
-- TOC entry 5109 (class 1259 OID 119822)
-- Name: fki_tbl_tokenwiseOrder_details_fk_tokenId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_tokenwiseOrder_details_fk_tokenId" ON public."tbl_tokenwiseOrder_details" USING btree ("tokenId");


--
-- TOC entry 5012 (class 1259 OID 119792)
-- Name: fki_tbl_tokenwiseorder_fk_OrderId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_tokenwiseorder_fk_OrderId" ON public.tbl_tokenwiseorder USING btree ("OrderId");


--
-- TOC entry 5013 (class 1259 OID 119805)
-- Name: fki_tbl_tokenwiseorder_fk_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_tokenwiseorder_fk_branchId" ON public.tbl_tokenwiseorder USING btree ("branchId");


--
-- TOC entry 5014 (class 1259 OID 119798)
-- Name: fki_tbl_tokenwiseorder_fk_salesMasterId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_tokenwiseorder_fk_salesMasterId" ON public.tbl_tokenwiseorder USING btree ("salesMasterId");


--
-- TOC entry 4959 (class 1259 OID 45904)
-- Name: fki_tbl_unit_fk_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_unit_fk_branchId" ON public.tbl_unit USING btree ("branchId");


--
-- TOC entry 4988 (class 1259 OID 53925)
-- Name: fki_tbl_unitconversion_fk_ProductCode; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_unitconversion_fk_ProductCode" ON public.tbl_unitconversion USING btree ("ProductCode");


--
-- TOC entry 4989 (class 1259 OID 53931)
-- Name: fki_tbl_unitconversion_fk_UnitId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_unitconversion_fk_UnitId" ON public.tbl_unitconversion USING btree ("UnitId");


--
-- TOC entry 4990 (class 1259 OID 53937)
-- Name: fki_tbl_unitconversion_fk_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_unitconversion_fk_branchId" ON public.tbl_unitconversion USING btree ("branchId");


--
-- TOC entry 4915 (class 1259 OID 45679)
-- Name: fki_tbl_user_fk_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_user_fk_branchId" ON public.tbl_user USING btree ("branchId");


--
-- TOC entry 4916 (class 1259 OID 45695)
-- Name: fki_tbl_user_fk_user_type; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX fki_tbl_user_fk_user_type ON public.tbl_user USING btree (user_type);


--
-- TOC entry 4923 (class 1259 OID 45703)
-- Name: fki_tbl_usertypes_fk_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_usertypes_fk_branchId" ON public.tbl_usertypes USING btree ("branchId");


--
-- TOC entry 4974 (class 1259 OID 53859)
-- Name: fki_tbl_vat_fk_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "fki_tbl_vat_fk_branchId" ON public.tbl_vat USING btree ("branchId");


--
-- TOC entry 5083 (class 1259 OID 119539)
-- Name: idx_OrderMasterId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_OrderMasterId" ON public.tbl_ordermaster USING btree ("OrderMasterId") WITH (deduplicate_items='true');


--
-- TOC entry 5084 (class 1259 OID 119541)
-- Name: idx_OrderMaster_OrderDate; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_OrderMaster_OrderDate" ON public.tbl_ordermaster USING btree ("OrderDate") WITH (deduplicate_items='true');


--
-- TOC entry 5085 (class 1259 OID 119540)
-- Name: idx_OrderMaster_OrderNo; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_OrderMaster_OrderNo" ON public.tbl_ordermaster USING btree ("OrderNo") WITH (deduplicate_items='true');


--
-- TOC entry 4984 (class 1259 OID 53873)
-- Name: idx_ProductCode; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_ProductCode" ON public.tbl_product USING btree ("ProductCode") WITH (deduplicate_items='true');


--
-- TOC entry 4985 (class 1259 OID 53874)
-- Name: idx_Product_ProductName; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_Product_ProductName" ON public.tbl_product USING btree ("ProductName") WITH (deduplicate_items='true');


--
-- TOC entry 5009 (class 1259 OID 54114)
-- Name: idx_SalesDetailsId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_SalesDetailsId" ON public.tbl_salesdetails USING btree ("SalesDetailsId") WITH (deduplicate_items='true');


--
-- TOC entry 4999 (class 1259 OID 54084)
-- Name: idx_SalesMasterId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_SalesMasterId" ON public.tbl_salesmaster USING btree ("SalesMasterId") WITH (deduplicate_items='true');


--
-- TOC entry 5000 (class 1259 OID 54086)
-- Name: idx_SalesMaster_InvoiceDate; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_SalesMaster_InvoiceDate" ON public.tbl_salesmaster USING btree ("InvoiceDate") WITH (deduplicate_items='true');


--
-- TOC entry 5001 (class 1259 OID 54085)
-- Name: idx_SalesMaster_InvoiceNo; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_SalesMaster_InvoiceNo" ON public.tbl_salesmaster USING btree ("InvoiceNo") WITH (deduplicate_items='true');


--
-- TOC entry 4917 (class 1259 OID 45661)
-- Name: idx_User_id; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_User_id" ON public.tbl_user USING btree (id) WITH (deduplicate_items='true');


--
-- TOC entry 4918 (class 1259 OID 45662)
-- Name: idx_User_user_type ; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_User_user_type " ON public.tbl_user USING btree (user_type) WITH (deduplicate_items='true');


--
-- TOC entry 5021 (class 1259 OID 54204)
-- Name: idx_accountledger_ModifiedUser; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_accountledger_ModifiedUser" ON public.tbl_accountledger USING btree ("ModifiedUser") WITH (deduplicate_items='true');


--
-- TOC entry 5022 (class 1259 OID 54203)
-- Name: idx_accountledger_accountgroupId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_accountledger_accountgroupId" ON public.tbl_accountledger USING btree ("accountgroupId") WITH (deduplicate_items='true');


--
-- TOC entry 5023 (class 1259 OID 54202)
-- Name: idx_accountledger_ledger_code; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX idx_accountledger_ledger_code ON public.tbl_accountledger USING btree (ledger_code) WITH (deduplicate_items='true');


--
-- TOC entry 5024 (class 1259 OID 54240)
-- Name: idx_accountledger_ledger_id; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX idx_accountledger_ledger_id ON public.tbl_accountledger USING btree (ledger_id) WITH (deduplicate_items='true');


--
-- TOC entry 4970 (class 1259 OID 53829)
-- Name: idx_category_category_id; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX idx_category_category_id ON public.tbl_category USING btree (category_id) WITH (deduplicate_items='true');


--
-- TOC entry 4971 (class 1259 OID 53830)
-- Name: idx_category_name; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX idx_category_name ON public.tbl_category USING btree (category_name) WITH (deduplicate_items='true');


--
-- TOC entry 5119 (class 1259 OID 119903)
-- Name: idx_counterBillId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_counterBillId" ON public."tbl_counterBillNo" USING btree ("counterBillId") WITH (deduplicate_items='true');


--
-- TOC entry 5114 (class 1259 OID 119895)
-- Name: idx_counterId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_counterId" ON public.tbl_counter USING btree ("counterId") WITH (deduplicate_items='true');


--
-- TOC entry 5046 (class 1259 OID 119429)
-- Name: idx_groupPrinterId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_groupPrinterId" ON public.tbl_group_printers USING btree ("groupPrinterId") WITH (deduplicate_items='true');


--
-- TOC entry 5047 (class 1259 OID 119430)
-- Name: idx_groupPrinter_groupName; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_groupPrinter_groupName" ON public.tbl_group_printers USING btree ("groupName") WITH (deduplicate_items='true');


--
-- TOC entry 5048 (class 1259 OID 119431)
-- Name: idx_groupPrinter_printerName; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_groupPrinter_printerName" ON public.tbl_group_printers USING btree ("printerName") WITH (deduplicate_items='true');


--
-- TOC entry 4965 (class 1259 OID 45973)
-- Name: idx_group_group_id; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX idx_group_group_id ON public.tbl_group USING btree (group_id) WITH (deduplicate_items='true');


--
-- TOC entry 4966 (class 1259 OID 45974)
-- Name: idx_group_group_name; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX idx_group_group_name ON public.tbl_group USING btree (group_name) WITH (deduplicate_items='true');


--
-- TOC entry 5100 (class 1259 OID 119717)
-- Name: idx_ledgerPostingId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_ledgerPostingId" ON public.tbl_ledgerposting USING btree ("ledgerPostingId") WITH (deduplicate_items='true');


--
-- TOC entry 5101 (class 1259 OID 119718)
-- Name: idx_ledgerPosting_InvoiceNo; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_ledgerPosting_InvoiceNo" ON public.tbl_ledgerposting USING btree ("InvoiceNo") WITH (deduplicate_items='true');


--
-- TOC entry 5068 (class 1259 OID 119525)
-- Name: idx_mergeDetailsId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_mergeDetailsId" ON public.tbl_mergedetails USING btree ("mergeDetailsId") WITH (deduplicate_items='true');


--
-- TOC entry 5074 (class 1259 OID 119579)
-- Name: idx_mergemaster_mergeId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_mergemaster_mergeId" ON public.tbl_mergemaster USING btree ("mergeId") WITH (deduplicate_items='true');


--
-- TOC entry 5029 (class 1259 OID 54219)
-- Name: idx_paymentvoucher_LedgerId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_paymentvoucher_LedgerId" ON public.tbl_paymentvoucher USING btree ("LedgerId") WITH (deduplicate_items='true');


--
-- TOC entry 5030 (class 1259 OID 54220)
-- Name: idx_paymentvoucher_ModifiedUser; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_paymentvoucher_ModifiedUser" ON public.tbl_paymentvoucher USING btree ("ModifiedUser") WITH (deduplicate_items='true');


--
-- TOC entry 5031 (class 1259 OID 54218)
-- Name: idx_paymentvoucher_paymentMasterId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_paymentvoucher_paymentMasterId" ON public.tbl_paymentvoucher USING btree ("paymentMasterId") WITH (deduplicate_items='true');


--
-- TOC entry 5052 (class 1259 OID 119464)
-- Name: idx_printerSettingsId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_printerSettingsId" ON public.tbl_printersettings USING btree ("printerSettingsId") WITH (deduplicate_items='true');


--
-- TOC entry 5056 (class 1259 OID 119480)
-- Name: idx_salesbillToken_billTokenId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_salesbillToken_billTokenId" ON public.tbl_salesbilltoken USING btree ("billTokenId") WITH (deduplicate_items='true');


--
-- TOC entry 5038 (class 1259 OID 119387)
-- Name: idx_settings_bank_ledger_id; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX idx_settings_bank_ledger_id ON public.tbl_settings USING btree (bank_ledger_id) WITH (deduplicate_items='true');


--
-- TOC entry 5039 (class 1259 OID 119386)
-- Name: idx_settings_card_ledger_id; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX idx_settings_card_ledger_id ON public.tbl_settings USING btree (card_ledger_id) WITH (deduplicate_items='true');


--
-- TOC entry 5040 (class 1259 OID 119385)
-- Name: idx_settings_cash_ledger_id; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX idx_settings_cash_ledger_id ON public.tbl_settings USING btree (cash_ledger_id) WITH (deduplicate_items='true');


--
-- TOC entry 5041 (class 1259 OID 119384)
-- Name: idx_settings_settings_id; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX idx_settings_settings_id ON public.tbl_settings USING btree (settings_id) WITH (deduplicate_items='true');


--
-- TOC entry 5095 (class 1259 OID 119695)
-- Name: idx_stockPostingId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_stockPostingId" ON public.tbl_stockposting USING btree ("stockPostingId") WITH (deduplicate_items='true');


--
-- TOC entry 5060 (class 1259 OID 119503)
-- Name: idx_table_id; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX idx_table_id ON public.tbl_table USING btree (table_id) WITH (deduplicate_items='true');


--
-- TOC entry 5061 (class 1259 OID 119505)
-- Name: idx_table_table_group; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX idx_table_table_group ON public.tbl_table USING btree (table_group) WITH (deduplicate_items='true');


--
-- TOC entry 5062 (class 1259 OID 119504)
-- Name: idx_table_table_number; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX idx_table_table_number ON public.tbl_table USING btree (table_number) WITH (deduplicate_items='true');


--
-- TOC entry 5090 (class 1259 OID 119645)
-- Name: idx_takeawayId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_takeawayId" ON public.tbl_takeawaydetails USING btree ("takeawayId") WITH (deduplicate_items='true');


--
-- TOC entry 5110 (class 1259 OID 119816)
-- Name: idx_tokedetailsId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_tokedetailsId" ON public."tbl_tokenwiseOrder_details" USING btree ("tokedetailsId") WITH (deduplicate_items='true');


--
-- TOC entry 5015 (class 1259 OID 54189)
-- Name: idx_tokenwiseorder_OrderId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_tokenwiseorder_OrderId" ON public.tbl_tokenwiseorder USING btree ("OrderId") WITH (deduplicate_items='true');


--
-- TOC entry 5016 (class 1259 OID 54190)
-- Name: idx_tokenwiseorder_OrderNo; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_tokenwiseorder_OrderNo" ON public.tbl_tokenwiseorder USING btree ("OrderNo") WITH (deduplicate_items='true');


--
-- TOC entry 5017 (class 1259 OID 54188)
-- Name: idx_tokenwiseorder_tokenId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_tokenwiseorder_tokenId" ON public.tbl_tokenwiseorder USING btree ("tokenId") WITH (deduplicate_items='true');


--
-- TOC entry 5018 (class 1259 OID 54191)
-- Name: idx_tokenwiseorder_tokenNo; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_tokenwiseorder_tokenNo" ON public.tbl_tokenwiseorder USING btree ("tokenNo") WITH (deduplicate_items='true');


--
-- TOC entry 4960 (class 1259 OID 45898)
-- Name: idx_unit_branchId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_unit_branchId" ON public.tbl_unit USING btree ("branchId") WITH (deduplicate_items='true');


--
-- TOC entry 4961 (class 1259 OID 45897)
-- Name: idx_unit_unit_id; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX idx_unit_unit_id ON public.tbl_unit USING btree (unit_id) WITH (deduplicate_items='true');


--
-- TOC entry 4991 (class 1259 OID 53918)
-- Name: idx_unitconversion_ConversionId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_unitconversion_ConversionId" ON public.tbl_unitconversion USING btree ("ConversionId") WITH (deduplicate_items='true');


--
-- TOC entry 4992 (class 1259 OID 53919)
-- Name: idx_unitconversion_ProductCode; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_unitconversion_ProductCode" ON public.tbl_unitconversion USING btree ("ProductCode") WITH (deduplicate_items='true');


--
-- TOC entry 4924 (class 1259 OID 45696)
-- Name: idx_usertype_typeId ; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_usertype_typeId " ON public.tbl_usertypes USING btree ("typeId ") WITH (deduplicate_items='true');


--
-- TOC entry 4925 (class 1259 OID 45697)
-- Name: idx_usertype_userType; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_usertype_userType" ON public.tbl_usertypes USING btree ("userType") WITH (deduplicate_items='true');


--
-- TOC entry 4975 (class 1259 OID 53853)
-- Name: idx_vatName; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_vatName" ON public.tbl_vat USING btree ("vatName") WITH (deduplicate_items='true');


--
-- TOC entry 4976 (class 1259 OID 53852)
-- Name: idx_vat_id; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX idx_vat_id ON public.tbl_vat USING btree (vat_id) WITH (deduplicate_items='true');


--
-- TOC entry 4936 (class 1259 OID 45828)
-- Name: jobs_queue_index; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX jobs_queue_index ON public.jobs USING btree (queue);


--
-- TOC entry 4941 (class 1259 OID 45854)
-- Name: personal_access_tokens_expires_at_index; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX personal_access_tokens_expires_at_index ON public.personal_access_tokens USING btree (expires_at);


--
-- TOC entry 4946 (class 1259 OID 45855)
-- Name: personal_access_tokens_tokenable_type_tokenable_id_index; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX personal_access_tokens_tokenable_type_tokenable_id_index ON public.personal_access_tokens USING btree (tokenable_type, tokenable_id);


--
-- TOC entry 4947 (class 1259 OID 45864)
-- Name: sessions_last_activity_index; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX sessions_last_activity_index ON public.sessions USING btree (last_activity);


--
-- TOC entry 4950 (class 1259 OID 45865)
-- Name: sessions_user_id_index; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX sessions_user_id_index ON public.sessions USING btree (user_id);


--
-- TOC entry 5127 (class 2606 OID 53831)
-- Name: tbl_category tbl_category_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_category
    ADD CONSTRAINT "tbl_category_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 5185 (class 2606 OID 119910)
-- Name: tbl_counterBillNo tbl_counterBillNo_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public."tbl_counterBillNo"
    ADD CONSTRAINT "tbl_counterBillNo_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 5186 (class 2606 OID 119904)
-- Name: tbl_counterBillNo tbl_counterBillNo_fk_counterId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public."tbl_counterBillNo"
    ADD CONSTRAINT "tbl_counterBillNo_fk_counterId" FOREIGN KEY ("counterId") REFERENCES public.tbl_counter("counterId");


--
-- TOC entry 5184 (class 2606 OID 119896)
-- Name: tbl_counter tbl_counter_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_counter
    ADD CONSTRAINT "tbl_counter_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 5126 (class 2606 OID 45976)
-- Name: tbl_group tbl_group_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_group
    ADD CONSTRAINT "tbl_group_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 5155 (class 2606 OID 119450)
-- Name: tbl_group_printers tbl_groupprinters_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_group_printers
    ADD CONSTRAINT "tbl_groupprinters_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 5156 (class 2606 OID 119444)
-- Name: tbl_group_printers tbl_groupprinters_fk_groupId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_group_printers
    ADD CONSTRAINT "tbl_groupprinters_fk_groupId" FOREIGN KEY ("groupId") REFERENCES public.tbl_group(group_id);


--
-- TOC entry 5176 (class 2606 OID 119725)
-- Name: tbl_ledgerposting tbl_ledgerposting_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_ledgerposting
    ADD CONSTRAINT "tbl_ledgerposting_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 5177 (class 2606 OID 119719)
-- Name: tbl_ledgerposting tbl_ledgerposting_fk_ledgerId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_ledgerposting
    ADD CONSTRAINT "tbl_ledgerposting_fk_ledgerId" FOREIGN KEY ("ledgerId") REFERENCES public.tbl_accountledger(ledger_id);


--
-- TOC entry 5160 (class 2606 OID 119610)
-- Name: tbl_mergedetails tbl_mergedetails_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_mergedetails
    ADD CONSTRAINT "tbl_mergedetails_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 5161 (class 2606 OID 119598)
-- Name: tbl_mergedetails tbl_mergedetails_fk_mergeId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_mergedetails
    ADD CONSTRAINT "tbl_mergedetails_fk_mergeId" FOREIGN KEY ("mergeId") REFERENCES public.tbl_mergemaster("mergeId");


--
-- TOC entry 5162 (class 2606 OID 119604)
-- Name: tbl_mergedetails tbl_mergedetails_fk_tableId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_mergedetails
    ADD CONSTRAINT "tbl_mergedetails_fk_tableId" FOREIGN KEY ("tableId") REFERENCES public.tbl_table(table_id);


--
-- TOC entry 5163 (class 2606 OID 119592)
-- Name: tbl_mergemaster tbl_mergemaster_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_mergemaster
    ADD CONSTRAINT "tbl_mergemaster_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 5164 (class 2606 OID 119586)
-- Name: tbl_mergemaster tbl_mergemaster_fk_orderId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_mergemaster
    ADD CONSTRAINT "tbl_mergemaster_fk_orderId" FOREIGN KEY ("orderId") REFERENCES public.tbl_ordermaster("OrderMasterId");


--
-- TOC entry 5165 (class 2606 OID 119580)
-- Name: tbl_mergemaster tbl_mergemaster_fk_tableId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_mergemaster
    ADD CONSTRAINT "tbl_mergemaster_fk_tableId" FOREIGN KEY ("tableId") REFERENCES public.tbl_table(table_id);


--
-- TOC entry 5166 (class 2606 OID 119555)
-- Name: tbl_ordermaster tbl_ordermaster_fk_CardLedgerID; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_ordermaster
    ADD CONSTRAINT "tbl_ordermaster_fk_CardLedgerID" FOREIGN KEY ("CardLedgerID") REFERENCES public.tbl_accountledger(ledger_id);


--
-- TOC entry 5167 (class 2606 OID 119549)
-- Name: tbl_ordermaster tbl_ordermaster_fk_CashLedgerId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_ordermaster
    ADD CONSTRAINT "tbl_ordermaster_fk_CashLedgerId" FOREIGN KEY ("CashLedgerId") REFERENCES public.tbl_accountledger(ledger_id);


--
-- TOC entry 5168 (class 2606 OID 119543)
-- Name: tbl_ordermaster tbl_ordermaster_fk_LedgerId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_ordermaster
    ADD CONSTRAINT "tbl_ordermaster_fk_LedgerId" FOREIGN KEY ("LedgerId") REFERENCES public.tbl_accountledger(ledger_id);


--
-- TOC entry 5169 (class 2606 OID 119573)
-- Name: tbl_ordermaster tbl_ordermaster_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_ordermaster
    ADD CONSTRAINT "tbl_ordermaster_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 5170 (class 2606 OID 119567)
-- Name: tbl_ordermaster tbl_ordermaster_fk_mergeId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_ordermaster
    ADD CONSTRAINT "tbl_ordermaster_fk_mergeId" FOREIGN KEY ("mergeId") REFERENCES public.tbl_mergemaster("mergeId");


--
-- TOC entry 5171 (class 2606 OID 119561)
-- Name: tbl_ordermaster tbl_ordermaster_fk_table_id; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_ordermaster
    ADD CONSTRAINT tbl_ordermaster_fk_table_id FOREIGN KEY (table_id) REFERENCES public.tbl_table(table_id);


--
-- TOC entry 5149 (class 2606 OID 54241)
-- Name: tbl_paymentvoucher tbl_paymentvoucher_fk_LedgerId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_paymentvoucher
    ADD CONSTRAINT "tbl_paymentvoucher_fk_LedgerId" FOREIGN KEY ("LedgerId") REFERENCES public.tbl_accountledger(ledger_id);


--
-- TOC entry 5150 (class 2606 OID 54227)
-- Name: tbl_paymentvoucher tbl_paymentvoucher_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_paymentvoucher
    ADD CONSTRAINT "tbl_paymentvoucher_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 5157 (class 2606 OID 119465)
-- Name: tbl_printersettings tbl_printersettings_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_printersettings
    ADD CONSTRAINT "tbl_printersettings_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 5129 (class 2606 OID 53875)
-- Name: tbl_product tbl_product_fk_BaseUnitId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_product
    ADD CONSTRAINT "tbl_product_fk_BaseUnitId" FOREIGN KEY ("BaseUnitId") REFERENCES public.tbl_unit(unit_id);


--
-- TOC entry 5130 (class 2606 OID 53887)
-- Name: tbl_product tbl_product_fk_CategoryId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_product
    ADD CONSTRAINT "tbl_product_fk_CategoryId" FOREIGN KEY ("CategoryId") REFERENCES public.tbl_category(category_id);


--
-- TOC entry 5131 (class 2606 OID 53881)
-- Name: tbl_product tbl_product_fk_GroupId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_product
    ADD CONSTRAINT "tbl_product_fk_GroupId" FOREIGN KEY ("GroupId") REFERENCES public.tbl_group(group_id);


--
-- TOC entry 5132 (class 2606 OID 53893)
-- Name: tbl_product tbl_product_fk_VatId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_product
    ADD CONSTRAINT "tbl_product_fk_VatId" FOREIGN KEY ("VatId") REFERENCES public.tbl_vat(vat_id);


--
-- TOC entry 5133 (class 2606 OID 53899)
-- Name: tbl_product tbl_product_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_product
    ADD CONSTRAINT "tbl_product_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 5158 (class 2606 OID 119481)
-- Name: tbl_salesbilltoken tbl_salesbilltoken_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_salesbilltoken
    ADD CONSTRAINT "tbl_salesbilltoken_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 5141 (class 2606 OID 54121)
-- Name: tbl_salesdetails tbl_salesdetails_fk_ProductCode; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_salesdetails
    ADD CONSTRAINT "tbl_salesdetails_fk_ProductCode" FOREIGN KEY ("ProductCode") REFERENCES public.tbl_product("ProductCode");


--
-- TOC entry 5142 (class 2606 OID 54115)
-- Name: tbl_salesdetails tbl_salesdetails_fk_SalesMasterId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_salesdetails
    ADD CONSTRAINT "tbl_salesdetails_fk_SalesMasterId" FOREIGN KEY ("SalesMasterId") REFERENCES public.tbl_salesmaster("SalesMasterId");


--
-- TOC entry 5143 (class 2606 OID 54127)
-- Name: tbl_salesdetails tbl_salesdetails_fk_UnitId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_salesdetails
    ADD CONSTRAINT "tbl_salesdetails_fk_UnitId" FOREIGN KEY ("UnitId") REFERENCES public.tbl_unit(unit_id);


--
-- TOC entry 5144 (class 2606 OID 54134)
-- Name: tbl_salesdetails tbl_salesdetails_fk_VatId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_salesdetails
    ADD CONSTRAINT "tbl_salesdetails_fk_VatId" FOREIGN KEY ("VatId") REFERENCES public.tbl_vat(vat_id);


--
-- TOC entry 5145 (class 2606 OID 54140)
-- Name: tbl_salesdetails tbl_salesdetails_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_salesdetails
    ADD CONSTRAINT "tbl_salesdetails_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 5137 (class 2606 OID 54108)
-- Name: tbl_salesmaster tbl_salesmaster_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_salesmaster
    ADD CONSTRAINT "tbl_salesmaster_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 5138 (class 2606 OID 54095)
-- Name: tbl_salesmaster tbl_salesmaster_fk_cashierId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_salesmaster
    ADD CONSTRAINT "tbl_salesmaster_fk_cashierId" FOREIGN KEY ("cashierId") REFERENCES public.tbl_usertypes("typeId ");


--
-- TOC entry 5139 (class 2606 OID 54089)
-- Name: tbl_salesmaster tbl_salesmaster_fk_supplierId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_salesmaster
    ADD CONSTRAINT "tbl_salesmaster_fk_supplierId" FOREIGN KEY ("supplierId") REFERENCES public.tbl_usertypes("typeId ");


--
-- TOC entry 5140 (class 2606 OID 119764)
-- Name: tbl_salesmaster tbl_salesmaster_fk_table_id; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_salesmaster
    ADD CONSTRAINT tbl_salesmaster_fk_table_id FOREIGN KEY (table_id) REFERENCES public.tbl_table(table_id);


--
-- TOC entry 5151 (class 2606 OID 119400)
-- Name: tbl_settings tbl_settings_fk_bank_ledger_id; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_settings
    ADD CONSTRAINT tbl_settings_fk_bank_ledger_id FOREIGN KEY (bank_ledger_id) REFERENCES public.tbl_accountledger(ledger_id);


--
-- TOC entry 5152 (class 2606 OID 119406)
-- Name: tbl_settings tbl_settings_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_settings
    ADD CONSTRAINT "tbl_settings_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 5153 (class 2606 OID 119394)
-- Name: tbl_settings tbl_settings_fk_card_ledger_id; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_settings
    ADD CONSTRAINT tbl_settings_fk_card_ledger_id FOREIGN KEY (card_ledger_id) REFERENCES public.tbl_accountledger(ledger_id);


--
-- TOC entry 5154 (class 2606 OID 119388)
-- Name: tbl_settings tbl_settings_fk_cash_ledger_id; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_settings
    ADD CONSTRAINT tbl_settings_fk_cash_ledger_id FOREIGN KEY (cash_ledger_id) REFERENCES public.tbl_accountledger(ledger_id);


--
-- TOC entry 5174 (class 2606 OID 119696)
-- Name: tbl_stockposting tbl_stockposting_fk_productCode; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_stockposting
    ADD CONSTRAINT "tbl_stockposting_fk_productCode" FOREIGN KEY ("productCode") REFERENCES public.tbl_product("ProductCode");


--
-- TOC entry 5175 (class 2606 OID 119702)
-- Name: tbl_stockposting tbl_stockposting_fk_unit_id; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_stockposting
    ADD CONSTRAINT tbl_stockposting_fk_unit_id FOREIGN KEY (unit_id) REFERENCES public.tbl_unit(unit_id);


--
-- TOC entry 5159 (class 2606 OID 119506)
-- Name: tbl_table tbl_table_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_table
    ADD CONSTRAINT "tbl_table_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 5172 (class 2606 OID 119652)
-- Name: tbl_takeawaydetails tbl_takeawaydetails_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_takeawaydetails
    ADD CONSTRAINT "tbl_takeawaydetails_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 5173 (class 2606 OID 119646)
-- Name: tbl_takeawaydetails tbl_takeawaydetails_fk_orderId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_takeawaydetails
    ADD CONSTRAINT "tbl_takeawaydetails_fk_orderId" FOREIGN KEY ("orderId") REFERENCES public.tbl_ordermaster("OrderMasterId");


--
-- TOC entry 5178 (class 2606 OID 119823)
-- Name: tbl_tokenwiseOrder_details tbl_tokenwiseOrder_details_fk_OrderId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public."tbl_tokenwiseOrder_details"
    ADD CONSTRAINT "tbl_tokenwiseOrder_details_fk_OrderId" FOREIGN KEY ("OrderId") REFERENCES public.tbl_ordermaster("OrderMasterId");


--
-- TOC entry 5179 (class 2606 OID 119829)
-- Name: tbl_tokenwiseOrder_details tbl_tokenwiseOrder_details_fk_ProductCode; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public."tbl_tokenwiseOrder_details"
    ADD CONSTRAINT "tbl_tokenwiseOrder_details_fk_ProductCode" FOREIGN KEY ("ProductCode") REFERENCES public.tbl_product("ProductCode");


--
-- TOC entry 5180 (class 2606 OID 119835)
-- Name: tbl_tokenwiseOrder_details tbl_tokenwiseOrder_details_fk_UnitId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public."tbl_tokenwiseOrder_details"
    ADD CONSTRAINT "tbl_tokenwiseOrder_details_fk_UnitId" FOREIGN KEY ("UnitId") REFERENCES public.tbl_unit(unit_id);


--
-- TOC entry 5181 (class 2606 OID 119841)
-- Name: tbl_tokenwiseOrder_details tbl_tokenwiseOrder_details_fk_VatId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public."tbl_tokenwiseOrder_details"
    ADD CONSTRAINT "tbl_tokenwiseOrder_details_fk_VatId" FOREIGN KEY ("VatId") REFERENCES public.tbl_vat(vat_id);


--
-- TOC entry 5182 (class 2606 OID 119847)
-- Name: tbl_tokenwiseOrder_details tbl_tokenwiseOrder_details_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public."tbl_tokenwiseOrder_details"
    ADD CONSTRAINT "tbl_tokenwiseOrder_details_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 5183 (class 2606 OID 119817)
-- Name: tbl_tokenwiseOrder_details tbl_tokenwiseOrder_details_fk_tokenId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public."tbl_tokenwiseOrder_details"
    ADD CONSTRAINT "tbl_tokenwiseOrder_details_fk_tokenId" FOREIGN KEY ("tokenId") REFERENCES public.tbl_tokenwiseorder("tokenId");


--
-- TOC entry 5146 (class 2606 OID 119787)
-- Name: tbl_tokenwiseorder tbl_tokenwiseorder_fk_OrderId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_tokenwiseorder
    ADD CONSTRAINT "tbl_tokenwiseorder_fk_OrderId" FOREIGN KEY ("OrderId") REFERENCES public.tbl_ordermaster("OrderMasterId");


--
-- TOC entry 5147 (class 2606 OID 119800)
-- Name: tbl_tokenwiseorder tbl_tokenwiseorder_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_tokenwiseorder
    ADD CONSTRAINT "tbl_tokenwiseorder_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 5148 (class 2606 OID 119793)
-- Name: tbl_tokenwiseorder tbl_tokenwiseorder_fk_salesMasterId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_tokenwiseorder
    ADD CONSTRAINT "tbl_tokenwiseorder_fk_salesMasterId" FOREIGN KEY ("salesMasterId") REFERENCES public.tbl_salesmaster("SalesMasterId");


--
-- TOC entry 5125 (class 2606 OID 45899)
-- Name: tbl_unit tbl_unit_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_unit
    ADD CONSTRAINT "tbl_unit_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 5134 (class 2606 OID 53920)
-- Name: tbl_unitconversion tbl_unitconversion_fk_ProductCode; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_unitconversion
    ADD CONSTRAINT "tbl_unitconversion_fk_ProductCode" FOREIGN KEY ("ProductCode") REFERENCES public.tbl_product("ProductCode");


--
-- TOC entry 5135 (class 2606 OID 53926)
-- Name: tbl_unitconversion tbl_unitconversion_fk_UnitId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_unitconversion
    ADD CONSTRAINT "tbl_unitconversion_fk_UnitId" FOREIGN KEY ("UnitId") REFERENCES public.tbl_unit(unit_id);


--
-- TOC entry 5136 (class 2606 OID 53932)
-- Name: tbl_unitconversion tbl_unitconversion_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_unitconversion
    ADD CONSTRAINT "tbl_unitconversion_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 5122 (class 2606 OID 45674)
-- Name: tbl_user tbl_user_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_user
    ADD CONSTRAINT "tbl_user_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 5123 (class 2606 OID 45690)
-- Name: tbl_user tbl_user_fk_user_type; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_user
    ADD CONSTRAINT tbl_user_fk_user_type FOREIGN KEY (user_type) REFERENCES public.tbl_usertypes("typeId ");


--
-- TOC entry 5124 (class 2606 OID 45698)
-- Name: tbl_usertypes tbl_usertypes_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_usertypes
    ADD CONSTRAINT "tbl_usertypes_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 5128 (class 2606 OID 53854)
-- Name: tbl_vat tbl_vat_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_vat
    ADD CONSTRAINT "tbl_vat_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


-- Completed on 2025-11-17 11:27:39

--
-- rashidpppmna_finac_dbQL database dump complete
--


