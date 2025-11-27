

-- 1/ Créer un utilisateur DB_NotreNom en lui attribuant avec un mot de passe.
CREATE USER BD_TP3 IDENTIFIED BY BD_TP3;
-- 2/ Donner tous les privilèges à cet utilisateur.
GRANT ALL PRIVILEGES TO BD_TP3;
GRANT DBA TO BD_TP3;
-- 3/ Connectez-vous à cet utilisateur.
CONNECT BD_TP3;
-- 4/ Créer l'ensemble des tables du schéma dans le compte de cet utilisateur. AVEC CLES PRIMAIRE

CREATE TABLE Biologiste(
    NumB NUMBER(2) not null,
    Nom VARCHAR2(20) not null,
    Prenom VARCHAR2(20) not null,
    Specialite VARCHAR2(30) not null,
    RoleB VARCHAR(30) not null,
    CONSTRAINT pk_NumB PRIMARY KEY (NumB, Nom, Prenom)
);

CREATE TABLE Patient(
    NumP NUMBER(2) not null,
    Nom VARCHAR2(20) not null,
    Prenom VARCHAR2(20) not null,
    DateNaissance DATE not null,
    CONSTRAINT pk_NumP PRIMARY KEY (NumP)
);

CREATE TABLE Prelevement(
    NumPr NUMBER(2) not null,
    NumP NUMBER(2) not null,
    DatePr DATE not null,
    TypePr VARCHAR2(30) not null,
    CONSTRAINT pk_NumPr PRIMARY KEY (NumPr),
    CONSTRAINT fk_NumP FOREIGN KEY (NumP)
        REFERENCES Patient (NumP)
);

CREATE TABLE EffectuePrelevement(
    NumB NUMBER(2) not null,
    NumP NUMBER(2) not null,
    NumPr NUMBER(2) not null,
    CONSTRAINT pk_NumB_NumP PRIMARY KEY (NumB, NumP),
    CONSTRAINT fk_NumP_EP FOREIGN KEY (NumP)
        REFERENCES Patient(NumP),
    CONSTRAINT fk_NumPr_EP FOREIGN KEY (NumPr)
        REFERENCES Prelevement(NumPr)
);

CREATE TABLE Resultat (
    NumR NUMBER(2) NOT NULL,
    NumPr NUMBER(2) NOT NULL,
    TypePr VARCHAR2(20),
    Resul VARCHAR2(20),
    Norme VARCHAR2(30),
    Conclusion VARCHAR2(30),
    CONSTRAINT pk_NumR_Res PRIMARY KEY (NumR),
    CONSTRAINT fk_NumPR_Res FOREIGN KEY (NumPr)
        REFERENCES Prelevement(NumPr)
);