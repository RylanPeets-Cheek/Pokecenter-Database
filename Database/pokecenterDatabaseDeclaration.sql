DROP DATABASE IF EXISTS pokecenter;
CREATE DATABASE pokecenter;

USE pokecenter;

-- InitializingTables

CREATE TABLE REGIONS(
    region_id INT AUTO_INCREMENT PRIMARY KEY,
    region_name VARCHAR(255)
);

CREATE TABLE SPECIES(
    species_id INT AUTO_INCREMENT PRIMARY KEY,
    species_name VARCHAR(255),
    pokedex_number INT
);

CREATE TABLE TYPES(
    type_id VARCHAR(64) PRIMARY KEY,
    type_name VARCHAR(64)
);

CREATE TABLE WEAKNESSES(
    type_id VARCHAR(64) PRIMARY KEY,
    weakness VARCHAR(64),

    FOREIGN KEY(type_id) REFERENCES TYPES(type_id),
    FOREIGN KEY(weakness) REFERENCES TYPES(type_id)
);

CREATE TABLE STRENGTHES(
    type_id VARCHAR(64) PRIMARY KEY,
    strength VARCHAR(64),

    FOREIGN KEY(type_id) REFERENCES TYPES(type_id),
    FOREIGN KEY(strength) REFERENCES TYPES(type_id)
);

CREATE TABLE SHOPTYPES(
    shop_type_id INT AUTO_INCREMENT PRIMARY KEY,
    shop_type_name VARCHAR(255)
);

CREATE TABLE CHARACTERS(
    character_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    phone VARCHAR(12),
    region_id INT,
    city VARCHAR(64),
    address VARCHAR(255),

    FOREIGN KEY(region_id) REFERENCES REGIONS(region_id)
);

CREATE TABLE EMPLOYEES(
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    phone VARCHAR(12),
    region_id INT,
    city VARCHAR(64),
    address VARCHAR(255),
    job_title VARCHAR(255),
    species_id INT,

    FOREIGN KEY(region_id) REFERENCES REGIONS(region_id),
    FOREIGN KEY(species_id) REFERENCES SPECIES(species_id)
);

CREATE TABLE VENDORS(
    vendor_id INT AUTO_INCREMENT PRIMARY KEY,
    vendor_name VARCHAR(255),
    phone VARCHAR(12),
    region_id INT,
    city VARCHAR(64),
    address VARCHAR(255),

    FOREIGN KEY(region_id) REFERENCES REGIONS(region_id)
);

CREATE TABLE WAREHOUSES(
    warehouse_id INT AUTO_INCREMENT PRIMARY KEY,
    warehouse_name VARCHAR(255),
    phone VARCHAR(12),
    region_id INT UNIQUE,
    city VARCHAR(64),
    address VARCHAR(255),

    FOREIGN KEY(region_id) REFERENCES REGIONS(region_id)
);

CREATE TABLE SHOPS(
    shop_id INT AUTO_INCREMENT PRIMARY KEY,
    shop_name VARCHAR(255),
    shop_type_id INT,

    FOREIGN KEY(shop_type_id) REFERENCES SHOPTYPES(shop_type_id) ON DELETE CASCADE
);

CREATE TABLE POKEMON(
    pokemon_id INT AUTO_INCREMENT PRIMARY KEY,
    pokemon_name VARCHAR(255),
    type_1 VARCHAR(64),
    type_2 VARCHAR(64),
    attack INT,
    defense INT,
    special_attack INT,
    special_defense INT,
    speed INT,
    species_id INT,
    character_id INT,

    FOREIGN KEY(type_1) REFERENCES TYPES(type_id),
    FOREIGN KEY(type_2) REFERENCES TYPES(type_id),
    FOREIGN KEY(species_id) REFERENCES SPECIES(species_id),
    FOREIGN KEY(character_id) REFERENCES CHARACTERS(character_id) ON DELETE CASCADE
);

CREATE TABLE PRODUCTS(
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(255),
    price DECIMAL(8,2),
    description VARCHAR(1000)
);

CREATE TABLE STORAGES(
    storage_id INT AUTO_INCREMENT PRIMARY KEY,
    character_id INT,

    FOREIGN KEY(character_id) REFERENCES CHARACTERS(character_id) ON DELETE CASCADE
);

CREATE TABLE STORAGE_SLOTS(
    storage_slot_id INT AUTO_INCREMENT PRIMARY KEY,
    storage_id INT,
    pokemon_id INT,

    FOREIGN KEY(storage_id) REFERENCES STORAGES(storage_id) ON DELETE CASCADE,
    FOREIGN KEY(pokemon_id) REFERENCES POKEMON(pokemon_id) ON DELETE CASCADE
);

CREATE TABLE STOCK(
    stock INT AUTO_INCREMENT PRIMARY KEY,
    shop_id INT,
    product_id INT,
    quantity INT,
    list_price DECIMAL(8,2),

    FOREIGN KEY(shop_id) REFERENCES SHOPS(shop_id) ON DELETE CASCADE,
    FOREIGN KEY(product_id) REFERENCES PRODUCTS(product_id) ON DELETE CASCADE
);

CREATE TABLE SALES(
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    shop_id INT,
    character_id INT,

    FOREIGN KEY(shop_id) REFERENCES SHOPS(shop_id),
    FOREIGN KEY(character_id) REFERENCES CHARACTERS(character_id)
);

CREATE TABLE SALES_LINE(
    sale_line_id INT AUTO_INCREMENT PRIMARY KEY,
    sale_id INT,
    product_id INT,
    quantity INT,

    FOREIGN KEY(sale_id) REFERENCES SALES(sale_id) ON DELETE CASCADE,
    FOREIGN KEY(product_id) REFERENCES PRODUCTS(product_id)
);

CREATE TABLE WAREHOUSE_ITEMS(
    warehouse_item_id INT AUTO_INCREMENT PRIMARY KEY,
    warehouse_id INT,
    product_id INT,
    quantity INT,

    FOREIGN KEY(warehouse_id) REFERENCES WAREHOUSES(warehouse_id) ON DELETE CASCADE,
    FOREIGN KEY(product_id) REFERENCES PRODUCTS(product_id) ON DELETE CASCADE
);

CREATE TABLE VENDOR_ORDERS(
    vendor_order_id INT AUTO_INCREMENT PRIMARY KEY,
    vendor_id INT,
    warehouse_id INT,

    FOREIGN KEY(vendor_id) REFERENCES VENDORS(vendor_id) ON DELETE CASCADE,
    FOREIGN KEY(warehouse_id) REFERENCES WAREHOUSES(warehouse_id) ON DELETE CASCADE
);

CREATE TABLE VENDOR_ORDER_LINE(
    vendor_order_line_id INT AUTO_INCREMENT PRIMARY KEY,
    vendor_order_id INT,
    product_id INT,
    quantity INT,

    FOREIGN KEY(vendor_order_id) REFERENCES VENDOR_ORDERS(vendor_order_id) ON DELETE CASCADE,
    FOREIGN KEY(product_id) REFERENCES PRODUCTS(product_id)
);


-- Auditing Tables

-- Characters

CREATE TABLE CHARACTERS_AUDIT(
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    character_id INT,

    new_first_name VARCHAR(255),
    old_first_name VARCHAR(255),
    new_last_name VARCHAR(255),
    old_last_name VARCHAR(255),
    new_phone VARCHAR(12),
    old_phone VARCHAR(12),
    new_region_id INT,
    old_region_id INT,
    new_city VARCHAR(64),
    old_city VARCHAR(64),
    new_address VARCHAR(255),
    old_address VARCHAR(255),

    action_type VARCHAR(10),
    action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

-- Employees

CREATE TABLE EMPLOYEES_AUDIT(
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT,

    new_first_name VARCHAR(255),
    old_first_name VARCHAR(255),
    new_last_name VARCHAR(255),
    old_last_name VARCHAR(255),
    new_phone VARCHAR(12),
    old_phone VARCHAR(12),
    new_region_id INT,
    old_region_id INT,
    new_city VARCHAR(64),
    old_city VARCHAR(64),
    new_address VARCHAR(255),
    old_address VARCHAR(255),
    new_job_title VARCHAR(255),
    old_job_title VARCHAR(255),
    new_species_id INT,
    old_species_id INT,

    action_type VARCHAR(10),
    action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

-- Vendors

CREATE TABLE VENDORS_AUDIT(
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    vendor_id INT,

    new_vendor_name VARCHAR(255),
    old_vendor_name VARCHAR(255),
    new_phone VARCHAR(12),
    old_phone VARCHAR(12),
    new_region_id INT,
    old_region_id INT,
    new_city VARCHAR(64),
    old_city VARCHAR(64),
    new_address VARCHAR(255),
    old_address VARCHAR(255),

    action_type VARCHAR(10),
    action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

-- Warehouses

CREATE TABLE WAREHOUSES_AUDIT(
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    warehouse_id INT,

    new_warehouse_name VARCHAR(255),
    old_warehouse_name VARCHAR(255),
    new_phone VARCHAR(12),
    old_phone VARCHAR(12),
    new_region_id INT,
    old_region_id INT,
    new_city VARCHAR(64),
    old_city VARCHAR(64),
    new_address VARCHAR(255),
    old_address VARCHAR(255),

    action_type VARCHAR(10),
    action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

-- Stock

CREATE TABLE STOCK_AUDIT(
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    stock_id INT,

    new_quantity INT,
    old_quantity INT,
    new_list_price DECIMAL(8,2),
    old_list_price DECIMAL(8,2),

    action_type VARCHAR(10),
    action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP


);

-- Warehouse_items

CREATE TABLE WAREHOUSE_ITEMS_AUDIT(
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    warehouse_item_id INT,

    new_quantity INT,
    old_quantity INT,

    action_type VARCHAR(10),
    action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

-- Pokemon

CREATE TABLE POKEMON_AUDIT(
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    pokemon_id INT,

    new_pokemon_name VARCHAR(255),
    old_pokemon_name VARCHAR(255),
    new_type_1 VARCHAR(64),
    old_type_1 VARCHAR(64),
    new_type_2 VARCHAR(64),
    old_type_2 VARCHAR(64),
    new_attack INT,
    old_attack INT,
    new_defense INT,
    old_defense INT,
    new_special_attack INT,
    old_special_attack INT,
    new_special_defense INT,
    old_special_defense INT,
    new_speed INT,
    old_speed INT,
    new_species_id INT,
    old_species_id INT,
    new_character_id INT,
    old_character_id INT,

    action_type VARCHAR(10),
    action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

-- InitializingProcedures

DELIMITER //

    -- REGIONS
    CREATE PROCEDURE get_all_regions() BEGIN
        SELECT *
        FROM REGIONS;
    END//
    CREATE PROCEDURE get_region(region INT) BEGIN
        SELECT region_name
        FROM REGIONS
        WHERE region_id = region;
    END//

    -- SPECIES
    CREATE PROCEDURE get_all_species() BEGIN
        SELECT *
        FROM SPECIES;
    END//
    CREATE PROCEDURE get_species(species INT) BEGIN
        SELECT species_name, pokedex_number
        FROM SPECIES
        WHERE species_id = species;
    END//

    -- TYPES
    CREATE PROCEDURE get_all_types() BEGIN
        SELECT *
        FROM TYPES;
    END//
    CREATE PROCEDURE get_type(type VARCHAR(64)) BEGIN
        SELECT type_name
        FROM TYPES
        WHERE type_id = type;
    END//

    -- WEAKNESSES
    CREATE PROCEDURE get_all_weaknesses() BEGIN
        SELECT *
        FROM WEAKNESSES;
    END//
    CREATE PROCEDURE get_weakness(type VARCHAR(64)) BEGIN
        SELECT weakness
        FROM WEAKNESSES
        WHERE type_id = type;
    END//

    -- Strengthes
    CREATE PROCEDURE get_all_strengthes() BEGIN
        SELECT *
        FROM STRENGTHES;
    END//
    CREATE PROCEDURE get_strengthes(type VARCHAR(64)) BEGIN
        SELECT strength
        FROM STRENGTHES
        WHERE type_id = type;
    END//

    -- ShopTypes
    CREATE PROCEDURE get_all_shop_types() BEGIN
        SELECT *
        FROM SHOPTYPES;
    END//
    CREATE PROCEDURE get_shop_type(shop_type INT) BEGIN
        SELECT shop_type_name
        FROM SHOPTYPES
        WHERE shop_type_id = shop_type;
    END//

    -- Characters
    CREATE PROCEDURE new_character(first_name VARCHAR(255), last_name VARCHAR(255), phone VARCHAR(12), region_id INT, city VARCHAR(64), address VARCHAR(255)) BEGIN
        INSERT INTO CHARACTERS(first_name, last_name, phone, region_id, city, address)
        VALUES(first_name, last_name, phone, region_id, city, address);
        SELECT LAST_INSERT_ID() AS character_id;
    END//
    CREATE PROCEDURE update_character(character_id INT, first_name VARCHAR(255), last_name VARCHAR(255), phone VARCHAR(12), region_id INT, city VARCHAR(64), address VARCHAR(255)) BEGIN
        UPDATE CHARACTERS
        SET CHARACTERS.first_name = first_name, CHARACTERS.last_name = last_name, CHARACTERS.phone = phone, CHARACTERS.region_id = region_id, CHARACTERS.city = city, CHARACTERS.address = address
        WHERE CHARACTERS.character_id = character_id;
    END//
    CREATE PROCEDURE delete_character(character_id INT) BEGIN
        DELETE FROM CHARACTERS
        WHERE CHARACTERS.character_id = character_id;
    END//
    CREATE PROCEDURE get_all_characters() BEGIN
        SELECT *
        FROM CHARACTERS;
    END//
    CREATE PROCEDURE get_character(character_id INT, first_name VARCHAR(255), last_name VARCHAR(255)) BEGIN
        IF(character_id IS NOT NULL) THEN
            SELECT CHARACTERS.first_name, CHARACTERS.last_name, phone, region_id, city, address
            FROM CHARACTERS
            WHERE CHARACTERS.character_id = character_id;
        ELSEIF(first_name IS NOT NULL AND last_name IS NOT NULL) THEN
            SELECT CHARACTERS.character_id, phone, region_id, city, address
            FROM CHARACTERS
            WHERE CHARACTERS.first_name = first_name AND CHARACTERS.last_name = last_name;
        END IF;
    END//

    -- EMPLOYEES
    CREATE PROCEDURE new_employee(first_name VARCHAR(255), last_name VARCHAR(255), phone VARCHAR(12), region_id INT, city VARCHAR(64), address VARCHAR(255), job_title VARCHAR(255), species_id INT) BEGIN
        INSERT INTO EMPLOYEES(first_name, last_name, phone, region_id, city, address, job_title, species_id)
        VALUES(first_name, last_name, phone, region_id, city, address, job_title, species_id);
        SELECT LAST_INSERT_ID() AS employee_id;
    END//
    CREATE PROCEDURE update_employee(employee_id INT, first_name VARCHAR(255), last_name VARCHAR(255), phone VARCHAR(12), region_id INT, city VARCHAR(64), address VARCHAR(255), job_title VARCHAR(255), species_id INT) BEGIN
        UPDATE EMPLOYEES
        SET EMPLOYEES.first_name = first_name, EMPLOYEES.last_name = last_name, EMPLOYEES.phone = phone, EMPLOYEES.region_id = region_id, EMPLOYEES.city = city, EMPLOYEES.address = address, EMPLOYEES.job_title = job_title, EMPLOYEES.species_id = species_id
        WHERE EMPLOYEES.employee_id = employee_id;
    END//
    CREATE PROCEDURE delete_employee(employee_id INT) BEGIN
        DELETE FROM EMPLOYEES
        WHERE EMPLOYEES.employee_id = employee_id;
    END//
    CREATE PROCEDURE get_all_employees() BEGIN
        SELECT *
        FROM EMPLOYEES;
    END//
    CREATE PROCEDURE get_employee(employee_id INT, first_name VARCHAR(255), last_name VARCHAR(255)) BEGIN
        IF(employee_id IS NOT NULL) THEN
            SELECT EMPLOYEES.first_name, EMPLOYEES.last_name, phone, region_id, city, address, job_title, species_id
            FROM EMPLOYEES
            WHERE EMPLOYEES.employee_id = employee_id;
        ELSEIF(first_name IS NOT NULL AND last_name IS NOT NULL) THEN
            SELECT EMPLOYEES.employee_id, phone, region_id, city, address, job_title, species_id
            FROM EMPLOYEES
            WHERE EMPLOYEES.first_name = first_name AND EMPLOYEES.last_name = last_name;
        END IF;
    END//

    -- VENDORS
    CREATE PROCEDURE new_vendor(vendor_name VARCHAR(255), phone VARCHAR(12), region_id INT, city VARCHAR(64), address VARCHAR(255)) BEGIN
        INSERT INTO VENDORS(vendor_name, phone, region_id, city, address)
        VALUES(vendor_name, phone, region_id, city, address);
        SELECT LAST_INSERT_ID() AS vendor_id;
    END//
    CREATE PROCEDURE update_vendor(vendor_id INT, vendor_name VARCHAR(255), phone VARCHAR(12), region_id INT, city VARCHAR(64), address VARCHAR(255)) BEGIN
        UPDATE VENDORS
        SET VENDORS.vendor_name = vendor_name, VENDORS.phone = phone, VENDORS.region_id = region_id,
            VENDORS.city = city, VENDORS.address = address
        WHERE VENDORS.vendor_id = vendor_id;
    END//
    CREATE PROCEDURE delete_vendor(vendor_id INT) BEGIN
        DELETE FROM VENDORS
        WHERE VENDORS.vendor_id = vendor_id;
    END//
    CREATE PROCEDURE get_all_vendors() BEGIN
        SELECT *
        FROM VENDORS;
    END//
    CREATE PROCEDURE get_vendor(vendor_id INT, vendor_name VARCHAR(255), phone VARCHAR(12), region_id INT, city VARCHAR(64), address VARCHAR(255)) BEGIN
        IF(vendor_id IS NOT NULL) THEN
            SELECT VENDORS.vendor_name, VENDORS.phone, VENDORS.region_id, VENDORS.city, VENDORS.address
            FROM VENDORS
            WHERE VENDORS.vendor_id = vendor_id;
        ELSEIF(vendor_name IS NOT NULL AND phone IS NOT NULL) THEN
            SELECT VENDORS.vendor_id, phone, region_id, city, address
            FROM VENDORS
            WHERE VENDORS.vendor_name = vendor_name AND VENDORS.phone = phone;
        END IF;
    END//

    -- WAREHOUSES
    CREATE PROCEDURE new_warehouse(warehouse_name VARCHAR(255), phone VARCHAR(12), region_id INT, city VARCHAR(64), address VARCHAR(255)) BEGIN
        INSERT INTO WAREHOUSES(warehouse_name, phone, region_id, city, address)
        VALUES(warehouse_name, phone, region_id, city, address);
        SELECT LAST_INSERT_ID() AS warehouse_id;
    END//
    CREATE PROCEDURE update_warehouse(warehouse_id INT, warehouse_name VARCHAR(255), phone VARCHAR(12), region_id INT, city VARCHAR(64), address VARCHAR(255)) BEGIN
        UPDATE WAREHOUSES
        SET WAREHOUSES.warehouse_name = warehouse_name, WAREHOUSES.phone = phone, WAREHOUSES.region_id = region_id,
            WAREHOUSES.city = city, WAREHOUSES.address = address
        WHERE WAREHOUSES.warehouse_id = warehouse_id;
    END//
    CREATE PROCEDURE delete_warehouse(warehouse_id INT) BEGIN
        DELETE FROM WAREHOUSES
        WHERE WAREHOUSES.warehouse_id = warehouse_id;
    END//
    CREATE PROCEDURE get_all_warehouses() BEGIN
        SELECT *
        FROM WAREHOUSES;
    END//
    CREATE PROCEDURE get_warehouse(warehouse_id INT, warehouse_name VARCHAR(255)) BEGIN
        IF(warehouse_id IS NOT NULL) THEN
            SELECT WAREHOUSES.warehouse_name, WAREHOUSES.phone, WAREHOUSES.region_id, WAREHOUSES.city, WAREHOUSES.address
            FROM WAREHOUSES
            WHERE WAREHOUSES.warehouse_id = warehouse_id;
        ELSEIF(warehouse_name IS NOT NULL) THEN
            SELECT WAREHOUSES.warehouse_id, phone, region_id, city, address
            FROM WAREHOUSES
            WHERE WAREHOUSES.warehouse_name = warehouse_name;
        END IF;
    END//

    -- SHOPS
    CREATE PROCEDURE new_shop(shop_name VARCHAR(255), shop_type_id INT) BEGIN
        INSERT INTO SHOPS(shop_name, shop_type_id)
        VALUES(shop_name, shop_type_id);
        SELECT LAST_INSERT_ID() AS shop_id;
    END//
    CREATE PROCEDURE update_shop(shop_id INT, shop_name VARCHAR(255), shop_type_id INT) BEGIN
        UPDATE SHOPS
        SET SHOPS.shop_name = shop_name, SHOPS.shop_type_id = shop_type_id
        WHERE SHOPS.shop_id = shop_id;
    END//
    CREATE PROCEDURE delete_shop(shop_id INT) BEGIN
        DELETE FROM SHOPS
        WHERE SHOPS.shop_id = shop_id;
    END//
    CREATE PROCEDURE get_all_shops() BEGIN
        SELECT shop_id, shop_name, shop_type_id
        FROM SHOPS;
    END//
    CREATE PROCEDURE get_shop(shop_id INT) BEGIN
        SELECT shop_id, shop_name, shop_type_id
        FROM SHOPS
        WHERE SHOPS.shop_id = shop_id;
    END//

    -- POKEMON
    CREATE PROCEDURE new_pokemon(pokemon_name VARCHAR(255), type_1 VARCHAR(64), type_2 VARCHAR(64), attack INT, defense INT, special_attack INT, special_defense INT, speed INT, species_id INT, character_id INT) BEGIN
        INSERT INTO POKEMON(pokemon_name, type_1, type_2, attack, defense, special_attack, special_defense, speed, species_id, character_id)
        VALUES(pokemon_name, type_1, type_2, attack, defense, special_attack, special_defense, speed, species_id, character_id);
        SELECT LAST_INSERT_ID() AS pokemon_id;
    END//
    CREATE PROCEDURE update_pokemon(pokemon_id INT, pokemon_name VARCHAR(255), type_1 VARCHAR(64), type_2 VARCHAR(64), attack INT, defense INT, special_attack INT, special_defense INT, speed INT, species_id INT, character_id INT) BEGIN
        UPDATE POKEMON
        SET POKEMON.pokemon_name = pokemon_name, POKEMON.type_1 = type_1, POKEMON.type_2 = type_2,
            POKEMON.attack = attack, POKEMON.defense = defense, POKEMON.special_attack = special_attack,
            POKEMON.special_defense = special_defense, POKEMON.speed = speed,
            POKEMON.species_id = species_id, POKEMON.character_id = character_id
        WHERE POKEMON.pokemon_id = pokemon_id;
    END//
    CREATE PROCEDURE delete_pokemon(pokemon_id INT) BEGIN
        DELETE FROM POKEMON
        WHERE POKEMON.pokemon_id = pokemon_id;
    END//
    CREATE PROCEDURE get_all_pokemon() BEGIN
        SELECT *
        FROM POKEMON;
    END//
    CREATE PROCEDURE get_characters_pokemon(character_id INT) BEGIN
        SELECT *
        FROM POKEMON
        WHERE POKEMON.character_id = character_id;
    END//
    CREATE PROCEDURE get_pokemon(pokemon_id INT) BEGIN
        SELECT *
        FROM POKEMON
        WHERE POKEMON.pokemon_id = pokemon_id;
    END//

    -- PRODUCTS
    CREATE PROCEDURE new_product(product_name VARCHAR(255), price DECIMAL(8,2), description VARCHAR(1000)) BEGIN
        INSERT INTO PRODUCTS(product_name, price, description)
        VALUES(product_name, price, description);
        SELECT LAST_INSERT_ID() AS product_id;
    END//
    CREATE PROCEDURE update_product(product_id INT, product_name VARCHAR(255), price DECIMAL(8,2), description VARCHAR(1000)) BEGIN
        UPDATE PRODUCTS
        SET PRODUCTS.product_name = product_name, PRODUCTS.price = price, PRODUCTS.description = description
        WHERE PRODUCTS.product_id = product_id;
    END//
    CREATE PROCEDURE delete_product(product_id INT) BEGIN
        DELETE FROM PRODUCTS
        WHERE PRODUCTS.product_id = product_id;
    END//
    CREATE PROCEDURE get_all_products() BEGIN
        SELECT *
        FROM PRODUCTS;
    END//
    CREATE PROCEDURE get_product(product_id INT) BEGIN
        SELECT *
        FROM PRODUCTS
        WHERE PRODUCTS.product_id = product_id;
    END//

    -- STORAGES
    CREATE PROCEDURE get_storage(character_id INT) BEGIN
        SELECT *
        FROM STORAGES
        WHERE STORAGES.character_id = character_id;
    END//

    -- STORAGE_SLOTS
    CREATE PROCEDURE new_storage_slot(storage_id INT, pokemon_id INT) BEGIN
        INSERT INTO STORAGE_SLOTS(storage_id, pokemon_id)
        VALUES(storage_id, pokemon_id);
        SELECT LAST_INSERT_ID() AS storage_slot_id;
    END//
    CREATE PROCEDURE update_storage_slot(storage_slot_id INT, storage_id INT, pokemon_id INT) BEGIN
        UPDATE STORAGE_SLOTS
        SET STORAGE_SLOTS.storage_id = storage_id, STORAGE_SLOTS.pokemon_id = pokemon_id
        WHERE STORAGE_SLOTS.storage_slot_id = storage_slot_id;
    END//
    CREATE PROCEDURE delete_storage_slot(storage_slot_id INT) BEGIN
        DELETE FROM STORAGE_SLOTS
        WHERE STORAGE_SLOTS.storage_slot_id = storage_slot_id;
    END//
    CREATE PROCEDURE get_all_character_storage_slots(character_id INT) BEGIN
        SELECT STORAGE_SLOTS.*
        FROM STORAGE_SLOTS
        JOIN STORAGES
          ON STORAGES.storage_id = STORAGE_SLOTS.storage_id
        WHERE STORAGES.character_id = character_id;
    END//
    CREATE PROCEDURE get_storage_slot(storage_slot_id INT) BEGIN
        SELECT *
        FROM STORAGE_SLOTS
        WHERE STORAGE_SLOTS.storage_slot_id = storage_slot_id;
    END//

    -- STOCK
    CREATE PROCEDURE update_stock(stock_id INT, quantity INT, list_price DECIMAL(8,2)) BEGIN
        UPDATE STOCK
        SET STOCK.quantity = quantity, STOCK.list_price = list_price
        WHERE STOCK.stock = stock_id;
    END//
    CREATE PROCEDURE retrieve_stock(shop_id INT, warehouse_item_id INT, quantity INT) BEGIN
        DECLARE product INT;
        DECLARE warehouse_quantity INT;
        SELECT product_id, quantity INTO product, warehouse_quantity
        FROM WAREHOUSE_ITEMS
        WHERE WAREHOUSE_ITEMS.warehouse_item_id = warehouse_item_id;

        IF(warehouse_quantity >= quantity) THEN
            update WAREHOUSE_ITEMS
            SET WAREHOUSE_ITEMS.quantity = WAREHOUSE_ITEMS.quantity - quantity
            WHERE WAREHOUSE_ITEMS.warehouse_item_id = warehouse_item_id;
            UPDATE STOCK
            SET STOCK.quantity = STOCK.quantity + quantity
            WHERE STOCK.shop_id = shop_id AND STOCK.product_id = product;
        ELSE
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Not enough quantity in warehouse';
        END IF;
    END//
    CREATE PROCEDURE get_all_stock() BEGIN
        SELECT *
        FROM STOCK;
    END//
    CREATE PROCEDURE get_stock(stock_id INT, product_id INT) BEGIN
        IF(stock_id IS NOT NULL) THEN
            SELECT *
            FROM STOCK
            WHERE STOCK.stock = stock_id;
        ELSEIF(product_id IS NOT NULL) THEN
            SELECT *
            FROM STOCK
            WHERE STOCK.product_id = product_id;
        END IF;
    END//

    -- SALES
    CREATE PROCEDURE new_sale(character_id INT, shop_id INT) BEGIN
        INSERT INTO SALES(character_id, shop_id)
        VALUES(character_id, shop_id);
        SELECT LAST_INSERT_ID() AS sale_id;
    END//
    CREATE PROCEDURE get_all_sales() BEGIN
        SELECT *
        FROM SALES;
    END//
    CREATE PROCEDURE get_characters_sales(character_id INT) BEGIN
        SELECT *
        FROM SALES
        WHERE SALES.character_id = character_id;
    END//
    CREATE PROCEDURE get_shops_sales(shop_id INT) BEGIN
        SELECT *
        FROM SALES
        WHERE SALES.shop_id = shop_id;
    END//
    CREATE PROCEDURE get_sale(sale_id INT) BEGIN
        SELECT *
        FROM SALES
        WHERE SALES.sale_id = sale_id;
    END//

    -- SALES_LINE
    CREATE PROCEDURE new_sales_line(sale_id INT, product_id INT, quantity INT) BEGIN
        INSERT INTO SALES_LINE(sale_id, product_id, quantity)
        VALUES(sale_id, product_id, quantity);
        SELECT LAST_INSERT_ID() AS sale_line_id;
    END//
    CREATE PROCEDURE get_all_sales_lines(sale_id INT) BEGIN
        SELECT *
        FROM SALES_LINE
        WHERE SALES_LINE.sale_id = sale_id;
    END//
    CREATE PROCEDURE get_sales_line(sale_line_id INT) BEGIN
        SELECT *
        FROM SALES_LINE
        WHERE SALES_LINE.sale_line_id = sale_line_id;
    END//

    -- WAREHOUSE_ITEMS
    CREATE PROCEDURE update_warehouse_item(warehouse_item_id INT, quantity INT) BEGIN
        UPDATE WAREHOUSE_ITEMS
        SET WAREHOUSE_ITEMS.quantity = quantity
        WHERE WAREHOUSE_ITEMS.warehouse_item_id = warehouse_item_id;
    END//
    CREATE PROCEDURE get_all_warehouse_items() BEGIN
        SELECT *
        FROM WAREHOUSE_ITEMS;
    END//
    CREATE PROCEDURE get_warehouse_item(warehouse_item_id INT, product_id INT) BEGIN
        IF(warehouse_item_id IS NOT NULL) THEN
            SELECT *
            FROM WAREHOUSE_ITEMS
            WHERE WAREHOUSE_ITEMS.warehouse_item_id = warehouse_item_id;
        ELSEIF(product_id IS NOT NULL) THEN
            SELECT *
            FROM WAREHOUSE_ITEMS
            WHERE WAREHOUSE_ITEMS.product_id = product_id;
        END IF;
    END//

    -- VENDOR_ORDERS
    CREATE PROCEDURE new_vendor_order(vendor_id INT, warehouse_id INT) BEGIN
        INSERT INTO VENDOR_ORDERS(vendor_id, warehouse_id)
        VALUES(vendor_id, warehouse_id);
        SELECT LAST_INSERT_ID() AS vendor_order_id;
    END//
    CREATE PROCEDURE get_all_vendor_orders() BEGIN
        SELECT *
        FROM VENDOR_ORDERS;
    END//
    CREATE PROCEDURE get_all_vendors_orders(vendor_id INT) BEGIN
        SELECT *
        FROM VENDOR_ORDERS
        WHERE VENDOR_ORDERS.vendor_id = vendor_id;
    END//
    CREATE PROCEDURE get_vendor_order(vendor_order_id INT) BEGIN
        SELECT *
        FROM VENDOR_ORDERS
        WHERE VENDOR_ORDERS.vendor_order_id = vendor_order_id;
    END//

    -- VENDOR_ORDER_LINE
    CREATE PROCEDURE new_vendor_order_line(vendor_order_id INT, product_id INT, quantity INT) BEGIN
        INSERT INTO VENDOR_ORDER_LINE(vendor_order_id, product_id, quantity)
        VALUES(vendor_order_id, product_id, quantity);
        SELECT LAST_INSERT_ID() AS vendor_order_line_id;
    END//
    CREATE PROCEDURE get_all_vendor_order_lines(vendor_order_id INT) BEGIN
        SELECT *
        FROM VENDOR_ORDER_LINE
        WHERE VENDOR_ORDER_LINE.vendor_order_id = vendor_order_id;
    END//
    CREATE PROCEDURE get_vendor_order_line(vendor_order_line_id INT) BEGIN
        SELECT *
        FROM VENDOR_ORDER_LINE
        WHERE VENDOR_ORDER_LINE.vendor_order_line_id = vendor_order_line_id;
    END//


    -- Triggers

    -- Auditing



    -- Characters

    CREATE TRIGGER audit_characters_insert
    AFTER INSERT ON CHARACTERS
    FOR EACH ROW
    BEGIN
        INSERT INTO CHARACTERS_AUDIT(character_id, new_first_name, old_first_name, new_last_name, old_last_name, new_phone, old_phone, new_region_id, old_region_id, new_city, old_city, new_address, old_address, action_type)
        VALUES(NEW.character_id, NEW.first_name, NULL, NEW.last_name, NULL, NEW.phone, NULL, NEW.region_id, NULL, NEW.city, NULL, NEW.address, NULL, 'INSERT');
    END//
    CREATE TRIGGER audit_characters_update
    AFTER UPDATE ON CHARACTERS
    FOR EACH ROW
    BEGIN
        INSERT INTO CHARACTERS_AUDIT(character_id, new_first_name, old_first_name, new_last_name, old_last_name, new_phone, old_phone, new_region_id, old_region_id, new_city, old_city, new_address, old_address, action_type)
        VALUES(NEW.character_id, NEW.first_name, OLD.first_name, NEW.last_name, OLD.last_name, NEW.phone, OLD.phone, NEW.region_id, OLD.region_id, NEW.city, OLD.city, NEW.address, OLD.address, 'UPDATE');
    END//
    CREATE TRIGGER audit_characters_delete
    AFTER DELETE ON CHARACTERS
    FOR EACH ROW
    BEGIN
        INSERT INTO CHARACTERS_AUDIT(character_id, new_first_name, old_first_name, new_last_name, old_last_name, new_phone, old_phone, new_region_id, old_region_id, new_city, old_city, new_address, old_address, action_type)
        VALUES(NULL, NULL, OLD.first_name, NULL, OLD.last_name, NULL, OLD.phone, NULL, OLD.region_id, NULL, OLD.city, NULL, OLD.address, 'DELETE');
    END//

    -- Employees

    CREATE TRIGGER audit_employees_insert
    AFTER INSERT ON EMPLOYEES
    FOR EACH ROW
    BEGIN
        INSERT INTO EMPLOYEES_AUDIT(employee_id, new_first_name, old_first_name, new_last_name, old_last_name, new_phone, old_phone, new_region_id, old_region_id, new_city, old_city, new_address, old_address, new_job_title, old_job_title, new_species_id, old_species_id, action_type)
        VALUES(NEW.employee_id, NEW.first_name, NULL, NEW.last_name, NULL, NEW.phone, NULL, NEW.region_id, NULL, NEW.city, NULL, NEW.address, NULL, NEW.job_title, NULL, NEW.species_id, NULL, 'INSERT');
    END//
    CREATE TRIGGER audit_employees_update
    AFTER UPDATE ON EMPLOYEES
    FOR EACH ROW
    BEGIN
        INSERT INTO EMPLOYEES_AUDIT(employee_id, new_first_name, old_first_name, new_last_name, old_last_name, new_phone, old_phone, new_region_id, old_region_id, new_city, old_city, new_address, old_address, new_job_title, old_job_title, new_species_id, old_species_id, action_type)
        VALUES(NEW.employee_id, NEW.first_name, OLD.first_name, NEW.last_name, OLD.last_name, NEW.phone, OLD.phone, NEW.region_id, OLD.region_id, NEW.city, OLD.city, NEW.address, OLD.address, NEW.job_title, OLD.job_title, NEW.species_id, OLD.species_id, 'UPDATE');
    END//
    CREATE TRIGGER audit_employees_delete
    AFTER DELETE ON EMPLOYEES
    FOR EACH ROW
    BEGIN
        INSERT INTO EMPLOYEES_AUDIT(employee_id, new_first_name, old_first_name, new_last_name, old_last_name, new_phone, old_phone, new_region_id, old_region_id, new_city, old_city, new_address, old_address, new_job_title, old_job_title, new_species_id, old_species_id, action_type)
        VALUES(NULL, NULL, OLD.first_name, NULL, OLD.last_name, NULL, OLD.phone, NULL, OLD.region_id, NULL, OLD.city, NULL, OLD.address, NULL, OLD.job_title, NULL, OLD.species_id, 'DELETE');
    END//

    -- Vendors

    CREATE TRIGGER audit_vendors_insert
    AFTER INSERT ON VENDORS
    FOR EACH ROW
    BEGIN
        INSERT INTO VENDORS_AUDIT(vendor_id, new_vendor_name, old_vendor_name, new_phone, old_phone, new_region_id, old_region_id, new_city, old_city, new_address, old_address, action_type)
        VALUES(NEW.vendor_id, NEW.vendor_name, NULL, NEW.phone, NULL, NEW.region_id, NULL, NEW.city, NULL, NEW.address, NULL, 'INSERT');
    END//
    CREATE TRIGGER audit_vendors_update
    AFTER UPDATE ON VENDORS
    FOR EACH ROW
    BEGIN
        INSERT INTO VENDORS_AUDIT(vendor_id, new_vendor_name, old_vendor_name, new_phone, old_phone, new_region_id, old_region_id, new_city, old_city, new_address, old_address, action_type)
        VALUES(NEW.vendor_id, NEW.vendor_name, OLD.vendor_name, NEW.phone, OLD.phone, NEW.region_id, OLD.region_id, NEW.city, OLD.city, NEW.address, OLD.address, 'UPDATE');
    END//
    CREATE TRIGGER audit_vendors_delete
    AFTER DELETE ON VENDORS
    FOR EACH ROW
    BEGIN
        INSERT INTO VENDORS_AUDIT(vendor_id, new_vendor_name, old_vendor_name, new_phone, old_phone, new_region_id, old_region_id, new_city, old_city, new_address, old_address, action_type)
        VALUES(NULL, NULL, OLD.vendor_name, NULL, OLD.phone, NULL, OLD.region_id, NULL, OLD.city, NULL, OLD.address, 'DELETE');
    END//

    -- Warehouses

    CREATE TRIGGER audit_warehouses_insert
    AFTER INSERT ON WAREHOUSES
    FOR EACH ROW
    BEGIN
        INSERT INTO WAREHOUSES_AUDIT(warehouse_id, new_warehouse_name, old_warehouse_name, new_phone, old_phone, new_region_id, old_region_id, new_city, old_city, new_address, old_address, action_type)
        VALUES(NEW.warehouse_id, NEW.warehouse_name, NULL, NEW.phone, NULL, NEW.region_id, NULL, NEW.city, NULL, NEW.address, NULL, 'INSERT');
    END//
    CREATE TRIGGER audit_warehouses_update
    AFTER UPDATE ON WAREHOUSES
    FOR EACH ROW
    BEGIN
        INSERT INTO WAREHOUSES_AUDIT(warehouse_id, new_warehouse_name, old_warehouse_name, new_phone, old_phone, new_region_id, old_region_id, new_city, old_city, new_address, old_address, action_type)
        VALUES(NEW.warehouse_id, NEW.warehouse_name, OLD.warehouse_name, NEW.phone, OLD.phone, NEW.region_id, OLD.region_id, NEW.city, OLD.city, NEW.address, OLD.address, 'UPDATE');
    END//
    CREATE TRIGGER audit_warehouses_delete
    AFTER DELETE ON WAREHOUSES
    FOR EACH ROW
    BEGIN
        INSERT INTO WAREHOUSES_AUDIT(warehouse_id, new_warehouse_name, old_warehouse_name, new_phone, old_phone, new_region_id, old_region_id, new_city, old_city, new_address, old_address, action_type)
        VALUES(NULL, NULL, OLD.warehouse_name, NULL, OLD.phone, NULL, OLD.region_id, NULL, OLD.city, NULL, OLD.address, 'DELETE');
    END//

    -- Stock

    CREATE TRIGGER audit_stock_update
    AFTER UPDATE ON STOCK
    FOR EACH ROW
    BEGIN
        INSERT INTO STOCK_AUDIT(stock_id, new_quantity, old_quantity, new_list_price, old_list_price, action_type)
        VALUES(NEW.stock, NEW.quantity, OLD.quantity, NEW.list_price, OLD.list_price, 'UPDATE');
    END//
    CREATE TRIGGER audit_stock_insert
    AFTER INSERT ON STOCK
    FOR EACH ROW
    BEGIN
        INSERT INTO STOCK_AUDIT(stock_id, new_quantity, old_quantity, new_list_price, old_list_price, action_type)
        VALUES(NEW.stock, NEW.quantity, NULL, NEW.list_price, NULL, 'INSERT');
    END//
    CREATE TRIGGER audit_stock_delete
    AFTER DELETE ON STOCK
    FOR EACH ROW
    BEGIN
        INSERT INTO STOCK_AUDIT(stock_id, new_quantity, old_quantity, new_list_price, old_list_price, action_type)
        VALUES(NULL, NULL, OLD.quantity, NULL, OLD.list_price, 'DELETE');
    END//
    CREATE TRIGGER new_stock
    AFTER INSERT ON PRODUCTS
    FOR EACH ROW
    BEGIN
        INSERT INTO STOCK(shop_id, product_id, quantity, list_price)
        SELECT SHOPS.shop_id, NEW.product_id, 0, NEW.price
        FROM SHOPS;
    END//
    CREATE TRIGGER update_stock_quantity_after_sale
    AFTER INSERT ON SALES_LINE
    FOR EACH ROW
    BEGIN
        DECLARE shop_id INT;
        SELECT SALES.shop_id INTO shop_id
        FROM SALES
        WHERE SALES.sale_id = NEW.sale_id;

        UPDATE STOCK
        SET STOCK.quantity = STOCK.quantity - NEW.quantity
        WHERE STOCK.product_id = NEW.product_id AND STOCK.shop_id = shop_id;
    END// -- COMMENT: This trigger updates the stock quantity in the STOCK table after a new sale line is inserted into the SALES_LINE table. It retrieves the shop_id associated with the sale and then decrements the quantity of the corresponding product in that shop's stock.

    -- Warehouse items

    CREATE TRIGGER audit_warehouse_items_update
    AFTER UPDATE ON WAREHOUSE_ITEMS
    FOR EACH ROW
    BEGIN
        INSERT INTO WAREHOUSE_ITEMS_AUDIT(warehouse_item_id, new_quantity, old_quantity, action_type)
        VALUES(NEW.warehouse_item_id, NEW.quantity, OLD.quantity, 'UPDATE');
    END//
    CREATE TRIGGER audit_warehouse_items_insert
    AFTER INSERT ON WAREHOUSE_ITEMS
    FOR EACH ROW
    BEGIN 
        INSERT INTO WAREHOUSE_ITEMS_AUDIT(warehouse_item_id, new_quantity, old_quantity, action_type)
        VALUES(NEW.warehouse_item_id, NEW.quantity, NULL, 'INSERT');
    END//
    CREATE TRIGGER audit_warehouse_items_delete
    AFTER DELETE ON WAREHOUSE_ITEMS
    FOR EACH ROW
    BEGIN
        INSERT INTO WAREHOUSE_ITEMS_AUDIT(warehouse_item_id, new_quantity, old_quantity, action_type)
        VALUES(NULL, NULL, OLD.quantity, 'DELETE');
    END//
    CREATE TRIGGER new_warehouse_item
    AFTER INSERT ON PRODUCTS
    FOR EACH ROW
    BEGIN
        INSERT INTO WAREHOUSE_ITEMS(warehouse_id, product_id, quantity)
        SELECT WAREHOUSES.warehouse_id, NEW.product_id, 0
        FROM WAREHOUSES;
    END//
    CREATE TRIGGER update_warehouse_quantity_after_order
    AFTER INSERT ON VENDOR_ORDER_LINE
    FOR EACH ROW
    BEGIN
        DECLARE warehouse_id INT;
        SELECT VENDOR_ORDERS.warehouse_id INTO warehouse_id
        FROM VENDOR_ORDERS
        WHERE VENDOR_ORDERS.vendor_order_id = NEW.vendor_order_id;

        UPDATE WAREHOUSE_ITEMS
        SET WAREHOUSE_ITEMS.quantity = WAREHOUSE_ITEMS.quantity + NEW.quantity
        WHERE WAREHOUSE_ITEMS.product_id = NEW.product_id AND WAREHOUSE_ITEMS.warehouse_id = warehouse_id;
    END// -- COMMENT: This trigger updates the stock quantity in the WAREHOUSE_ITEMS table after a new order line is inserted into the VENDOR_ORDER_LINE table. It retrieves the warehouse_id associated with the order and then increments the quantity of the corresponding product in that warehouse's stock.



DELIMITER ;
