---
title: "Debian-projectleiderverkiezing 2025"
date: 2026-05-24T07:31:42Z
draft: false
toc: true
aliases:
- /vote/2025/vote_001.nl.html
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
            <td>Zondag 09-03-2025 00:00:00 UTC</td>
            <td>Zaterdag 15-03-2025 23:59:59 UTC</td>
          </tr>
          <tr>
            <th>Campagneperiode:</th>
            <td>Zondag 16-03-2025 00:00:00 UTC</td>
            <td>Zaterdag 05-04-2025 23:59:59 UTC</td>
          </tr>
          <tr>
            <th>Stemperiode:</th>
            <td>Zondag 06-04-2025 00:00:00 UTC</td>
            <td>Zaterdag 19-04-2025 23:59:59 UTC</td>
          </tr>
      </table>

 

Houd er rekening mee dat de nieuwe termijn van de projectleider ingaat op 21-04-2025.

### Nominations

1. Gianfranco Costamagna [[locutusofborg@debian.org](mailto:locutusofborg@debian.org)] [[nominatie-e-mail](https://lists.debian.org/debian-vote/2025/03/msg00007.html)] [[programmaverklaring](platforms/locutusofborg)] 
2. Julian Andres Klode [[jak@debian.org](mailto:jak@debian.org)] [[nominatie-e-mail](https://lists.debian.org/debian-vote/2025/03/msg00002.html)] [[programmaverklaring](platforms/jak)] 
3. Andreas Tille [[tille@debian.org](mailto:tille@debian.org)] [[nominatie-e-mail](https://lists.debian.org/debian-vote/2025/03/msg00003.html)] [[programmaverklaring](platforms/tille)] 
4. Sruthi Chandran [[srud@debian.org](mailto:srud@debian.org)] [[nominatie-e-mail](https://lists.debian.org/debian-vote/2025/03/msg00004.html)] [[programmaverklaring](platforms/srud)] 

Als het stembiljet klaar is, kan het per e-mail worden aangevraagd door een ondertekende e-mail te sturen naar [ballot@vote.debian.org](mailto:ballot@vote.debian.org) met als onderwerp leader2025.

### Data and Statistics

Zoals steeds worden ook dit jaar [statistieken](suppl_001_stats) verzameld over ontvangen stembiljetten en verzonden ontvangstbevestigingen tijdens de stemperiode. Bovendien wordt de lijst van [kiezers](vote_001_voters.txt) geregistreerd. Ook zal de [scoretabel](vote_001_tally.txt) ter inzage worden gelegd. Houd er rekening mee dat de projectleider bij geheime stemming verkozen wordt, dus zal de scoretabel niet de namen van de kiezers bevatten, maar een HMAC waarmee de kiezers kunnen controleren of hun stem op de lijst met uitgebrachte stemmen staat. Voor elke kiezer wordt een sleutel gegenereerd die samen met de ontvangstbevestiging van de uitgebrachte stem wordt meegestuurd.

### Quorum

Met de huidige lijst met [stemgerechtigde ontwikkelaars](vote_001_quorum.log), hebben we:

    Huidig aantal ontwikkelaars = 1030
     Q ( sqrt(#ontwikkelaars) / 2 ) = 16.0468065358812
     K min(5, Q ) = 5
     Quorum (3 x Q ) = 48.1404196076436
    ### Quorum

- Optie 1 behaalde het quorum: 273 \> 48.1404196076436
- Optie 2 behaalde het quorum: 264 \> 48.1404196076436
- Optie 3 behaalde het quorum: 318 \> 48.1404196076436
- Optie 4 behaalde het quorum: 225 \> 48.1404196076436

### Majority Requirement

De kandidaten hebben een gewone meerderheid nodig om in aanmerking te komen.

### Meerderheid

- Optie 1 slaagt voor de meerderheid. 3.900 (273/70) \> 1
- Optie 2 slaagt voor de meerderheid. 3.259 (264/81) \> 1
- Optie 3 slaagt voor de meerderheid. 8.154 (318/39) \> 1
- Optie 4 slaagt voor de meerderheid. 2.009 (225/112) \> 1

### Outcome

[![Grafische weergave van de resultaten](/english/vote/2025/vote_001_results.png)](vote_001_results.dot)

In de bovenstaande grafiek duiden alle roze gekleurde knooppunten erop dat de optie de meerderheid niet heeft gehaald, het blauwe geeft de winnaar aan. Een achthoek wordt gebruikt voor de opties die niet boven de standaard uitkwamen.

- Option 1 "Gianfranco Costamagna"
- Option 2 "Julian Andres Klode"
- Option 3 "Andreas Tille"
- Option 4 "Sruthi Chandran"
- Option 5 "Geen van bovenstaande"

In de volgende tabel geeft het vak[rij x][kol y] weer hoeveel keer optie x verkozen werd boven optie y tijdens de stemming. Een [meer gedetailleerde uitleg over de vergelijkingsmatrix](http://en.wikipedia.org/wiki/Schwartz_method) kan helpen om de tabel te begrijpen. Om inzicht te krijgen in de Condorcet-methode, is het [Wikipedia-artikel](https://nl.wikipedia.org/wiki/Methode_Condorcet) redelijk leerzaam.

 

<table>
             <caption><strong>De vergelijkingsmatrix</strong></caption>
	     <tr>
<th> </th>
<th colspan="5">Optie</th>
</tr>
              <tr>
                   <th> </th>
                   <th>    1 </th>
                   <th>    2 </th>
                   <th>    3 </th>
                   <th>    4 </th>
                   <th>    5 </th>
              </tr>
                 <tr>
                   <th>Optie 1  </th>
                   <td> </td>
                   <td>  110 </td>
                   <td>   66 </td>
                   <td>  179 </td>
                   <td>  273 </td>
                 </tr>
                 <tr>
                   <th>Optie 2  </th>
                   <td>  181 </td>
                   <td> </td>
                   <td>   78 </td>
                   <td>  211 </td>
                   <td>  264 </td>
                 </tr>
                 <tr>
                   <th>Optie 3  </th>
                   <td>  282 </td>
                   <td>  261 </td>
                   <td> </td>
                   <td>  278 </td>
                   <td>  318 </td>
                 </tr>
                 <tr>
                   <th>Optie 4  </th>
                   <td>  127 </td>
                   <td>   95 </td>
                   <td>   66 </td>
                   <td> </td>
                   <td>  225 </td>
                 </tr>
                 <tr>
                   <th>Optie 5  </th>
                   <td>   70 </td>
                   <td>   81 </td>
                   <td>   39 </td>
                   <td>  112 </td>
                   <td> </td>
                 </tr>
               </table>

 

Bekijken we rij 2, kolom 1, dan blijkt dat Julian Andres Klode  
181 keer verkozen werd boven Gianfranco Costamagna  
  
Bekijken we rij 1, kolom 2, dan blijkt dat Gianfranco Costamagna  
110 keer verkozen werd boven Julian Andres Klode.

### Paarsgewijze vergelijking

- Optie 2 verslaat optie 1 met ( 181 - 110) = 71 stemmen.
- Optie 3 verslaat optie 1 met ( 282 - 66) = 216 stemmen.
- Optie 1 verslaat optie 4 met ( 179 - 127) = 52 stemmen.
- Optie 1 verslaat optie 5 met ( 273 - 70) = 203 stemmen.
- Optie 3 verslaat optie 2 met ( 261 - 78) = 183 stemmen.
- Optie 2 verslaat optie 4 met ( 211 - 95) = 116 stemmen.
- Optie 2 verslaat optie 5 met ( 264 - 81) = 183 stemmen.
- Optie 3 verslaat optie 4 met ( 278 - 66) = 212 stemmen.
- Optie 3 verslaat optie 5 met ( 318 - 39) = 279 stemmen.
- Optie 4 verslaat optie 5 met ( 225 - 112) = 113 stemmen.

### De Schwartz-verzameling bevat

- Optie 3 "Andreas Tille"

### De winnaars

- Optie 3 "Andreas Tille"

Debian gebruikt de Condorcet-methode bij stemmingen. Simpel gesteld kan de gewone Condorcet-methode als volgt worden uitgedrukt:   
<q>Bekijk alle mogelijke wedlopen in twee richtingen
                  tussen kandidaten. De Condorcet-winnaar, als er een is,
                  is de kandidaat die elke andere kandidaat kan verslaan
                  in een wedloop met die kandidaat in de twee richtingen.
               </q> Het probleem is dat er bij complexe verkiezingen wel eens sprake kan zijn van een circulaire relatie waarin A B verslaat, B C verslaat en C A verslaat. De meeste variaties op Condorcet gebruiken verschillende manieren om deze onbesliste stand op te lossen. Zie [de methode van het kloonbestendig sequentieel uitrangeren in een Schwartz-verzameling](http://en.wikipedia.org/wiki/Cloneproof_Schwartz_Sequential_Dropping) voor details. De variatie die Debian gebruikt wordt beschreven in de [statuten](../../devel/constitution), meer bepaald in sectie A.5.

* * *
<address>
        <a href="mailto:secretary@debian.org">Debian-projectsecretaris</a>
      </address>
