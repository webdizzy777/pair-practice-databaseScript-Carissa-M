-- You're developing a database for "Urban Eats," a restaurant chain that
-- operates multiple locations across the city. Each restaurant has its own menu
-- (though some items overlap), and they need to track customer orders across
-- all locations for analytics, inventory management, and customer loyalty
-- programs.

START TRANSACTION;

DROP TABLE IF EXISTS locations, menu, restaurant, items, loyalty, customers, orders;

CREATE TABLE locations(
id INT NOT NULL PRIMARY KEY auto_increment,
city VARCHAR(50) NOT NULL
);

CREATE TABLE menu(
id INT NOT NULL PRIMARY KEY auto_increment,
location_id INT NOT NULL REFERENCES locations(id)
);

CREATE TABLE restaurant(
id INT NOT NULL PRIMARY KEY auto_increment,
location_id INT NOT NULL REFERENCES locations(id),
menu_id INT NOT NULL REFERENCES menu(id)
);

CREATE TABLE items(
id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
menu_id INT NOT NULL REFERENCES menu(id),
item_name VARCHAR(45) NOT NULL,
price DECIMAL(7,2) NOT NULL,
inventory INT NOT NULL
);

CREATE  TABLE loyalty(
id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
points INT NOT NULL 
);

CREATE  TABLE customers(
id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
firstName VARCHAR(45) NOT NULL,
lastName VARCHAR(45) NOT NULL,
email VARCHAR(50) NOT NULL,
loyalty_id INT NOT NULL REFERENCES loyalty(id) 
);

CREATE TABLE orders(
id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
customer_id INT NOT NULL REFERENCES customers(id),
item_id INT NOT NULL REFERENCES items(id),
quantity INT NOT NULL 
);

INSERT INTO locations(city) VALUES
('Downtown'),
('Creve Coeur'),
('Central West End');

INSERT INTO menu(location_id) VALUES
(1),
(2),
(3);

INSERT INTO restaurant (location_id, menu_id) VALUES
(1, 1), 
(2, 2),
(3, 3);

INSERT INTO items (menu_id, item_name, price, inventory) VALUES
(1, 'Cheeseburger', 9.99, 50),
(1, 'Veggie Wrap', 7.49, 40),
(1, 'French Fries', 3.99, 100),
(2, 'BBQ Chicken Pizza', 12.99, 30),
(2, 'Caesar Salad', 6.99, 60),
(2, 'Mozzarella Sticks', 5.99, 75),
(3, 'Spaghetti Bolognese', 11.49, 45),
(3, 'Margherita Pizza', 10.99, 35),
(3, 'Garlic Bread', 4.49, 80);

INSERT INTO loyalty (points) VALUES
(3324),
(39),
(93),
(2343),
(632);

INSERT INTO customers (firstName, lastName, email, loyalty_id) VALUES
('Emma', 'Johnson', 'emma.johnson@gmail.com', 1),
('Liam', 'Carter', 'liam.carter@gmail.com', 2),
('Sophia', 'Martinez', 'sophia.martinez@gmail.com', 3),
('Noah', 'Williams', 'noah.williams@hotmail.com', 4),
('Olivia', 'Brown', 'olivia.brown@yahoo.com', 5);

INSERT INTO orders (customer_id, item_id, quantity) VALUES
(1, 2, 3),
(2, 4, 1),
(3, 1, 5),
(4, 3, 2),
(5, 5, 4),
(1, 1, 2),
(2, 2, 6),
(3, 9, 1),
(4, 8, 3),
(5, 7, 2);

COMMIT;