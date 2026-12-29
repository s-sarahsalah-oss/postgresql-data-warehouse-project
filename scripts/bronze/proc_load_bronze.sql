-- ============================================================
-- Load Bronze Layer (CSV files -> bronze schema)
-- Method: full load (TRUNCATE, then COPY)
-- Note: the PostgreSQL server needs read access to the files.
-- ============================================================

-- ============================================================
-- CRM SOURCE TABLES
-- ============================================================

-- Marketing qualified leads (potential sellers)
-- Empty the table first to avoid duplicate rows
CREATE OR REPLACE PROCEDURE bronze.load_bronze()
LANGUAGE plpgsql AS $$
DECLARE
    v_rows BIGINT;
BEGIN

	RAISE NOTICE '=================================================';
	RAISE NOTICE 'Loading Bronze Layer';
	RAISE NOTICE '=================================================';

	RAISE NOTICE '-------------------------------------------------';
	RAISE NOTICE 'Loading CRM Tables';
	RAISE NOTICE '-------------------------------------------------';
	
	TRUNCATE TABLE bronze.crm_olist_marketing_qualified_leads_dataset;
	
	-- Load the CSV file (HEADER true skips the column names row)
	COPY bronze.crm_olist_marketing_qualified_leads_dataset
	FROM 'C:\Users\Sara\Downloads\Data Analytics\postgresql-data-warehouse-project\datasets\source_crm\olist_marketing_qualified_leads_dataset.csv'
	WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
	
	-- Check the row count (expected: 8,000)
	SELECT COUNT(*) INTO v_rows FROM bronze.crm_olist_marketing_qualified_leads_dataset;
	RAISE NOTICE 'crm_olist_marketing_qualified_leads_dataset: % rows', v_rows;
	
	
	-- Leads that were converted into sellers
	TRUNCATE TABLE bronze.crm_olist_closed_deals_dataset;
	
	COPY bronze.crm_olist_closed_deals_dataset
	FROM 'C:\Users\Sara\Downloads\Data Analytics\postgresql-data-warehouse-project\datasets\source_crm\olist_closed_deals_dataset.csv'
	WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
	
	-- Check the row count (expected: 842)
	SELECT COUNT(*) INTO v_rows FROM bronze.crm_olist_closed_deals_dataset;
	RAISE NOTICE 'crm_olist_closed_deals_dataset: % rows', v_rows;
	
	
	-- Customer IDs and locations
	TRUNCATE TABLE bronze.crm_olist_customers_dataset;
	
	COPY bronze.crm_olist_customers_dataset
	FROM 'C:\Users\Sara\Downloads\Data Analytics\postgresql-data-warehouse-project\datasets\source_crm\olist_customers_dataset.csv'
	WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
	
	-- Check the row count (expected: 99,441)
	SELECT COUNT(*) INTO v_rows FROM bronze.crm_olist_customers_dataset;
	RAISE NOTICE 'crm_olist_customers_dataset: % rows', v_rows;
	
	
	-- Customer review scores and comments
	 TRUNCATE TABLE bronze.crm_olist_order_reviews_dataset;
	
	 COPY bronze.crm_olist_order_reviews_dataset
	FROM 'C:\Users\Sara\Downloads\Data Analytics\postgresql-data-warehouse-project\datasets\source_crm\olist_order_reviews_dataset.csv'
	WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
	
	-- Check the row count (expected: 99,224)
	SELECT COUNT(*) INTO v_rows FROM bronze.crm_olist_order_reviews_dataset;
	RAISE NOTICE 'crm_olist_order_reviews_dataset: % rows', v_rows;
	
	
	-- ============================================================
	-- ERP SOURCE TABLES
	-- ============================================================
	RAISE NOTICE '-------------------------------------------------';
	RAISE NOTICE 'Loading ERP Tables';
	RAISE NOTICE '-------------------------------------------------';
	-- Order headers: status and timestamps
	 TRUNCATE TABLE bronze.erp_olist_orders_dataset;
	
	 COPY bronze.erp_olist_orders_dataset
	FROM 'C:\Users\Sara\Downloads\Data Analytics\postgresql-data-warehouse-project\datasets\source_erp\olist_orders_dataset.csv'
	WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
	
	-- Check the row count (expected: 99,441)
	SELECT COUNT(*) INTO v_rows FROM bronze.erp_olist_orders_dataset;
	RAISE NOTICE 'erp_olist_orders_dataset: % rows', v_rows;
	
	
	-- Order lines: product, seller, price and freight
	 TRUNCATE TABLE bronze.erp_olist_order_items_dataset;
	
	 COPY bronze.erp_olist_order_items_dataset
	FROM 'C:\Users\Sara\Downloads\Data Analytics\postgresql-data-warehouse-project\datasets\source_erp\olist_order_items_dataset.csv'
	WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
	
	-- Check the row count (expected: 112,650)
	SELECT COUNT(*) INTO v_rows FROM bronze.erp_olist_order_items_dataset;
	RAISE NOTICE 'erp_olist_order_items_dataset: % rows', v_rows;
	
	
	-- Payment type, installments and value
	 TRUNCATE  TABLE bronze.erp_olist_order_payments_dataset;
	
	 COPY bronze.erp_olist_order_payments_dataset
	FROM 'C:\Users\Sara\Downloads\Data Analytics\postgresql-data-warehouse-project\datasets\source_erp\olist_order_payments_dataset.csv'
	WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
	
	-- Check the row count (expected: 103,886)
	SELECT COUNT(*) INTO v_rows FROM bronze.erp_olist_order_payments_dataset;
	RAISE NOTICE 'erp_olist_order_payments_dataset: % rows', v_rows;
	
	
	-- Product category and dimensions
	 TRUNCATE TABLE bronze.erp_olist_products_dataset;
	
	 COPY bronze.erp_olist_products_dataset
	FROM 'C:\Users\Sara\Downloads\Data Analytics\postgresql-data-warehouse-project\datasets\source_erp\olist_products_dataset.csv'
	WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
	
	-- Check the row count (expected: 32,951)
	SELECT COUNT(*) INTO v_rows FROM bronze.erp_olist_products_dataset;
	RAISE NOTICE 'erp_olist_products_dataset: % rows', v_rows;
	
	
	-- Seller IDs and locations
	 TRUNCATE TABLE bronze.erp_olist_sellers_dataset;
	
	 COPY bronze.erp_olist_sellers_dataset
	FROM 'C:\Users\Sara\Downloads\Data Analytics\postgresql-data-warehouse-project\datasets\source_erp\olist_sellers_dataset.csv'
	WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
	
	-- Check the row count (expected: 3,095)
	SELECT COUNT(*) INTO v_rows FROM bronze.erp_olist_sellers_dataset;
	RAISE NOTICE 'erp_olist_sellers_dataset: % rows', v_rows;
	
	
	-- ============================================================
	-- EXTERNAL / REFERENCE TABLES
	-- ============================================================
	RAISE NOTICE '-------------------------------------------------';
	RAISE NOTICE 'Loading EXTERNAL / REFERENCE Tables';
	RAISE NOTICE '-------------------------------------------------';
	-- Zip code prefixes with latitude and longitude
	 TRUNCATE TABLE bronze.external_olist_geolocation_dataset;
	
	 COPY bronze.external_olist_geolocation_dataset
	FROM 'C:\Users\Sara\Downloads\Data Analytics\postgresql-data-warehouse-project\datasets\source_external\olist_geolocation_dataset.csv'
	WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
	
	-- Check the row count (expected: 1,000,163)
	SELECT COUNT(*) INTO v_rows FROM bronze.external_olist_geolocation_dataset;
	RAISE NOTICE 'external_olist_geolocation_dataset: % rows', v_rows;
	
	
	-- Category names: Portuguese to English
	 TRUNCATE TABLE bronze.external_product_category_name_translation;
	
	 COPY bronze.external_product_category_name_translation
	FROM 'C:\Users\Sara\Downloads\Data Analytics\postgresql-data-warehouse-project\datasets\source_external\product_category_name_translation.csv'
	WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
	
	-- Check the row count (expected: 71)
	SELECT COUNT(*) INTO v_rows FROM bronze.external_product_category_name_translation;
	RAISE NOTICE 'external_product_category_name_translation: % rows', v_rows;
END;
$$;

-- Run the procedure
CALL bronze.load_bronze();