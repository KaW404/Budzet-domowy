DROP DATABASE IF EXISTS budzet_domowy;
CREATE DATABASE budzet_domowy
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_polish_ci;

USE budzet_domowy;

CREATE TABLE gospodarstwa (
  id                INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nazwa             VARCHAR(100) NOT NULL,
  kod_zaproszenia   VARCHAR(10)  NOT NULL,
  data_utworzenia   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uq_gospodarstwa_kod (kod_zaproszenia)
) ENGINE=InnoDB;

CREATE TABLE uzytkownicy (
  id                INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  gospodarstwo_id   INT UNSIGNED NULL,
  email             VARCHAR(255) NOT NULL,
  haslo_hash        VARCHAR(255) NOT NULL,
  imie              VARCHAR(100) NOT NULL,
  rola              ENUM('wlasciciel', 'czlonek') NOT NULL DEFAULT 'czlonek',
  data_utworzenia   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uq_uzytkownicy_email (email),
  CONSTRAINT fk_uzytkownicy_gospodarstwo
    FOREIGN KEY (gospodarstwo_id) REFERENCES gospodarstwa (id)
    ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE kategorie (
  id                INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  gospodarstwo_id   INT UNSIGNED NOT NULL,
  nazwa             VARCHAR(50)  NOT NULL,
  typ               ENUM('przychod', 'wydatek') NOT NULL,
  kolor             CHAR(7)      NOT NULL DEFAULT '#888888',
  UNIQUE KEY uq_kategorie_nazwa (gospodarstwo_id, typ, nazwa),
  CONSTRAINT fk_kategorie_gospodarstwo
    FOREIGN KEY (gospodarstwo_id) REFERENCES gospodarstwa (id)
    ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE cele_oszczednosciowe (
  id                INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  gospodarstwo_id   INT UNSIGNED NOT NULL,
  uzytkownik_id     INT UNSIGNED NULL,
  nazwa             VARCHAR(100) NOT NULL,
  kwota_docelowa    DECIMAL(10,2) NOT NULL,
  termin            DATE NULL,
  data_utworzenia   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT chk_cele_kwota_docelowa CHECK (kwota_docelowa > 0),
  CONSTRAINT fk_cele_gospodarstwo
    FOREIGN KEY (gospodarstwo_id) REFERENCES gospodarstwa (id) ON DELETE CASCADE,
  CONSTRAINT fk_cele_uzytkownik
    FOREIGN KEY (uzytkownik_id) REFERENCES uzytkownicy (id) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE stale_platnosci (
  id                INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  gospodarstwo_id   INT UNSIGNED NOT NULL,
  kategoria_id      INT UNSIGNED NULL,
  cel_id            INT UNSIGNED NULL,
  typ               ENUM('przychod', 'wydatek') NOT NULL,
  kwota             DECIMAL(10,2) NOT NULL,
  opis              VARCHAR(255) NOT NULL,
  czestotliwosc     ENUM('tydzien', 'miesiac', 'rok') NOT NULL DEFAULT 'miesiac',
  nastepna_data     DATE NOT NULL,
  aktywna           BOOLEAN NOT NULL DEFAULT TRUE,
  CONSTRAINT chk_stale_kwota CHECK (kwota > 0),
  CONSTRAINT fk_stale_gospodarstwo
    FOREIGN KEY (gospodarstwo_id) REFERENCES gospodarstwa (id) ON DELETE CASCADE,
  CONSTRAINT fk_stale_kategoria
    FOREIGN KEY (kategoria_id) REFERENCES kategorie (id) ON DELETE SET NULL,
  CONSTRAINT fk_stale_cel
    FOREIGN KEY (cel_id) REFERENCES cele_oszczednosciowe (id) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE transakcje (
  id                  INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  gospodarstwo_id     INT UNSIGNED NOT NULL,
  uzytkownik_id       INT UNSIGNED NULL,
  kategoria_id        INT UNSIGNED NULL,
  stala_platnosc_id   INT UNSIGNED NULL,
  cel_id              INT UNSIGNED NULL,
  typ                 ENUM('przychod', 'wydatek') NOT NULL,
  kwota               DECIMAL(10,2) NOT NULL,
  opis                VARCHAR(255) NOT NULL DEFAULT '',
  data                DATE NOT NULL,
  zdjecie_paragonu    VARCHAR(255) NULL,
  data_utworzenia     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  KEY idx_transakcje_gospodarstwo_data (gospodarstwo_id, data),
  CONSTRAINT chk_transakcje_kwota CHECK (kwota > 0),
  CONSTRAINT fk_transakcje_gospodarstwo
    FOREIGN KEY (gospodarstwo_id) REFERENCES gospodarstwa (id) ON DELETE CASCADE,
  CONSTRAINT fk_transakcje_uzytkownik
    FOREIGN KEY (uzytkownik_id) REFERENCES uzytkownicy (id) ON DELETE SET NULL,
  CONSTRAINT fk_transakcje_kategoria
    FOREIGN KEY (kategoria_id) REFERENCES kategorie (id) ON DELETE SET NULL,
  CONSTRAINT fk_transakcje_stala_platnosc
    FOREIGN KEY (stala_platnosc_id) REFERENCES stale_platnosci (id) ON DELETE SET NULL,
  CONSTRAINT fk_transakcje_cel
    FOREIGN KEY (cel_id) REFERENCES cele_oszczednosciowe (id) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE kaucja (
  id                INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  gospodarstwo_id   INT UNSIGNED NOT NULL,
  uzytkownik_id     INT UNSIGNED NULL,
  operacja          ENUM('zakup', 'zwrot') NOT NULL,
  ilosc             INT UNSIGNED NOT NULL,
  data              DATE NOT NULL,
  CONSTRAINT chk_kaucja_ilosc CHECK (ilosc > 0),
  CONSTRAINT fk_kaucja_gospodarstwo
    FOREIGN KEY (gospodarstwo_id) REFERENCES gospodarstwa (id) ON DELETE CASCADE,
  CONSTRAINT fk_kaucja_uzytkownik
    FOREIGN KEY (uzytkownik_id) REFERENCES uzytkownicy (id) ON DELETE SET NULL
) ENGINE=InnoDB;
