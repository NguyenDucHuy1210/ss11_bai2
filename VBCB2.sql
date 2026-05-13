CREATE DATABASE inventory_db;
USE inventory_db;

CREATE TABLE Inventory (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100),
    stock_quantity INT
);

INSERT INTO Inventory(item_id, item_name, stock_quantity)
VALUES
(1,'Laptop', 10),
(2,'Mouse', 50),
(5,'Keyboard', 30),
(10,'Monitor', 15);

DELIMITER //
CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
UPDATE Inventory
SET stock_quantity = stock_quantity + p_quantity
WHERE item_id = p_item_id;
END //
DELIMITER ;

CALL AddInventory(10,5);
SELECT * FROM Inventory WHERE item_id = 10;

DROP PROCEDURE IF EXISTS AddInventory;

DELIMITER //

CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
IF p_quantity > 0 THEN
UPDATE Inventory
SET stock_quantity = stock_quantity + p_quantity
WHERE item_id = p_item_id;
END IF;
END //
DELIMITER ;