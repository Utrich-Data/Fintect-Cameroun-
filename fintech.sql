-- 1. Création des Tables
CREATE TABLE clients (
    id_client SERIAL PRIMARY KEY,
    nom VARCHAR(100),
    ville VARCHAR(50), -- Douala, Yaoundé, Bafoussam, etc.
    segment VARCHAR(20), -- Standard, Premium, VIP
    date_inscription DATE,
    source_acquisition VARCHAR(50) -- Facebook, Radio, Influenceur, Google
);

CREATE TABLE campagnes (
    id_campagne SERIAL PRIMARY KEY,
    nom_campagne VARCHAR(100),
    budget_fcfa INT,
    date_debut DATE,
    date_fin DATE
);

CREATE TABLE transactions (
    id_transaction SERIAL PRIMARY KEY,
    id_client INT REFERENCES clients(id_client),
    montant_fcfa INT,
    type_service VARCHAR(50), -- Transfert, Paiement Facture, Crédit Appel
    date_transaction TIMESTAMP,
    statut VARCHAR(20) -- Succès, Échec
);

-- Insertion des Clients
INSERT INTO clients (nom, ville, segment, date_inscription, source_acquisition) VALUES
('Jean-Pierre Atangana', 'Yaoundé', 'Premium', '2023-01-15', 'Facebook'),
('Aminata Douala', 'Douala', 'Standard', '2023-02-10', 'Influenceur'),
('Moussa Garoua', 'Garoua', 'VIP', '2023-03-05', 'Google'),
('Ewane Christian', 'Douala', 'Standard', '2023-03-12', 'Radio'),
('Saliou Njikam', 'Bafoussam', 'Premium', '2023-04-01', 'Facebook'),
('Ngono Mireille', 'Yaoundé', 'Standard', '2023-04-20', 'Google'),
('Fosso Marc', 'Dschang', 'VIP', '2023-05-02', 'Facebook'),
('Ngo Bayem', 'Douala', 'Standard', '2023-05-15', 'Influenceur'),
('Talla Oumar', 'Ngaoundéré', 'Premium', '2023-06-10', 'Radio'),
('Zra Pascal', 'Maroua', 'Standard', '2023-06-25', 'Google'),
('Kenfack Alice', 'Bafoussam', 'VIP', '2023-07-01', 'Facebook'),
('Bengono Paul', 'Yaoundé', 'Standard', '2023-07-15', 'Influenceur'),
('Lekeumo Raoul', 'Douala', 'Premium', '2023-08-05', 'Google'),
('Abena Sophie', 'Yaoundé', 'Standard', '2023-08-20', 'Radio'),
('Kamdem Guy', 'Bafoussam', 'VIP', '2023-09-01', 'Facebook');

-- Insertion des Campagnes
INSERT INTO campagnes (nom_campagne, budget_fcfa, date_debut, date_fin) VALUES
('Promo Jeunes Canal', 500000, '2023-01-01', '2023-01-31'),
('Fête des Mères Kratos', 1200000, '2023-05-01', '2023-05-31'),
('Back to School Promo', 2500000, '2023-08-15', '2023-09-15'),
('Noël pour Tous', 5000000, '2023-12-01', '2023-12-31');

-- Insertion des Transactions
INSERT INTO transactions (id_client, montant_fcfa, type_service, date_transaction, statut) VALUES
(1, 5000, 'Transfert', '2023-01-20 10:30:00', 'Succès'),
(2, 12500, 'Paiement Facture', '2023-02-15 14:20:00', 'Succès'),
(1, 2500, 'Crédit Appel', '2023-01-22 18:00:00', 'Échec'),
(3, 150000, 'Transfert', '2023-03-10 09:15:00', 'Succès'),
(4, 1000, 'Crédit Appel', '2023-03-15 12:45:00', 'Succès'),
(5, 45000, 'Paiement Facture', '2023-04-05 16:30:00', 'Succès'),
(6, 2000, 'Crédit Appel', '2023-04-25 11:00:00', 'Succès'),
(7, 300000, 'Transfert', '2023-05-10 08:00:00', 'Succès'),
(8, 5500, 'Paiement Facture', '2023-05-20 20:15:00', 'Succès'),
(1, 15000, 'Transfert', '2023-01-25 15:30:00', 'Succès'),
(10, 2500, 'Crédit Appel', '2023-06-28 10:00:00', 'Succès'),
(11, 500000, 'Transfert', '2023-07-05 14:00:00', 'Succès'),
(12, 1500, 'Crédit Appel', '2023-07-20 17:30:00', 'Échec'),
(13, 85000, 'Paiement Facture', '2023-08-10 09:00:00', 'Succès'),
(14, 5000, 'Transfert', '2023-08-25 12:00:00', 'Succès'),
(15, 750000, 'Transfert', '2023-09-05 15:45:00', 'Succès'),
(3, 200000, 'Transfert', '2023-03-20 11:00:00', 'Succès'),
(7, 15000, 'Paiement Facture', '2023-05-15 13:00:00', 'Succès'),
(5, 10000, 'Transfert', '2023-04-10 10:00:00', 'Succès'),
(11, 20000, 'Paiement Facture', '2023-07-10 12:00:00', 'Succès');

-- Quelques questions 

-- 1. Exploration : Affiche tous les clients inscrits via "Facebook" et habitant à "Bafoussam"

SELECT * FROM clients
WHERE ville ='Bafoussam' AND source_acquisition = 'Facebook';

-- 2. Volume : Combien de transactions au total ont été enregistrées avec le statut 'Succès' ?

SELECT COUNT(*) AS nombre_transactions_reussies
FROM transactions
WHERE statut = 'Succès';

-- 3. Marketing : Quelle est la source d'acquisition (Facebook, Google, etc.) qui a ramené le plus de clients ?

SELECT source_acquisition, COUNT(*) AS nombre_de_clients
FROM clients
GROUP BY source_acquisition
ORDER BY nombre_de_clients DESC;

-- 4. Performance Financière : Quel est le montant total (SUM) de toutes les transactions réussies ?

SELECT SUM(montant_fcfa) AS Mt_total_transactions_reussies
FROM transactions
WHERE statut ='Succès'; 

-- 5. Analyse de Service : Quel est le montant moyen (AVG) dépensé pour les transactions de type "Paiement Facture" ?

SELECT AVG(montant_fcfa) AS Montant_moyen
FROM transactions
WHERE type_service ='Paiement Facture'; 

-- 6. Top Utilisateurs : Affiche les 3 transactions les plus élevées enregistrées sur la plateforme.

SELECT * FROM transactions
ORDER BY montant_fcfa DESC
LIMIT 3;

-- 7. Ségmentation : Quel est le montant minimum et maximum jamais transféré en une seule fois ?
SELECT 
    MIN(montant_fcfa) AS montant_le_plus_bas, 
    MAX(montant_fcfa) AS montant_le_plus_haut
FROM transactions
WHERE type_service = 'Transfert'
AND statut = 'Succès';

-- 8. Villes : Combien de clients avons-nous par ville ? 

SELECT ville, COUNT(*) AS nombre_de_clients
FROM clients
GROUP BY ville
ORDER BY nombre_de_clients DESC;

-- 9. Budget Marketing : Liste les campagnes marketing dont le budget est supérieur à 1 000 000 FCFA, classées du plus cher au moins cher.

SELECT nom_campagne, budget_fcfa
FROM campagnes
WHERE budget_fcfa > 1000000
ORDER BY budget_fcfa DESC;

-- 10. Activité : Calcule le montant total des transactions par type de service, mais affiche uniquement les services qui ont généré plus de 50 000 FCFA au total 

SELECT type_service, SUM(montant_fcfa) AS total_genere
FROM transactions
WHERE statut = 'Succès'
GROUP BY type_service
HAVING SUM(montant_fcfa) > 50000
ORDER BY total_genere DESC;
