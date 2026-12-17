/*
===============================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===============================================================================
Script Purpose:
    This stored procedure loads data into the 'bronze' schema from external CSV files.
    It performs the following actions:
    - Truncates the bronze tables before loading data.
    - Uses the `COPY` command to load data from csv Files to bronze tables.

Parameters:
    None.
      This stored procedure does not accept any parameters or return any values.

Usage Example:
    CALL bronze.load_bronze;

Note:
    The COPY paths point to 'C:your_path'.
    Change them to the folder where you saved the datasets.
===============================================================================
*/

CREATE OR REPLACE PROCEDURE bronze.load_bronze() 
LANGUAGE plpgsql 
AS $$
DECLARE 
	StartTime TIMESTAMP;
	EndTime TIMESTAMP;
	LoadDuration INTERVAL;
BEGIN

	RAISE NOTICE '==================================================';
	RAISE NOTICE 'Loading Bronze Layer';
	RAISE NOTICE '==================================================';

	RAISE NOTICE '--------------------------------------------------';
	RAISE NOTICE 'Loading CRM TABLES';
	RAISE NOTICE '--------------------------------------------------';

	-- TIMING START
	StartTime := CLOCK_TIMESTAMP();
	RAISE NOTICE 'Loading started at: %', StartTime;
	
	-- Truncating Table
	TRUNCATE TABLE bronze.crm_cust_info;
	
	-- Inserting Data
	COPY bronze.crm_cust_info
	FROM 'C:\Development\Data-Engineering\Data-Warehouse-Project\01_datasets\source_crm\cust_info.csv'
	WITH (
		FORMAT CSV,
		HEADER TRUE,
		DELIMITER ','
	);
	
	-- Truncating Table
	TRUNCATE TABLE bronze.crm_prd_info;

	-- Inserting Data
	COPY bronze.crm_prd_info
	FROM 'C:\Development\Data-Engineering\Data-Warehouse-Project\01_datasets\source_crm\prd_info.csv'
	WITH (
		FORMAT CSV,
		HEADER TRUE,
		DELIMITER ','
	);
	
	-- Truncating Table
	TRUNCATE TABLE bronze.crm_sales_details_info;

	-- Inserting Data
	COPY bronze.crm_sales_details_info
	FROM 'C:\Development\Data-Engineering\Data-Warehouse-Project\01_datasets\source_crm\sales_details.csv'
	WITH (
		FORMAT CSV,
		HEADER TRUE,
		DELIMITER ','
	);

	--TIMING END
	EndTime := CLOCK_TIMESTAMP();
	RAISE NOTICE 'Loading ended at: %', EndTime;
	LoadDuration := EndTime - StartTime;
	RAISE NOTICE 'Load Duration: %', LoadDuration;
	
	RAISE NOTICE '--------------------------------------------------';
	RAISE NOTICE 'Loading ERM TABLES';
	RAISE NOTICE '--------------------------------------------------';

    --TIMING START
	StartTime := CLOCK_TIMESTAMP();
	RAISE NOTICE 'Loading started at: %', StartTime;

	-- Truncating Table
	TRUNCATE TABLE bronze.erp_cust_az12;

	-- Inserting Data
	COPY bronze.erp_cust_az12
	FROM 'C:\Development\Data-Engineering\Data-Warehouse-Project\01_datasets\source_erp\CUST_AZ12.csv'
	WITH (
	FORMAT CSV,
	HEADER TRUE,
	DELIMITER ','
	);
	
	-- Truncating Table
	TRUNCATE TABLE bronze.erp_loc_a101;

	-- Inserting Data
	COPY bronze.erp_loc_a101
	FROM 'C:\Development\Data-Engineering\Data-Warehouse-Project\01_datasets\source_erp\LOC_A101.csv'
	WITH (
	FORMAT CSV,
	HEADER TRUE,
	DELIMITER ','
	);
	
	-- Truncating Table
	TRUNCATE TABLE bronze.erp_px_cat_g1v2;

	-- Inserting Data
	COPY bronze.erp_px_cat_g1v2
	FROM 'C:\Development\Data-Engineering\Data-Warehouse-Project\01_datasets\source_erp\PX_CAT_G1V2.csv'
	WITH (
	FORMAT CSV,
	HEADER TRUE,
	DELIMITER ','
	);

	--TIMING END
	EndTime := CLOCK_TIMESTAMP();
	RAISE NOTICE 'Loading ended at: %', EndTime;
	LoadDuration := EndTime - StartTime;
	RAISE NOTICE 'Load Duration: %', LoadDuration;

    -- Error handling
	EXCEPTION
	    WHEN OTHERS THEN
	        RAISE NOTICE '================================';
	        RAISE NOTICE 'ERROR OCCURRED!';
	        RAISE NOTICE 'Error message: %', SQLERRM;
	        RAISE NOTICE 'Error code: %', SQLSTATE;
	        RAISE NOTICE '================================';
	
	        RAISE;
END $$


-- HOW TO CALL THE STORED PROCEDURE
CALL bronze.load_bronze();
