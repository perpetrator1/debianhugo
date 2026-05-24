---
title: "Debian-projectleiderverkiezing 2024"
date: 2026-05-24T07:31:37Z
draft: false
toc: true
aliases:
- /vote/2024/vote_001.nl.html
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
            <th>Nominatieperiode:</th>
            <td>Zaterdag 09-03-2024 00:00:00 UTC</td>
            <td>Vrijdag 15-03-2024 23:59:59 UTC</td>
          </tr>
          <tr>
            <th>Campagneperiode:</th>
            <td>Zaterdag 16-03-2024 00:00:00 UTC</td>
            <td>Vrijdag 05-04-2024 23:59:59 UTC</td>
          </tr>
          <tr>
            <th>Stemperiode:</th>
            <td>Zaterdag 06-04-2024 00:00:00 UTC</td>
            <td>Vrijdag 19-04-2024 23:59:59 UTC</td>
          </tr>
      </table>

 

Houd er rekening mee dat de nieuwe termijn van de projectleider ingaat op 21-04-2024.

### Nominations

1. Andreas Tille [[tille@debian.org](mailto:tille@debian.org)] [[kandidaatstellingsmail](https://lists.debian.org/debian-vote/2024/03/msg00002.html)] [[programmaverklaring](platforms/tille)] 
2. Sruthi Chandran [[srud@debian.org](mailto:srud@debian.org)] [[kandidaatstellingsmail](https://lists.debian.org/debian-vote/2024/03/msg00005.html)] [[programmaverklaring](platforms/srud)] 

Als het stembiljet klaar is, kan het per e-mail worden aangevraagd door een ondertekende e-mail te sturen naar [ballot@vote.debian.org](mailto:ballot@vote.debian.org) met als onderwerp leader2024.

### Data and Statistics

Zoals steeds zullen ook dit jaar [statistieken](suppl_001_stats) worden verzameld over de ontvangen stembiljetten en zullen periodiek ontvangstbevestigingen worden verstuurd tijdens de stemperiode. Bovendien wordt de lijst van [kiezers](vote_001_voters.txt) geregistreerd. Ook zal de [scoretabel](vote_001_tally.txt) ter inzage worden gelegd. Houd er rekening mee dat de projectleider bij geheime stemming verkozen wordt, dus zal de scoretabel niet de namen van de kiezers bevatten, maar een HMAC waarmee de kiezers kunnen controleren of hun stem op de lijst met uitgebrachte stemmen staat. Voor elke kiezer wordt een sleutel gegenereerd die samen met de ontvangstbevestiging van de uitgebrachte stem wordt meegestuurd.

### Quorum

Met de huidige lijst met [ontwikkelaaars die stemgerechtigd zijn](vote_001_quorum.log), hebben we:

    Huidig aantal ontwikkelaars = 1010
     Q ( wortel(#ontwikkelaars) / 2 ) = 15.8902485820707
     K min(5, Q ) = 5
     Quorum (3 x Q ) = 47.6707457462121

### Quorum

- Optie1 behaalde het quorum: 293 \> 47.6707457462121
- Optie2 behaalde het quorum: 280 \> 47.6707457462121

### Majority Requirement

De kandidaten moeten een gewone meerderheid behalen om verkozen te zijn.

### Meerderheid

- Optie 1 behaalt een meerderheid. 4.578 (293/64) \> 1
- Optie 2 behaalt een meerderheid. 4.242 (280/66) \> 1

### Outcome

[![Grafische weergave van de resultaten](/english/vote/2024/vote_001_results.png)](vote_001_results.dot)

In de bovenstaande grafiek duiden alle roze gekleurde knooppunten erop dat de optie de meerderheid niet heeft gehaald, het blauwe geeft de winnaar aan. Een achthoek wordt gebruikt voor de opties die de standaard niet haalden.

- Optie 1 "Andreas Tille"
- Optie 2 "Sruthi Chandran"
- Optie 3 "Geen van bovenstaande"

In de volgende tabel geeft het vak[rij x][kol y] weer hoeveel keer optie x verkozen werd boven optie y tijdens de stemming. Een [meer gedetailleerde uitleg over de vergelijkingsmatrix](http://en.wikipedia.org/wiki/Schwartz_method) kan helpen om de tabel te begrijpen. Om inzicht te krijgen in de Condorcet-methode, is het [Wikipedia-artikel](https://nl.wikipedia.org/wiki/Methode_Condorcet) redelijk leerzaam.

 

<table>
             <caption><strong>De vergelijkingsmatrix</strong></caption>
	     <tr>
<th> </th>
<th colspan="3">Optie</th>
</tr>
              <tr>
                   <th> </th>
                   <th>    1 </th>
                   <th>    2 </th>
                   <th>    3 </th>
              </tr>
                 <tr>
                   <th> Optie 1 </th>
                   <td> </td>
                   <td>  201 </td>
                   <td>  293 </td>
                 </tr>
                 <tr>
                   <th> Optie 2 </th>
                   <td>  135 </td>
                   <td> </td>
                   <td>  280 </td>
                 </tr>
                 <tr>
                   <th> Optie 3 </th>
                   <td>   64 </td>
                   <td>   66 </td>
                   <td> </td>
                 </tr>
               </table>

 

Bekijken we rij 2, kolom 1, dan blijkt dat Sruthi Chandran  
135 keer verkozen werd boven Andreas Tille  
  
Bekijken we rij 1, kolom 2, dan blijkt dat Andreas Tille  
201 keer verkozen werd boven Sruthi Chandran.

### Paarsgewijze vergelijking

- Optie 1 verslaat optie 2 met ( 201 - 135) = 66 stemmen.
- Optie 1 verslaat optie 3 met ( 293 - 64) = 229 stemmen.
- Optie 2 verslaat optie 3 met ( 280 - 66) = 214 stemmen.

### De Schwartz-verzameling bevat

- Optie 1 "Andreas Tille"

### De winnaars

- Optie 1 "Andreas Tille"

Debian gebruikt de Condorcet-methode bij stemmingen. Simpel gesteld kan de gewone Condorcet-methode als volgt worden uitgedrukt:   
<q>Bekijk alle mogelijke wedlopen in twee richtingen tussen
               kandidaten. De Condorcet-winnaar, als er een is, is de kandidaat
               die elke andere kandidaat kan verslaan in een wedloop
               met die kandidaat in de twee richtingen.</q> Het probleem is dat er bij complexe verkiezingen wel eens sprake kan zijn van een circulaire relatie waarin A B verslaat, B C verslaat en C A verslaat. De meeste variaties op Condorcet gebruiken verschillende manieren om deze onbesliste stand op te lossen. Zie [de methode van het kloonbestendig sequentieel uitrangeren in een Schwartz-verzameling](http://en.wikipedia.org/wiki/Cloneproof_Schwartz_Sequential_Dropping) voor details. De variatie die Debian gebruikt wordt beschreven in de [statuten](../../devel/constitution), meer bepaald in sectie A.5.

* * *
<address>
        <a href="mailto:secretary@debian.org">Debian-projectsecretaris</a>
      </address>
