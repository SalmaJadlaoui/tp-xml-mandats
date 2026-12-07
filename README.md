
# TP Pratique — Gestion des mandats avec XML, DTD, XSD et XSLT

**Conception · Structuration · Validation · Transformation · Présentation**

---

## Sommaire

- [1. Présentation du projet](#1-présentation-du-projet)
- [2. Objectifs du TP](#2-objectifs-du-travail-pratique)
- [3. Données utilisées](#3-données-utilisées)
- [4. Structure arborescente XML](#4-structure-arborescente-xml)
- [5. Organisation des fichiers](#5-organisation-des-fichiers)
- [6. Définition de la structure avec DTD](#6-définition-de-la-structure-avec-dtd)
- [7. Conception du schéma XML (XSD)](#7-conception-du-schéma-xml-xsd)
- [8. Validation des documents XML](#8-validation-des-documents-xml)
- [9. Transformation XML vers HTML avec XSLT](#9-transformation-xml-vers-html-avec-xslt)
- [10. Résultat HTML](#10-résultat-html)
- [11. Vérification des calculs](#11-vérification-des-calculs)
- [12. Procédure d'exécution](#12-procédure-dexécution)
- [13. Technologies utilisées](#13-technologies-utilisées)
- [14. Conclusion](#14-conclusion)

---

## 1. Présentation du projet

Ce projet a été réalisé dans le cadre d'un travail pratique consacré aux technologies XML : **DTD, XML Schema (XSD) et XSLT**.

Il porte sur la gestion et la représentation de mandats à partir de documents XML contenant les informations relatives aux mandats, aux expéditeurs et aux destinataires.

Le travail consiste à définir la structure des documents XML à l'aide d'une DTD et d'un schéma XSD, à contrôler leur conformité, puis à transformer les données XML en un rapport HTML structuré à l'aide de XSLT.

Le projet met ainsi en œuvre les principales étapes du traitement d'un document XML : **structuration, définition des règles, validation et transformation des données**.

## 2. Objectifs du travail pratique

Les objectifs de ce TP sont les suivants :

- Analyser et représenter graphiquement la structure arborescente d'un document XML.
- Définir la structure des éléments et des attributs à l'aide d'une DTD.
- Concevoir un schéma XML (XSD) en utilisant des types simples, des types complexes et des contraintes.
- Créer des documents XML conformes aux déclarations DTD et XSD.
- Vérifier la validité des documents XML avec Oxygen XML Editor.
- Transformer les données XML en un document HTML à l'aide de XSLT.
- Utiliser XPath pour sélectionner et extraire les informations nécessaires.
- Calculer les montants des mandats selon leur état.
- Présenter les résultats dans un tableau HTML clair et organisé.

## 3. Données utilisées

Le document décrit trois mandats. Chaque mandat est caractérisé par :

- Un numéro de mandat.
- Une date.
- Un montant.
- Un état : reçu ou non reçu.
- Un expéditeur.
- Un destinataire.

Chaque expéditeur et chaque destinataire est décrit par quatre attributs : **CIN, nom, prénom et ville**.

### Tableau récapitulatif des données

| N° du mandat | Date | Expéditeur | Destinataire | État | Montant |
|---|---|---|---|---|---:|
| 7124536 | 2007-01-01 | A123245 — slimani youssef — casa | P98654 — hassouni laila — fes | Reçu | 1000 |
| 7124537 | 2007-01-01 | M123245 — alaoui mohamed — marrakech | M92654 — alaoui imane — casa | Non reçu | 3200 |
| 7124538 | 2007-01-02 | H123222 — qasmi slim — oujda | B91154 — qasmi hassan — rabat | Reçu | 500 |

Les données utilisées correspondent à l'exemple fourni dans l'énoncé du travail pratique.

## 4. Structure arborescente XML

La structure du document repose sur un élément racine nommé `rapport`, contenant un ou plusieurs éléments `mandat`.

Chaque élément `mandat` possède quatre attributs :

- `num` : numéro du mandat.
- `date` : date du mandat.
- `montant` : montant du mandat.
- `etat` : état du mandat.

Il contient également deux éléments enfants, dans cet ordre :

1. `expediteur`
2. `destinataire`

Chaque élément `expediteur` et `destinataire` est un élément vide dont les informations sont représentées sous forme d'attributs : `cin`, `nom`, `prenom` et `ville`.

### Représentation graphique de la structure XML

```mermaid
flowchart TD
    R["rapport"] --> M["mandat (1 à n)"]
    M --> MA["Attributs : num, date, montant, etat"]
    M --> E["expediteur (EMPTY)"]
    M --> D["destinataire (EMPTY)"]
    E --> EA["Attributs : cin, nom, prenom, ville"]
    D --> DA["Attributs : cin, nom, prenom, ville"]
```

Cette représentation illustre la hiérarchie des éléments et les attributs associés à chaque niveau du document XML.

## 5. Organisation des fichiers

Le projet est organisé de manière à séparer les documents XML, les fichiers de définition, la feuille de transformation, le résultat HTML et les captures d'écran.

| Fichier / Dossier | Description |
|---|---|
| `rapport.dtd` | Définition de la structure du document XML à l'aide d'une DTD. |
| `rapport.xml` | Document XML associé à la DTD pour la validation. |
| `rapport.xsd` | Schéma XML définissant la structure et les types de données. |
| `rapport2.xml` | Document XML associé au schéma XSD et utilisé comme source de transformation. |
| `rapport1.xsl` | Feuille de style XSLT permettant de transformer les données XML en HTML. |
| `rapport.html` | Résultat HTML généré à partir du document XML. |
| `captures/` | Captures d'écran présentant l'organisation du projet, la conception du schéma XSD et le résultat HTML. |

### Arborescence du projet

La capture suivante présente l'organisation des fichiers et des ressources du projet dans Visual Studio Code.

![Arborescence du projet](captures/Arborescence-projet.png)

## 6. Définition de la structure avec DTD

Une DTD externe a été créée dans le fichier `rapport.dtd` afin de définir la structure autorisée du document XML.

Elle définit notamment :

- L'élément racine `rapport`, contenant un ou plusieurs éléments `mandat`.
- La composition de chaque mandat par les éléments `expediteur` et `destinataire`, dans cet ordre.
- Le caractère vide des éléments `expediteur` et `destinataire`.
- Les attributs associés aux mandats.
- Les attributs associés aux expéditeurs et aux destinataires.
- Les valeurs autorisées pour l'attribut `etat`.

Les deux valeurs possibles de l'état sont :

- `reçu`
- `non_reçu`

Le fichier `rapport.xml` référence la DTD externe à l'aide de la déclaration suivante :

```xml
<!DOCTYPE rapport SYSTEM "rapport.dtd">
```

Cette association permet de vérifier la conformité structurelle du document XML par rapport aux règles définies dans la DTD.

**Remarque :** les attributs `date` et `montant` sont déclarés comme `CDATA` dans la DTD. La DTD contrôle leur déclaration et leur présence selon les règles définies, mais ne leur associe pas de type spécifique de date ou de nombre.

## 7. Conception du schéma XML (XSD)

Le fichier `rapport.xsd` définit la structure du document XML de manière plus précise grâce aux types de données et aux types complexes.

Le schéma repose sur trois types nommés principaux.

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

Ce type décrit la structure d'un mandat. Il contient :

- Une séquence composée de `expediteur`, puis `destinataire`.
- L'attribut `num` de type `xs:positiveInteger`.
- L'attribut `date` de type `xs:date`.
- L'attribut `montant` de type `xs:decimal`.
- L'attribut `etat` de type `EtatMandat`.

L'élément racine `rapport` contient au moins un élément `mandat`, avec une possibilité de répétition illimitée.

### Types de données utilisés

| Type XSD | Rôle |
|---|---|
| `xs:string` | Représenter les informations textuelles. |
| `xs:positiveInteger` | Représenter un numéro de mandat entier et positif. |
| `xs:date` | Définir la date du mandat selon le format XML Schema. |
| `xs:decimal` | Représenter le montant du mandat. |
| `EtatMandat` | Limiter l'état du mandat aux valeurs autorisées. |

Le fichier `rapport2.xml` référence le schéma XSD à l'aide de l'attribut suivant :

```xml
xsi:noNamespaceSchemaLocation="rapport.xsd"
```

### Conception graphique du schéma XSD dans Oxygen XML Editor

La vue graphique d'Oxygen XML Editor permet de visualiser les types, les attributs, les éléments et les relations entre les composants du schéma.

**Vue 1 — Structure générale du schéma XSD**

![Conception du schéma XSD - Vue 1](captures/Schema-xsd-design1.png)

**Vue 2 — Détails complémentaires du schéma XSD**

![Conception du schéma XSD - Vue 2](captures/Schema-xsd-design2.png)

Ces deux vues illustrent notamment l'organisation des types `EtatMandat`, `PersonneType` et `MandatType`, ainsi que la structure de l'élément racine `rapport`.

## 8. Validation des documents XML

La validation permet de vérifier qu'un document XML respecte les règles définies dans son fichier de déclaration.

Deux associations sont utilisées dans ce projet :

| Document XML | Fichier de validation | Objectif |
|---|---|---|
| `rapport.xml` | `rapport.dtd` | Vérifier la conformité structurelle selon la DTD. |
| `rapport2.xml` | `rapport.xsd` | Vérifier la structure et les types de données selon le XSD. |

Le document `rapport.xml` référence la DTD à l'aide de `DOCTYPE`.

Le document `rapport2.xml` référence le schéma XSD à l'aide de `xsi:noNamespaceSchemaLocation`.

La validation peut être exécutée dans Oxygen XML Editor à partir du document XML concerné, en utilisant la commande **Validate**.

Cette organisation permet de distinguer les deux mécanismes de validation étudiés dans le TP.

## 9. Transformation XML vers HTML avec XSLT

Le fichier `rapport1.xsl` permet de transformer le document `rapport2.xml` en une page HTML.

La feuille de style utilise XSLT 1.0 et des expressions XPath pour parcourir les éléments XML, sélectionner les informations et générer le tableau HTML.

### Principales instructions et fonctions utilisées

| Instruction / Fonction | Rôle |
|---|---|
| `xsl:template` | Définir le modèle de transformation du document. |
| `xsl:for-each` | Parcourir les éléments `mandat`. |
| `xsl:value-of` | Extraire les valeurs des attributs XML. |
| `xsl:choose` | Adapter l'affichage selon l'état du mandat. |
| `sum()` | Calculer les montants totaux. |
| `format-number()` | Formater les montants avec deux décimales. |

### Informations présentées dans le rapport

Le tableau HTML comporte six colonnes :

1. **Num** : numéro du mandat.
2. **Date** : date du mandat.
3. **Expéditeur** : CIN, nom, prénom et ville.
4. **Destinataire** : CIN, nom, prénom et ville.
5. **État** : état du mandat, reçu ou non reçu.
6. **Montant** : montant correspondant au mandat.

Les informations des expéditeurs et des destinataires sont présentées séparément afin de faciliter la lecture des données.

La présentation est complétée par des règles CSS permettant notamment de différencier les états des mandats, de structurer le tableau et d'améliorer sa lisibilité.

## 10. Résultat de la transformation HTML

Le fichier `rapport.html` représente le résultat de la transformation XSLT appliquée au document `rapport2.xml`.

Le rapport présente les trois mandats ainsi que les informations détaillées de chaque expéditeur et destinataire :

- CIN.
- Nom.
- Prénom.
- Ville.

Il affiche également l'état et le montant de chaque mandat, suivis de trois lignes récapitulatives.

### Aperçu du résultat final

![Résultat HTML du rapport des mandats](captures/resultat-html.png)

## 11. Vérification des calculs

Les montants sont calculés à partir des données présentes dans le document XML.

| Indicateur | Calcul | Résultat |
|---|---:|---:|
| Total des mandats | 1000 + 3200 + 500 | **4700.00** |
| Total des mandats reçus | 1000 + 500 | **1500.00** |
| Total des mandats non reçus | 3200 | **3200.00** |

La cohérence des résultats est vérifiée par l'égalité suivante :

```text
4700.00 = 1500.00 + 3200.00
```

Le montant total des mandats correspond donc à la somme des mandats reçus et des mandats non reçus.

## 12. Procédure d'exécution

Pour reproduire les différentes étapes du travail dans Oxygen XML Editor :

1. Ouvrir `rapport.xml`.
2. Vérifier son association avec `rapport.dtd`.
3. Exécuter la commande **Validate** pour contrôler sa conformité à la DTD.
4. Ouvrir `rapport2.xml`.
5. Vérifier son association avec `rapport.xsd`.
6. Exécuter la commande **Validate** pour contrôler sa conformité au schéma XSD.
7. Configurer un scénario de transformation XML avec XSLT.
8. Sélectionner `rapport2.xml` comme document source.
9. Sélectionner `rapport1.xsl` comme feuille de style.
10. Définir `rapport.html` comme fichier de sortie.
11. Exécuter la transformation pour générer le rapport HTML.

Le fichier `rapport.html` peut ensuite être consulté dans un navigateur web.

## 13. Technologies et outils utilisés

- **XML** : structuration des données relatives aux mandats.
- **DTD** : définition des règles structurelles du document XML.
- **XML Schema (XSD)** : définition des types de données et des contraintes.
- **XSLT 1.0** : transformation des données XML en HTML.
- **XPath** : sélection et extraction des informations XML.
- **HTML5** : présentation du rapport généré.
- **CSS3** : mise en forme et amélioration de la lisibilité.
- **Oxygen XML Editor 28.1** : création, édition, validation et visualisation graphique des documents XML et XSD.
- **Visual Studio Code** : organisation et édition des fichiers du projet.
- **Git et GitHub** : gestion des versions et hébergement du projet.

## 14. Conclusion

Ce travail pratique a permis de mettre en œuvre les principales étapes du traitement d'un document XML à travers un exemple de gestion de mandats.

La DTD permet de définir les règles structurelles du document, tandis que le schéma XSD apporte une définition plus précise grâce aux types de données et aux contraintes.

La transformation XSLT permet ensuite d'extraire et de traiter les informations XML afin de produire un rapport HTML structuré, contenant les données détaillées des expéditeurs et des destinataires ainsi que les calculs des montants.

Ce projet illustre ainsi la complémentarité de XML, DTD, XML Schema, XPath, XSLT, HTML et CSS dans un processus complet de structuration, de validation et de transformation des données.
