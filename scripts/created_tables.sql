use master;

---Create datawarehouse
CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;

CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;

-----CREATE TABLE----
CREATE TABLE bronze.crm_cust_info(
cst_id int,
cst_key VARCHAR(20),
cst_firstname VARCHAR(20),
cst_lastname  VARCHAR(20),
cst_marital_status char(20),
cst_gndr CHAR(20),
cst_create_date DATE
);

CREATE TABLE bronze.crm_sales_details(
sls_ord_num	VARchar(50),
sls_prd_key Varchar(50),
sls_cust_id INT,
sls_order_dt INT,
sls_ship_dt INT,
sls_due_dt INT,
sls_sales INT,
sls_quantity INT,	
sls_price INT
);

CREATE TABLE bronze.crm_prd_info(
prd_id INT,
prd_key VARCHAR(50),
prd_nm VARCHAR(50),
prd_cost INT,
prd_line VARCHAR(20),
prd_start_dt DATETIME,
prd_end_dt DATETIME
);

CREATE TABLE bronze.erp_loc_a101(
	cid NVARCHAR(50),
	cntry NVARCHAR(50)
);

CREATE TABLE bronze.erp_cust_az12(
	cid NVARCHAR(50),
	bdate DATE,
	gen NVARCHAR(50)
);

CREATE TABLE bronze.erp_px_cat_g1v2(
	id  NVARCHAR(50),
	CAR NVARCHAR(50),
	subcat NVARCHAR(50),
	maintenance NVARCHAR(50)
);

Select COUNT(*) from bronze.crm_cust_info;

Select COUNT(*) from bronze.crm_prd_info;

Select COUNT(*) from bronze.crm_sales_details;

Select COUNT(*) from bronze.erp_cust_az12;

Select COUNT(*) from bronze.erp_loc_a101;

Select COUNT(*) from bronze.erp_px_cat_g1v2;

EXECUTE bronze.load_bronze;