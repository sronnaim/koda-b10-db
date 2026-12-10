# Week 9: Database

## Minitask 1: Library Management ERD
```mermaid
---
title: Library Management
---
erDiagram

BOOK {
  string  id            PK
  string  title
  date    publish_date
  string  author_id     FK
  string  shelf_id      FK
}

CATEGORY {
  string  id    PK
  string  label
}

CATEGORIZATION {
  string  book_id       PK, FK
  string  category_id   PK, FK
}

AUTHOR {
  string  id    PK
  string  name
}

BOOKSHELF {
  string  id    PK
  string  label
}

LIBRARIAN {
  string  id    PK
  string  name
}

MEMBER {
  string  id  PK
  string  name
}

BORROW_LOG {
  string  book_id       PK,FK
  string  member_id     PK,FK
  string  librarian_id  PK,FK
  date    timestamp     PK
}

BOOK }o--|| AUTHOR : "authored by"

BOOK ||--|{ CATEGORIZATION : "categorized as"
CATEGORIZATION }o--|| CATEGORY : "labeled by"

BOOK }o--|| BOOKSHELF : "stored in"

BOOK ||--o{ BORROW_LOG : "borrowed as"
BORROW_LOG }o--|| MEMBER : "borrowed by"
BORROW_LOG }o--|| LIBRARIAN : "authorized by"
```

```dbdiagram
Table books {
  id string [pk]
  title string
  publish_date date
  author_id string
  shelf_id string
}

Table categories {
  id string [pk]
  label string
}

Table categorizations {
  book_id string [pk]
  category_id string [pk]
}

Table authors {
  id    string  [pk]
  name  string
}

Table bookshelves {
  id    string [pk]
  label string
}

Table librarians {
  id    string  [pk]
  name  string
}

Table members {
  id    string  [pk]
  name  string
}

Table borrow_logs {
  book_id       string  [pk]
  member_id     string  [pk]
  librarian_id  string  [pk]
  timestamp     date    [pk]
}

Ref: "books"."id" < "categorizations"."book_id"

Ref: "categorizations"."category_id" ?> "categories"."id"

Ref: "books"."author_id" ?> "authors"."id"

Ref: "books"."shelf_id" ?> "bookshelves"."id"

Ref: "borrow_logs"."book_id" ?> "books"."id"

Ref: "borrow_logs"."member_id" ?> "members"."id"

Ref: "borrow_logs"."librarian_id" ?> "librarians"."id"
```

## Minitask 2: E-Wallet ERD

```mermaid
---
title: E-Wallet
---
erDiagram

USER {
  string    email     PK
  string    fullName
}

ACCOUNT {
  string  id          PK
  int     balance
  string  user_email  FK
}

TRANSACTION {
  string  id          PK
  string  sender_id   FK
  string  receiver_id FK
  int     amount
  date    timestamp
}

ACCOUNT |o--|| USER : "account of"
TRANSACTION }o--|| ACCOUNT : "transaction to"
TRANSACTION }o--|| ACCOUNT : "transaction from"
```

```dbdiagram
Table users {
  email     string  [pk]
  fullName  string
}

Table accounts {
  id      string      [pk]
  int     balance
  string  user_email
}

Table transactions {
  id            string  [pk]
  sender_id     string
  receiver_id   string
  amount        int
  timestamp     date
}

Ref: "users"."email" -? "accounts"."string"

Ref: "transactions"."sender_id" ?> "accounts"."id"

Ref: "transactions"."receiver_id" ?> "accounts"."id"
```