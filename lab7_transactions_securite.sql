-- ===============================
-- Lab 7 : Transactions & Sécurité
-- ===============================

-- Étape 1 : Création de la base
CREATE DATABASE IF NOT EXISTS banque_demo
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE banque_demo;

-- Étape 2 : Création de la table
CREATE TABLE IF NOT EXISTS compte (
  id INT AUTO_INCREMENT PRIMARY KEY,
  titulaire VARCHAR(100) NOT NULL,
  solde DECIMAL(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB;

-- Étape 3 : Insertion des données
INSERT INTO compte (titulaire, solde) VALUES
('Alice', 1000.00),
('Bob', 500.00);

-- Vérification
SELECT * FROM compte;

-- ===============================
-- Étape 4 : Transaction COMMIT
-- ===============================
START TRANSACTION;
UPDATE compte SET solde = solde - 200 WHERE titulaire = 'Alice';
UPDATE compte SET solde = solde + 200 WHERE titulaire = 'Bob';
COMMIT;

SELECT * FROM compte;

-- ===============================
-- Étape 5 : Transaction ROLLBACK
-- ===============================
START TRANSACTION;
UPDATE compte SET solde = solde - 2000 WHERE titulaire = 'Alice';
UPDATE compte SET solde = solde + 2000 WHERE titulaire = 'Bob';
ROLLBACK;

SELECT * FROM compte;

-- ===============================
-- Étape 6 : Isolation
-- ===============================
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;

-- ===============================
-- Étape 7 : Locks explicites
-- ===============================
START TRANSACTION;
SELECT * FROM compte
WHERE titulaire = 'Alice'
FOR UPDATE;
-- COMMIT à exécuter manuellement dans la session

-- ===============================
-- Étape 8 : Sécurité - utilisateurs
-- ===============================
CREATE USER IF NOT EXISTS 'app_user'@'localhost'
IDENTIFIED BY 'P@ssw0rd!';

GRANT SELECT, INSERT, UPDATE
ON banque_demo.compte
TO 'app_user'@'localhost';

FLUSH PRIVILEGES;

-- ===============================
-- Fin du script
-- ===============================
