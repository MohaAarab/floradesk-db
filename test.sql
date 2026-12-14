
CREATE TABLE categorie (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL UNIQUE
);

INSERT INTO categorie (nom)
VALUES ('Intérieur'), ('Extérieur'), ('Aromatique');
}
