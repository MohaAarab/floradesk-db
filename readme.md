# FloraDesk - Base de données relationnelle

## 1. Contexte du projet

FloraDesk est une application de gestion d'inventaire destinée à une pépinière. Initialement, les données étaient stockées dans le navigateur, ce qui ne permettait pas à plusieurs utilisateurs de travailler sur les mêmes données.

L'objectif de ce projet est de concevoir et de créer une base de données relationnelle centralisée permettant de gérer les plantes, les catégories, les fournisseurs, les clients et leurs commandes.

## 2. Objectifs

- Concevoir une base de données relationnelle.
- Modéliser les entités et leurs relations à l'aide d'un ERD.
- Garantir l'intégrité et la cohérence des données.
- Gérer les plantes, les stocks, les fournisseurs et les commandes.
- Exploiter les données à travers des requêtes SQL.
- Identifier les plantes en stock critique et analyser les ventes.

## 3. Technologies et outils

| Technologie | Utilisation |
|---|---|
| MySQL | Système de gestion de base de données |
| SQL | Création et manipulation des données |
| Docker | Environnement de développement |
| phpMyAdmin | Administration de la base de données |
| dbdiagram.io | Conception du diagramme ERD |
| Git | Gestion des versions |
| GitHub | Hébergement du projet |

## 4. Diagramme ERD

Le diagramme ERD représente les entités, leurs attributs, leurs clés primaires, leurs clés étrangères et leurs relations.

![Diagramme ERD FloraDesk](docs/erd.png)

## 5. Modèle relationnel

La base de données contient sept tables : cinq tables principales et deux tables de liaison.

| Table | Description | Clé primaire | Clés étrangères |
|---|---|---|---|
| categories | Catégories des plantes | id | - |
| plants | Informations et stocks des plantes | id | category_id |
| suppliers | Informations des fournisseurs | id | - |
| clients | Informations des clients | id | - |
| orders | Commandes des clients | id | client_id |
| plant_suppliers | Association entre plantes et fournisseurs | plant_id, supplier_id | plant_id, supplier_id |
| order_items | Contenu des commandes | order_id, plant_id | order_id, plant_id |

### Relations

- **Categories - Plants (1-N)** : une catégorie peut contenir plusieurs plantes, mais une plante appartient à une seule catégorie.
- **Clients - Orders (1-N)** : un client peut passer plusieurs commandes, mais une commande appartient à un seul client.
- **Plants - Suppliers (N-N)** : un fournisseur peut fournir plusieurs plantes et une plante peut avoir plusieurs fournisseurs.
- **Orders - Plants (N-N)** : une commande contient une ou plusieurs plantes et une plante peut apparaître dans plusieurs commandes.

Les relations N-N sont représentées par les tables de liaison `plant_suppliers` et `order_items`.

## 6. Choix techniques

### Types de données

- `INT` : identifiants, stocks, quantités et seuils d'alerte.
- `VARCHAR` : noms, villes et adresses email.
- `TEXT` : numéros de téléphone, afin de conserver les zéros initiaux.
- `DECIMAL(8,2)` : prix de vente, prix d'achat et prix unitaires, afin de conserver une précision adaptée aux valeurs monétaires.
- `DATE` : dates des commandes.
- `ENUM` : limitation des statuts des commandes aux valeurs `pending`, `delivered` et `cancelled`.

### Contraintes d'intégrité

- `PRIMARY KEY` : identification unique des enregistrements.
- `FOREIGN KEY` : intégrité des relations entre les tables.
- `AUTO_INCREMENT` : génération automatique des identifiants.
- `NOT NULL` : obligation de renseigner les informations nécessaires.
- `UNIQUE` : interdiction des doublons pour les noms des catégories et les emails des clients.
- `CHECK` : vérification des prix, des stocks, des quantités et des seuils d'alerte.
- `DEFAULT` : définition des valeurs par défaut pour la date et le statut des commandes.

La clé étrangère entre `plants` et `categories` empêche également la suppression d'une catégorie encore utilisée par des plantes.

### Clés primaires composées

Les tables `plant_suppliers` et `order_items` utilisent des clés primaires composées afin d'éviter la duplication des associations.

### Conservation des prix historiques

Le prix unitaire est enregistré dans la table `order_items` afin de conserver le prix de vente au moment de la commande, même si le prix actuel de la plante change.

Les totaux des commandes et les valeurs des stocks sont calculés à travers des requêtes SQL afin d'éviter la redondance des données.

## 7. Jeu de données

Le fichier `data.sql` permet d'alimenter la base avec un jeu de données fictives destiné aux tests.

Le jeu d'essai prévoit :

| Table | Nombre d'enregistrements |
|---|---:|
| categories | 5 |
| plants | 15 |
| suppliers | 4 |
| clients | 8 |
| orders | 10 |
| plant_suppliers | 20 |
| order_items | 20 |
| **Total** | **82** |

Les données permettent notamment de tester les catégories vides, les plantes jamais commandées, les clients sans commandes, les stocks critiques et les différents prix d'achat proposés par les fournisseurs.

## 8. Requêtes SQL

Le fichier `requetes.sql` regroupe les requêtes permettant de répondre aux besoins de la gérante.

Les opérations demandées concernent :

- L'affichage des plantes et de leurs catégories.
- L'identification des stocks critiques.
- Le calcul du nombre de plantes par catégorie.
- Le calcul de la valeur du stock.
- L'identification des plantes et des clients sans commandes.
- L'affichage des détails et des totaux des commandes.
- Le calcul du chiffre d'affaires par ville.
- L'identification des plantes les plus vendues.
- La recherche des fournisseurs les moins chers.
- Le calcul des marges.
- L'identification du meilleur client.
- La création d'une vue pour les stocks critiques.
- L'ajout, la modification et la suppression des données.

## 9. Structure du projet

```
floradesk-db/
├── docs/
│   ├── erd.png
│   └── fichier source ERD
├── docker-compose.yml
├── schema.sql
├── data.sql
├── requetes.sql
└── README.md
```

## 10. Installation et utilisation

### Prérequis

- Docker
- Docker Compose
- Git

### Étape 1 : Démarrer les conteneurs

Depuis la racine du projet, exécuter :

```bash
docker compose up -d
```

Vérifier que les conteneurs sont en cours d'exécution :

```bash
docker compose ps
```

### Étape 2 : Accéder à phpMyAdmin

Ouvrir phpMyAdmin dans le navigateur :

http://localhost:8080

Se connecter avec les identifiants configurés dans le fichier `docker-compose.yml`, puis sélectionner la base de données `floradesk`.

### Étape 3 : Importer la structure

Importer le fichier `schema.sql` afin de créer les tables, les relations et les contraintes.

**Attention :** ce script supprime les anciennes tables avant de les recréer. Les données existantes seront donc supprimées.

### Étape 4 : Importer les données

Importer le fichier `data.sql` afin d'alimenter les différentes tables.

L'ordre d'exécution doit être respecté :

1. `schema.sql`
2. `data.sql`
3. `requetes.sql`

### Étape 5 : Vérifier la base de données

```sql
SHOW TABLES;
```

Les sept tables doivent apparaître.

### Étape 6 : Exécuter les requêtes

Ouvrir le fichier `requetes.sql` et exécuter les requêtes souhaitées dans l'onglet SQL de phpMyAdmin.

Les requêtes INSERT, UPDATE et DELETE doivent être testées avec attention, car elles modifient les données.

### Arrêter les conteneurs

```bash
docker compose down
```

## 11. Auteur

Projet réalisé dans le cadre de la formation en développement web à YouCode - UM6P.
