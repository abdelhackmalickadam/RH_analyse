-- On force la suppression pour nettoyer les erreurs précédentes
DROP TABLE IF EXISTS performances;
DROP TABLE IF EXISTS turnover;
DROP TABLE IF EXISTS employes;
DROP TABLE IF EXISTS departements;

-- On recrée proprement
CREATE TABLE departements (
    id_departement INT PRIMARY KEY,
    nom_departement VARCHAR(50),
    manager VARCHAR(100),
    budget NUMERIC
);

CREATE TABLE employes (
    id_employe INT PRIMARY KEY,
    nom VARCHAR(50),
    prenom VARCHAR(50),
    poste VARCHAR(50),
    departement_id INT,
    date_embauche DATE,
    date_depart DATE,
    salaire NUMERIC,
    FOREIGN KEY (departement_id) REFERENCES departements(id_departement)
);

CREATE TABLE performances (
    id_performance INT PRIMARY KEY,
    id_employe INT,
    date_evaluation DATE,
    score INT,
    objectifs_atteints BOOLEAN,
    FOREIGN KEY (id_employe) REFERENCES employes(id_employe)
);

CREATE TABLE turnover (
    id_depart INT PRIMARY KEY,
    id_employe INT,
    date_depart DATE,
    type_depart VARCHAR(50),
    anciennete INT,
    FOREIGN KEY (id_employe) REFERENCES employes(id_employe)
);

select *
from departements;
