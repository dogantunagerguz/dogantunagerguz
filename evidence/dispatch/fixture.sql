-- Fictional edge cases for a fresh in-memory SQLite session.
-- Quantities are positive, and each shipment represents a distinct dispatch.
CREATE TEMP TABLE orders (
    order_id TEXT PRIMARY KEY, phase TEXT, week_no INTEGER, site TEXT,
    channel TEXT, qty INTEGER CHECK (qty > 0), due_at TEXT, status TEXT
);
CREATE TEMP TABLE shipments (
    shipment_id TEXT PRIMARY KEY, order_id TEXT,
    qty_out INTEGER CHECK (qty_out > 0), issued_at TEXT
);

INSERT INTO orders VALUES
    ('A','BASE',1,'Demo','Retail',10,'2026-01-10 12:00','SHIPPED'),
    ('B','BASE',1,'Demo','Retail',10,'2026-01-10 12:00','SHIPPED'),
    ('C','BASE',1,'Demo','Retail',10,'2026-01-10 12:00','SHIPPED'),
    ('D','BASE',1,'Demo','Retail',10,'2026-01-10 12:00','OPEN'),
    ('E','BASE',1,'Demo','Retail',10,'2026-01-10 12:00','CANCELLED'),
    ('F','BASE',1,'Demo','Retail',10,'2026-07-01 12:00','OPEN'),
    ('G','TEST',21,'Demo','Retail',10,'2026-06-01 12:00','OPEN');

INSERT INTO shipments VALUES
    ('A1','A',4,'2026-01-10 11:00'), -- Completed exactly at deadline.
    ('A2','A',6,'2026-01-10 12:00'),
    ('B1','B',4,'2026-01-10 11:00'), -- Partial at deadline. Missed by first dispatch.
    ('B2','B',6,'2026-01-10 12:01'),
    ('C1','C',10,'2026-01-10 12:01'); -- Entire order late.

-- D is overdue with no shipment. E, F and G are out of scope.
-- Expected after analysis.sql: 4 eligible, 2 late_first, 3 late_full, 1 missed.
