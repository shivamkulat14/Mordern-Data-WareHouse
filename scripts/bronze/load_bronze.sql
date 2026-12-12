/*
============================================================
Script: Bronze Layer Data Ingestion
============================================================

Script Purpose:
    This stored procedure loads raw data from CRM and ERP
    source systems into the respective Bronze Layer tables.

    Operations performed:
        - Truncating existing tables.
        - Bulk loading CSV datasets.
        - Execution progress logging.
        - Individual table load duration tracking.
        - Total batch duration tracking.
        - Error handling and error propagation.

    Load Type       : Full Load
    Load Strategy   : Truncate & Load
    Processing Type : Batch Processing

Usage:
    CALL bronze.load_bronze();

WARNING:
    Executing this procedure replaces all existing records
    in the Bronze Layer tables with fresh source data.

    Ensure that all source files are available and
    accessible to the PostgreSQL server before execution.

============================================================
*/


CREATE OR REPLACE PROCEDURE bronze.load_bronze()
LANGUAGE plpgsql
AS $$

DECLARE 
	start_time TIMESTAMPTZ;
	end_time TIMESTAMPTZ;
	batch_start_time TIMESTAMPTZ;
    batch_end_time TIMESTAMPTZ;
BEGIN

	batch_start_time := clock_timestamp();
	
    RAISE NOTICE '========================================';
    RAISE NOTICE 'Loading Bronze Layer';
    RAISE NOTICE '========================================';


    RAISE NOTICE '----------------------------------------';
    RAISE NOTICE 'Loading CRM Tables';
    RAISE NOTICE '----------------------------------------';
 
	start_time := clock_timestamp();
 
    RAISE NOTICE 'Truncating Table: bronze.crm_cust_info';
    TRUNCATE TABLE bronze.crm_cust_info;

    RAISE NOTICE 'Loading Table: bronze.crm_cust_info';
    COPY bronze.crm_cust_info
    FROM 'C:/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_crm/cust_info.csv'
    WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

	end_time := clock_timestamp();
	RAISE NOTICE 'Load Duration: % seconds',
		EXTRACT(EPOCH FROM (end_time - start_time));
	RAISE NOTICE '----------------------------------------';
	RAISE NOTICE '----------------------------------------';
		
	 start_time := clock_timestamp();
    RAISE NOTICE 'Truncating Table: bronze.crm_prd_info';
    TRUNCATE TABLE bronze.crm_prd_info;

    RAISE NOTICE 'Loading Table: bronze.crm_prd_info';
    COPY bronze.crm_prd_info
    FROM 'C:/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_crm/prd_info.csv'
    WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

	end_time := clock_timestamp();

    RAISE NOTICE 'Load Duration: % seconds',
        EXTRACT(EPOCH FROM (end_time - start_time));
		RAISE NOTICE '----------------------------------------';
		RAISE NOTICE '----------------------------------------';

	start_time:= clock_timestamp();

    RAISE NOTICE 'Truncating Table: bronze.crm_sales_details';
    TRUNCATE TABLE bronze.crm_sales_details;

    RAISE NOTICE 'Loading Table: bronze.crm_sales_details';
    COPY bronze.crm_sales_details
    FROM 'C:/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_crm/sales_details.csv'
    WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

	end_time := clock_timestamp();

    RAISE NOTICE 'Load Duration: % seconds',
        EXTRACT(EPOCH FROM (end_time - start_time));
		RAISE NOTICE '----------------------------------------';


    RAISE NOTICE '----------------------------------------';
    RAISE NOTICE 'Loading ERP Tables';
    RAISE NOTICE '----------------------------------------';

	start_time := clock_timestamp();
	
    RAISE NOTICE 'Truncating Table: bronze.erp_cust_az12';
    TRUNCATE TABLE bronze.erp_cust_az12;

    RAISE NOTICE 'Loading Table: bronze.erp_cust_az12';
    COPY bronze.erp_cust_az12
    FROM 'C:/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_erp/CUST_AZ12.csv'
    WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

	end_time := clock_timestamp();

    RAISE NOTICE 'Load Duration: % seconds',
        EXTRACT(EPOCH FROM (end_time - start_time));
		RAISE NOTICE '----------------------------------------';
		RAISE NOTICE '----------------------------------------';

	start_time := clock_timestamp();

    RAISE NOTICE 'Truncating Table: bronze.erp_loc_a101';
    TRUNCATE TABLE bronze.erp_loc_a101;

    RAISE NOTICE 'Loading Table: bronze.erp_loc_a101';
    COPY bronze.erp_loc_a101
    FROM 'C:/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_erp/LOC_A101.csv'
    WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

	end_time := clock_timestamp();

    RAISE NOTICE 'Load Duration: % seconds',
        EXTRACT(EPOCH FROM (end_time - start_time));
		RAISE NOTICE '----------------------------------------';
		RAISE NOTICE '----------------------------------------';

	start_time := clock_timestamp();

    RAISE NOTICE 'Truncating Table: bronze.erp_px_cat_g1v2';
    TRUNCATE TABLE bronze.erp_px_cat_g1v2;

    RAISE NOTICE 'Loading Table: bronze.erp_px_cat_g1v2';
    COPY bronze.erp_px_cat_g1v2
    FROM 'C:/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_erp/PX_CAT_G1V2.csv'
    WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

	end_time := clock_timestamp();

    RAISE NOTICE 'Load Duration: % seconds',
        EXTRACT(EPOCH FROM (end_time - start_time));
		RAISE NOTICE '----------------------------------------';


    RAISE NOTICE '========================================';
    RAISE NOTICE 'Bronze Layer Loading Completed Successfully';
    RAISE NOTICE '========================================';


	batch_end_time:= clock_timestamp();
	RAISE NOTICE 'Total Batch Duration : % seconds',
		EXTRACT (EPOCH FROM (batch_end_time - batch_start_time));

EXCEPTION 
	WHEN OTHERS THEN 
		RAISE NOTICE '========================================';
		RAISE NOTICE 'Error Massage : %', SQLERRM;
		RAISE NOTICE 'Error Code : %', SQLSTATE;
		RAISE NOTICE 'Bronze Layer Loading Failed';
		RAISE NOTICE '========================================';		
	RAISE;	

END;
$$;

CALL bronze.load_bronze();







