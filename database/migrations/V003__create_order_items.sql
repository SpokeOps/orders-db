CREATE TABLE order_items (
    id         bigserial PRIMARY KEY,
    order_id   bigint  NOT NULL REFERENCES orders (id) ON DELETE CASCADE,
    sku        text    NOT NULL,
    quantity   integer NOT NULL CHECK (quantity > 0)
);

CREATE INDEX order_items_order_id ON order_items (order_id);
