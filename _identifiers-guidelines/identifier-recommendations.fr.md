---
title: Lignes directrices sur les identifiants pérennes
layout: identifiers-guidelines-doc
nav_order: 0
nav_exclude: true
lang: fr
---

# Lignes directrices d’Artsdata à propos des identifiants pérennes

Conformément aux spécifications du RDF pour les données ouvertes et liées, chaque entité nommée (comme par exemple un événement, un lieu ou une personne), classe et propriété chargée dans le triple store d’Artsdata doit être désignée par un identifiant pérenne exprimé sous la forme d’une adresse URI ([voir cet article](https://www.artsdata.ca/fr/ressources/bien-identifie) pour en apprendre plus à propos des identifiants pérennes).

### Identifiants pérennes supportés et recommandés
Artsdata attribue ses propres identifiants pérennes (URI) aux entités nommées lorsqu’elles satisfont aux exigences minimale pour l’attribution d’identifiants. Les utilisateurs enregistrés peuvent utiliser la fonction « Réconcilier » pour créer eux-mêmes des URI pour les entités déjà chargées dans Artsdata. Ils peuvent aussi utiliser la fonction « [Réconcilier avec Wikidata]({{ base }}/reconcile-with-wikidata.html) » pour importer un enregistrement de données depuis Wikidata et lui créer une URI Artsdata. Dans les deux cas, si la réconciliation détecte un identifiant Artsdata existant pour l'entité, l'utilisateur peut lier l'identifiant Artsdata existant à l'identifiant externe, évitant ainsi de créer un doublon.

Artsdata s’appuie aussi sur des URI externes. Artsdata supporte tous les identifiants pérennes de base de connaissances ouvertes, incluant :
- Wikidata ;
- ISNI ;
- VIAF ;
- Musicbrainz.

Artsdata accepte aussi les URI locales générées par un fournisseur de données (voir plus bas).

Afin d’aider les fournisseurs de données dans l’adoption et la mise en œuvre d’identifiants pérennes, voici quelques recommandations d’identifiants pérennes selon les classes d’entités.

| Type | ID Artsdata | ID Wikidata | ISNI | URI locale |
| - | - | - | - | - |
| [schema:Person](https://schema.org/Person) | <span style="color:green">**Recommandé**</span> | <span style="color:green">**Recommandé**</span> | <span style="color:green">**Recommandé**</span> | Optionnel |
| [schema:Organization](https://schema.org/Organization)<br>[schema:PerformingGroup](https://schema.org/PerformingGroup) | <span style="color:green">**Recommandé**</span> | <span style="color:green">**Recommandé**</span> | Optionnel | Optionnel |
| [schema:Place](https://schema.org/Place)<br>[schema:CreativeWork](https://schema.org/CreativeWork)<br>[ado:LivePerformanceWork](http://kg.artsdata.ca/ontology/LivePerformanceWork) | <span style="color:green">**Recommandé**</span> | <span style="color:green">**Recommandé**</span> | Non-valide pour ce type | Optionnel |
| [schema:Event](https://schema.org/Event) | <span style="color:green">**Recommandé**</span> | Optionnel | Non-valide pour ce type | Optionnel |

L'identifiant Artsdata, l'identifiant Wikidata et l'ISNI sont des identifiants pérennes globalement uniques : ils sont destinés à référencés dans plusieurs systèmes d'informations, hors de leurs domaine web. En ce sens, on les désigne parfois d'identifiants «&nbsp;globaux&nbsp;», identifiants «&nbsp;passerelles&nbsp;» ou identifiants «&nbsp;externes&nbsp;». Dans ces lignes directrices, on les appelle _URI externes_. 

Par opposition, les identifiants « locaux » (par exemple, les clés d'une base de données relationnelle), sont destinés à être référencés à l'interne, à l'intérieur d'un système d'information local. Les identifiants locaux peuvent aussi être exprimés sous la forme d'une URI à l'intérieur du domaine web ou le système d'information est hébergé. Ces _URI locales_ peuvent être réconciliées (c.-à-d. mises en correspondance ou _matchées_) avec des _URI externes_ afin de préciser que deux URI désignent la même entité du monde réel (par exemple, une personne, un lieu ou un événement).

Dans les données structurées Schema et dans le [modèle de données Artsdata]({{ base }}), les URI locales sont la cible (c.-à-d. la valeur attendue) de la propriété `@id`, alors que les URI externes sont la cible de la propriété `sameAs`.

### Comment intégrer une URI locale à des données structurées

Voir : [Lignes directrices concernant la propriété @id et les URI locales]({{ base }}/id.fr.html)

### Comment intégrer des URI externes à des données structurées

Voir : [Lignes directrices concernant la propriété sameAs et les URI]({{ base }}/identifiers-guidelines/sameas.fr.html)

### Comment récupérer des URI d'identifiants pérennes

Voir : [Comment récupérer les URI d’identifiants pérennes]({{ base }}/identifiers-guidelines/retrieve-uri.fr.html)

### Comment entreposer des URI externes dans une base de données

À venir...

## À propos de l’identifiant Artsdata

L'identifiant Artsdata est un identifiant _globalement unique_ et _pérenne_ pouvant désigner tout concept ou toute entité nommée dans le graphe de connaissances Artsdata. Il peut notamment être assigné à des entités pour lesquelles il n'existe à l'heure actuelle aucun identifiant passerelle approprié, notamment les entités de type Event. Toute entité satisfaisant à une validation SHACL peut se voir assigner un identifiant.

L'identifiant Artsdata est aussi un identifiant _opaque_. Il est constitué d’une suite d'une lettre (la lettre «&nbsp;K&nbsp;») et de chiffres sans rapport avec le contenu de l'entité. La première série de chiffre désigne la source à partir de laquelle l'identifiant a été créé. Par exemple, les entités dont le nom débute par «&nbsp;K2&nbsp;» ont toutes été importées depuis Wikidata. La seconde série de chiffre complète la première pour désigner de façon univoque l'entité.

L'identifiant Artsdata est _déréférençable_&nbsp;: il est possible de le résoudre sur le Web afin d'accéder aux métadonnées de l'entité qu'il identifie. Selon les préférences de l'agent qui accède à la ressources, les métadonnées peuvent être représentées dans trois formats&nbsp;: HTML, JSON-LD, Turtle.

Il est possible pour des tiers de contribuer à l’assignation d’identifiants Artsdata. Les utilisateurs enregistrés peuvent notamment : 
- Utiliser la fonction « Réconcilier », depuis l’interface de visualition d'une ressource, pour assigner ou lier un identifiant à une entité déjà chargée dans Artsdata&#8239;;
- Utiliser l'application de « [Rapprochement en lot](https://kg.artsdata.ca/fr/reconcile/batch) », pour réconcilier, lier et attribuer des identifiants avec un jeu complet données&#8239;;
- Utiliser la fonction « [Réconcilier avec Wikidata](https://kg.artsdata.ca/fr/mint/wikidata) », dans l’interface d’Artsdata, pour charger une entité depuis Wikidata et lui assigner un identifiant Artsdata&#8239;;
- Utiliser l’API Mint, depuis une application tierce, pour assigner des identifiants à des entités qui ne sont pas encore chargées dans Artsdata.

<img width="500" height="270" alt="image" src="https://github.com/user-attachments/assets/a8d4054a-871c-4d45-855d-f71fac40be29" />

_La fonction « Réconcilier », dans l'interface de visualisation des ressources, permet à une personne contributrice de réconcilier une entité (c.-à-d., vérifier dans le graphe central si d'autres entités similaires existent), puis soit de créer et d'attribuer un nouvel identifiant à cette entité, soit de la lier à un identifiant Artsdata existant._

### Spécifications de l’identifiant Artsdata

- Format de l’URI : `http://kg.artsdata.ca/resource/$1`
- Format CURI : `adr:$1`
- Regex l’identifiant : `^K\d+-\d+$`
- Exemple d’URI : `http://kg.artsdata.ca/resource/K12-438`
- Note : Le format d’URI d’Artsdata n’inclut pas un protocole sécurisé “https”, comme c’est souvent le cas pour les identifiants pérennes avec négociation de contenu.
