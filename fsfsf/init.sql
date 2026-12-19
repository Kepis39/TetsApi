CREATE TABLE thematic_catalogs (
    theme_code INTEGER PRIMARY KEY,
    theme_name TEXT
);

CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
    title TEXT,
    first_author TEXT,
    publisher TEXT,
    place_of_publication TEXT,
    year_of_publication INTEGER,
    page_count INTEGER,
    price REAL
);

CREATE TABLE copies (
    inventory_number TEXT PRIMARY KEY,
    book_id INTEGER NOT NULL,
    theme_code INTEGER,
    copy_count INTEGER,
    CONSTRAINT fk_copies_book FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE,
    CONSTRAINT fk_copies_theme FOREIGN KEY (theme_code) REFERENCES thematic_catalogs(theme_code) ON DELETE SET NULL
);

CREATE TABLE book_catalog (
    catalog_id SERIAL PRIMARY KEY,
    book_id INTEGER NOT NULL,
    theme_code INTEGER,
    CONSTRAINT fk_catalog_book FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE,
    CONSTRAINT fk_catalog_theme FOREIGN KEY (theme_code) REFERENCES thematic_catalogs(theme_code) ON DELETE SET NULL
);

CREATE TABLE readers (
    ticket_number INTEGER PRIMARY KEY,
    full_name TEXT NOT NULL,
    birth_date DATE,
    phone TEXT
);

CREATE TABLE issue (
    issue_id SERIAL PRIMARY KEY,
    ticket_number INTEGER NOT NULL,
    inventory_number TEXT NOT NULL,
    issue_date DATE NOT NULL,
    return_date DATE,
    actual_return DATE,
    CONSTRAINT fk_issue_reader FOREIGN KEY (ticket_number) REFERENCES readers(ticket_number) ON DELETE RESTRICT,
    CONSTRAINT fk_issue_copy FOREIGN KEY (inventory_number) REFERENCES copies(inventory_number) ON DELETE RESTRICT
);
