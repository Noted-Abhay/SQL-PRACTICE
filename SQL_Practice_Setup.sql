-- SQL for Online Assessments / Abhay Verma
-- MySQL 8.4. Select an EMPTY practice database before running once.
-- Nine tables. No drops. Keep a separate sandbox for write exercises.
CREATE TABLE teams (
  tid INT PRIMARY KEY, team VARCHAR(20) NOT NULL UNIQUE
);
INSERT INTO teams VALUES
(10,'Data'),(20,'Apps'),(30,'Ops'),(40,'Design');

CREATE TABLE staff (
  eid INT PRIMARY KEY, name VARCHAR(24) NOT NULL,
  tid INT, boss INT, pay INT NOT NULL, hired DATE NOT NULL,
  bonus INT, FOREIGN KEY (tid) REFERENCES teams(tid)
);
INSERT INTO staff VALUES
(1,'Meera',10,NULL,100,'2022-01-10',10),
(2,'Arun',10,1,80,'2023-03-01',NULL),
(3,'Diya',10,1,80,'2023-03-01',0),
(4,'Ravi',10,2,60,'2024-02-29',6),
(5,'Nina',20,1,90,'2022-11-05',NULL),
(6,'Kabir',20,5,95,'2024-01-20',5),
(7,'Asha',20,5,70,'2024-03-15',NULL),
(8,'Ira',30,1,50,'2024-04-01',0),
(9,'Dev',NULL,1,60,'2024-02-02',NULL);

CREATE TABLE customers (
  cid INT PRIMARY KEY, name VARCHAR(24) NOT NULL,
  city VARCHAR(16), joined DATE NOT NULL, email VARCHAR(50)
);
INSERT INTO customers VALUES
(1,'Asha','Delhi','2025-01-01','Asha@lab.in'),
(2,'Dev','Pune','2025-01-01',' dev@lab.in '),
(3,'Ira','Delhi','2025-01-02','ira@lab.in'),
(4,'Kabir','Pune','2025-01-03','DEV@lab.in'),
(5,'Meera',NULL,'2025-02-01','bad.address'),
(6,'Ravi','Noida','2025-02-02',NULL),
(7,'Zoya','Delhi','2025-02-03','zoya@work.in'),
(8,'Nia','Noida','2025-02-04','nia@lab.in');

CREATE TABLE orders (
  oid INT PRIMARY KEY, cid INT NOT NULL, placed DATE NOT NULL,
  state VARCHAR(12) NOT NULL, amount INT NOT NULL,
  FOREIGN KEY (cid) REFERENCES customers(cid)
);
INSERT INTO orders VALUES
(101,1,'2025-01-01','paid',100),
(102,2,'2025-01-01','paid',60),
(103,1,'2025-01-02','paid',50),
(104,3,'2025-01-03','cancelled',90),
(105,2,'2025-01-05','paid',60),
(106,4,'2025-01-07','paid',120),
(107,1,'2025-01-07','paid',80),
(108,1,'2025-01-07','paid',40),
(109,3,'2025-01-20','paid',75),
(110,2,'2025-02-01','paid',100),
(111,5,'2025-02-01','paid',100),
(112,1,'2025-02-02','cancelled',40),
(113,6,'2025-02-03','cancelled',60),
(114,4,'2025-02-10','paid',90),
(115,1,'2025-03-01','paid',150),
(116,5,'2025-03-03','paid',50);

CREATE TABLE products (
  pid INT PRIMARY KEY, product VARCHAR(24) NOT NULL,
  category VARCHAR(16) NOT NULL
);
INSERT INTO products VALUES
(1,'Pen','Desk'),(2,'Book','Desk'),(3,'Mug','Home'),
(4,'Lamp','Home'),(5,'Bag','Travel'),(6,'Mat','Home');

CREATE TABLE items (
  oid INT, pid INT, qty INT NOT NULL, unit_price INT NOT NULL,
  PRIMARY KEY(oid,pid), FOREIGN KEY(oid) REFERENCES orders(oid),
  FOREIGN KEY(pid) REFERENCES products(pid)
);
INSERT INTO items VALUES
(101,1,2,10),(101,2,2,40),(102,3,1,60),(103,1,1,10),
(103,2,1,40),(104,4,1,90),(105,3,1,60),(106,3,2,60),
(107,2,2,40),(108,2,1,40),(109,5,1,75),(110,2,1,40),
(110,3,1,60),(111,1,2,10),(111,2,2,40),(112,2,1,40),
(113,3,1,60),(114,4,1,90),(115,5,2,75),(116,1,1,10),
(116,2,1,40);

CREATE TABLE events (
  ev INT PRIMARY KEY, cid INT NOT NULL, ts DATETIME NOT NULL,
  kind VARCHAR(12) NOT NULL, FOREIGN KEY(cid) REFERENCES customers(cid)
);
INSERT INTO events VALUES
(1,1,'2025-01-01 09:00:00','view'),
(2,1,'2025-01-01 09:05:00','cart'),
(3,1,'2025-01-01 09:35:00','buy'),
(4,1,'2025-01-01 10:06:00','view'),
(5,1,'2025-01-02 11:00:00','view'),
(6,1,'2025-01-03 12:00:00','view'),
(7,1,'2025-01-05 12:00:00','view'),
(8,1,'2025-02-01 08:20:00','view'),
(9,2,'2025-01-01 08:00:00','cart'),
(10,2,'2025-01-01 08:01:00','view'),
(11,2,'2025-01-01 08:02:00','buy'),
(12,2,'2025-01-03 08:00:00','view'),
(13,2,'2025-01-04 08:00:00','view'),
(14,2,'2025-01-05 08:00:00','view'),
(15,3,'2025-01-02 10:00:00','view'),
(16,3,'2025-01-02 10:10:00','cart'),
(17,3,'2025-01-03 10:10:00','view'),
(18,4,'2025-01-03 07:00:00','view'),
(19,4,'2025-01-03 07:00:00','cart'),
(20,4,'2025-01-03 07:04:00','buy'),
(21,5,'2025-02-01 14:00:00','view'),
(22,5,'2025-02-02 14:00:00','cart'),
(23,5,'2025-02-03 14:00:00','buy'),
(24,6,'2025-02-02 16:00:00','view');

CREATE TABLE traffic (
  day_key DATE PRIMARY KEY, hits INT NOT NULL
);
INSERT INTO traffic VALUES
('2025-01-01',10),('2025-01-02',20),('2025-01-03',30),
('2025-01-05',10),('2025-01-06',40),('2025-01-07',30),
('2025-01-08',50),('2025-01-09',60),('2025-01-10',20);

CREATE TABLE price_log (
  pid INT, valid_from DATE, price INT NOT NULL,
  PRIMARY KEY(pid,valid_from), FOREIGN KEY(pid) REFERENCES products(pid)
);
INSERT INTO price_log VALUES
(1,'2024-12-01',10),(1,'2025-03-01',12),
(2,'2025-01-01',40),(2,'2025-02-15',45),
(3,'2025-01-01',60),(4,'2025-01-01',90),
(5,'2025-01-10',75);
COMMIT;
-- Expected 16 orders, 13 paid, paid amount 1075.
SELECT COUNT(*) AS n_orders,
       SUM(CASE WHEN state='paid' THEN 1 ELSE 0 END) AS n_paid,
       SUM(CASE WHEN state='paid' THEN amount ELSE 0 END) AS revenue
FROM orders;
