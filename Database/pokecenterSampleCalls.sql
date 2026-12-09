USE pokecenter;

START TRANSACTION;

-- ---------------------------------------------------------------------------
-- Reference data procedures
-- ---------------------------------------------------------------------------

CALL get_all_regions();
CALL get_region(1);

CALL get_all_species();
CALL get_species(1);

CALL get_all_types();
CALL get_type('ELEC');

CALL get_all_weaknesses();
CALL get_weakness('ELEC');

CALL get_all_strengthes();
CALL get_strengthes('ELEC');

CALL get_all_shop_types();
CALL get_shop_type(1);

-- ---------------------------------------------------------------------------
-- Characters
-- ---------------------------------------------------------------------------

CALL get_all_characters();
CALL get_character(1, NULL, NULL);
CALL get_character(NULL, 'Ash', 'Ketchum');

CALL new_character('Test', 'Character', '555-555-0101', 1, 'Test City', '1 Test Lane');
SET @test_character_id = LAST_INSERT_ID();
CALL update_character(@test_character_id, 'Updated', 'Character', '555-555-0102', 1, 'Test City', '2 Test Lane');
CALL get_character(@test_character_id, NULL, NULL);
CALL delete_character(@test_character_id);

-- ---------------------------------------------------------------------------
-- Employees
-- ---------------------------------------------------------------------------

CALL get_all_employees();
CALL get_employee(1, NULL, NULL);
CALL get_employee(NULL, 'Joy', 'Viridian');

CALL new_employee('Test', 'Employee', '555-555-0201', 1, 'Test City', '3 Test Lane', 'Tester', 1);
SET @test_employee_id = LAST_INSERT_ID();
CALL update_employee(@test_employee_id, 'Updated', 'Employee', '555-555-0202', 1, 'Test City', '4 Test Lane', 'Lead Tester', 1);
CALL get_employee(@test_employee_id, NULL, NULL);
CALL delete_employee(@test_employee_id);

-- ---------------------------------------------------------------------------
-- Vendors
-- ---------------------------------------------------------------------------

CALL get_all_vendors();
CALL get_vendor(1, NULL, NULL, NULL, NULL, NULL);
CALL get_vendor(NULL, 'Silph Co.', '201-555-2000', NULL, NULL, NULL);

CALL new_vendor('Test Vendor', '555-555-0301', 1, 'Test City', '5 Test Lane');
SET @test_vendor_id = LAST_INSERT_ID();
CALL update_vendor(@test_vendor_id, 'Updated Vendor', '555-555-0302', 1, 'Test City', '6 Test Lane');
CALL get_vendor(@test_vendor_id, NULL, NULL, NULL, NULL, NULL);
CALL delete_vendor(@test_vendor_id);

-- ---------------------------------------------------------------------------
-- Warehouses
-- ---------------------------------------------------------------------------

CALL get_all_warehouses();
CALL get_warehouse(1, NULL);
CALL get_warehouse(NULL, 'Kanto Central Distribution');

-- The region column is unique, so temporarily free region 1 for the create test.
UPDATE WAREHOUSES SET region_id = NULL WHERE warehouse_id = 1;
CALL new_warehouse('Test Warehouse', '555-555-0401', 1, 'Test City', '7 Test Lane');
SET @test_warehouse_id = LAST_INSERT_ID();
CALL update_warehouse(@test_warehouse_id, 'Updated Warehouse', '555-555-0402', 1, 'Test City', '8 Test Lane');
CALL get_warehouse(@test_warehouse_id, NULL);
CALL delete_warehouse(@test_warehouse_id);

-- ---------------------------------------------------------------------------
-- Shops
-- ---------------------------------------------------------------------------

CALL get_all_shops();
CALL get_shop(1);

CALL new_shop('Test Shop', 1);
SET @test_shop_id = LAST_INSERT_ID();
CALL update_shop(@test_shop_id, 'Updated Shop', 2);
CALL get_shop(@test_shop_id);
CALL delete_shop(@test_shop_id);

-- ---------------------------------------------------------------------------
-- Pokemon
-- ---------------------------------------------------------------------------

CALL get_all_pokemon();
CALL get_characters_pokemon(1);
CALL get_pokemon(1);

CALL new_pokemon('Test Pokemon', 'ELEC', NULL, 50, 50, 50, 50, 50, 1, 1);
SET @test_pokemon_id = LAST_INSERT_ID();
CALL update_pokemon(@test_pokemon_id, 'Updated Pokemon', 'WATR', NULL, 60, 60, 60, 60, 60, 1, 1);
CALL get_pokemon(@test_pokemon_id);
CALL get_characters_pokemon(1);
CALL delete_pokemon(@test_pokemon_id);

-- ---------------------------------------------------------------------------
-- Products
-- ---------------------------------------------------------------------------

CALL get_all_products();
CALL get_product(1);

CALL new_product('Test Product', 123.45, 'Procedure test product');
SET @test_product_id = LAST_INSERT_ID();
CALL update_product(@test_product_id, 'Updated Product', 234.56, 'Updated procedure test product');
CALL get_product(@test_product_id);
CALL delete_product(@test_product_id);

-- ---------------------------------------------------------------------------
-- Storage and storage slots
-- ---------------------------------------------------------------------------

CALL get_storage(1);
CALL get_all_character_storage_slots(1);
CALL get_storage_slot(1);

CALL new_storage_slot(1, 1);
SET @test_storage_slot_id = LAST_INSERT_ID();
CALL update_storage_slot(@test_storage_slot_id, 2, 2);
CALL get_storage_slot(@test_storage_slot_id);
CALL get_all_character_storage_slots(1);
CALL delete_storage_slot(@test_storage_slot_id);

-- ---------------------------------------------------------------------------
-- Stock
-- ---------------------------------------------------------------------------

CALL get_all_stock();
CALL get_stock(1, NULL);
CALL get_stock(NULL, 1);

CALL update_stock(1, 251, 201.00);
CALL get_stock(1, NULL);
CALL retrieve_stock(1, 1, 1);
CALL get_stock(1, NULL);
CALL get_warehouse_item(1, NULL);

-- ---------------------------------------------------------------------------
-- Sales and sales lines
-- ---------------------------------------------------------------------------

CALL get_all_sales();
CALL get_characters_sales(1);
CALL get_shops_sales(1);
CALL get_sale(1);

CALL new_sale(1, 1);
SET @test_sale_id = LAST_INSERT_ID();
CALL get_sale(@test_sale_id);
CALL get_characters_sales(1);
CALL get_shops_sales(1);

CALL new_sales_line(@test_sale_id, 1, 2);
SET @test_sales_line_id = LAST_INSERT_ID();
CALL get_all_sales_lines(@test_sale_id);
CALL get_sales_line(@test_sales_line_id);

-- ---------------------------------------------------------------------------
-- Warehouse items
-- ---------------------------------------------------------------------------

CALL get_all_warehouse_items();
CALL get_warehouse_item(1, NULL);
CALL get_warehouse_item(NULL, 1);

CALL update_warehouse_item(1, 14999);
CALL get_warehouse_item(1, NULL);

-- ---------------------------------------------------------------------------
-- Vendor orders and vendor order lines
-- ---------------------------------------------------------------------------

CALL get_all_vendor_orders();
CALL get_all_vendors_orders(1);
CALL get_vendor_order(1);

CALL new_vendor_order(1, 1);
SET @test_vendor_order_id = LAST_INSERT_ID();
CALL get_vendor_order(@test_vendor_order_id);
CALL get_all_vendors_orders(1);

CALL new_vendor_order_line(@test_vendor_order_id, 1, 10);
SET @test_vendor_order_line_id = LAST_INSERT_ID();
CALL get_all_vendor_order_lines(@test_vendor_order_id);
CALL get_vendor_order_line(@test_vendor_order_line_id);

ROLLBACK;