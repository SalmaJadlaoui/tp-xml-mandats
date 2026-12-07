
# TP Pratique — Gestion des mandats avec XML, DTD, XSD et XSLT

<p align="center">
  <strong>Conception · Validation · Transformation · Présentation</strong>
</p>

---

## 1. Présentation du projet

Ce projet pratique porte sur la structuration, la validation et la transformation de documents XML à travers un exemple de gestion de mandats.

À partir d'un document XML contenant les informations de plusieurs mandats, le travail consiste à définir sa structure avec une DTD et un schéma XML (XSD), à vérifier la conformité des documents, puis à transformer les données en un rapport HTML à l'aide de XSLT.

L'objectif est de mettre en œuvre les différentes étapes du traitement d'un document XML, depuis la définition de sa structure jusqu'à la présentation des données dans une interface HTML.

## 2. Objectifs du travail pratique

Les principaux objectifs sont les suivants :

- Analyser et représenter graphiquement la structure arborescente d'un document XML.
- Définir la structure des éléments et des attributs à l'aide d'une DTD.
- Concevoir un schéma XML (XSD) en utilisant des types simples, des types complexes et des contraintes.
- Créer des documents XML conformes aux déclarations DTD et XSD.
- Valider les documents XML à l'aide d'Oxygen XML Editor.
- Réaliser une transformation XML vers HTML avec XSLT.
- Exploiter les expressions XPath pour extraire les informations et calculer les montants.
- Présenter les résultats dans un tableau HTML structuré et lisible.

## 3. Données du projet

Le document décrit trois mandats. Chaque mandat contient les informations suivantes :

- Un numéro de mandat.
- Une date.
- Un montant.
- Un état : reçu ou non reçu.
- Les informations de l'expéditeur.
- Les informations du destinataire.

Chaque personne est décrite par quatre attributs : CIN, nom, prénom et ville.

### Données utilisées

| N° du mandat | Date | Expéditeur | Destinataire | État | Montant |
|---|---|---|---|---|---:|
| 7124536 | 2007-01-01 | A123245 — slimani youssef — casa | P98654 — hassouni laila — fes | Reçu | 1000 |
| 7124537 | 2007-01-01 | M123245 — alaoui mohamed — marrakech | M92654 — alaoui imane — casa | Non reçu | 3200 |
| 7124538 | 2007-01-02 | H123222 — qasmi slim — oujda | B91154 — qasmi hassan — rabat | Reçu | 500 |

Les données présentées dans ce tableau correspondent à l'exemple fourni dans l'énoncé du travail pratique.

## 4. Représentation graphique de l'arbre XML

Le document est organisé autour d'un élément racine `rapport`, qui contient un ou plusieurs éléments `mandat`.

Chaque mandat possède quatre attributs et contient deux éléments enfants dans un ordre précis : `expediteur`, suivi de `destinataire`.

Les deux éléments de personne sont vides et portent leurs informations sous forme d'attributs XML.

### Structure arborescente

```mermaid
flowchart TD
    R["rapport"] --> M["mandat (1 à n)"]

    M --> MA["Attributs : num, date, montant, etat"]
    M --> E["expediteur"]
    M --> D["destinataire"]

    E --> EA["Attributs : cin, nom, prenom, ville"]
    D --> DA["Attributs : cin, nom, prenom, ville"]
```

Cette représentation met en évidence la hiérarchie des éléments et les attributs associés à chaque niveau du document XML.

## 5. Organisation des fichiers

Le projet est organisé de manière à séparer les documents XML, les fichiers de définition, la feuille de transformation, le résultat HTML et les captures d'écran.

| Fichier / Dossier | Description |
|---|---|
| `rapport.dtd` | Déclaration de la structure du document XML à l'aide d'une DTD. |
| `rapport.xml` | Document XML associé à la DTD pour la validation. |
| `rapport.xsd` | Schéma XML définissant la structure et les types de données. |
| `rapport2.xml` | Document XML associé au schéma XSD et utilisé comme source de transformation. |
| `rapport1.xsl` | Feuille de style XSLT permettant de transformer les données XML en HTML. |
| `rapport.html` | Résultat généré par la transformation XSLT. |
| `captures/` | Captures d'écran illustrant l'organisation du projet, la conception XSD et le résultat HTML. |

### Arborescence du projet

La capture suivante présente l'organisation des fichiers et des ressources du projet dans l'environnement de développement.

![Arborescence du projet](captures/Arborescence-projet.png)

## 6. Définition de la structure avec DTD

Une DTD externe a été créée dans le fichier `rapport.dtd` afin de définir la structure autorisée du document XML.

Elle précise notamment :

- L'élément racine `rapport`, contenant un ou plusieurs éléments `mandat`.
- La composition de chaque mandat par les éléments `expediteur` et `destinataire`, dans cet ordre.
- Le caractère vide des éléments `expediteur` et `destinataire`.
- Les attributs obligatoires de chaque mandat.
- Les attributs obligatoires des expéditeurs et des destinataires.
- Les valeurs autorisées pour l'attribut `etat`.

Les états sont définis par une énumération :

- `reçu`
- `non_reçu`

Le fichier `rapport.xml` référence la DTD externe à l'aide de la déclaration suivante :

`<!DOCTYPE rapport SYSTEM "rapport.dtd">`

Cette association permet de vérifier la conformité structurelle du document XML par rapport aux règles définies dans la DTD.

**Remarque :** dans la DTD, les attributs `date` et `montant` sont déclarés comme `CDATA`. La DTD contrôle donc leur présence et leur structure, mais ne définit pas de type spécifique permettant de vérifier qu'ils représentent effectivement une date ou une valeur numérique.

## 7. Définition du schéma XML (XSD)

Le fichier `rapport.xsd` décrit la structure du document XML de manière plus précise grâce aux types de données et aux types complexes.

Le schéma utilise trois types nommés principaux :

### 7.1. Type simple `EtatMandat`

Ce type est basé sur `xs:string` et limite l'attribut `etat` aux deux valeurs autorisées :

- `reçu`
- `non_reçu`

### 7.2. Type complexe `PersonneType`

Ce type définit les attributs communs à l'expéditeur et au destinataire :

- `cin`
- `nom`
- `prenom`
- `ville`

Ces attributs sont obligatoires.

### 7.3. Type complexe `MandatType`

Ce type définit la composition d'un mandat :

- Une séquence contenant `expediteur`, puis `destinataire`.
- L'attribut `num` de type `xs:positiveInteger`.
- L'attribut `date` de type `xs:date`.
- L'attribut `montant` de type `xs:decimal`.
- L'attribut `etat` de type `EtatMandat`.

L'élément racine `rapport` contient au moins un élément `mandat`, avec une possibilité de répétition illimitée.

### Types de données utilisés

| Type XSD | Rôle |
|---|---|
| `xs:string` | Représenter les informations textuelles. |
| `xs:positiveInteger` | Vérifier que le numéro du mandat est un entier positif. |
| `xs:date` | Définir une date au format XML Schema. |
| `xs:decimal` | Représenter un montant numérique décimal. |
| `EtatMandat` | Limiter l'état du mandat aux valeurs autorisées. |

Le fichier `rapport2.xml` référence le schéma XSD à l'aide de l'attribut :

`xsi:noNamespaceSchemaLocation="rapport.xsd"`

### Conception graphique du schéma XSD dans Oxygen XML Editor

La vue graphique permet de visualiser les types, les attributs et les relations entre les éléments définis dans le schéma.

**Vue 1 — Structure générale du schéma XSD**

![Vue 1 du schéma XSD](captures/Schema-xsd-design1.png)

**Vue 2 — Représentation complémentaire du schéma XSD**

![Vue 2 du schéma XSD](captures/Schema-xsd-design2.png)

Ces représentations facilitent la compréhension de l'organisation du schéma, notamment les types `EtatMandat`, `PersonneType` et `MandatType`, ainsi que la composition de l'élément racine `rapport`.

## 8. Validation des documents XML

La validation permet de vérifier qu'un document XML respecte les règles définies dans son fichier de déclaration.

Deux associations sont utilisées dans ce projet :

| Document XML | Fichier de validation | Objectif |
|---|---|---|
| `rapport.xml` | `rapport.dtd` | Vérification de la structure selon la DTD. |
| `rapport2.xml` | `rapport.xsd` | Vérification de la structure et des types de données selon le XSD. |

La validation peut être exécutée dans Oxygen XML Editor à partir du document XML concerné, à l'aide de la commande **Validate**.

Les deux documents utilisent volontairement des déclarations différentes afin de distinguer les deux mécanismes de validation.

## 9. Transformation XML vers HTML avec XSLT

Le fichier `rapport1.xsl` réalise la transformation du document `rapport2.xml` en une page HTML.

La feuille de style utilise XSLT 1.0 et des expressions XPath pour parcourir les éléments et extraire les informations nécessaires.

### Principales instructions utilisées

| Instruction / Fonction | Rôle dans la transformation |
|---|---|
| `xsl:template` | Définir le modèle de transformation du document. |
| `xsl:for-each` | Parcourir les éléments `mandat`. |
| `xsl:value-of` | Extraire les valeurs des attributs XML. |
| `xsl:choose` | Adapter l'affichage selon l'état du mandat. |
| `sum()` | Calculer les montants totaux. |
| `format-number()` | Afficher les montants avec deux décimales. |

### Informations affichées dans le rapport HTML

Le tableau généré comporte six colonnes :

1. **Num** : numéro du mandat.
2. **Date** : date du mandat.
3. **Expéditeur** : CIN, nom, prénom et ville.
4. **Destinataire** : CIN, nom, prénom et ville.
5. **État** : reçu ou non reçu.
6. **Montant** : montant correspondant au mandat.

La présentation HTML est complétée par des règles CSS pour améliorer la lisibilité du tableau, différencier visuellement les états et organiser les lignes de totaux.

## 10. Résultat de la transformation HTML

Le fichier `rapport.html` est le résultat de la transformation XSLT appliquée au document `rapport2.xml`.

Il présente les trois mandats, les informations complètes des expéditeurs et des destinataires, les états ainsi que les montants correspondants.

Les trois lignes de synthèse affichent :

- Le montant total de tous les mandats.
- Le montant total des mandats reçus.
- Le montant total des mandats non reçus.

### Aperçu du résultat final

![Résultat HTML du rapport des mandats](captures/resultat-html.png)

## 11. Vérification des calculs

Les montants sont calculés à partir des valeurs présentes dans le document XML.

| Indicateur | Calcul | Résultat |
|---|---:|---:|
| Total des mandats | 1000 + 3200 + 500 | **4700.00** |
| Total des mandats reçus | 1000 + 500 | **1500.00** |
| Total des mandats non reçus | 3200 | **3200.00** |

La cohérence des résultats peut être vérifiée par l'égalité suivante :

`4700.00 = 1500.00 + 3200.00`

Les résultats sont ainsi cohérents avec les états associés aux trois mandats.

## 12. Procédure d'exécution

Pour reproduire le travail dans Oxygen XML Editor :

1. Ouvrir `rapport.xml` et lancer **Validate** pour contrôler sa conformité avec `rapport.dtd`.
2. Ouvrir `rapport2.xml` et lancer **Validate** pour contrôler sa conformité avec `rapport.xsd`.
3. Configurer un scénario de transformation XML avec XSLT.
4. Sélectionner `rapport2.xml` comme document source.
5. Sélectionner `rapport1.xsl` comme feuille de style.
6. Définir `rapport.html` comme fichier de sortie.
7. Exécuter la transformation pour générer le rapport HTML.

Le fichier HTML généré peut ensuite être ouvert dans un navigateur web.

## 13. Outils et technologies utilisés

- **Oxygen XML Editor** : création, édition, validation et visualisation graphique des documents XML et XSD.
- **XML** : structuration des données relatives aux mandats.
- **DTD** : définition des règles structurelles du document XML.
- **XML Schema (XSD)** : définition des types et des contraintes de validation.
- **XSLT 1.0** : transformation des données XML en HTML.
- **XPath** : sélection et extraction des informations XML.
- **HTML5** : présentation du rapport généré.
- **CSS3** : mise en forme et amélioration de la présentation.
- **Visual Studio Code** : organisation et édition des fichiers du projet.
- **Git et GitHub** : suivi des versions et hébergement du projet.

## 14. Conclusion

Ce travail pratique a permis de mettre en œuvre les principales étapes du traitement d'un document XML.

La DTD permet de définir les règles structurelles du document, tandis que le schéma XSD apporte un contrôle plus précis grâce aux types de données et aux contraintes.

Enfin, la feuille de style XSLT permet d'extraire, de traiter et de présenter les données XML sous la forme d'un rapport HTML, avec les informations détaillées des mandats et le calcul automatique des montants.

Ce projet illustre ainsi la complémentarité de XML, DTD, XML Schema, XPath, XSLT, HTML et CSS dans un processus complet de structuration, de validation et de transformation des données.
