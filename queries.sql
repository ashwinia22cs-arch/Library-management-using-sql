-- 1. Show all books
SELECT * FROM Books;

-- 2. Show all members
SELECT * FROM Members;

-- 3. Find books with less than 2 available copies
SELECT * FROM Books WHERE available_copies < 2;

-- 4. Show all books currently borrowed (not returned)
SELECT b.title, m.name, br.borrow_date
FROM Borrow br
JOIN Books b ON br.book_id = b.book_id
JOIN Members m ON br.member_id = m.member_id
WHERE br.return_date IS NULL;

-- 5. Count how many books each member borrowed
SELECT m.name, COUNT(br.borrow_id) AS total_borrowed
FROM Members m
LEFT JOIN Borrow br ON m.member_id = br.member_id
GROUP BY m.name;

-- 6. List members who borrowed 'Harry Potter'
SELECT m.name
FROM Members m
JOIN Borrow br ON m.member_id = br.member_id
JOIN Books b ON br.book_id = b.book_id
WHERE b.title = 'Harry Potter';

-- 7. Update available copies when a book is borrowed
UPDATE Books SET available_copies = available_copies - 1
WHERE book_id = 1; -- when Harry Potter is borrowed

-- 8. Update available copies when a book is returned
UPDATE Books SET available_copies = available_copies + 1
WHERE book_id = 2; -- when The Alchemist is returned
