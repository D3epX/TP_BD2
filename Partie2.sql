
-- PARTIE 2:
-- 1/ Remplir les tables avec les informations fournies dans les tableaux.
INSERT INTO Biologiste (NumB, Nom, Prenom, Specialite, RoleB) VALUES (1, 'BADI', 'Salim', 'Microbio', 'Biologiste-Responsable');
INSERT INTO Biologiste (NumB, Nom, Prenom, Specialite, RoleB) VALUES (2, 'AMRAN', 'Zineb', 'Bio-Med', 'Biologist-Médical');
INSERT INTO Biologiste (NumB, Nom, Prenom, Specialite, RoleB) VALUES (3, 'SAHLI', 'Lamia', 'Ingénieur', 'Ing-Qualité');
INSERT INTO Biologiste (NumB, Nom, Prenom, Specialite, RoleB) VALUES (4, 'NADIR', 'Ahmed', 'Biologie', 'Aide-laboratoire');
INSERT INTO Biologiste (NumB, Nom, Prenom, Specialite, RoleB) VALUES (5, 'BENMIHOUB', 'Djamila', 'Ingénieur', 'Secrétaire');
INSERT INTO Biologiste (NumB, Nom, Prenom, Specialite, RoleB) VALUES (6, 'CHERGUI', 'Selma', 'Technicien', 'Technicien');
INSERT INTO Biologiste (NumB, Nom, Prenom, Specialite, RoleB) VALUES (7, 'BOUSALEM', 'Ziad', 'Biologie', 'Aide-laboratoire');
INSERT INTO Biologiste (NumB, Nom, Prenom, Specialite, RoleB) VALUES (8, 'KADI', 'Nadia', 'Ingénieur', 'Ing-Informatique');
INSERT INTO Biologiste (NumB, Nom, Prenom, Specialite, RoleB) VALUES (9, 'SMATI', 'Radia', 'Bio-Med', 'Biologist-Médical');
INSERT INTO Biologiste (NumB, Nom, Prenom, Specialite, RoleB) VALUES (10, 'NAILI', 'Mourad', 'Bio-Med', 'Biologist-Médical');


INSERT INTO Patient (NumP, Nom, Prenom, DateNaissance) VALUES (1, 'SAIDI', 'Ryad', TO_DATE('10/02/1970', 'DD/MM/YYYY'));
INSERT INTO Patient (NumP, Nom, Prenom, DateNaissance) VALUES (2, 'BELHADJ', 'Selma', TO_DATE('21/03/1976', 'DD/MM/YYYY'));
INSERT INTO Patient (NumP, Nom, Prenom, DateNaissance) VALUES (3, 'DIB', 'Ahmed', TO_DATE('03/08/2000', 'DD/MM/YYYY'));
INSERT INTO Patient (NumP, Nom, Prenom, DateNaissance) VALUES (4, 'BRAHIMI', 'Djalil', TO_DATE('22/06/2002', 'DD/MM/YYYY'));
INSERT INTO Patient (NumP, Nom, Prenom, DateNaissance) VALUES (5, 'SYAD', 'Hadjer', TO_DATE('14/09/1999', 'DD/MM/YYYY'));
INSERT INTO Patient (NumP, Nom, Prenom, DateNaissance) VALUES (6, 'NAIM', 'Fouad', TO_DATE('23/07/1998', 'DD/MM/YYYY'));
INSERT INTO Patient (NumP, Nom, Prenom, DateNaissance) VALUES (7, 'KADRI', 'Amine', TO_DATE('28/05/1970', 'DD/MM/YYYY'));
INSERT INTO Patient (NumP, Nom, Prenom, DateNaissance) VALUES (8, 'SEDDIKI', 'Wail', TO_DATE('20/10/1986', 'DD/MM/YYYY'));
INSERT INTO Patient (NumP, Nom, Prenom, DateNaissance) VALUES (9, 'AITALI', 'Bahia', TO_DATE('08/10/1950', 'DD/MM/YYYY'));
INSERT INTO Patient (NumP, Nom, Prenom, DateNaissance) VALUES (10, 'SENDJAK', 'Raouf', TO_DATE('02/04/1968', 'DD/MM/YYYY'));


INSERT INTO PRELEVEMENT (NumPr, NumP, DatePr, TypePr) VALUES (1, 1, TO_DATE('04/02/2022', 'DD/MM/YYYY'), 'Sanguin');
INSERT INTO PRELEVEMENT (NumPr, NumP, DatePr, TypePr) VALUES (2, 1, TO_DATE('04/02/2022', 'DD/MM/YYYY'), 'Nasopharyngé');
INSERT INTO PRELEVEMENT (NumPr, NumP, DatePr, TypePr) VALUES (3, 2, TO_DATE('04/02/2022', 'DD/MM/YYYY'), 'Sanguin');
INSERT INTO PRELEVEMENT (NumPr, NumP, DatePr, TypePr) VALUES (4, 3, TO_DATE('04/02/2022', 'DD/MM/YYYY'), 'Cutanéo-Muqueux');
INSERT INTO PRELEVEMENT (NumPr, NumP, DatePr, TypePr) VALUES (5, 3, TO_DATE('04/02/2022', 'DD/MM/YYYY'), 'Sanguin');
INSERT INTO PRELEVEMENT (NumPr, NumP, DatePr, TypePr) VALUES (6, 4, TO_DATE('04/02/2022', 'DD/MM/YYYY'), 'Nasopharyngé');
INSERT INTO PRELEVEMENT (NumPr, NumP, DatePr, TypePr) VALUES (7, 5, TO_DATE('05/02/2022', 'DD/MM/YYYY'), 'Sanguin');
INSERT INTO PRELEVEMENT (NumPr, NumP, DatePr, TypePr) VALUES (8, 6, TO_DATE('05/02/2022', 'DD/MM/YYYY'), 'Sanguin');
INSERT INTO PRELEVEMENT (NumPr, NumP, DatePr, TypePr) VALUES (9, 7, TO_DATE('05/02/2022', 'DD/MM/YYYY'), 'Nasopharyngé');
INSERT INTO PRELEVEMENT (NumPr, NumP, DatePr, TypePr) VALUES (10, 8, TO_DATE('05/02/2022', 'DD/MM/YYYY'), 'Cutanéo-Muqueux');
INSERT INTO PRELEVEMENT (NumPr, NumP, DatePr, TypePr) VALUES (11, 8, TO_DATE('05/02/2022', 'DD/MM/YYYY'), 'Sanguin');
INSERT INTO PRELEVEMENT (NumPr, NumP, DatePr, TypePr) VALUES (12, 9, TO_DATE('05/02/2022', 'DD/MM/YYYY'), 'Sanguin');
INSERT INTO PRELEVEMENT (NumPr, NumP, DatePr, TypePr) VALUES (13, 10, TO_DATE('06/02/2022', 'DD/MM/YYYY'), 'Sanguin');


INSERT INTO EffectuePrelevement (NumB, NumP, NumPr) VALUES (7, 1, 1);
INSERT INTO EffectuePrelevement (NumB, NumP, NumPr) VALUES (1, 1, 2);
INSERT INTO EffectuePrelevement (NumB, NumP, NumPr) VALUES (2, 2, 3);
INSERT INTO EffectuePrelevement (NumB, NumP, NumPr) VALUES (10, 3, 4);
INSERT INTO EffectuePrelevement (NumB, NumP, NumPr) VALUES (4, 3, 4);
INSERT INTO EffectuePrelevement (NumB, NumP, NumPr) VALUES (9, 3, 5);
INSERT INTO EffectuePrelevement (NumB, NumP, NumPr) VALUES (2, 4, 6);
INSERT INTO EffectuePrelevement (NumB, NumP, NumPr) VALUES (9, 5, 7);
INSERT INTO EffectuePrelevement (NumB, NumP, NumPr) VALUES (4, 5, 7);
INSERT INTO EffectuePrelevement (NumB, NumP, NumPr) VALUES (7, 6, 8);
INSERT INTO EffectuePrelevement (NumB, NumP, NumPr) VALUES (1, 7, 9);
INSERT INTO EffectuePrelevement (NumB, NumP, NumPr) VALUES (10, 8, 10);
INSERT INTO EffectuePrelevement (NumB, NumP, NumPr) VALUES (1, 8, 11);
INSERT INTO EffectuePrelevement (NumB, NumP, NumPr) VALUES (2, 9, 12);
INSERT INTO EffectuePrelevement (NumB, NumP, NumPr) VALUES (7, 10, 13);


INSERT INTO Resultat (NumR, NumPr, TypePr, Resul, Norme, Conclusion) VALUES (1, 1, 'Hémoglobine', '10.2', '12 à 16g/dL', 'Anémie');
INSERT INTO Resultat (NumR, NumPr, TypePr, Resul, Norme, Conclusion) VALUES (2, 1, 'Plaquettes', '155k', '150k à 400k/mm3', 'Sans Particularité.');
INSERT INTO Resultat (NumR, NumPr, TypePr, Resul, Norme, Conclusion) VALUES (3, 1, 'Leucocytes', '6.2', '4k à 10k/mm3', 'Sans Particularité.');
INSERT INTO Resultat (NumR, NumPr, TypePr, Resul, Norme, Conclusion) VALUES (4, 1, 'Lymphocytes', '4.8', '1.5k à 4k/mm3', 'Poss. Infection');
INSERT INTO Resultat (NumR, NumPr, TypePr, Resul, Norme, Conclusion) VALUES (5, 2, 'Antig-Covid', '0.2', '>0.5', 'Négatif');
INSERT INTO Resultat (NumR, NumPr, TypePr, Resul, Norme, Conclusion) VALUES (6, 3, 'Groupage', 'A R+', 'A, B, AB, O -+ A+', NULL);
INSERT INTO Resultat (NumR, NumPr, TypePr, Resul, Norme, Conclusion) VALUES (7, 4, 'Culture Staphyl.', '-', 'Infection au Staphylococcus', NULL);
INSERT INTO Resultat (NumR, NumPr, TypePr, Resul, Norme, Conclusion) VALUES (8, 4, 'Sens. Antibiotique', '+Amoxicilline', '-', 'Sensible à Amoxicilline');
INSERT INTO Resultat (NumR, NumPr, TypePr, Resul, Norme, Conclusion) VALUES (9, 5, 'Hémoglobine', '13.2', '12 à 16g/dL', 'Sans Particularité.');
INSERT INTO Resultat (NumR, NumPr, TypePr, Resul, Norme, Conclusion) VALUES (10, 5, 'Plaquettes', '235k', '150k à 400k/mm3', 'Sans Particularité.');
INSERT INTO Resultat (NumR, NumPr, TypePr, Resul, Norme, Conclusion) VALUES (11, 5, 'Leucocytes', '8.1', '4k à 10k/mm3', 'Sans Particularité.');
INSERT INTO Resultat (NumR, NumPr, TypePr, Resul, Norme, Conclusion) VALUES (12, 5, 'Lymphocytes', '2.8', '1.5k à 4k/mm3', 'Sans Particularité.');
INSERT INTO Resultat (NumR, NumPr, TypePr, Resul, Norme, Conclusion) VALUES (13, 6, 'Antig-Covid', '12.6', '>0.5', 'Positif');
INSERT INTO Resultat (NumR, NumPr, TypePr, Resul, Norme, Conclusion) VALUES (14, 7, 'PCR Covid', '8.2', '>0.5', 'Positif');


-- 2/ Montrer la cardinalité et le degré de chaque table.
-- CARDINALE:
SELECT COUNT(*) As CARD_BIO FROM Biologiste;
SELECT COUNT(*) As CARD_PAT FROM Patient;
SELECT COUNT(*) As CARD_PRE FROM PRELEVEMENT;
SELECT COUNT(*) As CARD_EFP FROM EffectuePrelevement;
SELECT COUNT(*) As CARD_RES FROM Resultat;
-- DEG
SELECT COUNT(*) AS DEG_BIO FROM USER_TAB_COLUMNS WHERE TABLE_NAME = 'BIOLOGISTE';
SELECT COUNT(*) AS DEG_PAT FROM USER_TAB_COLUMNS WHERE TABLE_NAME = 'PATIENT';
SELECT COUNT(*) AS DEG_PRE FROM USER_TAB_COLUMNS WHERE TABLE_NAME = 'PRELEVEMENT';
SELECT COUNT(*) AS DEG_EFP FROM USER_TAB_COLUMNS WHERE TABLE_NAME = 'EFFECTUEPRELEVEMENT';
SELECT COUNT(*) AS DEG_RES FROM USER_TAB_COLUMNS WHERE TABLE_NAME = 'RESULTAT';

-- 3/ Renommer l'attribut " TypeRes" à "TypeResultat"
ALTER TABLE Resultat 
RENAME COLUMN TypePr TO TypeResultat;

-- 4/ Agrandir la taille du champs "Conclusion" à 100 caractères.
ALTER TABLE Resultat
MODIFY Conclusion VARCHAR2(100);