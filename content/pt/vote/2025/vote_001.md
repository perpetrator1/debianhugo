---
title: "Eleição do(a) líder do Projeto Debian 2025"
date: 2026-05-24T11:34:59Z
draft: false
toc: true
aliases:
- /vote/2025/vote_001.pt.html
---
- [Time Line](#timeline)
- [Nominations](#nominations)
- [Data and Statistics](#statistics)
- [Data and Statistics](#statistics)
- [Quorum](#quorum)
- [Majority Requirement](#majorityreq)
- [Outcome](#outcome)

### Time Line
 

<table>
          <tr>
            <th>Período de candidatura:</th>
            <td>Domingo 9 de março de 2025 00:00:00 UTC</td>
            <td>Sábado 15 de março de 2025 23:59:59 UTC Friday</td>
          </tr>
          <tr>
            <th>Período de campanha:</th>
            <td>Domingo 16 de março de 2025 00:00:00 UTC</td>
            <td>Sábado 5 de abril de 2025 23:59:59 UTC</td>
          </tr>
          <tr>
            <th>Período de votação:</th>
            <td>Domingo 6 de abri de 2025 00:00:00 UTC</td>
            <td>Sábado 19 de abril de 2025 23:59:59 UTC</td>
          </tr>
      </table>

 

Por favor observe que o novo mandato do(a) líder do projeto deve começar em 21 de abril de 2025.

### Nominations

1. Gianfranco Costamagna [[locutusofborg@debian.org](mailto:locutusofborg@debian.org)] [[e-mail de candidatura](https://lists.debian.org/debian-vote/2025/03/msg00007.html)] [[plataforma](platforms/locutusofborg)] 
2. Julian Andres Klode [[jak@debian.org](mailto:jak@debian.org)] [[e-mail de candidatura](https://lists.debian.org/debian-vote/2025/03/msg00002.html)] [[plataforma](platforms/jak)] 
3. Andreas Tille [[tille@debian.org](mailto:tille@debian.org)] [[e-mail de candidatura](https://lists.debian.org/debian-vote/2025/03/msg00003.html)] [[plataforma](platforms/tille)] 
4. Sruthi Chandran [[srud@debian.org](mailto:srud@debian.org)] [[e-mail de candidatura](https://lists.debian.org/debian-vote/2025/03/msg00004.html)] [[plataforma](platforms/srud)] 

A cédula, quando estiver pronta, pode ser solicitada por e-mail, enviando uma mensagem assinada para [ballot@vote.debian.org](mailto:ballot@vote.debian.org) com o assunto leader2025.

### Data and Statistics

### Data and Statistics

Esse ano, como sempre, serão coletadas [estatísticas](suppl_001_stats) sobre as cédulas recebidas e os reconhecimentos enviados periodicamente durante o período de votação. Além disso, a lista de [eleitores(as)](vote_001_voters.txt) será registrada. E também, o [registro de contagem](vote_001_tally.txt) estará disponível para visualização. Por favor lembre-se de que a eleição do(a) líder do projeto tem uma cédula secreta, portanto, o registro de contagem não conterá o nome do(a) eleitor(a), mas um HMAC (código de autenticação com base em hash) que permitirá aos(às) eleitores(as) verificar se seu voto está na lista de votos. Existe uma chave gerada para cada eleitor(a) que é enviada junto com a confirmação do voto.

### Quorum

Com a lista atual de [desenvolvedores(as) votantes](vote_001_quorum.log), temos

    Número atual de desenvolvedores = 1030
     Q ( raíz quadrada (núm. desenvolvedores) / 2 ) = 16.0468065358812
     K min(5, Q ) = 5
     Quorum (3 x Q ) = 48.1404196076436

### Quorum

- A opção 1 alcançou o quorum: 273 \> 48.1404196076436
- A opção 2 alcançou o quorum: 264 \> 48.1404196076436
- A opção 3 alcançou o quorum: 318 \> 48.1404196076436
- A opção 4 alcançou o quorum: 225 \> 48.1404196076436

### Majority Requirement

O(A) candidato(as precisa de maioria simples para ser elegível.

### Maioria

- A opção 1 supera a maioria. 3.900 (273/70) \> 1
- A opção 2 supera a maioria. 3.259 (264/81) \> 1
- A opção 3 supera a maioria. 8.154 (318/39) \> 1
- A opção 4 supera a maioria. 2.009 (225/112) \> 1

### Outcome

[![Representação gráfica dos resultados](/english/vote/2025/vote_001_results.png)](vote_001_results.dot)

No gráfico acima, quaisquer nós de cor rosa implicam que a opção não superou a maioria, o azul é o vencedor. O octógono é usado para as opções que não superaram o padrão.

- Opção 1 "Gianfranco Costamagna"
- Opção 2 "Julian Andres Klode"
- Opção 3 "Andreas Tille"
- Opção 4 "Sruthi Chandran"
- Opção 5 "None of the above (nenhuma das anteriores)"

Na tabela a seguir, o par[linha x][coluna y] representa os votos que a opção x recebeu sobre a opção y. Uma [explicação mais detalhada da matriz de duelos](https://en.wikipedia.org/wiki/Schwartz_method) pode ajudar na compreensão da tabela. Para entender o método de Condorcet, a [página da Wikipedia](https://en.wikipedia.org/wiki/Condorcet_method) é bastante informativa.

 

<table>
             <caption><strong>A matriz de duelos</strong></caption>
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
                   <th>Opção 1 </th>
                   <td> </td>
                   <td>  110 </td>
                   <td>   66 </td>
                   <td>  179 </td>
                   <td>  273 </td>
                 </tr>
                 <tr>
                   <th>Opção 2 </th>
                   <td>  181 </td>
                   <td> </td>
                   <td>   78 </td>
                   <td>  211 </td>
                   <td>  264 </td>
                 </tr>
                 <tr>
                   <th>Opção 3 </th>
                   <td>  282 </td>
                   <td>  261 </td>
                   <td> </td>
                   <td>  278 </td>
                   <td>  318 </td>
                 </tr>
                 <tr>
                   <th>Opção 4 </th>
                   <td>  127 </td>
                   <td>   95 </td>
                   <td>   66 </td>
                   <td> </td>
                   <td>  225 </td>
                 </tr>
                 <tr>
                   <th>Opção 5 </th>
                   <td>   70 </td>
                   <td>   81 </td>
                   <td>   39 </td>
                   <td>  112 </td>
                   <td> </td>
                 </tr>
               </table>

 

Olhando a linha 2, coluna 1, Julian Andres Klode  
recebeu 181 votos sobre Gianfranco Costamagna  
  
Olhando a linha 1, coluna 2, Gianfranco Costamagna  
ecebeu 110 votos sobre Julian Andres Klode.

### Vitórias por pares

- A opção 2 vence a opção 1 por ( 181 - 110) = 71 votos.
- A opção 3 vence a opção 1 por ( 282 - 66) = 216 votos.
- A opção 1 vence a opção 4 por ( 179 - 127) = 52 votos.
- A opção 1 vence a opção 5 por ( 273 - 70) = 203 votos.
- A opção 3 vence a opção 2 por ( 261 - 78) = 183 votos.
- A opção 2 vence a opção 4 por ( 211 - 95) = 116 votos.
- A opção 2 vence a opção 5 por ( 264 - 81) = 183 votos.
- A opção 3 vence a opção 4 por ( 278 - 66) = 212 votos.
- A opção 3 vence a opção 5 por ( 318 - 39) = 279 votos.
- A opção 4 vence a opção 5 por ( 225 - 112) = 113 votos.

### O conjunto de Schwartz contém

- A opção 3 "Andreas Tille"

### Os(As) vencedores(as)

- A opção 3 "Andreas Tille"

O Debian usa o método de Condorcet para votação. De forma simplista, o método de Condorcet puro pode ser declarado da seguinte forma:  
<q>Considere todos os possíveis enfrentamentos entre pares de
                  candidatos(as).
                  O(A) vencedor(a) do Condorcet, se houver, é o(a)
                  candidato(a) que vencer cada um dos(as) outros(as)
                  candidatos(as) nesse enfrentamento por pares.</q> O problema é que, em eleições complexas, pode muito bem haver uma relação circular em que A vence B, B vence C, e C vence A. A maioria das variações no Condorcet usa vários meios de resolver o empate. Veja [Cloneproof Schwartz Sequential Dropping (o método Schulze)](https://en.wikipedia.org/wiki/Cloneproof_Schwartz_Sequential_Dropping) para mais detalhes. A variante do Debian é explicada na [constituição](../../devel/constitution), especificamente, A.5.

* * *
<address>
        <a href="mailto:secretary@debian.org">Secretário do projeto Debian</a>
      </address>
