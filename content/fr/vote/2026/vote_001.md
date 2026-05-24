---
title: "Élection du responsable du projet Debian 2026"
date: 2026-05-24T09:48:37Z
draft: false
toc: true
aliases:
- /vote/2026/vote_001.fr.html
---
- [Time Line](#timeline)
- [Nominations](#nominations)
- [Data and Statistics](#statistics)
- [Quorum](#quorum)
- [Majority Requirement](#majorityreq)
- [Outcome](#outcome)

### Time Line
 

<table>
         <tr>
           <th>Période de candidature :</th>
           <td>dimanche 7 mars 2026 00:00:00 UTC</td>
           <td>samedi 13 mars 2026 23:59:59 UTC</td>
         </tr>
         <tr>
           <th>Période de campagne :</th>
           <td>dimanche 14 mars 2026 00:00:00 UTC</td>
           <td>samedi 3 avril 2026 23:59:59 UTC</td>
         </tr>
         <tr>
           <th>Période de scrutin :</th>
           <td>dimanche 4 avril 2026 00:00:00 UTC</td>
           <td>samedi 17 avril 2026 23:59:59 UTC</td>
         </tr>
     </table>

 

Veuillez noter que le nouveau mandat du responsable du projet débutera le 21&nbsp;avril&nbsp;2026.

### Nominations

1. Sruthi Chandran [[srud@debian.org](mailto:srud@debian.org)] [[message de candidature](https://lists.debian.org/debian-vote/2026/03/msg00024.html)] 

### Data and Statistics

Cette année, comme d'habitude, des [statistiques](suppl_001_stats) sur les bulletins et les accusés de réception seront rassemblées périodiquement durant la période du scrutin. De plus, la liste des [votants](vote_001_voters.txt) sera enregistrée. La [feuille d'émargement](vote_001_tally.txt) sera également disponible. Veuillez noter que l'élection du responsable du projet se fait à bulletins secrets, la feuille d'émargement ne contiendra donc pas le nom des votants mais un HMAC qui permet aux votants de vérifier que leur vote est dans la liste. Une clef est# générée pour chaque votant, et envoyée avec l'accusé de réception de leur bulletin.

### Quorum

Avec la liste actuelle des [développeurs votants](vote_001_quorum.log), nous avons&nbsp;:

    Nombre actuel de développeurs = 1039
     Q (racine carrée(nb de développeurs) / 2 ) = 16.1167614612861
     K min(5, Q ) = 5
     Quorum (3 x Q ) = 48.3502843838586

### Quorum

- L’option&nbsp;1 a atteint le quorum: 289 \> 48.3502843838586

### Majority Requirement

Le candidat a besoin d'une majorité simple pour être élu.

### Majorité

- L'option&nbsp;1 obtient la majorité. 5.780 (289/50) \> 1

### Outcome

[![Affichage graphique des résultats](/english/vote/2026/vote_001_results.png)](vote_001_results.dot)

Dans le graphique ci-dessus, les nœuds en rose n'ont pas obtenu la majorité requise, le bleu est le gagnant. L’octogone est utilisé pour les options qui n’ont pas battu l'option par défaut.

- Option 1 "Sruthi Chandran"
- Option 2 "Aucun des précédents"

Dans le tableau suivant, la correspondance ligne[x] colonne[y] représente le nombre de suffrages où le candidat&nbsp;x est classé devant le candidat&nbsp;y. Une [explication plus détaillée de la matrice des gagnants](https://fr.wikipedia.org/wiki/M%C3%A9thode_Schulze) peut vous aider à comprendre ce tableau. Pour comprendre la méthode Condorcet, l'<ahref>entrée de Wikipédia est assez instructive.
           </ahref>

 

<table>
             <caption><strong>Grille des résultats</strong></caption>
	     <tr>
<th> </th>
<th colspan="3">Option</th>
</tr>
              <tr>
                   <th> </th>
                   <th>    1 </th>
                   <th>    2 </th>
              </tr>
                 <tr>
                   <th>Option 1 </th>
                   <td> </td>
                   <td>  289 </td>
                 </tr>
                 <tr>
                   <th>Option 2 </th>
                   <td>   50 </td>
                   <td> </td>
                 </tr>
               </table>

 

En regardant à la ligne&nbsp;2, colonne&nbsp;1, Aucun des précédents  
est classé devant Sruthi Chandran sur 50&nbsp;bulletins  
  
En regardant à la ligne&nbsp;1, colonne&nbsp;2, Sruthi Chandran  
est classé devant Aucun des précédents sur 289&nbsp;bulletins.

### Couples de défaites

- L'option&nbsp;1 bat l’option&nbsp;2 par ( 289 - 50) = 239 voix.

### Contenu de l'ensemble de Schwartz

- Option&nbsp;1 "Sruthi Chandran"

### Gagnant

- Option&nbsp;1 "Sruthi Chandran"

Debian utilise la méthode Condorcet pour les élections. De façon très simpliste, la méthode Condorcet pure pourrait s'expliquer ainsi&nbsp;:   
<q>Considérer tous les couples possibles de candidats.
                  Le gagnant selon Condorcet, s'il existe, est le
                  candidat qui bat chacun des autres candidats en duel
                  singulier.</q> Le problème est que dans des élections complexes, il pourrait y avoir des relations circulaires dans lesquels A bat B, B bat C et C bat A. La plupart des variations de la méthode Condorcet utilisent divers moyens pour résoudre ces cas. Veuillez lire la [méthode Schulze](https://fr.wikipedia.org/wiki/M%C3%A9thode_Schulze) pour de plus amples informations. La variante de Debian est expliquée dans la [constitution](../../devel/constitution), au paragraphe&nbsp;A.5

* * *
<address>
        <a href="mailto:secretary@debian.org"> Secrétaire du Projet Debian</a>
      </address>
