--
-- PostgreSQL database dump
--

\restrict m48ohFcEqENYRouSM7LAlmL8GAVKrngkcJ374in6q9uuBs6eaab50zqWX5TYW1J

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

-- Started on 2025-11-10 17:11:05

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 313 (class 1255 OID 54263)
-- Name: delete_accountledger_byid(bigint); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.delete_accountledger_byid(p_ledger_id bigint) OWNER TO postgres;

--
-- TOC entry 296 (class 1255 OID 54173)
-- Name: delete_category_byid(bigint); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.delete_category_byid(p_category_id bigint) OWNER TO postgres;

--
-- TOC entry 292 (class 1255 OID 54169)
-- Name: delete_group_byid(bigint); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.delete_group_byid(p_group_id bigint) OWNER TO postgres;

--
-- TOC entry 286 (class 1255 OID 53942)
-- Name: delete_product_byid(character varying); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.delete_product_byid(productcode character varying) OWNER TO postgres;

--
-- TOC entry 290 (class 1255 OID 54167)
-- Name: delete_unit_byid(bigint); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.delete_unit_byid(p_unit_id bigint) OWNER TO postgres;

--
-- TOC entry 285 (class 1255 OID 53941)
-- Name: delete_unit_conversion_byid(character varying); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.delete_unit_conversion_byid(productcode character varying) OWNER TO postgres;

--
-- TOC entry 294 (class 1255 OID 54171)
-- Name: delete_vat_byid(bigint); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.delete_vat_byid(p_vat_id bigint) OWNER TO postgres;

--
-- TOC entry 310 (class 1255 OID 54259)
-- Name: get_account_ledger_by_id(bigint); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_account_ledger_by_id(p_ledger_id bigint) OWNER TO postgres;

--
-- TOC entry 314 (class 1255 OID 54264)
-- Name: get_account_ledgers_without_customer_vendor(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_account_ledgers_without_customer_vendor() OWNER TO postgres;

--
-- TOC entry 309 (class 1255 OID 54258)
-- Name: get_all_account_ledgers(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_all_account_ledgers() OWNER TO postgres;

--
-- TOC entry 277 (class 1255 OID 53872)
-- Name: get_all_branches(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_all_branches() OWNER TO postgres;

--
-- TOC entry 266 (class 1255 OID 45967)
-- Name: get_all_cashiers(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_all_cashiers() OWNER TO postgres;

--
-- TOC entry 271 (class 1255 OID 53837)
-- Name: get_all_categories(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_all_categories() OWNER TO postgres;

--
-- TOC entry 299 (class 1255 OID 54181)
-- Name: get_all_closed_bills_by_date(date, date, character varying, integer); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_all_closed_bills_by_date(from_date date, to_date date, user_id character varying, branchid integer) OWNER TO postgres;

--
-- TOC entry 302 (class 1255 OID 119432)
-- Name: get_all_group_printers(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_all_group_printers() OWNER TO postgres;

--
-- TOC entry 267 (class 1255 OID 45982)
-- Name: get_all_groups(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_all_groups() OWNER TO postgres;

--
-- TOC entry 305 (class 1255 OID 119473)
-- Name: get_all_printer_settings(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_all_printer_settings() OWNER TO postgres;

--
-- TOC entry 280 (class 1255 OID 53906)
-- Name: get_all_products(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_all_products() OWNER TO postgres;

--
-- TOC entry 300 (class 1255 OID 54209)
-- Name: get_all_sales_masters_bydate(date, date, integer, integer); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_all_sales_masters_bydate(from_date date, to_date date, user_id integer, branchid integer) OWNER TO postgres;

--
-- TOC entry 318 (class 1255 OID 119412)
-- Name: get_all_settings(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.get_all_settings() RETURNS TABLE(settings_id bigint, cash_ledger_id integer, card_ledger_id integer, bank_ledger_id integer, default_ledger character varying, auto_sync integer, manual_sync integer, sync_duration character varying, "isDirectSale" integer, "isOrderAndSale" integer, "isKOT" integer, "isTable_setup" integer, "isSalesrate_editable" integer, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying, cash_ledger_name character varying, card_ledger_name character varying, bank_ledger_name character varying)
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
        bl.ledger_name AS bank_ledger_name
    FROM public.tbl_settings s
    LEFT JOIN public.tbl_accountledger cl ON cl.ledger_id = s.cash_ledger_id
    LEFT JOIN public.tbl_accountledger rl ON rl.ledger_id = s.card_ledger_id
    LEFT JOIN public.tbl_accountledger bl ON bl.ledger_id = s.bank_ledger_id;
END;
$$;


ALTER FUNCTION public.get_all_settings() OWNER TO postgres;

--
-- TOC entry 265 (class 1255 OID 45965)
-- Name: get_all_suppliers(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_all_suppliers() OWNER TO postgres;

--
-- TOC entry 251 (class 1255 OID 45905)
-- Name: get_all_units(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_all_units() OWNER TO postgres;

--
-- TOC entry 264 (class 1255 OID 45963)
-- Name: get_all_usertypes(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_all_usertypes() OWNER TO postgres;

--
-- TOC entry 274 (class 1255 OID 53860)
-- Name: get_all_vat(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_all_vat() OWNER TO postgres;

--
-- TOC entry 317 (class 1255 OID 54268)
-- Name: get_bank_ledgers(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_bank_ledgers() OWNER TO postgres;

--
-- TOC entry 315 (class 1255 OID 54265)
-- Name: get_cash_and_bank_ledgers(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_cash_and_bank_ledgers() OWNER TO postgres;

--
-- TOC entry 316 (class 1255 OID 54266)
-- Name: get_cash_ledgers(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_cash_ledgers() OWNER TO postgres;

--
-- TOC entry 273 (class 1255 OID 53844)
-- Name: get_category_by_id(bigint); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_category_by_id(p_category_id bigint) OWNER TO postgres;

--
-- TOC entry 306 (class 1255 OID 54235)
-- Name: get_expense_details(date, date, integer); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_expense_details(from_date date, to_date date, branchid integer) OWNER TO postgres;

--
-- TOC entry 269 (class 1255 OID 45984)
-- Name: get_group_by_id(bigint); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_group_by_id(p_group_id bigint) OWNER TO postgres;

--
-- TOC entry 297 (class 1255 OID 54174)
-- Name: get_itemwise_sales_summary(date, date, integer); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.get_itemwise_sales_summary(from_date date, to_date date, branchid integer) RETURNS TABLE("ProductCode" character varying, "ProductName" character varying, "Qty" bigint, "SubTotal" numeric, "TaxAmount" numeric, "TotalAmount" numeric, "PurchaseCost" numeric)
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
        SUM(d."Qty" * d."PurchaseCost") AS "PurchaseCost"
    FROM public."tbl_salesdetails" d
    JOIN public."tbl_salesmaster" m
        ON d."SalesMasterId" = m."SalesMasterId"
    WHERE 
        ((from_date IS NULL OR to_date IS NULL)
         OR (m."InvoiceDate" BETWEEN from_date AND to_date))
        AND m."branchId" = branchId
    GROUP BY d."ProductCode", d."ProductName"
    ORDER BY d."ProductName";
END;
$$;


ALTER FUNCTION public.get_itemwise_sales_summary(from_date date, to_date date, branchid integer) OWNER TO postgres;

--
-- TOC entry 279 (class 1255 OID 45707)
-- Name: get_login_user(character varying, character varying); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_login_user(p_username character varying, p_password character varying) OWNER TO postgres;

--
-- TOC entry 298 (class 1255 OID 54193)
-- Name: get_pending_bills_by_token_list_by_date(timestamp without time zone, timestamp without time zone, character varying, integer, integer); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_pending_bills_by_token_list_by_date(from_date timestamp without time zone, to_date timestamp without time zone, user_id character varying, tableid integer, branchid integer) OWNER TO postgres;

--
-- TOC entry 281 (class 1255 OID 53908)
-- Name: get_product_by_id(character varying); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_product_by_id(productcode character varying) OWNER TO postgres;

--
-- TOC entry 311 (class 1255 OID 119487)
-- Name: get_salesbilltoken_by_branchid(integer); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_salesbilltoken_by_branchid(branchid integer) OWNER TO postgres;

--
-- TOC entry 307 (class 1255 OID 54236)
-- Name: get_summary_report_payment_mode(date, date, integer); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_summary_report_payment_mode(from_date date, to_date date, branchid integer) OWNER TO postgres;

--
-- TOC entry 288 (class 1255 OID 119512)
-- Name: get_tables_by_branchid(integer); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_tables_by_branchid(branchid integer) OWNER TO postgres;

--
-- TOC entry 263 (class 1255 OID 45928)
-- Name: get_unit_by_id(bigint); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_unit_by_id(p_unit_id bigint) OWNER TO postgres;

--
-- TOC entry 275 (class 1255 OID 53861)
-- Name: get_vat_by_id(bigint); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_vat_by_id(p_vat_id bigint) OWNER TO postgres;

--
-- TOC entry 308 (class 1255 OID 54256)
-- Name: insert_accountledger(bigint, character varying, character varying, integer, text, character varying, character varying, character varying, character varying, numeric, character varying, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.insert_accountledger(ledger_id bigint, ledger_code character varying, ledger_name character varying, accountgroupid integer, address text, mobile character varying, whatsapp character varying, email character varying, ledger_type character varying, opening_balance numeric, vat_no character varying, createddate timestamp without time zone, createduser character varying) OWNER TO postgres;

--
-- TOC entry 272 (class 1255 OID 53842)
-- Name: insert_category(bigint, character varying, character varying, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.insert_category(category_id bigint, category_name character varying, categoryimage character varying, branchid integer, createddate timestamp without time zone, createduser character varying) OWNER TO postgres;

--
-- TOC entry 270 (class 1255 OID 45985)
-- Name: insert_group(bigint, character varying, timestamp without time zone, character varying, integer); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.insert_group(group_id bigint, group_name character varying, createddate timestamp without time zone, createduser character varying, branchid integer) OWNER TO postgres;

--
-- TOC entry 303 (class 1255 OID 119437)
-- Name: insert_group_printer(bigint, integer, character varying, text, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.insert_group_printer("groupPrinterId" bigint, "groupId" integer, "groupName" character varying, "printerName" text, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying) OWNER TO postgres;

--
-- TOC entry 304 (class 1255 OID 119471)
-- Name: insert_printer_settings(bigint, character varying, character varying, character varying, character varying, integer, character varying, character varying, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.insert_printer_settings("printerSettingsId" bigint, "printType" character varying, "IpAddress_withPort" character varying, "mainPrinter" character varying, "kitchenPrinter" character varying, "KitchenPrintStatus" integer, "paperSize" character varying, "printFooterText" character varying, "branchId" integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying) OWNER TO postgres;

--
-- TOC entry 282 (class 1255 OID 53910)
-- Name: insert_product(character varying, character varying, character varying, integer, integer, integer, integer, numeric, character varying, integer, integer, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.insert_product(productcode character varying, productname character varying, productnamefl character varying, baseunitid integer, groupid integer, categoryid integer, vatid integer, purchaserate numeric, productimage character varying, isactive integer, branchid integer, descriptionstatus integer, createddate timestamp without time zone, createduser character varying) OWNER TO postgres;

--
-- TOC entry 268 (class 1255 OID 45933)
-- Name: insert_unit(bigint, character varying, integer, timestamp without time zone, character varying, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.insert_unit(unit_id bigint, unit_name character varying, branchid integer, createddate timestamp without time zone, createduser character varying, modified_time timestamp without time zone, modified_user character varying) OWNER TO postgres;

--
-- TOC entry 283 (class 1255 OID 53938)
-- Name: insert_unit_conversion(bigint, character varying, integer, text, numeric, numeric, numeric, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.insert_unit_conversion(conversionid bigint, productcode character varying, unitid integer, barcode text, conversionrate numeric, mrp numeric, salesprice numeric, branchid integer, createddate timestamp without time zone, createduser character varying) OWNER TO postgres;

--
-- TOC entry 278 (class 1255 OID 45964)
-- Name: insert_user(bigint, integer, character varying, character varying, integer, text, integer, timestamp without time zone, character varying, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.insert_user(id bigint, user_type integer, username character varying, password character varying, isactive integer, name text, branchid integer, createddate timestamp without time zone, createduser character varying, modifieddate timestamp without time zone, modifieduser character varying) OWNER TO postgres;

--
-- TOC entry 276 (class 1255 OID 53862)
-- Name: insert_vat(bigint, character varying, integer, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.insert_vat(vat_id bigint, vatname character varying, vatpercentage integer, branchid integer, createddate timestamp without time zone, createduser character varying) OWNER TO postgres;

--
-- TOC entry 312 (class 1255 OID 54262)
-- Name: update_account_ledger(bigint, character varying, character varying, integer, text, character varying, character varying, character varying, character varying, numeric, character varying, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.update_account_ledger(p_ledger_id bigint, p_ledger_code character varying, p_ledger_name character varying, p_accountgroupid integer, p_address text, p_mobile character varying, p_whatsapp character varying, p_email character varying, p_ledger_type character varying, p_opening_balance numeric, p_vat_no character varying, p_modifieddate timestamp without time zone, p_modifieduser character varying) OWNER TO postgres;

--
-- TOC entry 295 (class 1255 OID 54172)
-- Name: update_category(bigint, character varying, character varying, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.update_category(p_category_id bigint, p_category_name character varying, p_categoryimage character varying, p_branchid integer, p_modifieddate timestamp without time zone, p_modifieduser character varying) OWNER TO postgres;

--
-- TOC entry 291 (class 1255 OID 54168)
-- Name: update_group(bigint, character varying, timestamp without time zone, character varying, integer); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.update_group(p_group_id bigint, p_group_name character varying, p_modified_time timestamp without time zone, p_modified_user character varying, p_branchid integer) OWNER TO postgres;

--
-- TOC entry 284 (class 1255 OID 53939)
-- Name: update_product(character varying, character varying, character varying, integer, integer, integer, integer, numeric, character varying, integer, integer, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.update_product(productcode character varying, productname character varying, productnamefl character varying, baseunitid integer, groupid integer, categoryid integer, vatid integer, purchaserate numeric, productimage character varying, isactive integer, branchid integer, descriptionstatus integer, modifieddate timestamp without time zone, modifieduser character varying) OWNER TO postgres;

--
-- TOC entry 287 (class 1255 OID 119494)
-- Name: update_salesbilltoken(integer, character varying, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.update_salesbilltoken(branchid integer, billtokenno character varying, modifieddate timestamp without time zone, modifieduser character varying) OWNER TO postgres;

--
-- TOC entry 301 (class 1255 OID 119420)
-- Name: update_settings(bigint, integer, integer, integer, character varying, integer, integer, character varying, integer, integer, integer, integer, integer, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.update_settings(settings_id bigint, cash_ledger_id integer, card_ledger_id integer, bank_ledger_id integer, default_ledger character varying, auto_sync integer, manual_sync integer, sync_duration character varying, "isDirectSale" integer, "isOrderAndSale" integer, "isKOT" integer, "isTable_setup" integer, "isSalesrate_editable" integer, branchid integer, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying) RETURNS TABLE(out_settings_id bigint, message text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    UPDATE public.tbl_settings AS s
    SET
        cash_ledger_id = update_settings.cash_ledger_id,
        card_ledger_id = update_settings.card_ledger_id,
        bank_ledger_id = update_settings.bank_ledger_id,
        default_ledger = update_settings.default_ledger,
        auto_sync = update_settings.auto_sync,
        manual_sync = update_settings.manual_sync,
        sync_duration = update_settings.sync_duration,
        "isDirectSale" = update_settings."isDirectSale",
        "isOrderAndSale" = update_settings."isOrderAndSale",
        "isKOT" = update_settings."isKOT",
        "isTable_setup" = update_settings."isTable_setup",
        "isSalesrate_editable" = update_settings."isSalesrate_editable",
        "branchId" = update_settings.branchId,
        "ModifiedDate" = update_settings."ModifiedDate",
        "ModifiedUser" = update_settings."ModifiedUser"
    WHERE s."settings_id" = update_settings.settings_id;

    RETURN QUERY
    SELECT update_settings.settings_id AS "out_settings_id",
           'Settings updated successfully'::TEXT AS "message";
END;
$$;


ALTER FUNCTION public.update_settings(settings_id bigint, cash_ledger_id integer, card_ledger_id integer, bank_ledger_id integer, default_ledger character varying, auto_sync integer, manual_sync integer, sync_duration character varying, "isDirectSale" integer, "isOrderAndSale" integer, "isKOT" integer, "isTable_setup" integer, "isSalesrate_editable" integer, branchid integer, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying) OWNER TO postgres;

--
-- TOC entry 289 (class 1255 OID 54166)
-- Name: update_unit(bigint, character varying, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.update_unit(p_unit_id bigint, p_unit_name character varying, p_branchid integer, p_modified_time timestamp without time zone, p_modified_user character varying) OWNER TO postgres;

--
-- TOC entry 293 (class 1255 OID 54170)
-- Name: update_vat(bigint, character varying, integer, integer, timestamp without time zone, character varying); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.update_vat(p_vat_id bigint, p_vatname character varying, p_vatpercentage integer, p_branchid integer, p_modifieddate timestamp without time zone, p_modifieduser character varying) OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 233 (class 1259 OID 45878)
-- Name: cache; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cache (
    key character varying(255) NOT NULL,
    value text NOT NULL,
    expiration integer NOT NULL
);


ALTER TABLE public.cache OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 45885)
-- Name: cache_locks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cache_locks (
    key character varying(255) NOT NULL,
    owner character varying(255) NOT NULL,
    expiration integer NOT NULL
);


ALTER TABLE public.cache_locks OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 45800)
-- Name: failed_jobs; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.failed_jobs OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 45806)
-- Name: failed_jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.failed_jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.failed_jobs_id_seq OWNER TO postgres;

--
-- TOC entry 5150 (class 0 OID 0)
-- Dependencies: 221
-- Name: failed_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.failed_jobs_id_seq OWNED BY public.failed_jobs.id;


--
-- TOC entry 222 (class 1259 OID 45812)
-- Name: job_batches; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.job_batches OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 45819)
-- Name: jobs; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.jobs OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 45824)
-- Name: jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.jobs_id_seq OWNER TO postgres;

--
-- TOC entry 5151 (class 0 OID 0)
-- Dependencies: 224
-- Name: jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.jobs_id_seq OWNED BY public.jobs.id;


--
-- TOC entry 225 (class 1259 OID 45829)
-- Name: migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    migration character varying(255) NOT NULL,
    batch integer NOT NULL
);


ALTER TABLE public.migrations OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 45832)
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.migrations_id_seq OWNER TO postgres;

--
-- TOC entry 5152 (class 0 OID 0)
-- Dependencies: 226
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- TOC entry 227 (class 1259 OID 45836)
-- Name: password_reset_tokens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.password_reset_tokens (
    email character varying(255) NOT NULL,
    token character varying(255) NOT NULL,
    created_at timestamp(0) without time zone
);


ALTER TABLE public.password_reset_tokens OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 45843)
-- Name: personal_access_tokens; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.personal_access_tokens OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 45848)
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.personal_access_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.personal_access_tokens_id_seq OWNER TO postgres;

--
-- TOC entry 5153 (class 0 OID 0)
-- Dependencies: 229
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.personal_access_tokens_id_seq OWNED BY public.personal_access_tokens.id;


--
-- TOC entry 230 (class 1259 OID 45857)
-- Name: sessions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sessions (
    id character varying(255) NOT NULL,
    user_id bigint,
    ip_address character varying(45),
    user_agent text,
    payload text NOT NULL,
    last_activity integer NOT NULL
);


ALTER TABLE public.sessions OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 45667)
-- Name: tbl_Branch; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public."tbl_Branch" OWNER TO postgres;

--
-- TOC entry 244 (class 1259 OID 54194)
-- Name: tbl_accountledger; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.tbl_accountledger OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 53822)
-- Name: tbl_category; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.tbl_category OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 45968)
-- Name: tbl_group; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.tbl_group OWNER TO postgres;

--
-- TOC entry 247 (class 1259 OID 119422)
-- Name: tbl_group_printers; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.tbl_group_printers OWNER TO postgres;

--
-- TOC entry 245 (class 1259 OID 54211)
-- Name: tbl_paymentvoucher; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.tbl_paymentvoucher OWNER TO postgres;

--
-- TOC entry 248 (class 1259 OID 119457)
-- Name: tbl_printersettings; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.tbl_printersettings OWNER TO postgres;

--
-- TOC entry 239 (class 1259 OID 53865)
-- Name: tbl_product; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.tbl_product OWNER TO postgres;

--
-- TOC entry 249 (class 1259 OID 119474)
-- Name: tbl_salesbilltoken; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.tbl_salesbilltoken OWNER TO postgres;

--
-- TOC entry 242 (class 1259 OID 54101)
-- Name: tbl_salesdetails; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.tbl_salesdetails OWNER TO postgres;

--
-- TOC entry 241 (class 1259 OID 54079)
-- Name: tbl_salesmaster; Type: TABLE; Schema: public; Owner: postgres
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
    "branchId" integer
);


ALTER TABLE public.tbl_salesmaster OWNER TO postgres;

--
-- TOC entry 246 (class 1259 OID 119377)
-- Name: tbl_settings; Type: TABLE; Schema: public; Owner: postgres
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
    "ModifiedUser" character varying(100)
);


ALTER TABLE public.tbl_settings OWNER TO postgres;

--
-- TOC entry 250 (class 1259 OID 119496)
-- Name: tbl_table; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.tbl_table OWNER TO postgres;

--
-- TOC entry 243 (class 1259 OID 54183)
-- Name: tbl_tokenwiseorder; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.tbl_tokenwiseorder OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 45892)
-- Name: tbl_unit; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.tbl_unit OWNER TO postgres;

--
-- TOC entry 240 (class 1259 OID 53911)
-- Name: tbl_unitconversion; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.tbl_unitconversion OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 45654)
-- Name: tbl_user; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.tbl_user OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 45683)
-- Name: tbl_usertypes; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.tbl_usertypes OWNER TO postgres;

--
-- TOC entry 238 (class 1259 OID 53847)
-- Name: tbl_vat; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.tbl_vat OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 45866)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 45871)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- TOC entry 5154 (class 0 OID 0)
-- Dependencies: 232
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 4814 (class 2604 OID 45807)
-- Name: failed_jobs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs ALTER COLUMN id SET DEFAULT nextval('public.failed_jobs_id_seq'::regclass);


--
-- TOC entry 4816 (class 2604 OID 45825)
-- Name: jobs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jobs ALTER COLUMN id SET DEFAULT nextval('public.jobs_id_seq'::regclass);


--
-- TOC entry 4817 (class 2604 OID 45833)
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- TOC entry 4818 (class 2604 OID 45849)
-- Name: personal_access_tokens id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_access_tokens ALTER COLUMN id SET DEFAULT nextval('public.personal_access_tokens_id_seq'::regclass);


--
-- TOC entry 4819 (class 2604 OID 45872)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 4863 (class 2606 OID 45891)
-- Name: cache_locks cache_locks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cache_locks
    ADD CONSTRAINT cache_locks_pkey PRIMARY KEY (key);


--
-- TOC entry 4861 (class 2606 OID 45884)
-- Name: cache cache_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cache
    ADD CONSTRAINT cache_pkey PRIMARY KEY (key);


--
-- TOC entry 4834 (class 2606 OID 45809)
-- Name: failed_jobs failed_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_pkey PRIMARY KEY (id);


--
-- TOC entry 4836 (class 2606 OID 45811)
-- Name: failed_jobs failed_jobs_uuid_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_uuid_unique UNIQUE (uuid);


--
-- TOC entry 4838 (class 2606 OID 45818)
-- Name: job_batches job_batches_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.job_batches
    ADD CONSTRAINT job_batches_pkey PRIMARY KEY (id);


--
-- TOC entry 4840 (class 2606 OID 45827)
-- Name: jobs jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jobs
    ADD CONSTRAINT jobs_pkey PRIMARY KEY (id);


--
-- TOC entry 4843 (class 2606 OID 45835)
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- TOC entry 4845 (class 2606 OID 45842)
-- Name: password_reset_tokens password_reset_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_pkey PRIMARY KEY (email);


--
-- TOC entry 4848 (class 2606 OID 45851)
-- Name: personal_access_tokens personal_access_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_pkey PRIMARY KEY (id);


--
-- TOC entry 4850 (class 2606 OID 45853)
-- Name: personal_access_tokens personal_access_tokens_token_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_token_unique UNIQUE (token);


--
-- TOC entry 4854 (class 2606 OID 45863)
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- TOC entry 4827 (class 2606 OID 45673)
-- Name: tbl_Branch tbl_Branch_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."tbl_Branch"
    ADD CONSTRAINT "tbl_Branch_pkey" PRIMARY KEY ("branchId");


--
-- TOC entry 4927 (class 2606 OID 54239)
-- Name: tbl_accountledger tbl_accountledger_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_accountledger
    ADD CONSTRAINT tbl_accountledger_pkey PRIMARY KEY (ledger_id);


--
-- TOC entry 4878 (class 2606 OID 53828)
-- Name: tbl_category tbl_category_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_category
    ADD CONSTRAINT tbl_category_pkey PRIMARY KEY (category_id);


--
-- TOC entry 4873 (class 2606 OID 45972)
-- Name: tbl_group tbl_group_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_group
    ADD CONSTRAINT tbl_group_pkey PRIMARY KEY (group_id);


--
-- TOC entry 4951 (class 2606 OID 119428)
-- Name: tbl_group_printers tbl_groupprinters_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_group_printers
    ADD CONSTRAINT tbl_groupprinters_pkey PRIMARY KEY ("groupPrinterId");


--
-- TOC entry 4934 (class 2606 OID 54217)
-- Name: tbl_paymentvoucher tbl_paymentvoucher_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_paymentvoucher
    ADD CONSTRAINT tbl_paymentvoucher_pkey PRIMARY KEY ("paymentMasterId");


--
-- TOC entry 4955 (class 2606 OID 119463)
-- Name: tbl_printersettings tbl_printersettings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_printersettings
    ADD CONSTRAINT tbl_printersettings_pkey PRIMARY KEY ("printerSettingsId");


--
-- TOC entry 4892 (class 2606 OID 53871)
-- Name: tbl_product tbl_product_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_product
    ADD CONSTRAINT tbl_product_pkey PRIMARY KEY ("ProductCode");


--
-- TOC entry 4959 (class 2606 OID 119478)
-- Name: tbl_salesbilltoken tbl_salesbilltoken_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_salesbilltoken
    ADD CONSTRAINT tbl_salesbilltoken_pkey PRIMARY KEY ("billTokenId");


--
-- TOC entry 4915 (class 2606 OID 54107)
-- Name: tbl_salesdetails tbl_salesdetails_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_salesdetails
    ADD CONSTRAINT tbl_salesdetails_pkey PRIMARY KEY ("SalesDetailsId");


--
-- TOC entry 4907 (class 2606 OID 54088)
-- Name: tbl_salesmaster tbl_salesmaster_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_salesmaster
    ADD CONSTRAINT tbl_salesmaster_pkey PRIMARY KEY ("SalesMasterId");


--
-- TOC entry 4944 (class 2606 OID 119383)
-- Name: tbl_settings tbl_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_settings
    ADD CONSTRAINT tbl_settings_pkey PRIMARY KEY (settings_id);


--
-- TOC entry 4965 (class 2606 OID 119502)
-- Name: tbl_table tbl_table_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_table
    ADD CONSTRAINT tbl_table_pkey PRIMARY KEY (table_id);


--
-- TOC entry 4921 (class 2606 OID 54187)
-- Name: tbl_tokenwiseorder tbl_tokenwiseorder_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_tokenwiseorder
    ADD CONSTRAINT tbl_tokenwiseorder_pkey PRIMARY KEY ("tokenId");


--
-- TOC entry 4868 (class 2606 OID 45896)
-- Name: tbl_unit tbl_unit_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_unit
    ADD CONSTRAINT tbl_unit_pkey PRIMARY KEY (unit_id);


--
-- TOC entry 4899 (class 2606 OID 53917)
-- Name: tbl_unitconversion tbl_unitconversion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_unitconversion
    ADD CONSTRAINT tbl_unitconversion_pkey PRIMARY KEY ("ConversionId");


--
-- TOC entry 4825 (class 2606 OID 45660)
-- Name: tbl_user tbl_user_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_user
    ADD CONSTRAINT tbl_user_pkey PRIMARY KEY (id);


--
-- TOC entry 4832 (class 2606 OID 45689)
-- Name: tbl_usertypes tbl_usertypes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_usertypes
    ADD CONSTRAINT tbl_usertypes_pkey PRIMARY KEY ("typeId ");


--
-- TOC entry 4883 (class 2606 OID 53851)
-- Name: tbl_vat tbl_vat_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_vat
    ADD CONSTRAINT tbl_vat_pkey PRIMARY KEY (vat_id);


--
-- TOC entry 4857 (class 2606 OID 45874)
-- Name: users users_email_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_unique UNIQUE (email);


--
-- TOC entry 4859 (class 2606 OID 45876)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 4874 (class 1259 OID 53836)
-- Name: fki_tbl_category_fk_branchId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_category_fk_branchId" ON public.tbl_category USING btree ("branchId");


--
-- TOC entry 4869 (class 1259 OID 45981)
-- Name: fki_tbl_group_fk_branchId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_group_fk_branchId" ON public.tbl_group USING btree ("branchId");


--
-- TOC entry 4945 (class 1259 OID 119455)
-- Name: fki_tbl_groupprinters_fk_branchId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_groupprinters_fk_branchId" ON public.tbl_group_printers USING btree ("branchId");


--
-- TOC entry 4946 (class 1259 OID 119449)
-- Name: fki_tbl_groupprinters_fk_groupId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_groupprinters_fk_groupId" ON public.tbl_group_printers USING btree ("groupId");


--
-- TOC entry 4928 (class 1259 OID 54226)
-- Name: fki_tbl_paymentvoucher_fk_LedgerId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_paymentvoucher_fk_LedgerId" ON public.tbl_paymentvoucher USING btree ("LedgerId");


--
-- TOC entry 4929 (class 1259 OID 54232)
-- Name: fki_tbl_paymentvoucher_fk_branchId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_paymentvoucher_fk_branchId" ON public.tbl_paymentvoucher USING btree ("branchId");


--
-- TOC entry 4952 (class 1259 OID 119470)
-- Name: fki_tbl_printersettings_fk_branchId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_printersettings_fk_branchId" ON public.tbl_printersettings USING btree ("branchId");


--
-- TOC entry 4884 (class 1259 OID 53880)
-- Name: fki_tbl_product_fk_BaseUnitId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_product_fk_BaseUnitId" ON public.tbl_product USING btree ("BaseUnitId");


--
-- TOC entry 4885 (class 1259 OID 53892)
-- Name: fki_tbl_product_fk_CategoryId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_product_fk_CategoryId" ON public.tbl_product USING btree ("CategoryId");


--
-- TOC entry 4886 (class 1259 OID 53886)
-- Name: fki_tbl_product_fk_GroupId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_product_fk_GroupId" ON public.tbl_product USING btree ("GroupId");


--
-- TOC entry 4887 (class 1259 OID 53898)
-- Name: fki_tbl_product_fk_VatId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_product_fk_VatId" ON public.tbl_product USING btree ("VatId");


--
-- TOC entry 4888 (class 1259 OID 53904)
-- Name: fki_tbl_product_fk_branchId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_product_fk_branchId" ON public.tbl_product USING btree ("branchId");


--
-- TOC entry 4956 (class 1259 OID 119486)
-- Name: fki_tbl_salesbilltoken_fk_branchId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_salesbilltoken_fk_branchId" ON public.tbl_salesbilltoken USING btree ("branchId");


--
-- TOC entry 4908 (class 1259 OID 54126)
-- Name: fki_tbl_salesdetails_fk_ProductCode; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_salesdetails_fk_ProductCode" ON public.tbl_salesdetails USING btree ("ProductCode");


--
-- TOC entry 4909 (class 1259 OID 54120)
-- Name: fki_tbl_salesdetails_fk_SalesMasterId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_salesdetails_fk_SalesMasterId" ON public.tbl_salesdetails USING btree ("SalesMasterId");


--
-- TOC entry 4910 (class 1259 OID 54132)
-- Name: fki_tbl_salesdetails_fk_UnitId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_salesdetails_fk_UnitId" ON public.tbl_salesdetails USING btree ("UnitId");


--
-- TOC entry 4911 (class 1259 OID 54139)
-- Name: fki_tbl_salesdetails_fk_VatId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_salesdetails_fk_VatId" ON public.tbl_salesdetails USING btree ("VatId");


--
-- TOC entry 4912 (class 1259 OID 54145)
-- Name: fki_tbl_salesdetails_fk_branchId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_salesdetails_fk_branchId" ON public.tbl_salesdetails USING btree ("branchId");


--
-- TOC entry 4900 (class 1259 OID 54113)
-- Name: fki_tbl_salesmaster_fk_branchId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_salesmaster_fk_branchId" ON public.tbl_salesmaster USING btree ("branchId");


--
-- TOC entry 4901 (class 1259 OID 54100)
-- Name: fki_tbl_salesmaster_fk_cashierId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_salesmaster_fk_cashierId" ON public.tbl_salesmaster USING btree ("cashierId");


--
-- TOC entry 4902 (class 1259 OID 54094)
-- Name: fki_tbl_salesmaster_fk_supplierId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_salesmaster_fk_supplierId" ON public.tbl_salesmaster USING btree ("supplierId");


--
-- TOC entry 4935 (class 1259 OID 119405)
-- Name: fki_tbl_settings_fk_bank_ledger_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX fki_tbl_settings_fk_bank_ledger_id ON public.tbl_settings USING btree (bank_ledger_id);


--
-- TOC entry 4936 (class 1259 OID 119411)
-- Name: fki_tbl_settings_fk_branchId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_settings_fk_branchId" ON public.tbl_settings USING btree ("branchId");


--
-- TOC entry 4937 (class 1259 OID 119399)
-- Name: fki_tbl_settings_fk_card_ledger_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX fki_tbl_settings_fk_card_ledger_id ON public.tbl_settings USING btree (card_ledger_id);


--
-- TOC entry 4938 (class 1259 OID 119393)
-- Name: fki_tbl_settings_fk_cash_ledger_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX fki_tbl_settings_fk_cash_ledger_id ON public.tbl_settings USING btree (cash_ledger_id);


--
-- TOC entry 4960 (class 1259 OID 119511)
-- Name: fki_tbl_table_fk_branchId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_table_fk_branchId" ON public.tbl_table USING btree ("branchId");


--
-- TOC entry 4864 (class 1259 OID 45904)
-- Name: fki_tbl_unit_fk_branchId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_unit_fk_branchId" ON public.tbl_unit USING btree ("branchId");


--
-- TOC entry 4893 (class 1259 OID 53925)
-- Name: fki_tbl_unitconversion_fk_ProductCode; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_unitconversion_fk_ProductCode" ON public.tbl_unitconversion USING btree ("ProductCode");


--
-- TOC entry 4894 (class 1259 OID 53931)
-- Name: fki_tbl_unitconversion_fk_UnitId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_unitconversion_fk_UnitId" ON public.tbl_unitconversion USING btree ("UnitId");


--
-- TOC entry 4895 (class 1259 OID 53937)
-- Name: fki_tbl_unitconversion_fk_branchId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_unitconversion_fk_branchId" ON public.tbl_unitconversion USING btree ("branchId");


--
-- TOC entry 4820 (class 1259 OID 45679)
-- Name: fki_tbl_user_fk_branchId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_user_fk_branchId" ON public.tbl_user USING btree ("branchId");


--
-- TOC entry 4821 (class 1259 OID 45695)
-- Name: fki_tbl_user_fk_user_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX fki_tbl_user_fk_user_type ON public.tbl_user USING btree (user_type);


--
-- TOC entry 4828 (class 1259 OID 45703)
-- Name: fki_tbl_usertypes_fk_branchId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_usertypes_fk_branchId" ON public.tbl_usertypes USING btree ("branchId");


--
-- TOC entry 4879 (class 1259 OID 53859)
-- Name: fki_tbl_vat_fk_branchId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "fki_tbl_vat_fk_branchId" ON public.tbl_vat USING btree ("branchId");


--
-- TOC entry 4889 (class 1259 OID 53873)
-- Name: idx_ProductCode; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_ProductCode" ON public.tbl_product USING btree ("ProductCode") WITH (deduplicate_items='true');


--
-- TOC entry 4890 (class 1259 OID 53874)
-- Name: idx_Product_ProductName; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_Product_ProductName" ON public.tbl_product USING btree ("ProductName") WITH (deduplicate_items='true');


--
-- TOC entry 4913 (class 1259 OID 54114)
-- Name: idx_SalesDetailsId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_SalesDetailsId" ON public.tbl_salesdetails USING btree ("SalesDetailsId") WITH (deduplicate_items='true');


--
-- TOC entry 4903 (class 1259 OID 54084)
-- Name: idx_SalesMasterId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_SalesMasterId" ON public.tbl_salesmaster USING btree ("SalesMasterId") WITH (deduplicate_items='true');


--
-- TOC entry 4904 (class 1259 OID 54086)
-- Name: idx_SalesMaster_InvoiceDate; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_SalesMaster_InvoiceDate" ON public.tbl_salesmaster USING btree ("InvoiceDate") WITH (deduplicate_items='true');


--
-- TOC entry 4905 (class 1259 OID 54085)
-- Name: idx_SalesMaster_InvoiceNo; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_SalesMaster_InvoiceNo" ON public.tbl_salesmaster USING btree ("InvoiceNo") WITH (deduplicate_items='true');


--
-- TOC entry 4822 (class 1259 OID 45661)
-- Name: idx_User_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_User_id" ON public.tbl_user USING btree (id) WITH (deduplicate_items='true');


--
-- TOC entry 4823 (class 1259 OID 45662)
-- Name: idx_User_user_type ; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_User_user_type " ON public.tbl_user USING btree (user_type) WITH (deduplicate_items='true');


--
-- TOC entry 4922 (class 1259 OID 54204)
-- Name: idx_accountledger_ModifiedUser; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_accountledger_ModifiedUser" ON public.tbl_accountledger USING btree ("ModifiedUser") WITH (deduplicate_items='true');


--
-- TOC entry 4923 (class 1259 OID 54203)
-- Name: idx_accountledger_accountgroupId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_accountledger_accountgroupId" ON public.tbl_accountledger USING btree ("accountgroupId") WITH (deduplicate_items='true');


--
-- TOC entry 4924 (class 1259 OID 54202)
-- Name: idx_accountledger_ledger_code; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_accountledger_ledger_code ON public.tbl_accountledger USING btree (ledger_code) WITH (deduplicate_items='true');


--
-- TOC entry 4925 (class 1259 OID 54240)
-- Name: idx_accountledger_ledger_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_accountledger_ledger_id ON public.tbl_accountledger USING btree (ledger_id) WITH (deduplicate_items='true');


--
-- TOC entry 4875 (class 1259 OID 53829)
-- Name: idx_category_category_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_category_category_id ON public.tbl_category USING btree (category_id) WITH (deduplicate_items='true');


--
-- TOC entry 4876 (class 1259 OID 53830)
-- Name: idx_category_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_category_name ON public.tbl_category USING btree (category_name) WITH (deduplicate_items='true');


--
-- TOC entry 4947 (class 1259 OID 119429)
-- Name: idx_groupPrinterId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_groupPrinterId" ON public.tbl_group_printers USING btree ("groupPrinterId") WITH (deduplicate_items='true');


--
-- TOC entry 4948 (class 1259 OID 119430)
-- Name: idx_groupPrinter_groupName; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_groupPrinter_groupName" ON public.tbl_group_printers USING btree ("groupName") WITH (deduplicate_items='true');


--
-- TOC entry 4949 (class 1259 OID 119431)
-- Name: idx_groupPrinter_printerName; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_groupPrinter_printerName" ON public.tbl_group_printers USING btree ("printerName") WITH (deduplicate_items='true');


--
-- TOC entry 4870 (class 1259 OID 45973)
-- Name: idx_group_group_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_group_group_id ON public.tbl_group USING btree (group_id) WITH (deduplicate_items='true');


--
-- TOC entry 4871 (class 1259 OID 45974)
-- Name: idx_group_group_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_group_group_name ON public.tbl_group USING btree (group_name) WITH (deduplicate_items='true');


--
-- TOC entry 4930 (class 1259 OID 54219)
-- Name: idx_paymentvoucher_LedgerId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_paymentvoucher_LedgerId" ON public.tbl_paymentvoucher USING btree ("LedgerId") WITH (deduplicate_items='true');


--
-- TOC entry 4931 (class 1259 OID 54220)
-- Name: idx_paymentvoucher_ModifiedUser; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_paymentvoucher_ModifiedUser" ON public.tbl_paymentvoucher USING btree ("ModifiedUser") WITH (deduplicate_items='true');


--
-- TOC entry 4932 (class 1259 OID 54218)
-- Name: idx_paymentvoucher_paymentMasterId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_paymentvoucher_paymentMasterId" ON public.tbl_paymentvoucher USING btree ("paymentMasterId") WITH (deduplicate_items='true');


--
-- TOC entry 4953 (class 1259 OID 119464)
-- Name: idx_printerSettingsId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_printerSettingsId" ON public.tbl_printersettings USING btree ("printerSettingsId") WITH (deduplicate_items='true');


--
-- TOC entry 4957 (class 1259 OID 119480)
-- Name: idx_salesbillToken_billTokenId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_salesbillToken_billTokenId" ON public.tbl_salesbilltoken USING btree ("billTokenId") WITH (deduplicate_items='true');


--
-- TOC entry 4939 (class 1259 OID 119387)
-- Name: idx_settings_bank_ledger_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_settings_bank_ledger_id ON public.tbl_settings USING btree (bank_ledger_id) WITH (deduplicate_items='true');


--
-- TOC entry 4940 (class 1259 OID 119386)
-- Name: idx_settings_card_ledger_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_settings_card_ledger_id ON public.tbl_settings USING btree (card_ledger_id) WITH (deduplicate_items='true');


--
-- TOC entry 4941 (class 1259 OID 119385)
-- Name: idx_settings_cash_ledger_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_settings_cash_ledger_id ON public.tbl_settings USING btree (cash_ledger_id) WITH (deduplicate_items='true');


--
-- TOC entry 4942 (class 1259 OID 119384)
-- Name: idx_settings_settings_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_settings_settings_id ON public.tbl_settings USING btree (settings_id) WITH (deduplicate_items='true');


--
-- TOC entry 4961 (class 1259 OID 119503)
-- Name: idx_table_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_table_id ON public.tbl_table USING btree (table_id) WITH (deduplicate_items='true');


--
-- TOC entry 4962 (class 1259 OID 119505)
-- Name: idx_table_table_group; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_table_table_group ON public.tbl_table USING btree (table_group) WITH (deduplicate_items='true');


--
-- TOC entry 4963 (class 1259 OID 119504)
-- Name: idx_table_table_number; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_table_table_number ON public.tbl_table USING btree (table_number) WITH (deduplicate_items='true');


--
-- TOC entry 4916 (class 1259 OID 54189)
-- Name: idx_tokenwiseorder_OrderId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_tokenwiseorder_OrderId" ON public.tbl_tokenwiseorder USING btree ("OrderId") WITH (deduplicate_items='true');


--
-- TOC entry 4917 (class 1259 OID 54190)
-- Name: idx_tokenwiseorder_OrderNo; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_tokenwiseorder_OrderNo" ON public.tbl_tokenwiseorder USING btree ("OrderNo") WITH (deduplicate_items='true');


--
-- TOC entry 4918 (class 1259 OID 54188)
-- Name: idx_tokenwiseorder_tokenId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_tokenwiseorder_tokenId" ON public.tbl_tokenwiseorder USING btree ("tokenId") WITH (deduplicate_items='true');


--
-- TOC entry 4919 (class 1259 OID 54191)
-- Name: idx_tokenwiseorder_tokenNo; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_tokenwiseorder_tokenNo" ON public.tbl_tokenwiseorder USING btree ("tokenNo") WITH (deduplicate_items='true');


--
-- TOC entry 4865 (class 1259 OID 45898)
-- Name: idx_unit_branchId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_unit_branchId" ON public.tbl_unit USING btree ("branchId") WITH (deduplicate_items='true');


--
-- TOC entry 4866 (class 1259 OID 45897)
-- Name: idx_unit_unit_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_unit_unit_id ON public.tbl_unit USING btree (unit_id) WITH (deduplicate_items='true');


--
-- TOC entry 4896 (class 1259 OID 53918)
-- Name: idx_unitconversion_ConversionId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_unitconversion_ConversionId" ON public.tbl_unitconversion USING btree ("ConversionId") WITH (deduplicate_items='true');


--
-- TOC entry 4897 (class 1259 OID 53919)
-- Name: idx_unitconversion_ProductCode; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_unitconversion_ProductCode" ON public.tbl_unitconversion USING btree ("ProductCode") WITH (deduplicate_items='true');


--
-- TOC entry 4829 (class 1259 OID 45696)
-- Name: idx_usertype_typeId ; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_usertype_typeId " ON public.tbl_usertypes USING btree ("typeId ") WITH (deduplicate_items='true');


--
-- TOC entry 4830 (class 1259 OID 45697)
-- Name: idx_usertype_userType; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_usertype_userType" ON public.tbl_usertypes USING btree ("userType") WITH (deduplicate_items='true');


--
-- TOC entry 4880 (class 1259 OID 53853)
-- Name: idx_vatName; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_vatName" ON public.tbl_vat USING btree ("vatName") WITH (deduplicate_items='true');


--
-- TOC entry 4881 (class 1259 OID 53852)
-- Name: idx_vat_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_vat_id ON public.tbl_vat USING btree (vat_id) WITH (deduplicate_items='true');


--
-- TOC entry 4841 (class 1259 OID 45828)
-- Name: jobs_queue_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX jobs_queue_index ON public.jobs USING btree (queue);


--
-- TOC entry 4846 (class 1259 OID 45854)
-- Name: personal_access_tokens_expires_at_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX personal_access_tokens_expires_at_index ON public.personal_access_tokens USING btree (expires_at);


--
-- TOC entry 4851 (class 1259 OID 45855)
-- Name: personal_access_tokens_tokenable_type_tokenable_id_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX personal_access_tokens_tokenable_type_tokenable_id_index ON public.personal_access_tokens USING btree (tokenable_type, tokenable_id);


--
-- TOC entry 4852 (class 1259 OID 45864)
-- Name: sessions_last_activity_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX sessions_last_activity_index ON public.sessions USING btree (last_activity);


--
-- TOC entry 4855 (class 1259 OID 45865)
-- Name: sessions_user_id_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX sessions_user_id_index ON public.sessions USING btree (user_id);


--
-- TOC entry 4971 (class 2606 OID 53831)
-- Name: tbl_category tbl_category_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_category
    ADD CONSTRAINT "tbl_category_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 4970 (class 2606 OID 45976)
-- Name: tbl_group tbl_group_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_group
    ADD CONSTRAINT "tbl_group_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 4995 (class 2606 OID 119450)
-- Name: tbl_group_printers tbl_groupprinters_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_group_printers
    ADD CONSTRAINT "tbl_groupprinters_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 4996 (class 2606 OID 119444)
-- Name: tbl_group_printers tbl_groupprinters_fk_groupId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_group_printers
    ADD CONSTRAINT "tbl_groupprinters_fk_groupId" FOREIGN KEY ("groupId") REFERENCES public.tbl_group(group_id);


--
-- TOC entry 4989 (class 2606 OID 54241)
-- Name: tbl_paymentvoucher tbl_paymentvoucher_fk_LedgerId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_paymentvoucher
    ADD CONSTRAINT "tbl_paymentvoucher_fk_LedgerId" FOREIGN KEY ("LedgerId") REFERENCES public.tbl_accountledger(ledger_id);


--
-- TOC entry 4990 (class 2606 OID 54227)
-- Name: tbl_paymentvoucher tbl_paymentvoucher_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_paymentvoucher
    ADD CONSTRAINT "tbl_paymentvoucher_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 4997 (class 2606 OID 119465)
-- Name: tbl_printersettings tbl_printersettings_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_printersettings
    ADD CONSTRAINT "tbl_printersettings_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 4973 (class 2606 OID 53875)
-- Name: tbl_product tbl_product_fk_BaseUnitId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_product
    ADD CONSTRAINT "tbl_product_fk_BaseUnitId" FOREIGN KEY ("BaseUnitId") REFERENCES public.tbl_unit(unit_id);


--
-- TOC entry 4974 (class 2606 OID 53887)
-- Name: tbl_product tbl_product_fk_CategoryId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_product
    ADD CONSTRAINT "tbl_product_fk_CategoryId" FOREIGN KEY ("CategoryId") REFERENCES public.tbl_category(category_id);


--
-- TOC entry 4975 (class 2606 OID 53881)
-- Name: tbl_product tbl_product_fk_GroupId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_product
    ADD CONSTRAINT "tbl_product_fk_GroupId" FOREIGN KEY ("GroupId") REFERENCES public.tbl_group(group_id);


--
-- TOC entry 4976 (class 2606 OID 53893)
-- Name: tbl_product tbl_product_fk_VatId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_product
    ADD CONSTRAINT "tbl_product_fk_VatId" FOREIGN KEY ("VatId") REFERENCES public.tbl_vat(vat_id);


--
-- TOC entry 4977 (class 2606 OID 53899)
-- Name: tbl_product tbl_product_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_product
    ADD CONSTRAINT "tbl_product_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 4998 (class 2606 OID 119481)
-- Name: tbl_salesbilltoken tbl_salesbilltoken_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_salesbilltoken
    ADD CONSTRAINT "tbl_salesbilltoken_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 4984 (class 2606 OID 54121)
-- Name: tbl_salesdetails tbl_salesdetails_fk_ProductCode; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_salesdetails
    ADD CONSTRAINT "tbl_salesdetails_fk_ProductCode" FOREIGN KEY ("ProductCode") REFERENCES public.tbl_product("ProductCode");


--
-- TOC entry 4985 (class 2606 OID 54115)
-- Name: tbl_salesdetails tbl_salesdetails_fk_SalesMasterId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_salesdetails
    ADD CONSTRAINT "tbl_salesdetails_fk_SalesMasterId" FOREIGN KEY ("SalesMasterId") REFERENCES public.tbl_salesmaster("SalesMasterId");


--
-- TOC entry 4986 (class 2606 OID 54127)
-- Name: tbl_salesdetails tbl_salesdetails_fk_UnitId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_salesdetails
    ADD CONSTRAINT "tbl_salesdetails_fk_UnitId" FOREIGN KEY ("UnitId") REFERENCES public.tbl_unit(unit_id);


--
-- TOC entry 4987 (class 2606 OID 54134)
-- Name: tbl_salesdetails tbl_salesdetails_fk_VatId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_salesdetails
    ADD CONSTRAINT "tbl_salesdetails_fk_VatId" FOREIGN KEY ("VatId") REFERENCES public.tbl_vat(vat_id);


--
-- TOC entry 4988 (class 2606 OID 54140)
-- Name: tbl_salesdetails tbl_salesdetails_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_salesdetails
    ADD CONSTRAINT "tbl_salesdetails_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 4981 (class 2606 OID 54108)
-- Name: tbl_salesmaster tbl_salesmaster_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_salesmaster
    ADD CONSTRAINT "tbl_salesmaster_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 4982 (class 2606 OID 54095)
-- Name: tbl_salesmaster tbl_salesmaster_fk_cashierId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_salesmaster
    ADD CONSTRAINT "tbl_salesmaster_fk_cashierId" FOREIGN KEY ("cashierId") REFERENCES public.tbl_usertypes("typeId ");


--
-- TOC entry 4983 (class 2606 OID 54089)
-- Name: tbl_salesmaster tbl_salesmaster_fk_supplierId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_salesmaster
    ADD CONSTRAINT "tbl_salesmaster_fk_supplierId" FOREIGN KEY ("supplierId") REFERENCES public.tbl_usertypes("typeId ");


--
-- TOC entry 4991 (class 2606 OID 119400)
-- Name: tbl_settings tbl_settings_fk_bank_ledger_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_settings
    ADD CONSTRAINT tbl_settings_fk_bank_ledger_id FOREIGN KEY (bank_ledger_id) REFERENCES public.tbl_accountledger(ledger_id);


--
-- TOC entry 4992 (class 2606 OID 119406)
-- Name: tbl_settings tbl_settings_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_settings
    ADD CONSTRAINT "tbl_settings_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 4993 (class 2606 OID 119394)
-- Name: tbl_settings tbl_settings_fk_card_ledger_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_settings
    ADD CONSTRAINT tbl_settings_fk_card_ledger_id FOREIGN KEY (card_ledger_id) REFERENCES public.tbl_accountledger(ledger_id);


--
-- TOC entry 4994 (class 2606 OID 119388)
-- Name: tbl_settings tbl_settings_fk_cash_ledger_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_settings
    ADD CONSTRAINT tbl_settings_fk_cash_ledger_id FOREIGN KEY (cash_ledger_id) REFERENCES public.tbl_accountledger(ledger_id);


--
-- TOC entry 4999 (class 2606 OID 119506)
-- Name: tbl_table tbl_table_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_table
    ADD CONSTRAINT "tbl_table_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 4969 (class 2606 OID 45899)
-- Name: tbl_unit tbl_unit_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_unit
    ADD CONSTRAINT "tbl_unit_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 4978 (class 2606 OID 53920)
-- Name: tbl_unitconversion tbl_unitconversion_fk_ProductCode; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_unitconversion
    ADD CONSTRAINT "tbl_unitconversion_fk_ProductCode" FOREIGN KEY ("ProductCode") REFERENCES public.tbl_product("ProductCode");


--
-- TOC entry 4979 (class 2606 OID 53926)
-- Name: tbl_unitconversion tbl_unitconversion_fk_UnitId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_unitconversion
    ADD CONSTRAINT "tbl_unitconversion_fk_UnitId" FOREIGN KEY ("UnitId") REFERENCES public.tbl_unit(unit_id);


--
-- TOC entry 4980 (class 2606 OID 53932)
-- Name: tbl_unitconversion tbl_unitconversion_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_unitconversion
    ADD CONSTRAINT "tbl_unitconversion_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 4966 (class 2606 OID 45674)
-- Name: tbl_user tbl_user_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_user
    ADD CONSTRAINT "tbl_user_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 4967 (class 2606 OID 45690)
-- Name: tbl_user tbl_user_fk_user_type; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_user
    ADD CONSTRAINT tbl_user_fk_user_type FOREIGN KEY (user_type) REFERENCES public.tbl_usertypes("typeId ");


--
-- TOC entry 4968 (class 2606 OID 45698)
-- Name: tbl_usertypes tbl_usertypes_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_usertypes
    ADD CONSTRAINT "tbl_usertypes_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


--
-- TOC entry 4972 (class 2606 OID 53854)
-- Name: tbl_vat tbl_vat_fk_branchId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_vat
    ADD CONSTRAINT "tbl_vat_fk_branchId" FOREIGN KEY ("branchId") REFERENCES public."tbl_Branch"("branchId");


-- Completed on 2025-11-10 17:11:05

--
-- PostgreSQL database dump complete
--

\unrestrict m48ohFcEqENYRouSM7LAlmL8GAVKrngkcJ374in6q9uuBs6eaab50zqWX5TYW1J

