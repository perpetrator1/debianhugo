---
title: "Debian Project Leader Elections 2025"
date: 2026-05-24T07:15:53Z
draft: false
toc: true
aliases:
- /vote/2025/vote_001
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
            <th>Nomination period:</th>
            <td>Sunday 2025-03-09 00:00:00 UTC</td>
            <td>Saturday 2025-03-15 23:59:59 UTC</td>
          </tr>
          <tr>
            <th>Campaigning period:</th>
            <td>Sunday 2025-03-16 00:00:00 UTC</td>
            <td>Saturday 2025-04-05 23:59:59 UTC</td>
          </tr>
          <tr>
            <th>Voting period:</th>
            <td>Sunday 2025-04-06 00:00:00 UTC</td>
            <td>Saturday 2025-04-19 23:59:59 UTC</td>
          </tr>
      </table>

 

Please note that the new term for the project leader shall start on 2025-04-21.

### Nominations

1. Gianfranco Costamagna [[locutusofborg@debian.org](mailto:locutusofborg@debian.org)] [[nomination mail](https://lists.debian.org/debian-vote/2025/03/msg00007.html)] [[platform](platforms/locutusofborg)] 
2. Julian Andres Klode [[jak@debian.org](mailto:jak@debian.org)] [[nomination mail](https://lists.debian.org/debian-vote/2025/03/msg00002.html)] [[platform](platforms/jak)] 
3. Andreas Tille [[tille@debian.org](mailto:tille@debian.org)] [[nomination mail](https://lists.debian.org/debian-vote/2025/03/msg00003.html)] [[platform](platforms/tille)] 
4. Sruthi Chandran [[srud@debian.org](mailto:srud@debian.org)] [[nomination mail](https://lists.debian.org/debian-vote/2025/03/msg00004.html)] [[platform](platforms/srud)] 

The ballot, when ready, can be requested through email by sending a signed email to [ballot@vote.debian.org](mailto:ballot@vote.debian.org) with the subject leader2025.

### Data and Statistics

This year, like always, [statistics](suppl_001_stats) will be gathered about ballots received and acknowledgements sent periodically during the voting period. Additionally, the list of [voters](vote_001_voters.txt) will be recorded. Also, the [tally sheet](vote_001_tally.txt) will also be made available to be viewed. Please remember that the project leader election has a secret ballot, so the tally sheet will not contain the voter's name but a HMAC that allows the voters to check that their vote is in the list of votes. There is a key generated for each voter that is send along with the ack for the vote.

### Quorum

With the current list of [voting developers](vote_001_quorum.log), we have:

    Current Developer Count = 1030
     Q ( sqrt(#devel) / 2 ) = 16.0468065358812
     K min(5, Q ) = 5
     Quorum (3 x Q ) = 48.1404196076436

### Quorum

- Option1 Reached quorum: 273 \> 48.1404196076436
- Option2 Reached quorum: 264 \> 48.1404196076436
- Option3 Reached quorum: 318 \> 48.1404196076436
- Option4 Reached quorum: 225 \> 48.1404196076436

### Majority Requirement

The candidates need a simple majority to be eligible.

### Majority

- Option1 passes Majority. 3.900 (273/70) \> 1
- Option2 passes Majority. 3.259 (264/81) \> 1
- Option3 passes Majority. 8.154 (318/39) \> 1
- Option4 passes Majority. 2.009 (225/112) \> 1

### Outcome

[![Graphical rendering of the results](/english/vote/2025/vote_001_results.png)](vote_001_results.dot)

In the graph above, any pink colored nodes imply that the option did not pass majority, the Blue is the winner. The Octagon is used for the options that did not beat the default.

- Option 1 "Gianfranco Costamagna"
- Option 2 "Julian Andres Klode"
- Option 3 "Andreas Tille"
- Option 4 "Sruthi Chandran"
- Option 5 "None of the above"

In the following table, tally[row x][col y] represents the votes that option x received over option y. A [more detailed explanation of the beat matrix](http://en.wikipedia.org/wiki/Schwartz_method) may help in understanding the table. For understanding the Condorcet method, the [Wikipedia entry](http://en.wikipedia.org/wiki/Condorcet_method) is fairly informative.

 

<table>
             <caption><strong>The Beat Matrix</strong></caption>
	     <tr>
<th> </th>
<th colspan="5">Option</th>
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
                   <th>Option 1 </th>
                   <td> </td>
                   <td>  110 </td>
                   <td>   66 </td>
                   <td>  179 </td>
                   <td>  273 </td>
                 </tr>
                 <tr>
                   <th>Option 2 </th>
                   <td>  181 </td>
                   <td> </td>
                   <td>   78 </td>
                   <td>  211 </td>
                   <td>  264 </td>
                 </tr>
                 <tr>
                   <th>Option 3 </th>
                   <td>  282 </td>
                   <td>  261 </td>
                   <td> </td>
                   <td>  278 </td>
                   <td>  318 </td>
                 </tr>
                 <tr>
                   <th>Option 4 </th>
                   <td>  127 </td>
                   <td>   95 </td>
                   <td>   66 </td>
                   <td> </td>
                   <td>  225 </td>
                 </tr>
                 <tr>
                   <th>Option 5 </th>
                   <td>   70 </td>
                   <td>   81 </td>
                   <td>   39 </td>
                   <td>  112 </td>
                   <td> </td>
                 </tr>
               </table>

 

Looking at row 2, column 1, Julian Andres Klode  
received 181 votes over Gianfranco Costamagna  
  
Looking at row 1, column 2, Gianfranco Costamagna  
received 110 votes over Julian Andres Klode.

### Pair-wise defeats

- Option 2 defeats Option 1 by ( 181 - 110) = 71 votes.
- Option 3 defeats Option 1 by ( 282 - 66) = 216 votes.
- Option 1 defeats Option 4 by ( 179 - 127) = 52 votes.
- Option 1 defeats Option 5 by ( 273 - 70) = 203 votes.
- Option 3 defeats Option 2 by ( 261 - 78) = 183 votes.
- Option 2 defeats Option 4 by ( 211 - 95) = 116 votes.
- Option 2 defeats Option 5 by ( 264 - 81) = 183 votes.
- Option 3 defeats Option 4 by ( 278 - 66) = 212 votes.
- Option 3 defeats Option 5 by ( 318 - 39) = 279 votes.
- Option 4 defeats Option 5 by ( 225 - 112) = 113 votes.

### The Schwartz Set contains

- Option 3 "Andreas Tille"

### The winners

- Option 3 "Andreas Tille"

Debian uses the Condorcet method for voting. Simplistically, plain Condorcets method can be stated like so :   
<q>Consider all possible two-way races between candidates.
                  The Condorcet winner, if there is one, is the one
                  candidate who can beat each other candidate in a two-way
                  race with that candidate.</q> The problem is that in complex elections, there may well be a circular relationship in which A beats B, B beats C, and C beats A. Most of the variations on Condorcet use various means of resolving the tie. See [Cloneproof Schwartz Sequential Dropping](http://en.wikipedia.org/wiki/Cloneproof_Schwartz_Sequential_Dropping) for details. Debian's variation is spelled out in the [constitution](../../devel/constitution), specifically, A.5.

* * *
<address>
        <a href="mailto:secretary@debian.org">Debian Project Secretary</a>
      </address>
