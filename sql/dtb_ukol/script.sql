SELECT
    p.id_polozky,
    p.nazev AS polozka,
    k.nazev AS kategorie,
    p.datum_expirace,
    p.pocet_kusu
FROM polozka p
JOIN kategorie k ON p.id_kategorie = k.id_kategorie;
 
INSERT INTO polozka (nazev, datum_expirace, pocet_kusu, id_kategorie)
VALUES ('Jahody', '2026-04-30', 3, 6);
 
UPDATE polozka
SET pocet_kusu = 3
WHERE id_polozky = 6;
 
UPDATE polozka
SET datum_expirace = '2026-04-30'
WHERE id_polozky = 6;
 
DELETE FROM polozka
WHERE id_polozky = 6;
 
SELECT
    p.nazev,
    k.nazev AS kategorie,
    p.datum_expirace
FROM polozka p
JOIN kategorie k ON p.id_kategorie = k.id_kategorie
WHERE p.datum_expirace <= CURDATE() + INTERVAL 30 DAY;
 
SELECT
    SUM(pocet_kusu) AS celkovy_pocet_kusu
FROM polozka;
 
SELECT
    k.nazev AS kategorie,
    COUNT(p.id_polozky) AS pocet_polozek
FROM kategorie k
LEFT JOIN polozka p ON k.id_kategorie = p.id_kategorie
GROUP BY k.nazev;
 
SELECT
    nazev,
    datum_expirace
FROM polozka
WHERE datum_expirace = (SELECT MIN(datum_expirace) FROM polozka)
   OR datum_expirace = (SELECT MAX(datum_expirace) FROM polozka);
 
SELECT
    nazev,
    datum_expirace,
    pocet_kusu
FROM polozka
WHERE datum_expirace <= CURDATE() + INTERVAL 14 DAY
 
UNION
 
SELECT
    nazev,
    datum_expirace,
    pocet_kusu
FROM polozka
WHERE pocet_kusu < 2;
 