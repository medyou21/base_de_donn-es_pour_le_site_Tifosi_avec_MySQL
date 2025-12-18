/* =====================================================
   4. VERIFICATION DE LA BASE DE DONNEES
   Script regroupant 10 requêtes de test
=====================================================*/

/* 1. Afficher la liste des noms des focaccias par ordre alphabétique croissant */
-- But : Vérifier le tri des focaccias
SELECT nom_focaccia
FROM focaccia
ORDER BY nom_focaccia ASC;
/* Résultat attendu (ordre alphabétique) :
Américaine
Emmentalaccia
Gorgonzollaccia
Hawaienne
Mozaccia
Paysanne
Raclaccia
Tradizione
*/
/* Résultat obtenu : 
Américaine
Emmentalaccia
Gorgonzollaccia
Hawaienne
Mozaccia
Paysanne
Raclaccia
Tradizione
*/

/* 2. Afficher le nombre total d'ingrédients */
-- But : Vérifier que tous les ingrédients ont été insérés
SELECT COUNT(*) AS total_ingredients
FROM ingredient;
/* Résultat attendu : 25 */
/*  Résultat obtenu : 25: */

/* 3. Afficher le prix moyen des focaccias */
-- But : Vérifier le calcul des prix moyens
SELECT ROUND(AVG(prix),2) AS prix_moyen
FROM focaccia;
/* Résultat attendu :10.38  */
/* Résultat obtenu : 10.38  */

/* 4. Afficher la liste des boissons avec leur marque, triée par nom de boisson */
-- But : Vérifier le lien boisson / marque
SELECT b.nom, m.nom
FROM boisson b
JOIN marque m ON b.id_marque = m.id_marque
ORDER BY b.nom ASC;
/* Résultat attendu : Liste des boissons triée par nom */
/* 
Capri-sun                   Coca-cola
Coca-cola original          Coca-cola
Coca-cola zéro              Coca-cola
Eau de source               Cristalline
Fanta citron                Coca-cola
Fanta orange                Coca-cola
Lipton Peach                Pepsico
Lipton zéro citron          Pepsico
Monster energy ultra blue   Monster
Monster energy ultra gold   Monster
Pepsi                       Pepsico
Pepsi Max Zéro              Pepsico
*/

/* Résultat obtenu : Liste des boissons triée par nom */
/* 
Capri-sun                   Coca-cola
Coca-cola original          Coca-cola
Coca-cola zéro              Coca-cola
Eau de source               Cristalline
Fanta citron                Coca-cola
Fanta orange                Coca-cola
Lipton Peach                Pepsico
Lipton zéro citron          Pepsico
Monster energy ultra blue   Monster
Monster energy ultra gold   Monster
Pepsi                       Pepsico
Pepsi Max Zéro              Pepsico
*/

/* 5. Afficher la liste des ingrédients pour une Raclaccia */
-- But : Vérifier les ingrédients d'une focaccia spécifique
SELECT i.nom
FROM focaccia_ingredient fi
JOIN ingredient i ON fi.id_ingredient = i.id_ingredient
JOIN focaccia f ON fi.id_focaccia = f.id_focaccia
WHERE f.nom = 'Raclaccia';
/* Résultat attendu :
Ail
Base Tomate
Champignon
Cresson
Parmesan
Poivre
Raclette
*/
/* Résultat obtenu :
Ail
Base Tomate
Champignon
Cresson
Parmesan
Poivre
Raclette
*/


/* 6. Afficher le nom et le nombre d'ingrédients pour chaque focaccia */
-- But : Vérifier le nombre d'ingrédients par focaccia
SELECT f.nom, COUNT(fi.id_ingredient) AS nb_ingredients
FROM focaccia f
LEFT JOIN focaccia_ingredient fi ON f.id_focaccia = fi.id_focaccia
GROUP BY f.nom;
/* Résultat attendu : 

nom                     nb_ingredients
Américaine                  8
Emmentalaccia               7
Gorgonzollaccia             8
Hawaienne                   9
Mozaccia                    10
Paysanne                    12
Raclaccia                   7
Tradizione                  9
*/
/* Résultat obtenu : 

nom                     nb_ingredients
Américaine                  8
Emmentalaccia               7
Gorgonzollaccia             8
Hawaienne                   9
Mozaccia                    10
Paysanne                    12
Raclaccia                   7
Tradizione                  9
*/


/* 7. Afficher le nom de la focaccia qui a le plus d'ingrédients */
-- But : Identifier la focaccia la plus "chargée"
SELECT f.nom
FROM focaccia f
JOIN focaccia_ingredient fi ON f.id_focaccia = fi.id_focaccia
GROUP BY f.nom
ORDER BY COUNT(fi.id_ingredient) DESC
LIMIT 1;
/* Résultat attendu : Paysanne */
/* Résultat obtenu : Paysanne */

/* 8. Afficher la liste des focaccia qui contiennent de l'ail */
-- But : Vérifier la présence d'un ingrédient spécifique
SELECT DISTINCT f.nom
FROM focaccia f
JOIN focaccia_ingredient fi ON f.id_focaccia = fi.id_focaccia
JOIN ingredient i ON fi.id_ingredient = i.id_ingredient
WHERE i.nom= 'Ail';
/* Résultat attendu : 
nom

Mozaccia
Gorgonzollaccia
Raclaccia
Paysanne
*/
/* Résultat obtenu : 
nom

Mozaccia
Gorgonzollaccia
Raclaccia
Paysanne

*/

/* 9. Afficher la liste des ingrédients inutilisés */
-- But : Vérifier quels ingrédients ne sont utilisés dans aucune focaccia
SELECT i.nom
FROM ingredient i
LEFT JOIN focaccia_ingredient fi ON i.id_ingredient = fi.id_ingredient
WHERE fi.id_ingredient IS NULL;

/* Résultat attendu :


nom
Salami
Tomate cerise

*/
/* Résultat obtenu :


nom
Salami
Tomate cerise

*/


/* 10. Afficher la liste des focaccia qui n'ont pas de champignons */
-- But : Identifier les focaccias sans un ingrédient précis
SELECT f.nom
FROM focaccia f
WHERE f.id_focaccia NOT IN (
    SELECT fi.id_focaccia
    FROM focaccia_ingredient fi
    JOIN ingredient i ON fi.id_ingredient = i.id_ingredient
    WHERE i.nom = 'Champignon'
);
/* Résultat attendu : 
nom
Hawaienne
Américaine

*/
/* Résultat obtenu : 
nom
Hawaienne
Américaine

*/
