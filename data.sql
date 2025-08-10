BEGIN;

DROP TABLE IF EXISTS authors, books, publishers, book_authors CASCADE;

CREATE TABLE authors (
  id            serial        PRIMARY KEY,
  first_name    varchar(100)  NOT NULL,
  surname       varchar(100)  NOT NULL,
  location      varchar(100)
);

CREATE TABLE publishers (
  id      serial       PRIMARY KEY,
  name    varchar(100) NOT NULL
);

CREATE TABLE books (
  id           serial       PRIMARY KEY,
  name         varchar(100) NOT NULL,
  release_date date         NOT NULL,
  publisher_id integer	    REFERENCES publishers(id) ON UPDATE CASCADE
);

CREATE TABLE book_authors (
  book_id   integer REFERENCES books(id) ON UPDATE CASCADE,
  author_id integer REFERENCES authors(id) ON UPDATE CASCADE
);

INSERT INTO authors(first_name, surname, location) VALUES
  ('Sharon', 'Smith', 'Nazareth'),
  ('Ted', 'Burns', 'London'),
  ('Stephen', 'Wistle', NULL),
  ('Amanda', 'Bertwistle', 'Nazareth'),
  ('David', 'Grewal', NULL),
  ('John', 'White', 'London'),
  ('Paul', 'Hallam-Wistle', 'London'),
  ('Paul', 'Jones', 'Nazareth')
RETURNING ID;

INSERT INTO publishers(name) VALUES
  ('The Big Publishing House'),
  ('McGraw-Hill'),
  ('No Starch Press'),
  ('Mega Corp Ltd')
RETURNING ID;

INSERT INTO books(name, release_date, publisher_id) VALUES
  ('Python Made Easy', '26-Jan-94', 3),
  ('SQL: Part 2', '01-Jun-79', 1),
  ('JavaScript: The Really Good Parts', '18-Sep-95', 3),
  ('Java in Japanese', '23-Jan-96', 2),
  ('Elm Street', '01-Apr-12', 4),
  ('CSS: Cansei', '10-Oct-94', 1),
  ('Ruby Gems', '25-Dec-96', 2),
  ('C++', '06-Jul-17', 1),
  ('CoffeeScript in Java', '24-Dec-09', 2),
  ('Swift in 10 Days', '02-Jun-14', 2)
RETURNING ID;

/* We are hard-coding ID values because we know the tables will be empty and can start from 1.
   Don't do this! In Real Life you would write a script to build up the relations instead. */
INSERT INTO book_authors(book_id, author_id) VALUES
  (9, 7),
  (4, 4),
  (10, 3),
  (7, 2),
  (1, 1),
  (4, 8),
  (8, 8),
  (6, 4),
  (5, 6),
  (1, 5),
  (2, 1),
  (6, 7),
  (3, 5),
  (4, 3),
  (10, 5),
  (8, 6),
  (8, 1),
  (4, 5),
  (3, 3),
  (5, 1),
  (4, 2),
  (7, 7),
  (1, 4),
  (8, 5),
  (9, 3),
  (5, 5);

COMMIT;




1
--select first_name,surname from authors;

2-
--select * from authors order by surname Limit 3;

3-
--select id, first_name, surname, location from authors
--where location is not null;

4-
--select id, first_name, surname, location
--from authors
--where location <> 'Nazareth' or location is null;

5-
--select id, first_name, surname, location
--from authors
--where surname ILike '%Wistle%';

6-
--select name 
--from publishers 
--where id = (
  --  select publisher_id 
  --  from books 
    --where name = 'Python Made Easy'
--);

7-
--select books.name, publishers.name 
--from books 
---inner join publishers on books.publisher_id = publishers.id 
--where publishers.name = 'No Starch Press';

8-
--select authors.first_name, authors.surname, books.name
--from authors
---inner join book_authors on authors.id = book_authors.author_id
---inner join books on books.id = book_authors.book_id;

9-
-- select books.name
--from authors
--inner join book_authors ON authors.id = book_authors.author_id
--inner join books ON books.id = book_authors.book_id where authors.first_name='Ted' and authors.surname='Burns';



--10
--  select authors.first_name,authors.surname from authors inner join book_authors on authors.id=book_authors.author_id inner join books on books.id=book_authors.book_id group by authors.first_name,authors.surname having count(books.id)>=3
--order by count(books.id);


--11-
--select publishers.name,count(books.id) as count from
--publishers inner join books on publishers.id=books.publisher_id
---group by publishers.name order by count desc;


--12
--select books.name,count(authors.id) from books inner
--join book_authors on books.id=book_authors.book_id inner join au
--thors on authors.id=book_authors.author_id where release_date>'1
---1-1996' group by books.name order by count desc;


13-What's the highest number of authors per book? The lowest?
--select books.name,count(authors.id) from books inner join book_authors on books.id=book_authors.book_id inner join authors on authors.id=book_authors.author_id where release_date>'1-1-1996' group by books.name  order by count desc Limit 1;


select books.name,count(authors.id) from books inner join book_authors on books.id=book_authors.book_id inner join authors on authors.id=book_authors.author_id where release_date>'1-1-1996' group by books.name  order by count asc Limit 1;

14-Who wrote the most books? How many did they write?
-- select concat(authors.first_name,authors.surname) as fullname,count(books.id) as count from books inner join book_authors on books.id=book_authors.book_id inner join authors on authors.id=book_authors.author_id group by fullname order by count desc Limit 1;


--hard
alter table book_authors
  add  constraint book_authors_book_id_author_id_key  unique (book_id, author_id);

