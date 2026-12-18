
create database blinkit_ops;

use blinkit_ops;

create table  clusters (cluster_id INT PRIMARY KEY auto_increment ,cluster_name varchar(40) NOT NULL,
    city varchar(20) NOT NULL);


create table dark_stores (
    store_id int primary key auto_increment, store_name varchar(40) NOT NULL,
cluster_id INT,
FOREIGN KEY (cluster_id)REFERENCES clusters(cluster_id) ON UPDATE CASCADE ON DELETE SET NULL,
pickers_on_shift INT NOT NULL);


create table categories (
    category_id int primary key auto_increment ,category_name varchar(40) NOT NULL);


create table orders (
    order_id int primary key auto_increment,
    
    store_id INT,
    FOREIGN KEY (store_id)
    REFERENCES dark_stores(store_id)
    ON UPDATE CASCADE
    ON DELETE SET NULL,
    
    category_id INT,
     FOREIGN KEY (category_id)
    REFERENCES categories(category_id)
    ON UPDATE CASCADE
    ON DELETE SET NULL,
    
    order_week INT NOT NULL,
    order_hour INT NOT NULL,
    pick_minutes INT NOT NULL,
    ride_minutes INT NOT NULL,
    delivery_minutes INT NOT NULL,
    within_10_min INT NOT NULL,
    order_value_inr INT NOT NULL,
	day_part VARCHAR(12) NOT NULL);
