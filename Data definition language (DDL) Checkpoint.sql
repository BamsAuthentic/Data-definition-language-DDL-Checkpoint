-- Création des tables avec contraintes
CREATE TABLE CUSTOMER (
    CustNo VARCHAR2(5) PRIMARY KEY,
    CustName VARCHAR2(20) NOT NULL,
    Address VARCHAR2(20),
    Internal CHAR(1) NOT NULL,
    Contact VARCHAR2(20) NOT NULL,
    Phone VARCHAR2(10),
    City VARCHAR2(20),
    State VARCHAR2(2),
    Zip VARCHAR2(5),
    CONSTRAINT chk_internal CHECK (Internal IN ('Y', 'N'))
);

CREATE TABLE ORDERS (
    OrderNo VARCHAR2(5) PRIMARY KEY,
    CustNo VARCHAR2(5) NOT NULL,
    OrderDate DATE DEFAULT SYSDATE,
    DateRequired DATE,
    ShipDate DATE,
    Shipper VARCHAR2(20),
    FreightCost NUMBER(7,2),
    SalesPerson VARCHAR2(3),
    SalesManager VARCHAR2(3),
    OrderStatus VARCHAR2(10),
    CONSTRAINT fk_orders_customer FOREIGN KEY (CustNo) REFERENCES CUSTOMER(CustNo),
    CONSTRAINT chk_orderstatus CHECK (OrderStatus IN ('Open', 'Closed', 'Cancelled'))
);

CREATE TABLE PRODUCT (
    ProductNo VARCHAR2(5) PRIMARY KEY,
    Description VARCHAR2(30) NOT NULL,
    QtyOnHand NUMBER(5) NOT NULL,
    Price NUMBER(7,2) NOT NULL,
    DiscountPrice NUMBER(7,2),
    Category VARCHAR2(20),
    CONSTRAINT chk_qty CHECK (QtyOnHand >= 0),
    CONSTRAINT chk_price CHECK (Price > 0)
);

CREATE TABLE ORDERLINE (
    OrderNo VARCHAR2(5),
    ProductNo VARCHAR2(5),
    QtyOrdered NUMBER(5) NOT NULL,
    QtyShipped NUMBER(5),
    CONSTRAINT pk_orderline PRIMARY KEY (OrderNo, ProductNo),
    CONSTRAINT fk_orderline_orders FOREIGN KEY (OrderNo) REFERENCES ORDERS(OrderNo),
    CONSTRAINT fk_orderline_product FOREIGN KEY (ProductNo) REFERENCES PRODUCT(ProductNo),
    CONSTRAINT chk_qtyordered CHECK (QtyOrdered > 0)
);

-- Insertion de données d'exemple
INSERT INTO CUSTOMER VALUES ('C1001', 'John Smith', '123 Main St', 'Y', 'Jane Doe', '5551234567', 'Boston', 'MA', '02110');
INSERT INTO CUSTOMER VALUES ('C1002', 'Acme Corp', '456 Oak Ave', 'N', 'Bob Wilson', '5559876543', 'New York', 'NY', '10001');

INSERT INTO ORDERS (OrderNo, CustNo, DateRequired, OrderStatus) VALUES ('O2001', 'C1001', SYSDATE+7, 'Open');
INSERT INTO ORDERS (OrderNo, CustNo, DateRequired, OrderStatus) VALUES ('O2002', 'C1002', SYSDATE+5, 'Closed');

INSERT INTO PRODUCT VALUES ('P3001', 'Laptop Computer', 25, 1200.00, 1100.00, 'Electronics');
INSERT INTO PRODUCT VALUES ('P3002', 'Office Chair', 50, 250.00, 200.00, 'Furniture');
INSERT INTO PRODUCT VALUES ('P3003', 'Wireless Mouse', 100, 35.00, NULL, 'Electronics');

INSERT INTO ORDERLINE VALUES ('O2001', 'P3001', 2, 0);
INSERT INTO ORDERLINE VALUES ('O2001', 'P3003', 5, 5);
INSERT INTO ORDERLINE VALUES ('O2002', 'P3002', 10, 10);

-- Requêtes de démonstration
SELECT * FROM CUSTOMER;
SELECT * FROM ORDERS;
SELECT * FROM PRODUCT;
SELECT * FROM ORDERLINE;

-- Requête avec jointure pour montrer les relations
SELECT o.OrderNo, o.OrderDate, c.CustName, p.Description, ol.QtyOrdered, ol.QtyShipped
FROM ORDERS o
JOIN CUSTOMER c ON o.CustNo = c.CustNo
JOIN ORDERLINE ol ON o.OrderNo = ol.OrderNo
JOIN PRODUCT p ON ol.ProductNo = p.ProductNo;