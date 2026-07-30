CREATE TABLE retail_raw (
    invoice_no    VARCHAR(20),
    stock_code    VARCHAR(20),
    description   VARCHAR(255),
    quantity      INT,
    invoice_date  VARCHAR(30),   -- import as text first, convert after
    unit_price    NUMERIC(10,2),
    customer_id   VARCHAR(20),   -- text first, since some rows are blank
    country       VARCHAR(50)
);