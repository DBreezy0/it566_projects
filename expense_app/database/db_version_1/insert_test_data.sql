USE expense_tracker;

INSERT INTO categories (name) VALUES ('Food'), ('Car'), ('Books');

INSERT INTO expenses (expense_date, category_id, description, amount) VALUES
  ('2026-11-02', 1, 'Chipotle', '82.10'),
  ('2026-11-10', 2, 'Servicing', '41.30');