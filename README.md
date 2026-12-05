
# TECHFIN 360 | Business Analyst Portfolio

## 1. Présentation du projet

TECHFIN 360 est un projet portfolio Business Analyst consacré au pilotage financier, au contrôle des bons de commande et au suivi des rejets de facturation électronique.

Le projet simule un environnement professionnel au sein d'une entreprise fictive : Technova Consulting.

Il s'inscrit dans une démarche complète de Business Analysis, depuis l'analyse des besoins métier jusqu'à la conception d'une solution d'aide à la décision, sa validation technique et sa documentation.

## 2. Informations générales

| Élément | Description |
|---|---|
| Projet | TECHFIN 360 |
| Entreprise | Technova Consulting (fictive) |
| Rôle | Business Analyst |
| Domaine | Finance et facturation électronique |
| Outils | SQL, Python, Pandas, Power BI, DAX |
| Données | Données entièrement fictives |
| Version | 1.0 |
| Statut | Projet finalisé |
| Date | Décembre 2026 |

## 3. Objectifs métier

- Centraliser les indicateurs de performance financière.
- Analyser les missions et les budgets prévisionnels.
- Contrôler les écarts entre commandes et factures.
- Identifier les dépassements des montants commandés.
- Détecter les factures sans bon de commande correspondant.
- Analyser les rejets de facturation électronique.
- Suivre les statuts de traitement des rejets.
- Analyser la répartition géographique des indicateurs.
- Améliorer le suivi des anomalies financières.
- Faciliter la prise de décision grâce à des tableaux de bord interactifs.

## 4. Architecture technique

Le projet repose sur une architecture modulaire permettant de séparer les données sources, les traitements analytiques et la restitution des indicateurs.

```mermaid
flowchart TD
    A["Données sources - 8 fichiers CSV"]
    B["SQL / SQLite - Exploration et contrôle"]
    C["Python / Pandas - Traitement et rapprochement"]
    D["6 fichiers CSV - Indicateurs KPI"]
    E["Power BI / DAX - Dashboards interactifs"]

    A --> B
    A --> C
    C --> D
    D -->|2 fichiers KPI| E
    A -->|5 fichiers sources| E
```

### 4.1. Données sources

Le projet exploite huit fichiers CSV représentant les principales entités métier de l'entreprise.

| Fichier | Contenu |
|---|---|
| clients.csv | Référentiel des clients |
| fournisseurs.csv | Référentiel des fournisseurs |
| missions.csv | Missions et budgets prévisionnels |
| cotations.csv | Cotations commerciales |
| bons_commande.csv | Bons de commande |
| factures.csv | Factures fournisseurs |
| prestations.csv | Prestations réalisées |
| rejets_factures.csv | Rejets de facturation électronique |

### 4.2. Exploration SQL

SQL est utilisé pour explorer les données, réaliser des jointures, effectuer des agrégations et contrôler la qualité des données.

Cette couche constitue une étape indépendante d'analyse et de validation des données sources.

### 4.3. Traitements Python

Les traitements Python et Pandas permettent :

- Le rapprochement des factures et des bons de commande.
- Le calcul des écarts financiers.
- L'identification des dépassements.
- La détection des factures sans commande correspondante.
- L'analyse des motifs de rejet.
- L'analyse des statuts de traitement.
- L'analyse de la répartition régionale des rejets.

Les traitements génèrent six fichiers CSV de KPI :

- kpi_ecarts_factures_commandes.csv
- kpi_depassements_fournisseurs.csv
- kpi_factures_sans_bc.csv
- kpi_motifs_rejet.csv
- kpi_rejets_regions.csv
- kpi_statuts_rejets.csv

### 4.4. Restitution Power BI

Power BI exploite cinq fichiers CSV sources et deux fichiers KPI générés par Python.

Le modèle de données comprend également deux tables calendaires et quinze mesures DAX dédiées au pilotage financier et au suivi des rejets.

## 5. Technologies utilisées

| Technologie | Utilisation |
|---|---|
| CSV / Excel | Stockage et consultation des données sources |
| SQLite | Base de données relationnelle |
| DB Browser for SQLite | Exploration et exécution des requêtes SQL |
| SQL | Analyse et contrôle de la qualité des données |
| Python | Traitement et rapprochement financier |
| Pandas | Manipulation et agrégation des données |
| VS Code | Environnement de développement |
| Power BI Desktop | Visualisation et reporting interactif |
| Power Query | Importation et préparation des données |
| DAX | Calcul des indicateurs de performance |
| Microsoft Word | Documentation fonctionnelle et technique |
| Markdown | Présentation du portfolio |
| Mermaid | Représentation de l'architecture technique |

## 6. Organisation du portfolio

### 6.1. Structure du projet

```text
TECHFIN_360_Portfolio/
├── 01_Donnees/
├── 02_SQL/
├── 03_Python/
├── 04_Facturation_Electronique/
├── 05_Power_BI/
├── 06_Documentation/
├── images/
└── README.md
```

| Dossier | Contenu |
|---|---|
| 01_Donnees | Données sources CSV |
| 02_SQL | Base SQLite et requêtes SQL |
| 03_Python | Script de rapprochement financier et trois fichiers KPI financiers |
| 04_Facturation_Electronique | Script d'analyse des rejets et trois fichiers KPI associés |
| 05_Power_BI | Rapport Power BI interactif |
| 06_Documentation | Documentation fonctionnelle et technique |
| images | Captures des dashboards Power BI |
| README.md | Présentation générale du portfolio |


### 6.2. Documentation du projet

La documentation du projet comprend deux livrables principaux.

#### Cahier des charges fonctionnel

- Présentation du contexte métier.
- Identification des parties prenantes.
- Définition des besoins fonctionnels.
- Référentiel des règles de gestion.
- User stories et critères d'acceptation.
- Dictionnaire des KPI.
- Matrice de traçabilité des exigences.
- Synthèse de la validation fonctionnelle.

[Consulter le cahier des charges fonctionnel (PDF)](06_Documentation/01_Cahier_des_charges.pdf)

#### Documentation technique

- Architecture et flux de données.
- Dictionnaire des données.
- Modélisation relationnelle.
- Documentation des traitements SQL et Python.
- Implémentation des règles de gestion.
- Documentation des mesures DAX.
- Cahier de tests et validation technique.
- Analyse des anomalies.
- Plan de maintenance.
- Limites et perspectives d'amélioration.

[Consulter la documentation technique (PDF)](06_Documentation/02_Documentation_Technique.pdf)



## 7. Résultats et indicateurs clés

### 7.1. Analyse des données et des missions

| Indicateur | Résultat |
|---|---:|
| Nombre de fichiers CSV sources | 8 |
| Nombre de clients | 30 |
| Nombre de fournisseurs | 50 |
| Nombre de missions | 200 |
| Nombre de cotations | 350 |
| Nombre de prestations | 1 200 |
| Budget prévisionnel des missions | 4 972 000 € HT |
| Missions en régie | 130 |
| Missions au forfait | 70 |
| Durée moyenne des missions | 202,66 jours |
| Nombre de régions | 8 |

### 7.2. Pilotage financier

| Indicateur | Résultat |
|---|---:|
| Nombre de bons de commande | 500 |
| Nombre de factures | 1 500 |
| Montant total commandé | 5,93 M€ HT |
| Montant total facturé | 5,65 M€ HT |
| Commandes en dépassement | 29 |
| Commandes sans dépassement | 471 |
| Montant total des dépassements | 20 317 € HT |
| Taux de dépassement | 5,80 % |
| Factures sans BC correspondant | 53 |
| Taux de factures sans BC | 3,53 % |
| Montant des factures sans BC | 196 610 € HT |

### 7.3. Facturation électronique

| Indicateur | Résultat |
|---|---:|
| Nombre total de rejets | 150 |
| Rejets corrigés | 68 |
| Rejets à traiter | 44 |
| Rejets en cours | 38 |
| Rejets non corrigés | 82 |
| Taux de correction | 45,33 % |
| Taux de rejets non corrigés | 54,67 % |

### 7.4. Principaux constats métier

Les analyses réalisées mettent en évidence :

- 29 bons de commande présentant un dépassement financier.
- Un montant cumulé des dépassements de 20 317 € HT.
- 53 factures sans bon de commande correspondant.
- Un montant de 196 610 € HT nécessitant une investigation métier.
- 82 rejets de facturation restant à corriger.
- Un taux de correction des rejets de 45,33 %.

Ces résultats permettent d'identifier les principaux points de vigilance et de proposer des actions d'amélioration adaptées.

## 8. Dashboard Power BI

Le rapport Power BI TECHFIN 360 est composé de trois pages complémentaires permettant d'analyser les performances financières et opérationnelles.

### 8.1. Pilotage financier

Cette page permet de suivre les engagements financiers, les montants facturés, les écarts et les dépassements des bons de commande.

![Pilotage financier](images/pilotage_financier.png)

### 8.2. Suivi des rejets

Cette page permet d'analyser les rejets de facturation électronique, leurs motifs, leurs statuts de traitement et leur répartition géographique.

![Suivi des rejets](images/suivi_rejets.png)

### 8.3. Executive Dashboard

Cette page centralise les principaux indicateurs financiers et opérationnels afin de faciliter la prise de décision.

![Executive Dashboard](images/executive_dashboard.png)

### 8.4. Fonctionnalités interactives

Le rapport Power BI intègre :

- Des cartes d'indicateurs de performance.
- Des graphiques interactifs.
- Des filtres par région et par période.
- Des interactions entre les visuels.
- Une carte géographique interactive.
- Des info-bulles cartographiques personnalisées.
- Des boutons de réinitialisation des filtres.
- Une navigation entre les pages du rapport.

## 9. Tests et validation

Une campagne de tests a été réalisée afin de vérifier la qualité des données, la cohérence des traitements, le fonctionnement du rapport Power BI ainsi que la portabilité et la reproductibilité de la solution.

### 9.1. Résultats de la campagne de tests

| Périmètre | Tests exécutés | Réussis | Échoués | Taux de réussite |
|---|---:|---:|---:|---:|
| Qualité des données | 6 | 5 | 1 | 83,33 % |
| SQL | 6 | 6 | 0 | 100 % |
| Python | 8 | 8 | 0 | 100 % |
| Power BI | 12 | 12 | 0 | 100 % |
| Portabilité | 6 | 6 | 0 | 100 % |
| **TOTAL** | **38** | **37** | **1** | **97,37 %** |

- Nombre total de tests prévus : 38.
- Nombre total de tests exécutés : 38.
- Nombre de tests réussis : 37.
- Nombre de tests échoués : 1.
- Taux d'exécution : 100 %.
- Taux de réussite global : 97,37 %.

### 9.2. Anomalie métier identifiée

La campagne de tests a permis d'identifier une anomalie d'intégrité référentielle concernant les factures sans bon de commande correspondant.

| Élément | Description |
|---|---|
| Identifiant de l'anomalie | ANO-01 |
| Test associé | TC-06 |
| Règles de gestion associées | RG-01 et RG-02 |
| Type d'anomalie | Intégrité référentielle |
| Volume concerné | 53 factures |
| Taux d'anomalie | 3,53 % |
| Montant concerné | 196 610 € HT |
| Criticité proposée | Élevée |
| Impact métier potentiel | Risque de paiement non justifié et difficulté de rapprochement financier |
| Statut | Identifiée, documentée et non corrigée |

Cette anomalie a été volontairement conservée dans les données fictives afin d'illustrer une problématique réaliste de contrôle financier et de qualité des données.

Le test TC-06 concerne une anomalie présente dans les données sources et non un dysfonctionnement des traitements développés.

### 9.3. Portabilité et reproductibilité

Les six tests de portabilité ont été exécutés avec succès.

Les contrôles réalisés concernent :

- Le déplacement du portfolio vers un nouvel emplacement.
- L'utilisation de chemins relatifs dans les scripts Python.
- L'exécution du script de rapprochement financier.
- L'exécution du script d'analyse des rejets.
- La modification du paramètre Chemin_Portfolio dans Power BI.
- L'accessibilité des sept sources de données Power BI.
- L'actualisation du rapport sans erreur.
- La conservation des résultats des KPI après déplacement.

La portabilité a été validée sur le même poste de travail.

Sur un autre ordinateur, les dépendances Python devront être installées et le paramètre Power BI adapté au nouvel emplacement. La compatibilité avec un autre environnement reste à confirmer.

## 10. Recommandations métier

À la suite des analyses réalisées, plusieurs recommandations correctives et préventives sont proposées.

### 10.1. Actions correctives

- Analyser les 53 factures sans bon de commande correspondant.
- Identifier les causes des références manquantes ou incorrectes.
- Régulariser les références après vérification des justificatifs.
- Examiner les commandes présentant des dépassements.
- Prioriser le traitement des rejets non corrigés.

### 10.2. Actions préventives

- Renforcer les contrôles de qualité des données.
- Mettre en place des contrôles de correspondance facture-commande en amont de la validation des factures.
- Mettre en place des alertes automatiques en cas d'anomalie.
- Assurer un suivi périodique des indicateurs financiers.
- Planifier l'exécution automatique des traitements Python.
- Automatiser les actualisations des tableaux de bord.
- Améliorer le suivi opérationnel des rejets.

Ces recommandations constituent des propositions d'amélioration et ne sont pas encore implémentées dans le périmètre actuel du projet.

### 10.3. Perspectives d'évolution

- Intégration de nouvelles sources de données ERP.
- Migration vers une base de données serveur.
- Automatisation des traitements Python.
- Publication des rapports dans Power BI Service.
- Mise en place de la sécurité des accès avec RLS.
- Intégration avec une plateforme de facturation électronique.
- Développement de nouveaux indicateurs financiers et opérationnels.
- Analyse prédictive des risques de rejet.

## 11. Compétences Business Analyst mobilisées

### 11.1. Compétences fonctionnelles

- Analyse et compréhension des besoins métier.
- Identification des parties prenantes.
- Définition du périmètre fonctionnel.
- Rédaction d'un cahier des charges fonctionnel.
- Formalisation des règles de gestion.
- Rédaction des user stories.
- Définition des critères d'acceptation.
- Construction d'un dictionnaire des KPI.
- Élaboration d'une matrice de traçabilité des exigences.
- Analyse des processus financiers.
- Identification et qualification des anomalies.
- Élaboration et exécution d'un cahier de tests.
- Formulation de recommandations métier.
- Rédaction de la documentation technique.

### 11.2. Compétences techniques

- SQL : requêtes, jointures, agrégations et contrôles.
- SQLite : exploitation d'une base de données relationnelle.
- Python et Pandas : traitement et analyse des données.
- Rapprochement automatisé des factures et des commandes.
- Contrôle de la qualité des données.
- Modélisation relationnelle des données.
- Power Query : importation et préparation des données.
- Power BI : conception de dashboards interactifs.
- DAX : création de mesures et d'indicateurs.
- Analyse et visualisation géographique.
- Gestion des chemins et paramètres des sources de données.
- Tests de portabilité et de reproductibilité.
- Markdown : documentation du portfolio.

### 11.3. Compétences transversales

- Analyse et résolution de problèmes.
- Esprit de synthèse.
- Rigueur méthodologique.
- Organisation et structuration des livrables.
- Communication des résultats métier.
- Aide à la prise de décision.
- Démarche d'amélioration continue.

## 12. Instructions d'exécution

### 12.1. Prérequis

Pour exploiter le projet, les outils suivants sont nécessaires :

- DB Browser for SQLite.
- Python 3.
- Bibliothèque Pandas.
- Power BI Desktop.
- Visual Studio Code (recommandé).

### 12.2. Installation des dépendances Python

Ouvrir un terminal et exécuter la commande suivante :

```bash
python -m pip install pandas
```

### 12.3. Analyse SQL

1. Ouvrir le dossier 02_SQL.
2. Ouvrir la base de données SQLite avec DB Browser for SQLite.
3. Ouvrir les scripts SQL du projet.
4. Exécuter les requêtes.
5. Consulter les résultats des analyses et des contrôles.

### 12.4. Traitements Python

Depuis la racine du portfolio, ouvrir un terminal et exécuter les commandes suivantes :

```bash
cd 03_Python
python rapprochement_factures.py
cd ../04_Facturation_Electronique
python analyse_rejets.py
```

Les scripts exploitent les données sources disponibles dans le dossier 01_Donnees.

Ils génèrent les fichiers CSV contenant les indicateurs de performance financière et de suivi des rejets.

### 12.5. Visualisation Power BI

1. Ouvrir le dossier 05_Power_BI.
2. Ouvrir le fichier TECHFIN360_Dashboard.pbix avec Power BI Desktop.
3. Accéder à Transformer les données.
4. Sélectionner Gérer les paramètres.
5. Modifier le paramètre Chemin_Portfolio en indiquant le chemin de la racine du portfolio.
6. Cliquer sur Fermer et appliquer.
7. Actualiser les données.
8. Consulter les trois pages du rapport.
9. Utiliser les filtres et les fonctionnalités interactives.

### 12.6. Limites de la solution

Le projet TECHFIN 360 présente les limites suivantes :

- Utilisation de données entièrement fictives.
- Environnement de développement local.
- Exécution et actualisation manuelles des traitements.
- Utilisation d'une base de données SQLite locale.
- Absence de gestion avancée des habilitations.
- Absence de connexion directe à un ERP.
- Absence de connexion directe à une plateforme de facturation électronique.
- Portabilité testée uniquement sur le même ordinateur.
- Solution non déployée en production.

Ces limites sont liées au caractère démonstratif du projet et constituent des axes d'évolution vers une éventuelle utilisation opérationnelle.

## 13. Conclusion

TECHFIN 360 illustre une démarche complète de Business Analysis appliquée au pilotage financier et au suivi des rejets de facturation électronique.

Le projet couvre l'ensemble du processus, depuis l'analyse des besoins métier jusqu'à la restitution des indicateurs, la validation technique et la documentation de la solution.

Il démontre la complémentarité de SQL, Python et Power BI dans la transformation des données brutes en informations exploitables pour la prise de décision.

La campagne de validation technique, composée de 38 cas de test dont 37 réussis, a permis d'obtenir un taux de réussite global de 97,37 %.

L'identification et la documentation de l'anomalie ANO-01 illustrent également l'importance du contrôle de la qualité des données et de la formulation de recommandations métier.

TECHFIN 360 constitue ainsi une démonstration des compétences fonctionnelles, techniques et analytiques mobilisées dans le cadre du métier de Business Analyst.

---

**Projet :** TECHFIN 360

**Auteur :** Soufiane Hammouali

**Rôle :** Business Analyst

**Version :** 1.0

**Date :** Décembre 2026

**Statut :** Projet finalisé

**Nature :** Projet portfolio personnel réalisé à partir de données fictives, à des fins de démonstration professionnelle.
