# Entity Relationship Diagram (ERD) - SIPERPUS

```mermaid
erDiagram
    users {
        uuid id PK
        varchar name
        varchar address
        varchar ktp_number UK
        varchar phone_number
        varchar email UK
        timestamp created_at
        timestamp updated_at
        timestamp deleted_at
    }

    books {
        uuid id PK
        varchar title
        varchar author
        varchar publisher
        varchar isbn UK
        int year_published
        int stock
        timestamp created_at
        timestamp updated_at
        timestamp deleted_at
    }

    categories {
        uuid id PK
        varchar name UK
        timestamp created_at
        timestamp updated_at
        timestamp deleted_at
    }

    book_categories {
        uuid book_id FK, PK
        uuid category_id FK, PK
    }

    penalties {
        uuid id PK
        int amount
        date period_start
        date period_end
        timestamp created_at
        timestamp updated_at
        timestamp deleted_at
    }

    user_books {
        uuid id PK
        uuid user_id FK
        uuid book_id FK
        date borrow_date
        date due_date
        date return_date
        int penalty_amount
        timestamp created_at
        timestamp updated_at
        timestamp deleted_at
    }

    users ||--o{ user_books : "meminjam"
    books ||--o{ user_books : "dipinjam_di"
    books ||--o{ book_categories : "memiliki"
    categories ||--o{ book_categories : "dikategorikan_di"
```
