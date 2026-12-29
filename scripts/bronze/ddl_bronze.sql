-- CRM

DROP TABLE IF EXISTS bronze.crm_olist_marketing_qualified_leads_dataset;
CREATE TABLE bronze.crm_olist_marketing_qualified_leads_dataset
(
	mql_id  TEXT,
	first_contact_date 	 TEXT,
	landing_page_id	 TEXT,
	origin	 TEXT
);

DROP TABLE IF EXISTS bronze.crm_olist_closed_deals_dataset;
CREATE TABLE bronze.crm_olist_closed_deals_dataset
(
	mql_id TEXT,
	seller_id TEXT,
	sdr_id TEXT,
	sr_id TEXT,
	won_date TEXT,
	business_segment TEXT,
	lead_type TEXT,
	lead_behaviour_profile TEXT,
	has_company TEXT,
	has_gtin    TEXT,
	average_stock   TEXT,
	business_type    TEXT,
	declared_product_catalog_size TEXT,
	declared_monthly_revenue   TEXT
);

DROP TABLE IF EXISTS bronze.crm_olist_customers_dataset;
CREATE TABLE bronze.crm_olist_customers_dataset
(
	customer_id	TEXT,
	customer_unique_id	TEXT,
	customer_zip_code_prefix	TEXT,
	customer_city	TEXT,
	customer_state	TEXT
);

DROP TABLE IF EXISTS bronze.crm_olist_order_reviews_dataset;
CREATE TABLE bronze.crm_olist_order_reviews_dataset
(
	review_id	TEXT,
	order_id	TEXT,
	review_score	TEXT,
	review_comment_title	TEXT,
	review_comment_message	TEXT,
	review_creation_date	TEXT,
	review_answer_timestamp	TEXT
);


-- ERP

DROP TABLE IF EXISTS bronze.erp_olist_orders_dataset;
CREATE TABLE bronze.erp_olist_orders_dataset
(
	order_id	TEXT,
	customer_id	TEXT,
	order_status	TEXT,
	order_purchase_timestamp	TEXT,
	order_approved_at	TEXT,
	order_delivered_carrier_date	TEXT,
	order_delivered_customer_date	TEXT,
	order_estimated_delivery_date	TEXT
);

DROP TABLE IF EXISTS bronze.erp_olist_order_items_dataset;
CREATE TABLE bronze.erp_olist_order_items_dataset
(
	order_id	TEXT,
	order_item_id	TEXT,
	product_id	TEXT,
	seller_id	TEXT,
	shipping_limit_date	TEXT,
	price	TEXT,
	freight_value	TEXT
);

DROP TABLE IF EXISTS bronze.erp_olist_order_payments_dataset;
CREATE TABLE bronze.erp_olist_order_payments_dataset
(
	order_id	TEXT,
	payment_sequential	TEXT,
	payment_type	TEXT,
	payment_installments	TEXT,
	payment_value	TEXT
);

DROP TABLE IF EXISTS bronze.erp_olist_products_dataset;
CREATE TABLE bronze.erp_olist_products_dataset
(
	product_id	TEXT,
	product_category_name	TEXT,
	product_name_lenght	TEXT,
	product_description_lenght	TEXT,
	product_photos_qty	TEXT,
	product_weight_g	TEXT,
	product_length_cm	TEXT,
	product_height_cm	TEXT,
	product_width_cm	TEXT
);

DROP TABLE IF EXISTS bronze.erp_olist_sellers_dataset;
CREATE TABLE bronze.erp_olist_sellers_dataset
(
	seller_id	TEXT,
	seller_zip_code_prefix TEXT,
	seller_city	TEXT,
	seller_state	TEXT
);

-- External

DROP TABLE IF EXISTS bronze.external_olist_geolocation_dataset;
CREATE TABLE bronze.external_olist_geolocation_dataset
(
	geolocation_zip_code_prefix	TEXT,
	geolocation_lat	TEXT,
	geolocation_lng	TEXT,
	geolocation_city	TEXT,
	geolocation_state	TEXT
);

DROP TABLE IF EXISTS bronze.external_product_category_name_translation;
CREATE TABLE bronze.external_product_category_name_translation
(
	product_category_name	TEXT,
	product_category_name_english	TEXT
);