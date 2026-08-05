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