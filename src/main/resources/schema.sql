DROP TABLE IF EXISTS order_item, orders, cart_item, stock, product_option
                    ,product, category, brand, member;

CREATE TABLE member (
    id         BIGINT AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(50) NOT NULL,
    created_at DATETIME(6) NOT NULL
);

CREATE TABLE brand (
    id   BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE category (
    id        BIGINT AUTO_INCREMENT PRIMARY KEY,
    parent_id BIGINT NULL,
    name      VARCHAR(50) NOT NULL,
    CONSTRAINT fk_category_parent FOREIGN KEY (parent_id) REFERENCES category (id)
);

CREATE TABLE product (
    id          BIGINT AUTO_INCREMENT PRIMARY KEY,
    brand_id    BIGINT NOT NULL,
    category_id BIGINT NOT NULL,
    name        VARCHAR(200) NOT NULL,
    list_price  BIGINT NOT NULL,
    sale_price  BIGINT NOT NULL,
    status      VARCHAR(20) NOT NULL,
    created_at  DATETIME(6) NOT NULL,
    CONSTRAINT fk_product_brand FOREIGN KEY (brand_id) REFERENCES brand (id),
    CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES category (id),
    CONSTRAINT ck_product_price CHECK (list_price >= 1 AND sale_price >= 0 AND sale_price <= list_price),
    CONSTRAINT ck_product_status CHECK (status IN ('ON_SALE', 'STOPPED')),
    INDEX idx_product_category (category_id, status, created_at),
    INDEX idx_product_brand (brand_id, status)
);

CREATE TABLE product_option (
     id         BIGINT AUTO_INCREMENT PRIMARY KEY,
     product_id BIGINT NOT NULL,
     color      VARCHAR(30) NOT NULL,
     size       VARCHAR(10) NOT NULL,
     CONSTRAINT fk_option_product FOREIGN KEY (product_id) REFERENCES product (id),
     CONSTRAINT uk_option UNIQUE (product_id, color, size)
);

CREATE TABLE stock (
     option_id  BIGINT PRIMARY KEY,
     quantity   INT NOT NULL,
     updated_at DATETIME(6) NOT NULL,
     CONSTRAINT fk_stock_option FOREIGN KEY (option_id) REFERENCES product_option (id),
     CONSTRAINT ck_stock_quantity CHECK (quantity >= 0)
);

CREATE TABLE cart_item (
     id         BIGINT AUTO_INCREMENT PRIMARY KEY,
     member_id  BIGINT NOT NULL,
     option_id  BIGINT NOT NULL,
     quantity   INT NOT NULL,
     created_at DATETIME(6) NOT NULL,
     CONSTRAINT fk_cart_member FOREIGN KEY (member_id) REFERENCES member (id),
     CONSTRAINT fk_cart_option FOREIGN KEY (option_id) REFERENCES product_option (id),
     CONSTRAINT uk_cart UNIQUE (member_id, option_id),
     CONSTRAINT ck_cart_quantity CHECK (quantity > 0)
);

CREATE TABLE orders (
     id           BIGINT AUTO_INCREMENT PRIMARY KEY,
     member_id    BIGINT NOT NULL,
     status       VARCHAR(20) NOT NULL,
     item_amount  BIGINT NOT NULL,
     shipping_fee BIGINT NOT NULL,
     total_amount BIGINT NOT NULL,
     ordered_at   DATETIME(6) NOT NULL,
     canceled_at  DATETIME(6) NULL,
     CONSTRAINT fk_orders_member FOREIGN KEY (member_id) REFERENCES member (id),
     CONSTRAINT ck_orders_total CHECK (total_amount = item_amount + shipping_fee),
     CONSTRAINT ck_orders_status CHECK (status IN ('ORDERED', 'CANCELED')),
                        INDEX idx_orders_member (member_id, ordered_at)
);

CREATE TABLE order_item (
     id           BIGINT AUTO_INCREMENT PRIMARY KEY,
     order_id     BIGINT NOT NULL,
     option_id    BIGINT NOT NULL,
     product_name VARCHAR(200) NOT NULL,
     option_name  VARCHAR(50) NOT NULL,
     order_price  BIGINT NOT NULL,
     quantity     INT NOT NULL,
     CONSTRAINT fk_item_order FOREIGN KEY (order_id) REFERENCES orders (id),
     CONSTRAINT fk_item_option FOREIGN KEY (option_id) REFERENCES product_option (id),
     CONSTRAINT ck_item_quantity CHECK (quantity > 0)
);