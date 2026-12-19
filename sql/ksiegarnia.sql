-- Księgarnia: schemat i dane
CREATE TABLE ksiazki (id INTEGER PRIMARY KEY, tytul TEXT, autor TEXT, cena REAL);

INSERT INTO ksiazki (tytul, autor, cena) VALUES ('Lalka', 'Bolesław Prus', 39.90);
INSERT INTO ksiazki (tytul, autor, cena) VALUES ('Pan Tadeusz', 'Adam Mickiewicz', 29.90);
INSERT INTO ksiazki (tytul, autor, cena) VALUES ('Quo vadis', 'Henryk Sienkiewicz', 34.50);
INSERT INTO ksiazki (tytul, autor, cena) VALUES ('Krzyżacy', 'Henryk Sienkiewicz', 42.00);
INSERT INTO ksiazki (tytul, autor, cena) VALUES ('Dziady', 'Adam Mickiewicz', 24.90);
INSERT INTO ksiazki (tytul, autor, cena) VALUES ('Ferdydurke', 'Witold Gombrowicz', 31.00);
INSERT INTO ksiazki (tytul, autor, cena) VALUES ('Solaris', 'Stanisław Lem', 36.90);

-- zapytanie 1: wszystkie książki od najtańszej
SELECT tytul, cena FROM ksiazki ORDER BY cena;

-- zapytanie 2: książki tańsze niż 35 zł
SELECT tytul FROM ksiazki WHERE cena < 35;

-- zapytanie 3: liczba książek
SELECT COUNT(*) FROM ksiazki;

-- zapytanie 4 (własne): średnia cena wszystkich książek
SELECT ROUND(AVG(cena), 2) FROM ksiazki;

-- zapytanie 5 (własne): liczba książek i średnia cena każdego autora
SELECT autor, COUNT(*), ROUND(AVG(cena), 2) FROM ksiazki GROUP BY autor ORDER BY 2 DESC, autor;
