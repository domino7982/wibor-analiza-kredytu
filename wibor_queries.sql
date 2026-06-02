-- ============================================================
-- WIBOR 3M — Analiza SQL (PostgreSQL)
-- Autor: Dominik Cyrankowski
-- ============================================================


-- KROK 1 - Sprawdzenie podziału kolumn

SELECT *
FROM public.wibor_dane
LIMIT 10;


-- KROK 2 - Filtrowanie i sortowanie

-- Zadanie A: Kiedy WIBOR 3M był najwyższy w historii?
SELECT "Data", "Zamkniecie"
FROM public.wibor_dane
ORDER BY "Zamkniecie" DESC
LIMIT 5;

-- Zadanie B: Jak wyglądały odczyty tylko z ostatniego miesiąca każdego roku?
SELECT "Data", "Zamkniecie"
FROM public.wibor_dane
WHERE "Data" LIKE '%/12/%'
ORDER BY "Data" DESC;


-- KROK 3 - Agregacja danych
-- Średnia wartość WIBOR-u dla każdego roku (długoterminowy trend)

SELECT
    RIGHT("Data", 4) AS Rok,
    ROUND(AVG("Zamkniecie")::numeric, 2) AS srednia_wibor
FROM public.wibor_dane
GROUP BY RIGHT("Data", 4)
ORDER BY Rok DESC;


-- KROK 4 - Odchylenie standardowe
-- Gdzie były największe wahania kursu?

SELECT
    RIGHT("Data", 4) AS Rok,
    ROUND(STDDEV("Zamkniecie")::numeric, 2) AS wahania_wibor
FROM public.wibor_dane
GROUP BY RIGHT("Data", 4)
ORDER BY wahania_wibor DESC;


-- KROK 5 - Analiza anomalii
-- Szukamy miesięcy szaleństwa w 2022 roku (WIBOR > 7.0%)

SELECT "Data", "Zamkniecie"
FROM public.wibor_dane
WHERE RIGHT("Data", 4) = '2022'
  AND "Zamkniecie" > 7.0
ORDER BY "Zamkniecie" DESC;


-- KROK 6 - Kategoryzacja ceny kredytu (CASE WHEN)

SELECT
    "Data",
    "Zamkniecie" AS Wibor,
    CASE
        WHEN "Zamkniecie" < 2.0 THEN 'Tani kredyt (Stabilizacja)'
        WHEN "Zamkniecie" BETWEEN 2.0 AND 5.0 THEN 'Umiarkowane obciążenie'
        ELSE 'STREFA ZAGROŻENIA (WYSOKI KOSZT)'
    END AS Poziom_ryzyka
FROM public.wibor_dane
ORDER BY
    RIGHT("Data", 4) ASC,
    SUBSTRING("Data", 4, 2) ASC;
