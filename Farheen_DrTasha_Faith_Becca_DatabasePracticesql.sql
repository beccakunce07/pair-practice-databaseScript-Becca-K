DROP TABLE IF EXISTS restaurantLocations;
DROP TABLE IF EXISTS menuItems;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS itemInventory;

CREATE TABLE restaurantLocations (
restaurant_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
restaurant_location VARCHAR(50) NOT NULL
);

CREATE TABLE menuItems (
item_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
item_name VARCHAR(50) NOT NULL,
item_price DECIMAL(10,2) NOT NULL,
FOREIGN KEY (restaurant_id) REFERENCES restaurantLocations(restaurant_id),
FOREIGN KEY (item_id) REFERENCES itemInventory (item_id)
);

CREATE TABLE customers(
customer_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
customer_name VARCHAR(50) NOT NULL,
customer_has_loyalty BOOL DEFAULT FALSE,
customer_email VARCHAR(50),
customer_phone INT
);

CREATE TABLE orders (
order_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
quantity_ordered INT NOT NULL,
FOREIGN KEY (customer_name) REFERENCES customers(customer_name),
FOREIGN KEY (item_ordered) REFERENCES menuItems(item_id),
FOREIGN KEY (order_location) REFERENCES restaurantLocations(restaurant_id),
total_cost DECIMAL(10,2)
);

CREATE TABLE itemInventory (
item_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
item_name VARCHAR(50) NOT NULL,
item_quantity_in_stock INT NOT NULL,
FOREIGN KEY (item_location) REFERENCES restaurantLocations(restaurant_id)
);

INSERT INTO restaurantLocations(restaurant_location) VALUES 
('St. Louis'),
('Chicago'),
('New York'),
('San Diego'),
('Seattle'),
('Boston');

INSERT INTO menuItems (item_name, item_price) VALUES
('Hot Dog', 3.50),
('Cheese Sticks', 4.50),
('Veggie Burger', 5.50),
('French Fries', 2.50),
('Hamburger', 5.00),
('Milkshake', 4.00),
('Cheeseburger', 5.50),
('Cheese Fries', 3.00),
('Soda', 1.50);

SELECT * FROM restaurantLocations;
SELECT * FROM menuItems;
