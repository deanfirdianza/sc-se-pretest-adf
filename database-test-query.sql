-- siperpus

-- pengunjung
-- nama, alamat, ktp, hp, email

-- buku
-- judul, pengarang, penerbit, isbn, tahun terbit, jumlah buku tersedia, kategori (bisa ditambah dan dikurang)

-- use-case
-- pengunjung bisa meminjam buku
-- kapan dipinjam, sampai kapan buku dipinjam, waktu pengembalian buku
-- jika terlambat denda 1000 per hari

-- entity
-- users
-- books
-- categories
-- book_categories
-- penalties
-- user_books

-- cardinality
-- user m..n books as user_books
-- books m..n categories as book_categories

-- users
-- uuid, name, address, ktp_number, phone_number, email

-- categories
-- uuid, name, created_at, updated_at, deleted_at

-- books
-- uuid, title, author, publisher, isbn, year_published, stock, created_at, updated_at, deleted_at

-- book_categories
-- book_id, category_id, created_at, updated_at, deleted_at

-- penalties
-- uuid, amount, period_start, period_end, created_at, updated_at, deleted_at

-- user_books (m..n books)
-- uuid, user_id, book_id, borrow_date, due_date, return_date, penalty_amount


CREATE TABLE categories (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name varchar(100) NOT NULL UNIQUE,
  created_at timestamp NOT NULL DEFAULT now(),
  updated_at timestamp NOT NULL DEFAULT now(),
  deleted_at timestamp NULL
);

CREATE TABLE books (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  title varchar(100) NOT NULL,
  author varchar(100) NOT NULL,
  publisher varchar(100) NOT NULL,
  isbn varchar(100) NOT NULL UNIQUE,
  year_published int NOT NULL,
  stock int NOT NULL DEFAULT 0,
  created_at timestamp NOT NULL DEFAULT now(),
  updated_at timestamp NOT NULL DEFAULT now(),
  deleted_at timestamp NULL
);

CREATE TABLE book_categories (
  book_id uuid REFERENCES books(id) ON DELETE CASCADE NOT NULL,
  category_id uuid REFERENCES categories(id) ON DELETE CASCADE NOT NULL,
  PRIMARY KEY (book_id, category_id)
);

CREATE TABLE users (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name varchar(100) NOT NULL,
  address varchar(100) NOT NULL,
  ktp_number varchar(100) NOT NULL UNIQUE,
  phone_number varchar(100) NOT NULL,
  email varchar(100) NOT NULL UNIQUE,
  created_at timestamp NOT NULL DEFAULT now(),
  updated_at timestamp NOT NULL DEFAULT now(),
  deleted_at timestamp NULL
);

CREATE TABLE penalties (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  amount int NOT NULL,
  period_start date NOT NULL,
  period_end date NOT NULL,
  created_at timestamp NOT NULL DEFAULT now(),
  updated_at timestamp NOT NULL DEFAULT now(),
  deleted_at timestamp NULL
);

CREATE TABLE user_books (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid REFERENCES users(id) NOT NULL,
  book_id uuid REFERENCES books(id) NOT NULL,
  borrow_date date NOT NULL,
  due_date date NOT NULL,
  return_date date NULL,
  penalty_amount int NOT NULL DEFAULT 0,
  created_at timestamp NOT NULL DEFAULT now(),
  updated_at timestamp NOT NULL DEFAULT now(),
  deleted_at timestamp NULL
);


-- Function & Trigger to automatically calculate penalty_amount on submit (INSERT or UPDATE)
CREATE OR REPLACE FUNCTION calculate_penalty_on_submit()
RETURNS TRIGGER AS $$
DECLARE
  penalty_rate int := 0;
BEGIN
  IF NEW.return_date IS NOT NULL AND NEW.return_date > NEW.due_date THEN
    -- Fetch penalty amount rate from penalties table matching the period range
    SELECT amount INTO penalty_rate
    FROM penalties
    WHERE NEW.return_date >= period_start AND NEW.return_date <= period_end
    ORDER BY period_start DESC
    LIMIT 1;

    -- Fallback default if period range not explicitly found
    IF penalty_rate IS NULL THEN
      penalty_rate := 1000;
    END IF;

    NEW.penalty_amount := (NEW.return_date - NEW.due_date) * penalty_rate;
  ELSE
    NEW.penalty_amount := 0;
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER tr_calculate_penalty
BEFORE INSERT OR UPDATE ON user_books
FOR EACH ROW
EXECUTE FUNCTION calculate_penalty_on_submit();


-- SEEDER DATA

-- seed 5 categories
INSERT INTO categories (name) VALUES
  ('Kategori 1'),
  ('Kategori 2'),
  ('Kategori 3'),
  ('Kategori 4'),
  ('Kategori 5');

-- seed 5 users
INSERT INTO users (name, address, ktp_number, phone_number, email) VALUES
  ('User 1', 'Jl. Sudirman No. 1', '3175070000000001', '081200000001', 'user1@mail.com'),
  ('User 2', 'Jl. Sudirman No. 2', '3175070000000002', '081200000002', 'user2@mail.com'),
  ('User 3', 'Jl. Sudirman No. 3', '3175070000000003', '081200000003', 'user3@mail.com'),
  ('User 4', 'Jl. Sudirman No. 4', '3175070000000004', '081200000004', 'user4@mail.com'),
  ('User 5', 'Jl. Sudirman No. 5', '3175070000000005', '081200000005', 'user5@mail.com');

-- seed 10 books
INSERT INTO books (title, author, publisher, isbn, year_published, stock) VALUES
  ('Buku 1', 'Pengarang 1', 'Penerbit 1', '978-602-0001-01-1', 2020, 10),
  ('Buku 2', 'Pengarang 2', 'Penerbit 2', '978-602-0001-02-2', 2021, 10),
  ('Buku 3', 'Pengarang 3', 'Penerbit 3', '978-602-0001-03-3', 2022, 10),
  ('Buku 4', 'Pengarang 4', 'Penerbit 4', '978-602-0001-04-4', 2020, 10),
  ('Buku 5', 'Pengarang 5', 'Penerbit 5', '978-602-0001-05-5', 2021, 10),
  ('Buku 6', 'Pengarang 6', 'Penerbit 6', '978-602-0001-06-6', 2022, 10),
  ('Buku 7', 'Pengarang 7', 'Penerbit 7', '978-602-0001-07-7', 2020, 10),
  ('Buku 8', 'Pengarang 8', 'Penerbit 8', '978-602-0001-08-8', 2021, 10),
  ('Buku 9', 'Pengarang 9', 'Penerbit 9', '978-602-0001-09-9', 2022, 10),
  ('Buku 10', 'Pengarang 10', 'Penerbit 10', '978-602-0001-10-0', 2023, 10);

-- seed book categories
INSERT INTO book_categories (book_id, category_id)
SELECT b.id, c.id
FROM books b, categories c
WHERE (b.title = 'Buku 1' AND c.name = 'Kategori 1')
   OR (b.title = 'Buku 2' AND c.name = 'Kategori 2')
   OR (b.title = 'Buku 3' AND c.name = 'Kategori 3')
   OR (b.title = 'Buku 4' AND c.name = 'Kategori 4')
   OR (b.title = 'Buku 5' AND c.name = 'Kategori 5')
   OR (b.title = 'Buku 6' AND c.name = 'Kategori 1')
   OR (b.title = 'Buku 7' AND c.name = 'Kategori 2')
   OR (b.title = 'Buku 8' AND c.name = 'Kategori 3')
   OR (b.title = 'Buku 9' AND c.name = 'Kategori 4')
   OR (b.title = 'Buku 10' AND c.name = 'Kategori 5');

-- seed penalties (master dynamic rate per period)
INSERT INTO penalties (amount, period_start, period_end) VALUES
  (1000, '2026-01-01', '2026-12-31');

-- seed user_books
-- User 1: (Buku 1, Buku 2, Buku 3)
-- User 2: (Buku 4, Buku 5, Buku 6)
-- User 3: (Buku 7, Buku 8, Buku 9) -> 1 Buku (Buku 9) terlambat 5 hari (Denda: 5 x Rp1.000 = Rp5.000)

INSERT INTO user_books (user_id, book_id, borrow_date, due_date, return_date, penalty_amount) VALUES
--   user1
  ((SELECT id FROM users WHERE name = 'User 1'), (SELECT id FROM books WHERE title = 'Buku 1'), '2026-08-01', '2026-08-07', '2026-08-06', 0),
  ((SELECT id FROM users WHERE name = 'User 1'), (SELECT id FROM books WHERE title = 'Buku 2'), '2026-08-01', '2026-08-07', '2026-08-05', 0),
  ((SELECT id FROM users WHERE name = 'User 1'), (SELECT id FROM books WHERE title = 'Buku 3'), '2026-08-01', '2026-08-07', NULL, 0),
--   user 2
  ((SELECT id FROM users WHERE name = 'User 2'), (SELECT id FROM books WHERE title = 'Buku 4'), '2026-08-01', '2026-08-07', '2026-08-07', 0),
  ((SELECT id FROM users WHERE name = 'User 2'), (SELECT id FROM books WHERE title = 'Buku 5'), '2026-08-01', '2026-08-06', '2026-08-06', 0),
  ((SELECT id FROM users WHERE name = 'User 2'), (SELECT id FROM books WHERE title = 'Buku 6'), '2026-08-01', '2026-08-07', NULL, 0),
-- user 3
  ((SELECT id FROM users WHERE name = 'User 3'), (SELECT id FROM books WHERE title = 'Buku 7'), '2026-08-01', '2026-08-07', '2026-08-05', 0),
  ((SELECT id FROM users WHERE name = 'User 3'), (SELECT id FROM books WHERE title = 'Buku 8'), '2026-08-01', '2026-08-07', NULL, 0),
-- late book user 3
  ((SELECT id FROM users WHERE name = 'User 3'), (SELECT id FROM books WHERE title = 'Buku 9'), '2026-07-25', '2026-08-01', '2026-08-06', 0);

-- Task
-- 1. Buatlah ERD dari requirement diatas
-- jawaban : ada di database-test.md dan di database-test-erd.png

-- 2. Tampilkan daftar buku yang tidak pernah dipinjam di oleh siapapun. Expected output seperti dibawah
-- jawaban :
SELECT 
  b.title as "Buku"
FROM 
  books b
LEFT JOIN 
  user_books ub ON b.id = ub.book_id
WHERE 
  ub.id IS NULL;
-- 3. Tampilkan user yang pernah mengembalikan buku terlambat beserta dendanya. Expected output seperti dibawah
-- jawaban :
SELECT
  u.name as "User",
  SUM(ub.penalty_amount) as "Denda"
FROM 
  users u
JOIN 
  user_books ub ON u.id = ub.user_id
WHERE 
  ub.penalty_amount > 0
GROUP BY 
  u.name;

-- 4. Tampilkan user dengan daftar buku yang dipinjam nya. Expected output seperti dibawah. 
-- jawaban :
SELECT 
  ROW_NUMBER() OVER (ORDER BY COUNT(b.id) DESC, u.name ASC) as "No",
  u.name as "User",
  STRING_AGG(b.title, ', ' ORDER BY b.title DESC) as "Buku"
FROM 
  users u
JOIN 
  user_books ub ON u.id = ub.user_id
JOIN 
  books b ON b.id = ub.book_id
GROUP BY 
  u.id, u.name
ORDER BY 
  COUNT(b.id) DESC, u.name ASC;
