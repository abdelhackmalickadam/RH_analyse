#  Système d'Analyse RH & Pilotage de la Performance (SQL)

## Objectifs du Projet
L'objectif principal de ce projet est de transformer des données RH brutes en un **véritable outil d'aide à la décision**. En tant qu'analyste, j'ai conçu ce système pour répondre à trois enjeux business majeurs :
* **Optimiser la rétention** : Identifier les facteurs qui poussent les collaborateurs à rester ou à partir.
* **Piloter la performance** : Détecter les hauts potentiels et assurer un suivi équitable des évaluations.
* **Maîtriser la masse salariale** : Analyser la distribution des salaires par département pour garantir l'équité interne.

---

## Données Utilisées
Le projet s'appuie sur une base de données relationnelle composée de 4 tables clés :

* **`employes`** : Contient l'identité, le poste, le salaire et les dates clés (embauche/départ).
* **`departements`** : Structure organisationnelle de l'entreprise (Finance, IT, RH, etc.).
* **`performances`** : Historique des notes obtenues lors des évaluations trimestrielles.
* **`turnover`** : Registre détaillé des sorties et de leurs motifs (démission, licenciement).

---

##  Analyse Réalisée (Questions Business)
Le script d'analyse répond à **15 problématiques stratégiques** pour couvrir les besoins du management. Voici les axes principaux :

### 1. Suivi du Turnover et de la Rétention
* **Analyse des flux récents** : Calcul du nombre de départs sur les 12 derniers mois.
* **Motifs de sortie** : Étude de la proportion de départs volontaires vs involontaires pour évaluer le climat social.
* **Analyse de cohorte** : Calcul de l'ancienneté moyenne par année d'embauche pour mesurer la fidélité des effectifs selon leur période de recrutement.

### 2. Pilotage de la Performance & Management
* **Identification des Top Talents** : Sélection des 10 meilleurs employés basés sur la régularité des scores (minimum 3 évaluations).
* **Alerte Management** : Détection des employés n'ayant reçu aucun feedback sur l'année en cours pour améliorer l'engagement.
* **Performance par service** : Classement des départements affichant les meilleurs scores moyens.

### 3. Études Salariales et Profils
* **Équité salariale** : Calcul du salaire moyen par département.
* **Distribution de l'ancienneté** : Répartition des effectifs par tranches d'ancienneté (0-2 ans, 2-5 ans, 5+ ans).

---

## Valeur Ajoutée & Enrichissement (Feature Engineering)
Pour approfondir l'analyse, j'ai enrichi la base de données avec des indicateurs calculés :
* **Calcul d'ancienneté dynamique** : Automatisation du calcul du temps passé en entreprise, que l'employé soit actif ou déjà parti.
* **Segmentation de performance** : Création d'une vue classant les scores en catégories claires ('Faible', 'Moyenne', 'Élevée') pour les managers.
* **Tableau de bord KPI Global** : Consolidation finale par département et cohorte incluant l'effectif, le salaire, le score et l'ancienneté moyenne.

---

## Structure du Repository
* **`/donnees`** : Fichiers CSV sources (anonymisés).
* **`/codeSql`** :
    * `01_creation_tables.sql` : Mise en place de la structure de la base.
    * `02_enrichissement_data.sql` : Scripts de calcul des nouveaux indicateurs stratégiques.
    * `03_analyse.sql` : Les 15 requêtes d'analyse business finales.

---
*Projet réalisé dans le cadre d'une formation en ligne pour démontrer une expertise en manipulation de données SQL et en analyse décisionnelle RH.*