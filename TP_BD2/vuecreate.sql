--1/creation de la vue ListeBiologistes (NumB,Nom, Prenom)
 CREATE VIEW ListeBiologistes (NumB, Nom, Prenom) AS
 SELECT NumB, Nom, Prenom  
FROM Biologiste;
--2/insertion du tuple suivant (11,'Saadi','Amine', ‘Biologie’, ‘Aide-laboratoire’)
INSERT INTO Biologiste (NumB, Nom, Prenom, Specialite, RoleB)
VALUES (11, 'Saadi', 'Amine', 'Biologie', 'Aide-laboratoire');
--Réafficher la vue ListeBiologistes
SELECT * FROM ListeBiologistes;
-- so what we see : every line of the vue listebiologistes + the new line we added and the 
-- reason because the view is a virtuel tab that reflect the current state of the base 
-- si on change la tab originale la vue va se mettre a jour automatiquement
--3/creation de la vue ListeNomBiologistes 
CREATE VIEW ListeNomBiologistes (Nom, Prenom) AS
SELECT Nom, Prenom
FROM Biologiste;
--afficher la vue ListeNomBiologistes
SELECT * FROM ListeNomBiologistes;
--4/creation de la vue PreBiologistes where nbbio is the number of bilogist that made le prelevement
CREATE VIEW PreBiologistes (NumPr,NbBio)AS
SELECT NumPr, count( DISTINCT NumB) -- to make sure it is unique
FROM EffectuePrelevement 
GROUP BY NumPr;
--afficher la vue PreBiologistes
SELECT * FROM PreBiologistes;
--5/insertion and rechecking the vue PreBiologistes
 INSERT INTO EffectuePrelevement(NumB, NumP, NumPr)
VALUES (11, 3, 4);
INSERT INTO EffectuePrelevement VALUES (11, 9, 12);
SELECT * FROM PreBiologistes;
-- we see that the number of biologistes that made the prelevement 4 and 12 increased by one
--6/ Utiliser une vue pour donner les noms des biologistes ayant participé dans le plus petit nombre de prélèvements.
-- so what we want is to find the biologistes that have the minimum number of prelevements
CREATE VIEW BiologistesMoinsPrelevements (Nom, Prenom) AS
SELECT Nom, Prenom
FROM Biologiste B
WHERE NumB IN (SELECT NumB
               FROM EffectuePrelevement
               GROUP BY NumB
               HAVING COUNT(DISTINCT NumPr) = (SELECT MIN(NbPr)
                                                 FROM (SELECT  COUNT(DISTINCT NumPr) AS NbPr
                                                       FROM EffectuePrelevement
                                                       GROUP BY NumB)));
--affiche les biologitsmoinsprelevements
SELECT * FROM BiologistesMoinsPrelevements;
--7/Delete biologist Saadi Amine then we find the prelevement with the most biologistes
DELETE FROM Biologiste
WHERE Nom='Saadi' AND Prenom='Amine';
SELECT NumPr
FROM PreBiologistes
where NbBio=(SELECT MAX(NbBio) FROM PreBiologistes);
-- we see that the prelevement 4 is the one with the most biologistes

