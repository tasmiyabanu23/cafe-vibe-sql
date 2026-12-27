CREATE TABLE cafe_customers (
    cust_id     NUMBER(4) PRIMARY KEY,
    cust_name   VARCHAR2(50) NOT NULL,
    phone       VARCHAR2(15) UNIQUE,
    loyalty_pts NUMBER(5) DEFAULT 0 CHECK (loyalty_pts >= 0)
);

CREATE TABLE cafe_menu (
    item_id    NUMBER(4) PRIMARY KEY,
    item_name  VARCHAR2(50) NOT NULL,
    category   VARCHAR2(20) CHECK (category IN ('Coffee', 'Tea', 'Cold Brew', 'Snack')),
    vibe_tag   VARCHAR2(20) CHECK (vibe_tag IN ('Baddie', 'Gen-Z', 'Old School', 'Old-Fashioned')),
    base_price NUMBER(6,2) NOT NULL CHECK (base_price > 0)
);

CREATE TABLE cafe_addons (
    addon_id    NUMBER(4) PRIMARY KEY,
    addon_name  VARCHAR2(40) NOT NULL,
    extra_price NUMBER(5,2) DEFAULT 0 CHECK (extra_price >= 0)
);

CREATE TABLE cafe_orders (
    order_id   NUMBER(5) PRIMARY KEY,
    cust_id    NUMBER(4) REFERENCES cafe_customers(cust_id),
    item_id    NUMBER(4) REFERENCES cafe_menu(item_id),
    addon_id   NUMBER(4) REFERENCES cafe_addons(addon_id),
    qty        NUMBER(2) DEFAULT 1 CHECK (qty > 0),
    order_date DATE DEFAULT SYSDATE
);