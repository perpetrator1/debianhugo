---
title: "Debian-projectleiderverkiezing 2026"
date: 2026-05-24T07:31:46Z
draft: false
toc: true
aliases:
- /vote/2026/vote_001.nl.html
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
            <td>Zaterdag 07-03-2026 00:00:00 UTC</td>
            <td>Vrijdag 13-03-2026 23:59:59 UTC</td>
          </tr>
          <tr>
            <th>Campagneperiode:</th>
            <td>Zaterdag 14-03-2026 00:00:00 UTC</td>
            <td>Vrijdag 03-04-2026 23:59:59 UTC</td>
          </tr>
          <tr>
            <th>Stemperiode:</th>
            <td>Zaterdag 04-04-2026 00:00:00 UTC</td>
            <td>Vrijdag 17-04-2026 23:59:59 UTC</td>
          </tr>
      </table>

 

Houd er rekening mee dat de nieuwe termijn van de projectleider ingaat op 21-04-2026.

### Nominations

1. Sruthi Chandran [[srud@debian.org](mailto:srud@debian.org)] [[nominatie-e-mail](https://lists.debian.org/debian-vote/2026/03/msg00024.html)] [[programmaverklaring](platforms/srud)] 

### Data and Statistics

Zoals steeds worden ook dit jaar [statistieken](suppl_001_stats) verzameld over ontvangen stembiljetten en verzonden ontvangstbevestigingen tijdens de stemperiode. Bovendien wordt de lijst van [kiezers](vote_001_voters.txt) geregistreerd. Ook zal de [scoretabel](vote_001_tally.txt) ter inzage worden gelegd. Houd er rekening mee dat de verkiezing bij geheime stemming gebeurt, dus zal de scoretabel niet de namen van de kiezers bevatten, maar een HMAC waarmee de kiezers kunnen controleren of hun stem op de lijst met uitgebrachte stemmen staat. Voor elke kiezer wordt een sleutel gegenereerd die samen met de ontvangstbevestiging van de uitgebrachte stem wordt meegestuurd.

### Quorum

Met de huidige lijst met [stemmende ontwikkelaars](vote_001_quorum.log), hebben we:

    Huidig aantal ontwikkelaars = 1039
     Q ( sqrt(#ontwikkelaars) / 2 ) = 16.1167614612861
     K min(5, Q ) = 5
     Quorum (3 x Q ) = 48.3502843838586

### Quorum

- Optie 1 behaalde het quorum: 289 \> 48.3502843838586

### Majority Requirement

De kandidaat heeft een gewone meerderheid nodig om in aanmerking te komen.

### Majority

- Optie 1 overschrijdt de meerderheidsdrempel. 5.780 (289/50) \> 1

### Outcome

[![Grafische weergave van de resultaten](/english/vote/2026/vote_001_results.png)](vote_001_results.dot)

In de bovenstaande grafiek duiden alle roze gekleurde knooppunten erop dat de optie de meerderheidsvereiste niet heeft gehaald, het blauwe geeft de winnaar aan. Een achthoek wordt gebruikt voor de opties die niet boven de standaard uitkwamen.

- Option 1 "Sruthi Chandran"
- Option 2 "Geen van bovenstaande"

In de volgende tabel geeft het vak[rij x][kol y] weer hoeveel keer optie x verkozen werd boven optie y tijdens de stemming. Een [meer gedetailleerde uitleg over de vergelijkingsmatrix](http://en.wikipedia.org/wiki/Schwartz_method) kan helpen om de tabel te begrijpen. Om inzicht te krijgen in de Condorcet-methode, is het [Wikipedia-artikel](https://nl.wikipedia.org/wiki/Methode_Condorcet) redelijk leerzaam.

 

<table>
             <caption><strong>De vergelijkingsmatrix</strong></caption>
	     <tr>
<th> </th>
<th colspan="2">Option</th>
</tr>
              <tr>
                   <th> </th>
                   <th>    1 </th>
                   <th>    2 </th>
              </tr>
                 <tr>
                   <th>Optie 1 </th>
                   <td> </td>
                   <td>  289 </td>
                 </tr>
                 <tr>
                   <th>Optie 2 </th>
                   <td>   50 </td>
                   <td> </td>
                 </tr>
               </table>

 

Bekijken we rij 2, kolom 1, dan blijkt dat Geen van bovenstaande  
50 keer verkozen werd boven Sruthi Chandran  
  
Bekijken we rij 1, kolom 2, dan blijkt dat Sruthi Chandran  
289 keer verkozen werd boven Geen van bovenstaande.

### Paarsgewijze vergelijking

- Optie 1 verslaat Optie 2 met ( 289 - 50) = 239 stemmen.

### De Schwartz-verzameling bevat

- Optie 1 "Sruthi Chandran"

### De winnaars

- Optie 1 "Sruthi Chandran"

Debian gebruikt de Condorcet-methode bij stemmingen. Simpel gesteld kan de gewone Condorcet-methode als volgt worden uitgedrukt:   
<q>Bekijk alle mogelijke wedlopen in twee richtingen
                  tussen kandidaten. De Condorcet-winnaar, als er
                  een is, is de kandidaat die elke andere kandidaat
                  kan verslaan in een wedloop met die kandidaat in
                  de twee richtingen.</q> Het probleem is dat er bij complexe verkiezingen wel eens sprake kan zijn van een circulaire relatie waarin A B verslaat, B C verslaat en C A verslaat. De meeste variaties op Condorcet gebruiken verschillende manieren om deze onbesliste stand op te lossen. Zie [de methode van het kloonbestendig sequentieel uitrangeren in een Schwartz-verzameling](http://en.wikipedia.org/wiki/Cloneproof_Schwartz_Sequential_Dropping) voor details. De variatie die Debian gebruikt wordt beschreven in de [statuten](../../devel/constitution), meer bepaald in sectie A.5.

* * *
<address>
        <a href="mailto:secretary@debian.org">Debian-projectsecretaris</a>
      </address>
