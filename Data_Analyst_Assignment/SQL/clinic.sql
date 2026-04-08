-- ============================================
-- CLINIC SYSTEM TABLES
-- ============================================

CREATE TABLE clinic_sales (
    sale_id INTEGER PRIMARY KEY,
    sale_date DATE,
    sales_channel TEXT,
    amount DECIMAL(10,2)
);

CREATE TABLE expenses (
    expense_id INTEGER PRIMARY KEY,
    expense_date DATE,
    category TEXT,
    amount DECIMAL(10,2)
);

-- ============================================
-- CLINIC SAMPLE DATA
-- ============================================

INSERT INTO clinic_sales VALUES (1, '2024-01-15', 'Online', 5000);
INSERT INTO clinic_sales VALUES (2, '2024-01-20', 'Walk-in', 3000);
INSERT INTO clinic_sales VALUES (3, '2024-02-10', 'Online', 4500);
INSERT INTO clinic_sales VALUES (4, '2024-02-18', 'Referral', 3500);

INSERT INTO expenses VALUES (1, '2024-01-10', 'Salaries', 2000);
INSERT INTO expenses VALUES (2, '2024-01-25', 'Supplies', 800);
INSERT INTO expenses VALUES (3, '2024-02-05', 'Salaries', 2000);
INSERT INTO expenses VALUES (4, '2024-02-20', 'Marketing', 500);

SELECT 
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
GROUP BY sales_channel;

SELECT 
    COALESCE(s.month, e.month) AS month,
    COALESCE(s.revenue, 0) - COALESCE(e.expenses, 0) AS profit_loss
FROM (
    SELECT strftime('%Y-%m', sale_date) AS month, SUM(amount) AS revenue
    FROM clinic_sales
    GROUP BY month
) s
FULL OUTER JOIN (
    SELECT strftime('%Y-%m', expense_date) AS month, SUM(amount) AS expenses
    FROM expenses
    GROUP BY month
) e ON s.month = e.month;