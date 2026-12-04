SELECT setseed(0.5);
INSERT INTO orders(user_id, amount, description)
 SELECT
    (random() * 10000 :: INTEGER),
    (random() * 1000):: NUMERIC(10,2),
    'Order' || generate_series
 FROM generate_series(1, 1000000);
CREATE INDEX idx_orders_user_id ON orders(user_id);
ANALYZE orders;
