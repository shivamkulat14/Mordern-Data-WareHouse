/*
============================================================
Script: Bronze Layer Data Validation
============================================================

Script Purpose:
    This script validates the data loaded into the Bronze
    Layer by performing the following checks:

    - Table existence verification
    - Record count verification
    - Empty table detection
    - Column structure verification
    - Raw data inspection
    - Missing value identification
    - Duplicate ID identification

    This script does not modify or delete any data.

============================================================
*/


-- =========================================================
-- 1. Table Existence Verification
-- =========================================================

SELECT
    table_schema,
    table_name
FROM information_schema.tables
WHERE table_schema = 'bronze'
    AND table_type = 'BASE TABLE'
ORDER BY table_name;


-- =========================================================
-- 2. Record Count Verification
-- =========================================================

SELECT 'crm_cust_info' AS table_name, COUNT(*) AS total_records
FROM bronze.crm_cust_info

UNION ALL

SELECT 'crm_prd_info', COUNT(*)
FROM bronze.crm_prd_info

UNION ALL

SELECT 'crm_sales_details', COUNT(*)
FROM bronze.crm_sales_details

UNION ALL

SELECT 'erp_cust_az12', COUNT(*)
FROM bronze.erp_cust_az12

UNION ALL

SELECT 'erp_loc_a101', COUNT(*)
FROM bronze.erp_loc_a101

UNION ALL

SELECT 'erp_px_cat_g1v2', COUNT(*)
FROM bronze.erp_px_cat_g1v2;


-- =========================================================
-- 3. Empty Table Detection
-- =========================================================

WITH table_counts AS (

    SELECT 'crm_cust_info' AS table_name, COUNT(*) AS total_records
    FROM bronze.crm_cust_info

    UNION ALL

    SELECT 'crm_prd_info', COUNT(*)
    FROM bronze.crm_prd_info

    UNION ALL

    SELECT 'crm_sales_details', COUNT(*)
    FROM bronze.crm_sales_details

    UNION ALL

    SELECT 'erp_cust_az12', COUNT(*)
    FROM bronze.erp_cust_az12

    UNION ALL

    SELECT 'erp_loc_a101', COUNT(*)
    FROM bronze.erp_loc_a101

    UNION ALL

    SELECT 'erp_px_cat_g1v2', COUNT(*)
    FROM bronze.erp_px_cat_g1v2
)

SELECT
    table_name,
    total_records,
    CASE
        WHEN total_records = 0 THEN 'EMPTY'
        ELSE 'NOT EMPTY'
    END AS validation_status
FROM table_counts;


-- =========================================================
-- 4. Column Structure Verification
-- =========================================================

SELECT
    table_name,
    ordinal_position,
    column_name,
    data_type,
    character_maximum_length,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'bronze'
ORDER BY table_name, ordinal_position;


-- =========================================================
-- 5. Raw Data Inspection
-- =========================================================

SELECT * FROM bronze.crm_cust_info LIMIT 10;

SELECT * FROM bronze.crm_prd_info LIMIT 10;

SELECT * FROM bronze.crm_sales_details LIMIT 10;

SELECT * FROM bronze.erp_cust_az12 LIMIT 10;

SELECT * FROM bronze.erp_loc_a101 LIMIT 10;

SELECT * FROM bronze.erp_px_cat_g1v2 LIMIT 10;


-- =========================================================
-- 6. Missing Identifier Verification
-- =========================================================

SELECT 'crm_cust_info' AS table_name, COUNT(*) AS missing_ids
FROM bronze.crm_cust_info
WHERE cst_id IS NULL

UNION ALL

SELECT 'crm_prd_info', COUNT(*)
FROM bronze.crm_prd_info
WHERE prd_id IS NULL

UNION ALL

SELECT 'crm_sales_details', COUNT(*)
FROM bronze.crm_sales_details
WHERE sls_ord_num IS NULL

UNION ALL

SELECT 'erp_cust_az12', COUNT(*)
FROM bronze.erp_cust_az12
WHERE cid IS NULL

UNION ALL

SELECT 'erp_loc_a101', COUNT(*)
FROM bronze.erp_loc_a101
WHERE cid IS NULL

UNION ALL

SELECT 'erp_px_cat_g1v2', COUNT(*)
FROM bronze.erp_px_cat_g1v2
WHERE id IS NULL;


-- =========================================================
-- 7. Duplicate Identifier Identification
-- =========================================================

SELECT
    cst_id,
    COUNT(*) AS occurrences
FROM bronze.crm_cust_info
GROUP BY cst_id
HAVING COUNT(*) > 1;


SELECT
    prd_id,
    COUNT(*) AS occurrences
FROM bronze.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*) > 1;


SELECT
    cid,
    COUNT(*) AS occurrences
FROM bronze.erp_cust_az12
GROUP BY cid
HAVING COUNT(*) > 1;


SELECT
    cid,
    COUNT(*) AS occurrences
FROM bronze.erp_loc_a101
GROUP BY cid
HAVING COUNT(*) > 1;


SELECT
    id,
    COUNT(*) AS occurrences
FROM bronze.erp_px_cat_g1v2
GROUP BY id
HAVING COUNT(*) > 1;
