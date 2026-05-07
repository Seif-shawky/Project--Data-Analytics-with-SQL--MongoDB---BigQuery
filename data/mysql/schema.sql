CREATE DATABASE IF NOT EXISTS analytics_db;
USE analytics_db;

CREATE TABLE IF NOT EXISTS sql_users (
  user_id INT PRIMARY KEY,
  email VARCHAR(255) NOT NULL,
  created_at DATE NOT NULL
);

CREATE TABLE IF NOT EXISTS sql_products (
  product_id INT PRIMARY KEY,
  category VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS sql_orders (
  order_id INT PRIMARY KEY,
  user_id INT NOT NULL,
  product_id INT NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  order_date DATE NOT NULL,
  FOREIGN KEY (user_id) REFERENCES sql_users(user_id),
  FOREIGN KEY (product_id) REFERENCES sql_products(product_id)
);
