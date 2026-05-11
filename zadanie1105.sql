-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Czas generowania: 11 Maj 2026, 15:24
-- Wersja serwera: 10.4.27-MariaDB
-- Wersja PHP: 8.2.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Baza danych: `zadanie1105`
--

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `dzialy`
--

CREATE TABLE `dzialy` (
  `identyfikator_dzialu` int(11) NOT NULL,
  `nazwa_dzialu` varchar(30) NOT NULL,
  `numer_telefonu_dzialu` varchar(30) DEFAULT NULL,
  `budzet_roczny_dzialu` decimal(10,2) DEFAULT 0.00,
  `data_utworzenia_dzialu` date DEFAULT curdate(),
  `adres` varchar(60) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Zrzut danych tabeli `dzialy`
--

INSERT INTO `dzialy` (`identyfikator_dzialu`, `nazwa_dzialu`, `numer_telefonu_dzialu`, `budzet_roczny_dzialu`, `data_utworzenia_dzialu`, `adres`) VALUES
(1, 'Dział 1', '123123123', '150000.00', '2026-05-11', NULL),
(2, 'Dział 2', '890241852', '120000.00', '2026-05-11', NULL),
(3, 'Dział 3', '172990421', '150000.00', '2026-05-11', NULL),
(4, 'Dział 4', '172990421', '150000.00', '2026-05-11', NULL),
(5, 'Dział 5', '322990111', '120000.00', '2026-05-11', NULL);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `pracownicy`
--

CREATE TABLE `pracownicy` (
  `identyfikator_pracownika` int(11) NOT NULL,
  `imie_pracownika` varchar(30) NOT NULL,
  `nazwisko_pracownika` varchar(40) NOT NULL,
  `PESEL` int(11) DEFAULT NULL,
  `pensja` decimal(10,2) DEFAULT 4000.00,
  `data_zatrudnienia` date NOT NULL,
  `typ_etatu` enum('pełny','1/2','1/4') DEFAULT 'pełny',
  `numer_telefonu` varchar(15) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Zrzut danych tabeli `pracownicy`
--

INSERT INTO `pracownicy` (`identyfikator_pracownika`, `imie_pracownika`, `nazwisko_pracownika`, `PESEL`, `pensja`, `data_zatrudnienia`, `typ_etatu`, `numer_telefonu`, `email`) VALUES
(1, 'Marcin', 'Wiśniewski', 2147483647, '5750.00', '2026-05-11', 'pełny', '768594321', NULL),
(10, 'Andrzej', 'Michalski', 2147483647, '5750.00', '2026-05-11', '1/2', '223521987', NULL),
(11, 'Michał', 'Sikorski', 2147483647, '5750.00', '2026-05-11', '1/2', '133855999', NULL),
(12, 'Kuba', 'Michałek', 2147483647, '11500.00', '2026-05-11', 'pełny', '544789654', NULL),
(13, 'Daniel', 'Szym', 2147483647, '11500.00', '2026-05-11', 'pełny', '534275889', NULL);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `premie`
--

CREATE TABLE `premie` (
  `identyfikator_premii` int(11) NOT NULL,
  `kwota_premii` decimal(10,2) NOT NULL,
  `rok_przyznania_premii` year(4) NOT NULL,
  `typ_premii` enum('uznaniowa','stała','okolicznościowa') DEFAULT 'uznaniowa',
  `data_wypłaty_premii` date DEFAULT NULL,
  `opis` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Zrzut danych tabeli `premie`
--

INSERT INTO `premie` (`identyfikator_premii`, `kwota_premii`, `rok_przyznania_premii`, `typ_premii`, `data_wypłaty_premii`, `opis`) VALUES
(1, '4000.00', 2025, 'stała', '2026-05-11', NULL),
(2, '1000.00', 2026, 'stała', '2026-05-11', NULL),
(3, '2000.00', 2026, 'stała', '2026-05-11', NULL),
(4, '5000.00', 2026, 'okolicznościowa', '2026-05-11', NULL),
(5, '2500.00', 2026, 'okolicznościowa', '2026-05-11', NULL);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `projekty`
--

CREATE TABLE `projekty` (
  `identyfikator_projektu` int(11) NOT NULL,
  `nazwa_projektu` varchar(50) NOT NULL,
  `budżet_projektu` decimal(10,2) DEFAULT 10000.00,
  `data_rozpoczecia_projektu` date DEFAULT NULL,
  `priorytet_projektu` enum('niski','średni','wysoki') DEFAULT 'średni',
  `opis_projektu` text DEFAULT NULL,
  `liczba_etapow` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Zrzut danych tabeli `projekty`
--

INSERT INTO `projekty` (`identyfikator_projektu`, `nazwa_projektu`, `budżet_projektu`, `data_rozpoczecia_projektu`, `priorytet_projektu`, `opis_projektu`, `liczba_etapow`) VALUES
(1, 'YouTube', '100000.00', '2026-05-11', 'wysoki', 'platforma społecznościowa do wrzucania filmów', 1),
(2, 'TikTok', '150000.00', '2016-03-10', 'wysoki', 'platforma społecznościowa do wrzucania krótkich filmików', 1),
(3, 'Facebook', '200000.00', '2010-01-10', 'wysoki', 'platforma społecznościowa do dzielenia się filmami i zdjęciami z najomymi', 1),
(4, 'instagram', '100000.00', '2014-03-11', 'wysoki', 'platforma społecznościowa do wrzucania zdjęć', 1),
(5, 'Chess.com', '50000.00', '2005-07-01', 'wysoki', 'strona do grania w szachy z ludzmi na całym świecie', 1);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `stanowiska`
--

CREATE TABLE `stanowiska` (
  `identyfikator_stanowiska` int(11) NOT NULL,
  `nazwa_stanowiska` varchar(40) NOT NULL,
  `opis_stanowiska` text DEFAULT NULL,
  `stawka_godzinowa` decimal(10,2) DEFAULT 0.00,
  `data_waznosci_stanowiska` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Zrzut danych tabeli `stanowiska`
--

INSERT INTO `stanowiska` (`identyfikator_stanowiska`, `nazwa_stanowiska`, `opis_stanowiska`, `stawka_godzinowa`, `data_waznosci_stanowiska`) VALUES
(1, 'Junior Frontend', 'Tworzy oprogramowanie i prowadzi testy.', '30.00', '2027-08-09'),
(2, 'Mid Frontend', 'Mid Frontend Developer to specjalista odpowiedzialny za tworzenie interfejsów użytkownika, rozwijanie funkcjonalności, optymalizację wydajności oraz dbałość o kompatybilność między przeglądarkami', '50.00', '2027-08-09'),
(3, 'senior Frontend', 'Senior Frontend Developer to ekspert projektujący i wdrażający zaawansowane, wydajne interfejsy użytkownika (UI) w aplikacjach webowych', '80.00', '2032-02-01'),
(4, 'Junior backend', 'Junior Backend Developer to rola początkującego programisty odpowiedzialnego logikę serwera, bazy danych oraz interfejsy API', '30.00', '2028-04-22'),
(5, 'Senior backend', 'Senior Backend Developer odpowiada za projektowanie, budowanie i utrzymanie stabilnej, bezpiecznej oraz skalowalnej architektury systemów informatycznych po stronie serwerowej', '80.00', '2032-10-12');

--
-- Indeksy dla zrzutów tabel
--

--
-- Indeksy dla tabeli `dzialy`
--
ALTER TABLE `dzialy`
  ADD PRIMARY KEY (`identyfikator_dzialu`);

--
-- Indeksy dla tabeli `pracownicy`
--
ALTER TABLE `pracownicy`
  ADD PRIMARY KEY (`identyfikator_pracownika`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indeksy dla tabeli `premie`
--
ALTER TABLE `premie`
  ADD PRIMARY KEY (`identyfikator_premii`);

--
-- Indeksy dla tabeli `projekty`
--
ALTER TABLE `projekty`
  ADD PRIMARY KEY (`identyfikator_projektu`);

--
-- Indeksy dla tabeli `stanowiska`
--
ALTER TABLE `stanowiska`
  ADD PRIMARY KEY (`identyfikator_stanowiska`);

--
-- AUTO_INCREMENT dla zrzuconych tabel
--

--
-- AUTO_INCREMENT dla tabeli `dzialy`
--
ALTER TABLE `dzialy`
  MODIFY `identyfikator_dzialu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT dla tabeli `pracownicy`
--
ALTER TABLE `pracownicy`
  MODIFY `identyfikator_pracownika` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT dla tabeli `premie`
--
ALTER TABLE `premie`
  MODIFY `identyfikator_premii` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT dla tabeli `projekty`
--
ALTER TABLE `projekty`
  MODIFY `identyfikator_projektu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT dla tabeli `stanowiska`
--
ALTER TABLE `stanowiska`
  MODIFY `identyfikator_stanowiska` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
