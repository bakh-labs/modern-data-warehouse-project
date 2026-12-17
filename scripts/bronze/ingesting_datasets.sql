/*
========================================================================================================
Use this script to load CRM and ERP datasets from source to bronze tables.
========================================================================================================
*/



/*
LOADING CRM DATASETS;
*/

-- customer_info
TRUNCATE TABLE bronze.crm_cust_info;

COPY bronze.crm_cust_info
FROM 'C:\Development\Data-Engineering\Data-Warehouse-Project\01_datasets\source_crm\cust_info.csv'
WITH (
	FORMAT CSV,
	HEADER TRUE,
	DELIMITER ','
);

SELECT COUNT(*) FROM bronze.crm_cust_info;


-- product_info
TRUNCATE TABLE bronze.crm_prd_info;

COPY bronze.crm_prd_info
FROM 'C:\Development\Data-Engineering\Data-Warehouse-Project\01_datasets\source_crm\prd_info.csv'
WITH (
	FORMAT CSV,
	HEADER TRUE,
	DELIMITER ','
);

SELECT COUNT(*) FROM bronze.crm_prd_info;


-- sales_details_info
TRUNCATE TABLE bronze.crm_sales_details_info;

COPY bronze.crm_sales_details_info
FROM 'C:\Development\Data-Engineering\Data-Warehouse-Project\01_datasets\source_crm\sales_details.csv'
WITH (
	FORMAT CSV,
	HEADER TRUE,
	DELIMITER ','
);

SELECT COUNT(*) FROM bronze.crm_sales_details_info;


/*
LOADING ERP DATASETS;
*/


-- erp_cust_az12 
TRUNCATE TABLE bronze.erp_cust_az12;

COPY bronze.erp_cust_az12
FROM 'C:\Development\Data-Engineering\Data-Warehouse-Project\01_datasets\source_erp\CUST_AZ12.csv'
WITH (
FORMAT CSV,
HEADER TRUE,
DELIMITER ','
);

SELECT COUNT(*) FROM bronze.erp_cust_az12;

-- erp_loc_a101
TRUNCATE TABLE bronze.erp_loc_a101;

COPY bronze.erp_loc_a101
FROM 'C:\Development\Data-Engineering\Data-Warehouse-Project\01_datasets\source_erp\LOC_A101.csv'
WITH (
FORMAT CSV,
HEADER TRUE,
DELIMITER ','
);

SELECT COUNT(*) FROM bronze.erp_loc_a101;

-- erp_px_cat_g1v2
TRUNCATE TABLE bronze.erp_px_cat_g1v2;

COPY bronze.erp_px_cat_g1v2
FROM 'C:\Development\Data-Engineering\Data-Warehouse-Project\01_datasets\source_erp\PX_CAT_G1V2.csv'
WITH (
FORMAT CSV,
HEADER TRUE,
DELIMITER ','
);

SELECT COUNT(*) FROM bronze.erp_px_cat_g1v2;
