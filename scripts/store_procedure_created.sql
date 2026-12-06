CREATE OR ALTER PROCEDURE bronze.load_bronze 
AS
BEGIN
	print '============================================';
	print'-----------LOAD CRM--------------------------';
	print'=============================================';
	TRUNCATE TABLE bronze.crm_cust_info;
	------Insert table----
	BULK INSERT bronze.crm_cust_info
	FROM 'C:\datawarehouse_project\datasets\Source_crm\cust_info.csv'
	WITH(
	FIRSTROW = 2,
	FIELDTERMINATOR =',',
	TABLOCK
	);

	TRUNCATE TABLE bronze.crm_prd_info;
	------Insert table----
	BULK INSERT bronze.crm_prd_info
	FROM 'C:\datawarehouse_project\datasets\Source_crm\prd_info.csv'
	WITH(
	FIRSTROW = 2,
	FIELDTERMINATOR =',',
	TABLOCK
	);
	TRUNCATE TABLE bronze.crm_sales_details;
	------Insert table----
	BULK INSERT bronze.crm_sales_details
	FROM 'C:\datawarehouse_project\datasets\Source_crm\sales_details.csv'
	WITH(
	FIRSTROW = 2,
	FIELDTERMINATOR =',',
	TABLOCK
	);
	------------------------load tables-----------------------
	print '============================================';
	print'-----------LOAD_ERP--------------------------';
	print'=============================================';
	TRUNCATE TABLE bronze.erp_cust_az12;
	------Insert table----
	BULK INSERT bronze.erp_cust_az12
	FROM 'C:\datawarehouse_project\datasets\source_erp\cust_az12.csv'
	WITH(
	FIRSTROW = 2,
	FIELDTERMINATOR =',',
	TABLOCK
	);
	TRUNCATE TABLE bronze.erp_loc_a101;
	------Insert table----	
	BULK INSERT bronze.erp_loc_a101
	FROM 'C:\datawarehouse_project\datasets\source_erp\loc_a101.csv'
	WITH(
	FIRSTROW = 2,
	FIELDTERMINATOR =',',
	TABLOCK
	);
	TRUNCATE TABLE bronze.erp_px_cat_g1v2;
	------Insert table----
	BULK INSERT bronze.erp_px_cat_g1v2
	FROM 'C:\datawarehouse_project\datasets\\source_erp\px_cat_g1v2.csv'
	WITH(
	FIRSTROW = 2,
	FIELDTERMINATOR =',',
	TABLOCK
	);
	END