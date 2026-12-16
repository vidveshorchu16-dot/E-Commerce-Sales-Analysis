select count(*)as total from customers
-----count of values
select 'customers'as table_name,count(*)as records from customers
union all
select 'orders',count(*) from products
union all
select 'order_items',count(*) from order_items
union all
select 'products',count(*)from products

--checking for null values
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT customer_id) AS Unique_Customers
FROM Customers;
--creating primary key 
ALTER TABLE Customers
ADD CONSTRAINT PK_Customers
PRIMARY KEY (customer_id);
select count(*)as total from orders
--primary key for orders
ALTER TABLE Orders
ADD CONSTRAINT PK_Orders
PRIMARY KEY (order_id);

--creating a foreign key 
ALTER TABLE Orders
ADD CONSTRAINT FK_Orders_Customers
FOREIGN KEY (customer_id)
REFERENCES Customers(customer_id);

select count(*)as total from order_items

--primary key for order_items
ALTER TABLE Order_Items
ADD CONSTRAINT PK_Order_Items
PRIMARY KEY (order_id, order_item_id);

--creating foreign key
ALTER TABLE Order_Items
ADD CONSTRAINT FK_OrderItems_Orders
FOREIGN KEY (order_id)
REFERENCES Orders(order_id);

use  Retail_Sales_Analytics
select * from products

--primary key for products
ALTER TABLE Products
ADD CONSTRAINT PK_Products
PRIMARY KEY (product_id);

--creating a foreign key

ALTER TABLE Order_Items
ADD CONSTRAINT FK_OrderItems_Products
FOREIGN KEY (product_id)
REFERENCES dbo.Products(product_id);




SELECT
    o.order_id,
    o.customer_id,
    c.customer_city,
    c.customer_state,
    o.order_status,
    o.order_purchase_timestamp,
    oi.order_item_id,
    oi.product_id,
    p.product_category_name,
    oi.price,
    oi.freight_value,
    (oi.price + oi.freight_value) AS Total_Amount

FROM Orders AS o

INNER JOIN dbo.Customers AS c
    ON o.customer_id = c.customer_id

INNER JOIN dbo.Order_Items AS oi
    ON o.order_id = oi.order_id

LEFT JOIN dbo.Products AS p
    ON oi.product_id = p.product_id;

SELECT *
FROM dbo.Retail_Combined;
