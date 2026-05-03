-- Insert 10 Authors
INSERT INTO author (name) VALUES ('J.R.R. Tolkien');
INSERT INTO author (name) VALUES ('George Orwell');
INSERT INTO author (name) VALUES ('Jane Austen');
INSERT INTO author (name) VALUES ('F. Scott Fitzgerald');
INSERT INTO author (name) VALUES ('Mary Shelley');
INSERT INTO author (name) VALUES ('Stephen King');
INSERT INTO author (name) VALUES ('Agatha Christie');
INSERT INTO author (name) VALUES ('Isaac Asimov');
INSERT INTO author (name) VALUES ('Harper Lee');
INSERT INTO author (name) VALUES ('Arthur Conan Doyle');

-- Insert 10 Books (Linking them to the authors using author_id)
INSERT INTO book (title, genre, author_id) VALUES ('The Hobbit', 'Fantasy', 1);
INSERT INTO book (title, genre, author_id) VALUES ('1984', 'Dystopian', 2);
INSERT INTO book (title, genre, author_id) VALUES ('Pride and Prejudice', 'Romance', 3);
INSERT INTO book (title, genre, author_id) VALUES ('The Great Gatsby', 'Tragedy', 4);
INSERT INTO book (title, genre, author_id) VALUES ('Frankenstein', 'Horror', 5);
INSERT INTO book (title, genre, author_id) VALUES ('The Shining', 'Horror', 6);
INSERT INTO book (title, genre, author_id) VALUES ('Murder on the Orient Express', 'Mystery', 7);
INSERT INTO book (title, genre, author_id) VALUES ('Foundation', 'Sci-Fi', 8);
INSERT INTO book (title, genre, author_id) VALUES ('To Kill a Mockingbird', 'Southern Gothic', 9);
INSERT INTO book (title, genre, author_id) VALUES ('The Hound of the Baskervilles', 'Mystery', 10);