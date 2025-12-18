# Base de données Tifosi

Projet de conception d’une base de données MySQL pour le restaurant
Le Tifosi (Street-Food italien).

## Contenu du dépôt
- Modele MCD du base de données /docs
- Ressource de données sous format .xlsx et .CSV /ressources
- Screenshots des opération sur Mysql /screenshot
- Script de création du schéma de la base de données /sql
- Script d’insertion des données de test /sql
- Script de requêtes de vérification /sql

## Base de données
- Nom : tifosi
- SGBD : MySQL

# Projet Focaccia & Boissons

## Description
Ce projet consiste en la création et la gestion d'une base de données MySQL pour un **restaurant spécialisé dans les focaccias et les boissons**.  
Il permet de gérer :
- Les **focaccias** et leurs ingrédients,
- Les **boissons** et leurs marques,
- Les relations entre focaccias et ingrédients avec les quantités correspondantes.

Le projet inclut également un **script de vérification** pour tester la base de données avec des requêtes SQL représentatives.

---

## Structure de la base de données

### Tables principales
1. **marque**
   - `id_marque` : Identifiant unique de la marque (PK)
   - `nom` : Nom de la marque

2. **ingredient**
   - `id_ingredient` : Identifiant unique de l’ingrédient (PK)
   - `nom` : Nom de l’ingrédient

3. **focaccia**
   - `id_focaccia` : Identifiant unique de la focaccia (PK)
   - `nom` : Nom de la focaccia
   - `prix` : Prix en euros

4. **focaccia_ingredient**
   - `id_focaccia` : Identifiant de la focaccia (FK)
   - `id_ingredient` : Identifiant de l’ingrédient (FK)
   - `quantite` : Quantité de l’ingrédient en grammes

5. **boisson**
   - `id_boisson` : Identifiant unique de la boisson (PK)
   - `nom` : Nom de la boisson
   - `id_marque` : Référence à la marque (FK)
   - `prix` : Prix en euros

---

## Scripts fournis

- **create_schema.sql** : Script de création de la base de données et de toutes les tables.
- **insertion.sql** : Script d’insertion des données pour toutes les tables et insérer les relations entre focaccias et ingrédients avec les quantités.
- **requetes.sql** : Script regroupant 10 requêtes de test pour vérifier la base de données.

---

## Requêtes de vérification incluses

1. Liste des noms de focaccias par ordre alphabétique.  
2. Nombre total d’ingrédients.  
3. Prix moyen des focaccias.  
4. Liste des boissons avec leur marque, triée par nom.  
5. Liste des ingrédients pour une focaccia spécifique (ex: Raclaccia).  
6. Nom et nombre d’ingrédients pour chaque focaccia.  
7. Nom de la focaccia qui a le plus d’ingrédients.  
8. Liste des focaccias contenant un ingrédient précis (ex: Ail).  
9. Liste des ingrédients inutilisés.  
10. Liste des focaccias sans un ingrédient spécifique (ex: Champignon).  

---

## Installation et utilisation

1. **Cloner le dépôt** :  
```bash
git clone <URL_DU_DEPOT>
