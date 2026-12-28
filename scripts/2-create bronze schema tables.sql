BEGIN TRY
	BEGIN TRANSACTION;
	
	CREATE TABLE bronze.crm_cust_info (
		cust_id INT,
		cst_key NVARCHAR(50),
		cst_firstname VARCHAR(20),
		cst_lastname VARCHAR(20),
		cst_matrial_status VARCHAR(1),
		cst_gender VARCHAR(1),
		cst_create_date Date
	);
	 

	CREATE TABLE bronze.crm_prod_info(
		prd_id INT,
		prd_key varchar(50),
		prd_name varchar(60),
		prd_cost INT,
		prd_line varchar(2),
		prd_start_date DATE,
		prd_end_date DATE
	);

	CREATE TABLE bronze.crm_sales_details(
		sales_order_num VARCHAR(15),
		sales_prd_key VARCHAR(15),
		sales_cust_id INT,
		sales_order_date INT,
		sales_ship_date INT,
		sales_due_date INT,
		sales_sls INT,
		sales_quantity SMALLINT,
		sales_price INT
	);

	CREATE TABLE bronze.erb_cust_info(
		cust_id VARCHAR(50),
		cust_birth_date DATE,
		cust_gender VARCHAR(8)
	);

	CREATE TABLE bronze.erb_cust_location(
		cust_id VARCHAR(50),
		cust_country VARCHAR(30)
	);

	CREATE TABLE bronze.erb_prod_cat(
		prod_id VARCHAR(10),
		prod_cat VARCHAR(50),
		prod_subcat VARCHAR(50),
		prod_maintenance_state varchar(5)
	)
	COMMIT transaction 
END TRY

BEGIN CATCH
    IF @@TRANCOUNT > 0
		PRINT ERROR_MESSAGE()
        ROLLBACK TRANSACTION;
END CATCH	


SET XACT_ABORT ON;
BEGIN TRANSACTION;

BEGIN TRY
--Loading Data INTO tables from crm 
	BULK INSERT bronze.crm_cust_info FROM "D:\Udemy\SQL - Baraa\sql-data-warehouse-project\01_datasets\source_crm\cust_info.csv" WITH(FORMAT='CSV',FIRSTROW=2,FIELDTERMINATOR=',')
	BULK INSERT bronze.crm_prod_info FROM "D:\Udemy\SQL - Baraa\sql-data-warehouse-project\01_datasets\source_crm\prd_info.csv"  WITH (FORMAT='CSV',FIELDTERMINATOR=',',FIRSTROW=2)
	BULK INSERT bronze.crm_sales_details FROM "D:\Udemy\SQL - Baraa\sql-data-warehouse-project\01_datasets\source_crm\sales_details.csv" WITH (FORMAT='CSV',FIELDTERMINATOR=',',FIRSTROW=2)


	--Loading Data INTO tables from crm 
	BULK INSERT bronze.erb_cust_info FROM "D:\Udemy\SQL - Baraa\sql-data-warehouse-project\01_datasets\source_erp\CUST_AZ12.csv" WITH(FORMAT='CSV',FIELDTERMINATOR=',',FIRSTROW=2)
	BULK INSERT bronze.erb_cust_location FROM "D:\Udemy\SQL - Baraa\sql-data-warehouse-project\01_datasets\source_erp\LOC_A101.csv" WITH(FORMAT='CSV',FIELDTERMINATOR=',',FIRSTROW=2)
	BULK INSERT bronze.erb_prod_cat FROM "D:\Udemy\SQL - Baraa\sql-data-warehouse-project\01_datasets\source_erp\PX_CAT_G1V2.csv" WITH(FORMAT='CSV',FIELDTERMINATOR=',',FIRSTROW=2)

COMMIT TRANSACTION;
END TRY

BEGIN CATCH
	PRINT 'FEILD BECAUSE: '+ERROR_MESSAGE()
	ROLLBACK TRAN;
END CATCH

