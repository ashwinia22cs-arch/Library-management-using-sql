-- Books
INSERT INTO Books VALUES
(1, 'Harry Potter', 'J.K. Rowling', 3),
(2, 'The Alchemist', 'Paulo Coelho', 2),
(3, 'Wings of Fire', 'A.P.J Abdul Kalam', 1),
(4, 'The Hobbit', 'J.R.R. Tolkien', 5);

-- Members
INSERT INTO Members VALUES
(101, 'John', 'Chennai'),
(102, 'Meena', 'Madurai'),
(103, 'Karthik', 'Coimbatore');

-- Borrow Records
INSERT INTO Borrow VALUES
(1001, 101, 1, '2025-09-01', NULL), -- John borrowed Harry Potter
(1002, 102, 2, '2025-09-02', '2025-09-06'), -- Meena returned Alchemist
(1003, 103, 3, '2025-09-03', NULL); -- Karthik borrowed Wings of Fire
