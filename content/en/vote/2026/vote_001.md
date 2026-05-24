---
title: "Debian Project Leader Elections 2026"
date: 2026-05-24T07:15:59Z
draft: false
toc: true
aliases:
- /vote/2026/vote_001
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
            <td>Saturday 2026-03-07 00:00:00 UTC</td>
            <td>Friday 2026-03-13 23:59:59 UTC</td>
          </tr>
          <tr>
            <th>Campaigning period:</th>
            <td>Saturday 2026-03-14 00:00:00 UTC</td>
            <td>Friday 2026-04-03 23:59:59 UTC</td>
          </tr>
          <tr>
            <th>Voting period:</th>
            <td>Saturday 2026-04-04 00:00:00 UTC</td>
            <td>Friday 2026-04-17 23:59:59 UTC</td>
          </tr>
      </table>

 

Please note that the new term for the project leader shall start on 2026-04-21.

### Nominations

1. Sruthi Chandran [[srud@debian.org](mailto:srud@debian.org)] [[nomination mail](https://lists.debian.org/debian-vote/2026/03/msg00024.html)] [[platform](platforms/srud)] 

### Data and Statistics

This year, like always, [statistics](suppl_001_stats) will be gathered about ballots received and acknowledgements sent periodically during the voting period. Additionally, the list of [voters](vote_001_voters.txt) will be recorded. Also, the [tally sheet](vote_001_tally.txt) will also be made available to be viewed. Please remember that the election has a secret ballot, so the tally sheet will not contain the voter's name but a HMAC that allows the voters to check that their vote is in the list of votes. There is a key generated for each voter that is send along with the ack for the vote.

### Quorum

With the current list of [voting developers](vote_001_quorum.log), we have:

    Current Developer Count = 1039
     Q ( sqrt(#devel) / 2 ) = 16.1167614612861
     K min(5, Q ) = 5
     Quorum (3 x Q ) = 48.3502843838586

### Quorum

- Option1 Reached quorum: 289 \> 48.3502843838586

### Majority Requirement

The candidate needs a simple majority to be eligible.

### Majority

- Option1 passes Majority. 5.780 (289/50) \> 1

### Outcome

[![Graphical rendering of the results](/english/vote/2026/vote_001_results.png)](vote_001_results.dot)

In the graph above, any pink colored nodes imply that the option did not pass majority, the Blue is the winner. The Octagon is used for the options that did not beat the default.

- Option 1 "Sruthi Chandran"
- Option 2 "None of the above"

In the following table, tally[row x][col y] represents the votes that option x received over option y. A [more detailed explanation of the beat matrix](http://en.wikipedia.org/wiki/Schwartz_method) may help in understanding the table. For understanding the Condorcet method, the [Wikipedia entry](http://en.wikipedia.org/wiki/Condorcet_method) is fairly informative.

 

<table>
             <caption><strong>The Beat Matrix</strong></caption>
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

 

Looking at row 2, column 1, None of the above  
received 50 votes over Sruthi Chandran  
  
Looking at row 1, column 2, Sruthi Chandran  
received 289 votes over None of the above.

### Pair-wise defeats

- Option 1 defeats Option 2 by ( 289 - 50) = 239 votes.

### The Schwartz Set contains

- Option 1 "Sruthi Chandran"

### The winners

- Option 1 "Sruthi Chandran"

Debian uses the Condorcet method for voting. Simplistically, plain Condorcets method can be stated like so :   
<q>Consider all possible two-way races between candidates.
                  The Condorcet winner, if there is one, is the one
                  candidate who can beat each other candidate in a two-way
                  race with that candidate.</q> The problem is that in complex elections, there may well be a circular relationship in which A beats B, B beats C, and C beats A. Most of the variations on Condorcet use various means of resolving the tie. See [Cloneproof Schwartz Sequential Dropping](http://en.wikipedia.org/wiki/Cloneproof_Schwartz_Sequential_Dropping) for details. Debian's variation is spelled out in the [constitution](../../devel/constitution), specifically, A.5.

* * *
<address>
        <a href="mailto:secretary@debian.org">Debian Project Secretary</a>
      </address>
