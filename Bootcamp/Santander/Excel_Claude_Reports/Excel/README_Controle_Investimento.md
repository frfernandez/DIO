Planilha de cálculo de investimento em Fundos Imobiliários

A planilha é dividida em duas paletas. A paleta Cenario trás células que são necessárias ser preenchidas para que o cenário de investimento se desenvolva e a paleta Tabelas é onde fica as informações do perfil de investidor.

Especificando os detalhes da paleta Cenario, as células editáveis são as "Salário" (D12), "Quanto investir por mês?" (D17), "Por quantos anos?" (D18) e "Taxa de rendimento mensal?" (D19).

Algumas células receberam nomes para facilitar o uso em cálculos, sendo elas:
D12 - salario
D13 - rendimento_carteira
D14 - sugestao_investimento
D17 - aporte
D18 - qtd_anos
D19 - taxa_mensal
D20 - patrimonio

Como a planilha funciona:
O usuário informa na área de configurações o salário (D12).
Logo abaixo aparece a sugestão de investimento que corresponde a 30% (trinta por cento) do valor do salário (D14).

Nesse momento o usuário deve preencher a célula do valor que será investido a cada mês (D17) que deve ser menor ou igual ao valor sugerido de investimento (D14).

Após informar quanto será investido por mês (D17), por quantos anos (D18) e a taxa de rendimento mensal (D19) a planilha calculará automaticamente preenchendo as células com seus valores.

Com as informações preenchidas a planilha desenha o cenário na forma de patrimônio acumulado e valores recebidos em dividendos mensais, além de oferecer um detalhamento de quais serão os dividendos acumulados em 2 (dois), 5 (cinco), 10 (dez), 20 (vinte) e 30 (trinta) anos.

A planilha também nos oferece a possibilidade de escolher entre três tipos de perfis de investidor, sendo eles, conservador, moderado e agressivo.

A seleção de um tipo de investidor reflete nos valores da área de Tipos de Fundos de Investimentos. Essa área esta dividida entre títulos do tipo Papel, Tijolo, Híbridos, FOFs, Desenvolvimento e Hotelarias.

Cálculos utilizados
sugestao_investimento = D12*30%
patrimonio = VF(taxa_mensal;qtd_anos*12;aporte*-1)

Na paleta Tabelas há uma tabela com os percentuais de lucros para cada perfil de investidor para cada tipo de fundo imobiliário.

A tabela dessa paleta afeta os valores quando selecionado um perfil de investidor.

Funções do Excel

Para o calculo da sugestão de investimento foi utilizada a função VF que calcula quanto um investimento ou dívida vai valer no fim de um período com taxa de juros constante.

Os parâmetros dessa função são:
taxa (obrigatório): taxa de juros por período.
nper (obrigatório): número total de períodos.
pgto (obrigatório): valor pago ou investido a cada período. Use 0 se não houver aportes/parcelas recorrentes.
vp (opcional): valor presente ou inicial. Se omitido, vale 0.
tipo (opcional): 0 (padrão) para vencimento/aporte no fim do período ou 1 para o início do período.

Para a construção da tabela foi utilizada a função PROCV que procura um valor na primeira coluna de uma tabela e retorna um dado correspondente na mesma linha, em outra coluna à direita. Essa função foi aplicada na lista selecionável do perfil do investidor.

Os parâmetros dessa função são:
valor_procurado: o item que você quer achar (ex.: um código, nome ou ID). Ele precisa estar na primeira coluna da matriz_tabela.
matriz_tabela: o intervalo de células onde estão a busca e a resposta. Use $ (ou F4) para fixar o intervalo se for arrastar a fórmula para baixo.
núm_índice_coluna: o número da coluna de onde vem o resultado, contando da esquerda para a direita a partir da primeira coluna da matriz_tabela (a primeira coluna é 1, a segunda é 2, e assim por diante).
procurar_intervalo: use 0 ou FALSO para correspondência exata (o mais comum). Use 1 ou VERDADEIRO apenas para correspondência aproximada em faixas ordenadas (como tabelas de desconto ou faixas de valores).
