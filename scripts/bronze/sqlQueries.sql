 use master;

create database datawarehouse5;
drop database datawarehouse5;
use datawarehouse5;

CREATE TABLE bronze.crm_cust_info(
    cst_id              INT,
    cst_key             NVARCHAR(50),
    cst_firstname       NVARCHAR(50),
    cst_lastname        NVARCHAR(50),
    cst_marital_status  NVARCHAR(50),
    cst_gndr            NVARCHAR(50),
    cst_create_date     DATE
);
select * from bronze.crm_cust_info;

BULK INSERT bronze.crm_cust_info
from 'C:\Users\shubh\OneDrive\Documents\datasets\datasets\source_crm\cust_info.csv'
with(
firstrow = 2,
fieldterminator = ',',
tablock
)

select * from bronze.crm_cust_info;

drop table bronze.crm_prd_info 

CREATE TABLE bronze.crm_prd_info (
    prd_id       INT,
    prd_key      NVARCHAR(50),
    prd_nm       NVARCHAR(50),
    prd_cost     INT,
    prd_line     NVARCHAR(50),
    prd_start_dt DATETIME,
    prd_end_dt   DATETIME
);

select * from bronze.crm_prd_info;

BULK INSERT bronze.crm_prd_info
from 'C:\Users\shubh\OneDrive\Documents\datasets\datasets\source_crm\prd_info.csv'
with(
firstrow = 2,
fieldterminator = ',',
tablock
)


select * from bronze.crm_prd_info;


CREATE TABLE bronze.crm_sales_details (
    sls_ord_num  NVARCHAR(50),
    sls_prd_key  NVARCHAR(50),
    sls_cust_id  INT,
    sls_order_dt INT,
    sls_ship_dt  INT,
    sls_due_dt   INT,
    sls_sales    INT,
    sls_quantity INT,
    sls_price    INT
);

select * from  bronze.crm_sales_details;


BULK INSERT bronze.crm_sales_details
from 'C:\Users\shubh\OneDrive\Documents\datasets\datasets\source_crm\sales_details.csv'
with(
firstrow = 2,
fieldterminator = ',',
tablock
);

create table bronze.erp_loc_a101(
    cid      NVARCHAR (50),
    cntry    NVARCHAR (50)
);

create table bronze.erp_cust_az12(
     cid     NVARCHAR(50),
     bdate   DATE,
     gen     NVARCHAR(50)
);

create table bronze.erp_px_cat_g1v2(
     id                        NVARCHAR(50),
     CAT                       NVARCHAR(50),
     SUBCAT                    NVARCHAR(50),
     maintainance              NVARCHAR(50)
);

BULK INSERT bronze.erp_loc_a101
from 'C:\Users\shubh\OneDrive\Documents\datasets\datasets\source_erp\LOC_A101.csv'
with(
firstrow = 2,
fieldterminator = ',',
tablock
);

BULK INSERT bronze.erp_cust_az12
from 'C:\Users\shubh\OneDrive\Documents\datasets\datasets\source_erp\CUST_AZ12.csv'
with(
firstrow = 2,
fieldterminator = ',',
tablock
)

BULK INSERT bronze.erp_px_cat_g1v2
from 'C:\Users\shubh\OneDrive\Documents\datasets\datasets\source_erp\PX_CAT_G1V2.csv'
with(
firstrow = 2,
fieldterminator = ',',
tablock
);

SELECT * FROM BRONZE.CRM_CUST_INFO;
