/*Creating Database*/
CREATE DATABASE AmazonDB;


/*Selecting Database*/
USE AmazonDB;


/*Creating Table Users*/

CREATE TABLE Users(
 user_id INT PRIMARY KEY AUTO_INCREMENT,
 user_name VARCHAR(100) NOT NULL,
 user_email VARCHAR(150) UNIQUE NOT NULL,
 user_registered_date DATE NOT NULL,
 user_membership ENUM('Basic', 'Prime') DEFAULT 'Basic'
);


select * from Users;

/*Creating Table Products*/

CREATE TABLE Products(
 product_id INT PRIMARY KEY AUTO_INCREMENT,
 product_name VARCHAR(200) NOT NULL,
 product_price DECIMAL(10, 2) NOT NULL,
 product_category  VARCHAR(100) NOT NULL,
 product_stock INT NOT NULL
);


select * from Products;


/*Creating Table Orders*/

CREATE TABLE Orders(
  order_id INT PRIMARY KEY AUTO_INCREMENT,
  user_id  INT,
  order_date DATE NOT NULL,
  total_amount DECIMAL(10, 2) NOT NULL,
  FOREIGN KEY (user_id) REFERENCES  Users(user_id)
);


select * from Orders;

/*Creating Table OrderDetails*/

CREATE TABLE OrderDetails(
 orderDetails_id INT PRIMARY KEY AUTO_INCREMENT,
 order_id INT,
 product_id INT,
 quantity INT NOT NULL,
 FOREIGN KEY (order_id) REFERENCES Orders(order_id),
 FOREIGN KEY (product_id) REFERENCES Products(product_id)
);


select * from OrderDetails;


/*Inserting Data */

 INSERT INTO Users  (user_name, user_email, user_registered_date, user_membership) VALUES
 ('Alice Johnson', 'alice.j@example.com', '2024-01-15', 'Prime'),
 ('Bob Smith', 'bob.s@example.com', '2024-02-01', 'Basic'),
 ('Charlie Brown', 'charlie.b@example.com', '2024-03-10', 'Prime'),
 ('Daisy Ridley', 'daisy.r@example.com', '2024-04-12', 'Basic');
 
 select * from Users;
 
 
 INSERT INTO Products (product_name, product_price, product_category, product_stock) VALUES
 ('Echo Dot', 49.99, 'Electronics', 120),
 ('Kindle Paperwhite', 129.99, 'Books', 50),
 ('Fire Stick', 39.99, 'Electronics', 80),
 ('Yoga Mat', 19.99, 'Fitness', 200),
 ('Wireless Mouse', 24.99, 'Electronics', 15);
 
 select * from Products;

 
 INSERT INTO Orders (user_id, order_date, total_amount) VALUES
 (1, '2024-05-01', 79.98),
 (1, '2024-05-01', 79.98),
 (2, '2024-05-03', 129.99),
 (1, '2024-05-04', 49.99),
 (3, '2024-05-05', 24.99);
 

 
  INSERT INTO OrderDetails (order_id, product_id, quantity) VALUES
 (1, 1, 2),
 (2, 2, 1),
 (3, 1, 1),
 (4, 5, 1);
 
 
select * from OrderDetails;
 

 
																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																					