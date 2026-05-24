---
title: "Eleição do(a) líder do Projeto Debian 2024"
date: 2026-05-24T11:34:55Z
draft: false
toc: true
aliases:
- /vote/2024/vote_001.pt.html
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
            <th>Período de candidatura:</th>
            <td>Sábado 9 de março de 2024 00:00:00 UTC</td>
            <td>Sexta-feira 15 de março de 2024 23:59:59 UTC Friday</td>
          </tr>
          <tr>
            <th>Período de campanha:</th>
            <td>Sábado 16 de março de 2024 00:00:00 UTC</td>
            <td>Sexta-feira 5 de abril de 2024 23:59:59 UTC</td>
          </tr>
          <tr>
            <th>Período de votação:</th>
            <td>Sábado 6 de abri de 2024 00:00:00 UTC</td>
            <td>Sexta-feira 19 de abril de 2024 23:59:59 UTC</td>
          </tr>
      </table>

 

Por favor observe que o novo mandato do(a) líder do projeto deve começar em 21 de abril de 2024.

### Nominations

1. Andreas Tille [[tille@debian.org](mailto:tille@debian.org)] [[e-mail de candidatura](https://lists.debian.org/debian-vote/2024/03/msg00002.html)] [[plataforma](platforms/tille)] 
2. Sruthi Chandran [[srud@debian.org](mailto:srud@debian.org)] [[e-mail de candidatura](https://lists.debian.org/debian-vote/2024/03/msg00005.html)] [[plataforma](platforms/srud)] 

A cédula, quando estiver pronta, pode ser solicitada por e-mail, enviando uma mensagem assinada para [ballot@vote.debian.org](mailto:ballot@vote.debian.org) com o assunto leader2024.

### Data and Statistics

Esse ano, como sempre, serão coletadas [estatísticas](suppl_001_stats) sobre as cédulas recebidas e os reconhecimentos enviados periodicamente durante o período de votação. Além disso, a lista de [eleitores(as)](vote_001_voters.txt) será registrada. E também, o [registro de contagem](vote_001_tally.txt) estará disponível para visualização. Por favor lembre-se de que a eleição do(a) líder do projeto tem uma cédula secreta, portanto, o registro de contagem não conterá o nome do(a) eleitor(a), mas um HMAC (código de autenticação com base em hash) que permitirá aos(às) eleitores(as) verificar se seu voto está na lista de votos. Existe uma chave gerada para cada eleitor(a) que é enviada junto com a confirmação do voto.

### Quorum

Com a lista atual de [desenvolvedores(as) votantes](vote_001_quorum.log), temos

    Número atual de desenvolvedores = 1010
     Q ( raíz quadrada (núm. desenvolvedores) / 2 ) = 15.8902485820707
     K min(5, Q ) = 5
     Quorum (3 x Q ) = 47.6707457462121

### Quorum

- A opção 1 alcançou o quorum: 293 \> 47.6707457462121
- A opção 2 alcançou o quorum: 280 \> 47.6707457462121

Obs: Não usamos o formato "desenvolvedores(as)" para não gerar confusão com os parênteses da fórmula.

### Majority Requirement

O(A) candidato(as precisa de maioria simples para ser elegível.

### Maioria

- A opção 1 supera a maioria. 4.578 (293/64) \> 1
- A opção 2 supera a maioria. 4.242 (280/66) \> 1

### Outcome

[![Representação gráfica dos resultados](/english/vote/2024/vote_001_results.png)](vote_001_results.dot)

No gráfico acima, quaisquer nós de cor rosa implicam que a opção não superou a maioria, o azul é o vencedor. O octógono é usado para as opções que não superaram o padrão.

- Option 1 "Andreas Tille"
- Option 2 "Sruthi Chandran"
- Option 3 "None of the above (nenhuma das anteriores)"

Na tabela a seguir, o par[linha x][coluna y] representa os votos que a opção x recebeu sobre a opção y. Uma [explicação mais detalhada da matriz de duelos](https://en.wikipedia.org/wiki/Schwartz_method) pode ajudar na compreensão da tabela. Para entender o método de Condorcet, a [página da Wikipedia](https://en.wikipedia.org/wiki/Condorcet_method) é bastante informativa.

 

<table>
             <caption><strong>A matriz de duelos</strong></caption>
	     <tr>
<th> </th>
<th colspan="3">Opções</th>
</tr>
              <tr>
                   <th> </th>
                   <th>    1 </th>
                   <th>    2 </th>
                   <th>    3 </th>
              </tr>
                 <tr>
                   <th>Opção 1 </th>
                   <td> </td>
                   <td>  201 </td>
                   <td>  293 </td>
                 </tr>
                 <tr>
                   <th>Opção 2 </th>
                   <td>  135 </td>
                   <td> </td>
                   <td>  280 </td>
                 </tr>
                 <tr>
                   <th>Opção 3 </th>
                   <td>   64 </td>
                   <td>   66 </td>
                   <td> </td>
                 </tr>
               </table>

 

Olhando a linha 2, coluna 1, Sruthi Chandran  
recebeu 135 votos sobre Andreas Tille  
  
Olhando a linha 1, coluna 2, Andreas Tille  
recebeu 201 votos sobre Sruthi Chandran.

### Vitórias por pares

- A opção 1 vence a opção 2 por( 201 - 135) = 66 votos.
- A opção 1 vence a opção 3 por ( 293 - 64) = 229 votos.
- A opção 2 vence a opção 3 por ( 280 - 66) = 214 votos.

### O conjunto de Schwartz contém

- A opção 1 "Andreas Tille"

### Os(As) vencedores(as)

- A opção 1 "Andreas Tille"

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
