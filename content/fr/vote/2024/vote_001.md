---
title: "Élection du responsable du projet Debian 2024"
date: 2026-05-24T09:48:30Z
draft: false
toc: true
aliases:
- /vote/2024/vote_001.fr.html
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
           <td>samedi 9 mars 2024 00:00:00 UTC</td>
           <td>vendredi 15 mars 2024 23:59:59 UTC</td>
         </tr>
         <tr>
           <th>Période de campagne :</th>
           <td>samedi 16 mars 2024 00:00:00 UTC</td>
           <td>vendredi 5 avril 2024 23:59:59 UTC</td>
         </tr>
         <tr>
           <th>Période de scrutin :</th>
           <td>samedi 6 avril 2024 00:00:00 UTC</td>
           <td>vendredi 19 avril 2024 23:59:59 UTC</td>
         </tr>
     </table>

 

Veuillez noter que le nouveau mandat du responsable du projet débutera le 21&nbsp;avril&nbsp;2024.

### Nominations

1. Andreas Tille [[tille@debian.org](mailto:tille@debian.org)] [[message de candidature](https://lists.debian.org/debian-vote/2024/03/msg00002.html)] [[programme](platforms/tille)] 
2. Sruthi Chandran [[srud@debian.org](mailto:srud@debian.org)] [[message de candidature](https://lists.debian.org/debian-vote/2024/03/msg00005.html)] [[programme](platforms/srud)] 

Les bulletins, quand ils sont prêts, peuvent être demandés en envoyant un courrier électronique signé à [ballot@vote.debian.org](mailto:ballot@vote.debian.org) avec pour sujet leader2024.

### Data and Statistics

Cette année, comme d'habitude, des [statistiques](suppl_001_stats) sur les bulletins et les accusés de réception seront rassemblées périodiquement durant la période du scrutin. De plus, la liste des [votants](vote_001_voters.txt) sera enregistrée. La [feuille d'émargement](vote_001_tally.txt) sera également disponible. Veuillez noter que l'élection du responsable du projet se fait à bulletins secrets, la feuille d'émargement ne contiendra donc pas le nom des votants mais un HMAC qui permet aux votants de vérifier que leur vote est dans la liste. Une clef est générée pour chaque votant, et envoyée avec l'accusé de réception de leur bulletin.

### Quorum

Avec la liste actuelle des [développeurs votants](vote_001_quorum.log), nous avons&nbsp;:

    Nombre actuel de développeurs = 1010
     Q (racine carrée(nb de développeurs) / 2 ) = 15.8902485820707
     K min(5, Q ) = 5
     Quorum (3 x Q ) = 47.6707457462121

### Quorum

- L’option&nbsp;1 a atteint le quorum: 293 \> 47.6707457462121
- L’option&nbsp;2 a atteint le quorum: 280 \> 47.6707457462121

### Majority Requirement

Le candidat a besoin d'une majorité simple pour être élu.

### Majorité

- L'option&nbsp;1 obtient la majorité. 4.578 (293/64) \> 1
- L'option&nbsp;2 obtient la majorité. 4.242 (280/66) \> 1

### Outcome

[![Affichage graphique des résultats](/english/vote/2024/vote_001_results.png)](vote_001_results.dot)

Dans le graphique ci-dessus, les nœuds en rose n'ont pas obtenu la majorité requise, le bleu est le gagnant. L’octogone est utilisé pour les options qui n’ont pas battu l'option par défaut.

- Option 1 "Andreas Tille"
- Option 2 "Sruthi Chandran"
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
                   <th>    3 </th>
              </tr>
                 <tr>
                   <th>Option 1 </th>
                   <td> </td>
                   <td>  201 </td>
                   <td>  293 </td>
                 </tr>
                 <tr>
                   <th>Option 2 </th>
                   <td>  135 </td>
                   <td> </td>
                   <td>  280 </td>
                 </tr>
                 <tr>
                   <th>Option 3 </th>
                   <td>   64 </td>
                   <td>   66 </td>
                   <td> </td>
                 </tr>
               </table>

 

En regardant à la ligne&nbsp;2, colonne&nbsp;1, Sruthi Chandran  
est classé devant Andreas Tille sur 135&nbsp;bulletins  
  
En regardant à la ligne&nbsp;1, colonne&nbsp;2, Andreas Tille  
est classé devant Sruthi Chandran sur 201&nbsp;bulletins.

### Couples de défaites

- L'option&nbsp;1 bat l’option&nbsp;2 par ( 201 - 135) = 66 voix.
- L'option&nbsp;1 bat l’option&nbsp;3 par ( 293 - 64) = 229 voix.
- L'option&nbsp;2 bat l’option&nbsp;3 par ( 280 - 66) = 214 voix.

### Contenu de l'ensemble de Schwartz

- Option&nbsp;1 "Andreas Tille"

### Gagnant

- Option&nbsp;1 "Andreas Tille"

Debian utilise la méthode Condorcet pour les élections. De façon très simpliste, la méthode Condorcet pure pourrait s'expliquer ainsi&nbsp;:   
<q>Considérer tous les couples possibles de candidats.
                  Le gagnant selon Condorcet, s'il existe, est le
                  candidat qui bat chacun des autres candidats en duel
                  singulier.</q> Le problème est que dans des élections complexes, il pourrait y avoir des relations circulaires dans lesquels A bat B, B bat C et C bat A. La plupart des variations de la méthode Condorcet utilisent divers moyens pour résoudre ces cas. Veuillez lire la [méthode Schulze](https://fr.wikipedia.org/wiki/M%C3%A9thode_Schulze) pour de plus amples informations. La variante de Debian est expliquée dans la [constitution](../../devel/constitution), au paragraphe&nbsp;A.5

* * *
<address>
        <a href="mailto:secretary@debian.org"> Secrétaire du Projet Debian</a>
      </address>
