-- Quick Test Data for Pahana Edu Bookshop
-- Minimal data for immediate testing

USE pahana_edu_bookshop;

-- Add a few more categories
INSERT IGNORE INTO categories (category_name, description, status) VALUES
('Romance', 'Romance novels and love stories', 'active'),
('Mystery', 'Mystery and thriller books', 'active'),
('Science Fiction', 'Science fiction and fantasy books', 'active');

-- Add 5 test customers
INSERT INTO customers (account_no, full_name, address, phone, email, gender, status, created_by) VALUES
('CUST000001', 'John Smith', '123 Main Street, City', '+1234567890', 'john@email.com', 'male', 'active', 1),
('CUST000002', 'Sarah Johnson', '456 Oak Avenue, City', '+1234567891', 'sarah@email.com', 'female', 'active', 1),
('CUST000003', 'Mike Brown', '789 Pine Road, City', '+1234567892', 'mike@email.com', 'male', 'active', 1),
('CUST000004', 'Emily Davis', '321 Elm Street, City', '+1234567893', 'emily@email.com', 'female', 'active', 1),
('CUST000005', 'David Wilson', '654 Maple Drive, City', '+1234567894', 'david@email.com', 'male', 'active', 1);

-- Add 10 popular books
INSERT INTO items (item_code, item_name, category_id, description, price, cost_price, stock_quantity, min_stock_level, max_stock_level, author, isbn, status, created_by) VALUES
-- Fiction
('FIC001', 'To Kill a Mockingbird', 1, 'Classic American novel', 14.99, 9.99, 25, 5, 50, 'Harper Lee', '978-0-06-112008-4', 'active', 1),
('FIC002', 'The Great Gatsby', 1, 'Jazz Age classic', 12.99, 8.50, 30, 5, 50, 'F. Scott Fitzgerald', '978-0-7432-7356-5', 'active', 1),
('FIC003', '1984', 1, 'Dystopian masterpiece', 13.99, 9.00, 40, 10, 60, 'George Orwell', '978-0-451-52493-5', 'active', 1),

-- Romance
('ROM001', 'Pride and Prejudice', 6, 'Classic romance', 11.99, 7.99, 20, 5, 40, 'Jane Austen', '978-0-14-143951-8', 'active', 1),
('ROM002', 'The Notebook', 6, 'Modern romance', 12.99, 8.99, 35, 8, 50, 'Nicholas Sparks', '978-0-446-67609-0', 'active', 1),

-- Mystery
('MYS001', 'Gone Girl', 7, 'Psychological thriller', 14.99, 10.99, 25, 5, 40, 'Gillian Flynn', '978-0-307-58837-1', 'active', 1),
('MYS002', 'The Girl with the Dragon Tattoo', 7, 'Swedish crime thriller', 15.99, 11.50, 20, 4, 35, 'Stieg Larsson', '978-0-307-45454-6', 'active', 1),

-- Science Fiction
('SCI001', 'Dune', 8, 'Epic sci-fi novel', 16.99, 11.99, 15, 3, 30, 'Frank Herbert', '978-0-441-17271-9', 'active', 1),
('SCI002', 'The Hitchhiker\'s Guide to the Galaxy', 8, 'Comedy sci-fi', 13.99, 9.50, 22, 5, 35, 'Douglas Adams', '978-0-345-39180-3', 'active', 1),

-- Children
('CHI001', 'Harry Potter and the Sorcerer\'s Stone', 4, 'First Harry Potter book', 8.99, 6.50, 50, 10, 80, 'J.K. Rowling', '978-0-439-70818-0', 'active', 1);

-- Show what was inserted
SELECT 'Quick test data inserted successfully!' as Status;
SELECT category_name FROM categories ORDER BY category_id;
SELECT account_no, full_name FROM customers ORDER BY customer_id;
SELECT item_code, item_name, price FROM items ORDER BY item_id;
