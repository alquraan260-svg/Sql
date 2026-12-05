CREATE DATABASE food_delivery;
USE food_delivery;

CREATE TABLE Customers (
    customer_id INT IDENTITY(1,1) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email   VARCHAR(200) NOT NULL,
    phone   VARCHAR(20)  NOT NULL,
    address VARCHAR(200) NOT NULL
);

CREATE TABLE Restaurants (
    restaurant_id   INT PRIMARY KEY,
    restaurant_name VARCHAR(100) NOT NULL,
    phone     VARCHAR(20)  NOT NULL,
    address   VARCHAR(200) NOT NULL
);

CREATE TABLE MenuItems (
    menu_item_id  INT IDENTITY(1,1) PRIMARY KEY,
    restaurant_id INT NOT NULL,
    item_name   VARCHAR(100) NOT NULL,
    description   VARCHAR(300),
    price         DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    is_available  BIT NOT NULL DEFAULT 1,
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id) 
);

CREATE TABLE Orders (
    order_id    INT NOT NULL ,
    menu_item_id  INT NOT NULL,
    customer_id   INT NOT NULL,
    restaurant_id INT NOT NULL,
    quantity     INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL CHECK (unit_price >= 0), 
    order_date    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (order_id, menu_item_id),
    FOREIGN KEY (customer_id)   REFERENCES Customers(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id),
    FOREIGN KEY (menu_item_id)  REFERENCES MenuItems(menu_item_id)
);

INSERT INTO Customers (full_name, email, phone, address) VALUES
('Ahmad Ali',   'ahmad@example.com', '0791111111', 'Amman, Jordan'),
('Sara Omar',   'sara@example.com',  '0792222222', 'Zarqa, Jordan'),
('Lina Khaled', 'lina@example.com',  '0793333333', 'Irbid, Jordan');

INSERT INTO Restaurants (restaurant_id,restaurant_name, phone, address) VALUES
(1 ,'Burger House', '0795555111', 'Sweifieh, Amman, Jordan'),
(2,'Pizza Corner', '0795552222', 'Irbid, Jordan');

INSERT INTO MenuItems (restaurant_id, item_name, description, price) VALUES
(1, 'Classic Burger',   'Beef burger with lettuce and tomato', 4.50),
(1, 'Chicken Burger',   'Grilled chicken burger',          4.00),
(1, 'French Fries',     'Crispy potato fries',                 1.50),
(2, 'Margherita Pizza', 'Tomato, mozzarella and basil',        6.00),
(2, 'Pepperoni Pizza',  'Pizza topped with pepperoni',         7.50);

INSERT INTO Orders (order_id, menu_item_id, customer_id, restaurant_id, quantity, unit_price) VALUES
(1, 1, 1, 1, 2, 4.50),
(1, 3, 1, 1, 1, 1.50),
(2, 4, 2, 2, 1, 6.00),
(2, 5, 2, 2, 1, 7.50),
(3, 5, 1, 2, 2, 7.50);

SELECT order_id, full_name, restaurant_name, order_date
FROM Orders, Customers, Restaurants
WHERE Orders.customer_id = Customers.customer_id
  AND Orders.restaurant_id = Restaurants.restaurant_id
GROUP BY order_id, full_name, restaurant_name, order_date
ORDER BY order_id;

SELECT order_id, item_name, quantity, unit_price, quantity * unit_price AS line_total
FROM Orders, MenuItems
WHERE Orders.menu_item_id = MenuItems.menu_item_id
ORDER BY order_id;

SELECT order_id, SUM(quantity * unit_price) AS order_total
FROM Orders
GROUP BY order_id
ORDER BY order_id;

