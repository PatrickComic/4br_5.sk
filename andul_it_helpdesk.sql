CREATE TABLE uporabnik (
    id_uporabnika INT AUTO_INCREMENT PRIMARY KEY,
    ime VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE zahtevek (
    id_zahtevka INT AUTO_INCREMENT PRIMARY KEY,
    naslov VARCHAR(100) NOT NULL,
    uporabnik_id INT NOT NULL,
    FOREIGN KEY (uporabnik_id)
        REFERENCES uporabnik(id_uporabnika)
);

INSERT INTO uporabnik (ime, email)
VALUES
('Luka', 'luka@example.com'),
('Maja', 'maja@example.com');

INSERT INTO zahtevek (naslov, uporabnik_id)
VALUES
('Težava s prijavo', 1),
('Težava z računalnikom', 2);