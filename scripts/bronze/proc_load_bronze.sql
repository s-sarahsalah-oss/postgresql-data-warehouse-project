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
	RAISE NOTICE '';
	RAISE NOTICE '-------------------------------------------------';
	RAISE NOTICE 'Loading CRM Tables';
	RAISE NOTICE '-------------------------------------------------';
	RAISE NOTICE '';
	RAISE NOTICE '>> Truncating Table: bronze.crm_olist_marketing_qualified_leads_dataset';
	TRUNCATE TABLE bronze.crm_olist_marketing_qualified_leads_dataset;
	
	-- Load the CSV file (HEADER true skips the column names row)
	RAISE NOTICE '>> Inserting Data Into: bronze.crm_olist_marketing_qualified_leads_dataset';
	RAISE NOTICE '';
	COPY bronze.crm_olist_marketing_qualified_leads_dataset
	FROM 'C:\Users\Sara\Downloads\Data Analytics\postgresql-data-warehouse-project\datasets\source_crm\olist_marketing_qualified_leads_dataset.csv'
	WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
	
	-- Check the row count (expected: 8,000)
	SELECT COUNT(*) INTO v_rows FROM bronze.crm_olist_marketing_qualified_leads_dataset;
	RAISE NOTICE 'crm_olist_marketing_qualified_leads_dataset: % rows', v_rows;
	RAISE NOTICE '';
	
	-- Leads that were converted into sellers
	RAISE NOTICE '>> Truncating Table: bronze.crm_olist_closed_deals_dataset';
	TRUNCATE TABLE bronze.crm_olist_closed_deals_dataset;
	
	RAISE NOTICE '>> Inserting Data Into: bronze.crm_olist_closed_deals_dataset';
	RAISE NOTICE '';
	COPY bronze.crm_olist_closed_deals_dataset
	FROM 'C:\Users\Sara\Downloads\Data Analytics\postgresql-data-warehouse-project\datasets\source_crm\olist_closed_deals_dataset.csv'
	WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
	
	-- Check the row count (expected: 842)
	SELECT COUNT(*) INTO v_rows FROM bronze.crm_olist_closed_deals_dataset;
	RAISE NOTICE 'crm_olist_closed_deals_dataset: % rows', v_rows;
	RAISE NOTICE '';
	
	-- Customer IDs and locations
	RAISE NOTICE '>> Truncating Table: bronze.crm_olist_customers_dataset';
	TRUNCATE TABLE bronze.crm_olist_customers_dataset;
	
	RAISE NOTICE '>> Inserting Data Into: bronze.crm_olist_customers_dataset';
	RAISE NOTICE '';
	COPY bronze.crm_olist_customers_dataset
	FROM 'C:\Users\Sara\Downloads\Data Analytics\postgresql-data-warehouse-project\datasets\source_crm\olist_customers_dataset.csv'
	WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
	
	-- Check the row count (expected: 99,441)
	SELECT COUNT(*) INTO v_rows FROM bronze.crm_olist_customers_dataset;
	RAISE NOTICE 'crm_olist_customers_dataset: % rows', v_rows;
	RAISE NOTICE '';
	
	-- Customer review scores and comments
	RAISE NOTICE '>> Truncating Table: bronze.crm_olist_order_reviews_dataset';
	TRUNCATE TABLE bronze.crm_olist_order_reviews_dataset;
	
	RAISE NOTICE '>> Inserting Data Into: bronze.crm_olist_order_reviews_dataset';
	RAISE NOTICE '';
	COPY bronze.crm_olist_order_reviews_dataset
	FROM 'C:\Users\Sara\Downloads\Data Analytics\postgresql-data-warehouse-project\datasets\source_crm\olist_order_reviews_dataset.csv'
	WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
	
	-- Check the row count (expected: 99,224)
	SELECT COUNT(*) INTO v_rows FROM bronze.crm_olist_order_reviews_dataset;
	RAISE NOTICE 'crm_olist_order_reviews_dataset: % rows', v_rows;
	RAISE NOTICE '';
	
	-- ============================================================
	-- ERP SOURCE TABLES
	-- ============================================================
	RAISE NOTICE '-------------------------------------------------';
	RAISE NOTICE 'Loading ERP Tables';
	RAISE NOTICE '-------------------------------------------------';
	RAISE NOTICE '';
	-- Order headers: status and timestamps
	RAISE NOTICE '>> Truncating Table: bronze.erp_olist_orders_dataset';
	TRUNCATE TABLE bronze.erp_olist_orders_dataset;
	
	RAISE NOTICE '>> Inserting Data Into: bronze.erp_olist_orders_dataset';
	RAISE NOTICE '';
	COPY bronze.erp_olist_orders_dataset
	FROM 'C:\Users\Sara\Downloads\Data Analytics\postgresql-data-warehouse-project\datasets\source_erp\olist_orders_dataset.csv'
	WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
	
	-- Check the row count (expected: 99,441)
	SELECT COUNT(*) INTO v_rows FROM bronze.erp_olist_orders_dataset;
	RAISE NOTICE 'erp_olist_orders_dataset: % rows', v_rows;
	RAISE NOTICE '';
	
	-- Order lines: product, seller, price and freight
	RAISE NOTICE '>> Truncating Table: bronze.erp_olist_order_items_dataset';
	TRUNCATE TABLE bronze.erp_olist_order_items_dataset;
	
	RAISE NOTICE '>> Inserting Data Into: bronze.erp_olist_order_items_dataset';
	RAISE NOTICE '';
	COPY bronze.erp_olist_order_items_dataset
	FROM 'C:\Users\Sara\Downloads\Data Analytics\postgresql-data-warehouse-project\datasets\source_erp\olist_order_items_dataset.csv'
	WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
	
	-- Check the row count (expected: 112,650)
	SELECT COUNT(*) INTO v_rows FROM bronze.erp_olist_order_items_dataset;
	RAISE NOTICE 'erp_olist_order_items_dataset: % rows', v_rows;
	RAISE NOTICE '';
	
	-- Payment type, installments and value
	RAISE NOTICE '>> Truncating Table: bronze.erp_olist_order_payments_dataset';
	TRUNCATE TABLE bronze.erp_olist_order_payments_dataset;
	
	RAISE NOTICE '>> Inserting Data Into: bronze.erp_olist_order_payments_dataset';
	RAISE NOTICE '';
	COPY bronze.erp_olist_order_payments_dataset
	FROM 'C:\Users\Sara\Downloads\Data Analytics\postgresql-data-warehouse-project\datasets\source_erp\olist_order_payments_dataset.csv'
	WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
	
	-- Check the row count (expected: 103,886)
	SELECT COUNT(*) INTO v_rows FROM bronze.erp_olist_order_payments_dataset;
	RAISE NOTICE 'erp_olist_order_payments_dataset: % rows', v_rows;
	RAISE NOTICE '';
	
	-- Product category and dimensions
	RAISE NOTICE '>> Truncating Table: bronze.erp_olist_products_dataset';
	TRUNCATE TABLE bronze.erp_olist_products_dataset;
	
	RAISE NOTICE '>> Inserting Data Into: bronze.erp_olist_products_dataset';
	RAISE NOTICE '';
	COPY bronze.erp_olist_products_dataset
	FROM 'C:\Users\Sara\Downloads\Data Analytics\postgresql-data-warehouse-project\datasets\source_erp\olist_products_dataset.csv'
	WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
	
	-- Check the row count (expected: 32,951)
	SELECT COUNT(*) INTO v_rows FROM bronze.erp_olist_products_dataset;
	RAISE NOTICE 'erp_olist_products_dataset: % rows', v_rows;
	RAISE NOTICE '';
	
	-- Seller IDs and locations
	RAISE NOTICE '>> Truncating Table: bronze.erp_olist_sellers_dataset';
	TRUNCATE TABLE bronze.erp_olist_sellers_dataset;
	
	RAISE NOTICE '>> Inserting Data Into: bronze.erp_olist_sellers_dataset';
	RAISE NOTICE '';
	COPY bronze.erp_olist_sellers_dataset
	FROM 'C:\Users\Sara\Downloads\Data Analytics\postgresql-data-warehouse-project\datasets\source_erp\olist_sellers_dataset.csv'
	WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
	
	-- Check the row count (expected: 3,095)
	SELECT COUNT(*) INTO v_rows FROM bronze.erp_olist_sellers_dataset;
	RAISE NOTICE 'erp_olist_sellers_dataset: % rows', v_rows;
	RAISE NOTICE '';
	
	-- ============================================================
	-- EXTERNAL / REFERENCE TABLES
	-- ============================================================
	RAISE NOTICE '-------------------------------------------------';
	RAISE NOTICE 'Loading EXTERNAL / REFERENCE Tables';
	RAISE NOTICE '-------------------------------------------------';
	-- Zip code prefixes with latitude and longitude
	RAISE NOTICE '>> Truncating Table: bronze.external_olist_geolocation_dataset';
	TRUNCATE TABLE bronze.external_olist_geolocation_dataset;
	
	RAISE NOTICE '>> Inserting Data Into: bronze.external_olist_geolocation_dataset';
	RAISE NOTICE '';
	COPY bronze.external_olist_geolocation_dataset
	FROM 'C:\Users\Sara\Downloads\Data Analytics\postgresql-data-warehouse-project\datasets\source_external\olist_geolocation_dataset.csv'
	WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
	
	-- Check the row count (expected: 1,000,163)
	SELECT COUNT(*) INTO v_rows FROM bronze.external_olist_geolocation_dataset;
	RAISE NOTICE 'external_olist_geolocation_dataset: % rows', v_rows;
	RAISE NOTICE '';
	
	-- Category names: Portuguese to English
	RAISE NOTICE '>> Truncating Table: bronze.external_product_category_name_translation';
	TRUNCATE TABLE bronze.external_product_category_name_translation;
	
	RAISE NOTICE '>> Inserting Data Into: bronze.external_product_category_name_translation';
	RAISE NOTICE '';
	COPY bronze.external_product_category_name_translation
	FROM 'C:\Users\Sara\Downloads\Data Analytics\postgresql-data-warehouse-project\datasets\source_external\product_category_name_translation.csv'
	WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
	
	-- Check the row count (expected: 71)
	SELECT COUNT(*) INTO v_rows FROM bronze.external_product_category_name_translation;
	RAISE NOTICE 'external_product_category_name_translation: % rows', v_rows;
	RAISE NOTICE '';
EXCEPTION
	WHEN OTHERS THEN
		RAISE NOTICE '=================================================';
    	RAISE NOTICE 'ERROR OCCURRED DURING LOADING BRONZE LAYER';
        RAISE NOTICE 'Error Message: %', SQLERRM;
        RAISE NOTICE 'Error Code: %', SQLSTATE;
        RAISE NOTICE '=================================================';
        RAISE;
END;
$$;

-- Run the procedure
CALL bronze.load_bronze();
