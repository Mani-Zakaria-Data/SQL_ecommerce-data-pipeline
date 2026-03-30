#  Pipeline de Données E-Commerce (ETL)

**Objectif :** Création d'une table unique et propre (*One Big Table - OBT*) pour faciliter le travail d'analyse de l'équipe.

**Contexte & Réalisations :**
L'objectif de ce projet est de rassembler les données de 3 tables brutes différentes en un seul tableau lisible. Mon code SQL s'occupe de :
* **Nettoyage (Data Cleansing) :** Je filtre les achats validés et je supprime les erreurs de la base de données (comme les commandes de "clients fantômes") pour avoir des résultats fiables.
* **Enrichissement :** J'ajoute aux données d'achat le temps que chaque client a passé sur notre site web.
* **Indicateurs Avancés :** Je calcule le montant total dépensé par chaque client (*Lifetime Value* -> valeur_total) et je l'affiche directement en face de chacun de ses achats.

## Concepts Techniques Utilisés
- **CTE (Common Table Expressions) :** J'utilise la commande `WITH` pour découper mon code en plusieurs petites étapes de préparation. Cela rend la logique beaucoup plus facile à lire et à modifier.
- **Jointures (INNER & LEFT JOIN) :** J'utilise `INNER JOIN` pour relier les clients à leurs achats en éliminant les lignes qui ne correspondent à rien, et `LEFT JOIN` pour ajouter le trafic web de manière souple.
- **Window Functions :** J'utilise la fonction `SUM() OVER (PARTITION BY ...)` pour calculer le total par client, tout en gardant le détail de chaque transaction visible sur mon tableau final, sans écraser les lignes.