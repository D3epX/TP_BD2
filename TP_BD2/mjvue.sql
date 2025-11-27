--8/insertion d'un nouveau biologiste et vérification dans la vue et la table
Insert INTO listeBiologistes (NumB, Nom, Prenom) VALUES (12 , 'Rabhi','Smail');
SELECT * FROM ListeBiologistes;
SELECT * FROM Biologiste;
-- we see that the new biologist is added to the view listebiologistes and also to the table biologiste
--9/ modification and delete through the view listebiologistes
UPDATE ListeBiologistes
 SET Nom='dahmane', Prenom='youssef'
 WHERE NumB=1;
SELECT * FROM ListeBiologistes;
DELETE FROM ListeBiologistes
WHERE NumB=10;
SELECT * FROM ListeBiologistes;

--10/insertion d' un tuple dans lISTE nom biologistes
INSERT INTO ListeNomBiologistes (Nom, Prenom)
VALUES ('Boukhari', 'Ryma');
-- we get an error because we cant insert in a view that does not contain all the primary key of the base table
--11/creation et remplissage de la tab effectueprelevement2 a partir de effectueprelevement sans les cles
CREATE TABLE EffectuePrelevement2 AS
SELECT NumB ,NumP, NumPr  
FROM EffectuePrelevement;
--12/creation of the vue Vbiologiste
CREATE VIEW VBiologiste AS
SELECT NumB
FROM EffectuePrelevement2
GROUP BY NumB;
--13/ insertion in Vbiologiste
INSERT INTO Vbiologiste VALUES (13);
INSERT INTO Vbiologiste VALUES (9);
SELECT * FROM EffectuePrelevement2;
--error grouped view is not updatable
--14/creation and correction 
Create Or Replace view VBiologiste as
select NumB, count(*) 
from EffectuePrelevement2 
group by NumB;
--this view creates and replace VBiologitses
-- and it shows the number of lines and numbiologiste from effectueprelevement2 
SELECT * FROM VBiologiste;
-- the calculation is wrong because we have multiple lines with the same numB and we need to show
-- the nmber of prelivements for each biologist
CREATE OR REPLACE VIEW VBiologiste AS
SELECT NumB, COUNT(NumPr) AS NbPr
FROM EffectuePrelevement2
GROUP BY NumB;

SELECT * FROM VBiologiste;
-- we see that the number of prelevements for each biologist is shown correctly now
--15/ insertion and re checking
INSERT INTO VBiologiste VALUES (18, 3);
INSERT INTO VBiologiste VALUES (10, 2);
-- we get an error because we cant insert in a view that contains a group by clause we call it an aggregated view
--16/ insertion dans la vue PreBiologistes
INSERT INTO PreBiologistes (NumPr, NbBio)VALUES (13, 2);
-- error because the view contains grouped result not to the original table means not base table data
--17/Vérifier qu'on ne peut pas effectuer une mise à jour au travers d'une vue comportant une jointure step by step
---Créer une vue comportant une jointure entre Resultat et Prelevement sur l'attribut NumPr
CREATE VIEW JOINRP AS
SELECT r.NumPr, TypePr, Resul
FROM Prelevement p, Resultat r
WHERE p.NumPr = r.NumPr;
insert into  JOINRP  VALUES (14, 'PCR Covid', 'Positif');
--Oracle will refuse the insertion because la vue with a join is not updatable.


