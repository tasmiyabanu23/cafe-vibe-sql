-- 1. Customers
INSERT INTO cafe_customers VALUES (1, 'Tasmiya', '9876543210', 120);
INSERT INTO cafe_customers VALUES (2, 'Athiya', '9876543211', 45);
INSERT INTO cafe_customers VALUES (3, 'Hani', '9876543212', 210);
INSERT INTO cafe_customers VALUES (4, 'Sara', '9876543213', 10);
INSERT INTO cafe_customers VALUES (5, 'Asima',  '9876543214', 160);

-- 2. Persona Menu Items
-- Baddie Era
INSERT INTO cafe_menu VALUES (101, 'Iced Strawberry Matcha',       'Tea',       'Baddie',        260);
INSERT INTO cafe_menu VALUES (102, 'Salted Caramel Cloud Latte',   'Coffee',    'Baddie',        240);
INSERT INTO cafe_menu VALUES (103, 'Pink Velvet Cold Foam',        'Cold Brew', 'Baddie',        250);

-- Gen-Z Picks
INSERT INTO cafe_menu VALUES (104, 'Brown Sugar Boba Brew',        'Cold Brew', 'Gen-Z',         230);
INSERT INTO cafe_menu VALUES (105, 'Spicy Mango Lemonade',         'Tea',       'Gen-Z',         180);
INSERT INTO cafe_menu VALUES (106, 'Lotus Biscoff Croissant',      'Snack',     'Gen-Z',         190);

-- Old School
INSERT INTO cafe_menu VALUES (107, 'Filter Kaapi (Steel Tumbler)', 'Coffee',    'Old School',     90);
INSERT INTO cafe_menu VALUES (108, 'Cutting Masala Chai',          'Tea',       'Old School',     60);
INSERT INTO cafe_menu VALUES (109, 'Bun Maska',                    'Snack',     'Old School',     80);

-- Old-Fashioned
INSERT INTO cafe_menu VALUES (110, 'Classic Espresso Shot',        'Coffee',    'Old-Fashioned', 140);
INSERT INTO cafe_menu VALUES (111, 'Earl Grey Loose Leaf',         'Tea',       'Old-Fashioned', 160);
INSERT INTO cafe_menu VALUES (112, 'Warm Cinnamon Roll',           'Snack',     'Old-Fashioned', 150);

-- 3. Add-Ons
INSERT INTO cafe_addons VALUES (201, 'Cold Foam Topper',       50);
INSERT INTO cafe_addons VALUES (202, 'Boba Pearls',            45);
INSERT INTO cafe_addons VALUES (203, 'Extra Filter Decoction', 30);
INSERT INTO cafe_addons VALUES (204, 'Cinnamon Dusting',       20);
INSERT INTO cafe_addons VALUES (205, 'Oat Milk Swap',          55);
INSERT INTO cafe_addons VALUES (206, 'No Add-On',               0);

-- 4. Sample Orders
INSERT INTO cafe_orders VALUES (1001, 1, 101, 201, 2, TO_DATE('2026-12-20', 'YYYY-MM-DD'));
INSERT INTO cafe_orders VALUES (1002, 2, 107, 203, 1, TO_DATE('2026-12-21', 'YYYY-MM-DD'));
INSERT INTO cafe_orders VALUES (1003, 3, 104, 202, 1, TO_DATE('2026-12-21', 'YYYY-MM-DD'));
INSERT INTO cafe_orders VALUES (1004, 1, 109, 206, 2, TO_DATE('2026-12-22', 'YYYY-MM-DD'));
INSERT INTO cafe_orders VALUES (1005, 5, 111, 205, 1, TO_DATE('2026-12-23', 'YYYY-MM-DD'));
INSERT INTO cafe_orders VALUES (1006, 3, 102, 204, 2, TO_DATE('2026-12-24', 'YYYY-MM-DD'));
INSERT INTO cafe_orders VALUES (1007, 4, 108, 206, 1, TO_DATE('2026-12-25', 'YYYY-MM-DD'));
INSERT INTO cafe_orders VALUES (1008, 5, 103, 201, 2, TO_DATE('2026-12-26', 'YYYY-MM-DD'));
INSERT INTO cafe_orders VALUES (1009, 1, 106, 205, 1, TO_DATE('2026-12-27', 'YYYY-MM-DD'));
INSERT INTO cafe_orders VALUES (1010, 3, 112, 204, 1, TO_DATE('2026-12-27', 'YYYY-MM-DD'));

COMMIT;