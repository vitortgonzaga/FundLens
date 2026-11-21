# FundLens — Plano do projeto

> Criado em 2026-11-05 e ajustado com base na análise de vagas (`docs/MERCADO.md`) e na decisão de juntar a trilha de análise (2026-11-16). É um plano vivo: recalibrar as estimativas depois das primeiras semanas.

## 1. Objetivo

Construir um pipeline de dados completo sobre os dados abertos de fundos de investimento
da CVM, e aprender engenharia de dados do zero fazendo isso, em formato de aula.

Resultado esperado: um repositório que um recrutador de engenharia de dados consiga ler
em 5 minutos e entender o problema, as decisões e os números medidos.

### Duas trilhas sobre o mesmo dado

O projeto tem duas trilhas que compartilham a camada gold. Isso atende o curto e o longo prazo.

- **Trilha de engenharia:** o pipeline (Fases 1 a 5), que leva a vagas de engenharia de dados.
- **Trilha de análise:** perguntas de negócio, métricas, estatística aplicada, dashboard e um texto de conclusões em cima do gold, que leva a vagas de estágio, analista e BI.

| Marco | Entrega | Candidaturas |
|---|---|---|
| Marco 1 (fim da Fase 3) | Pipeline com camadas, dashboard e relatório de insights | Estágio em dados, analista de dados e BI |
| Marco 2 (fim da Fase 5) | Qualidade, anomalias e orquestração | Engenharia de dados |
| Fase 6 (opcional) | Nuvem | Fecha a maior lacuna frente às vagas |

Motivo do dashboard no Marco 1: na contagem de vagas (ver `docs/MERCADO.md`), as vagas júnior estão concentradas em analista de dados e de BI, e um resultado visível é o que um recrutador percebe primeiro.

## 2. Decisões já tomadas

| Tema | Decisão |
|---|---|
| Projeto | Novo, separado do FinCore |
| Dados | Informe diário e cadastro de fundos da CVM (dados reais, grandes e sujos) |
| Linguagem | Python (ver `docs/decisions/0001-python-for-pipelines.md`) |
| Ritmo | 2 semanas de dados para 1 semana de FinCore (cerca de 2/3 do tempo em dados). Base conservadora de 1h por dia; na prática há dias de até 4h e fins de semana inteiros, então o plano tende a andar mais rápido. Medir as horas reais nas primeiras semanas e recalibrar |
| Ordem | Fundamentos primeiro, em doses curtas, junto com o projeto |
| Prova de aprendizado | Número medido, teste passando e (se quiser) post curto por fase |
| Custo | Gratuito no começo (tudo local) |
| Trilha de análise | Faz parte do projeto: cada fase termina com uma pergunta de negócio respondida e um gráfico |
| Ferramenta de BI | Gratuita, que rode no Mac e aproveite o máximo possível. A escolha concreta (Metabase, Superset ou Looker Studio) é decidida em ADR na Fase 3, junto com o motor analítico |

## 3. Decisões em aberto (decidir com trade-offs, registrar em ADR)

- Ferramentas de ambiente e qualidade de código (gerenciador de pacotes, lint, testes): Fase 0.
- Motor analítico: DuckDB local, PostgreSQL ou warehouse na nuvem: Fase 3.
- Orquestrador: comparar Airflow e Prefect (e Dagster) com trade-offs: Fase 4. Airflow aparece em 8 de 18 vagas analisadas e Prefect em nenhuma (ver `docs/MERCADO.md`); isso pesa, mas não decide sozinho.
- Ferramenta de BI gratuita: Fase 3, junto com o motor analítico (depende de como ela conecta nele). Critérios: roda no Mac, é gratuita, conecta ao motor escolhido, permite compartilhar o resultado e é citada em vagas.
- Cloud: entra na Fase 6 (opcional), depois do Marco 2. Qual provedor e qual warehouse: decidir lá. Infraestrutura como código fica de fora por enquanto.

## 4. O que é preciso saber sobre os dados (confirmado na CVM em 2026-11-05)

- **Informe diário:** ZIPs mensais com CSV. O dataset principal guarda os últimos 12 meses;
  histórico mais antigo fica em repositórios separados (confirmar na Fase 1).
- O mês atual e o anterior são atualizados **todo dia útil (e sábado)**; os meses mais
  antigos, toda semana. Consequência: reprocessar o mesmo mês pode trazer dados diferentes.
- Prazo de envio pelos administradores: um dia útil. Dados podem chegar atrasados.
- **Cadastro de fundos:** dataset separado. Há arquivos para fundos adaptados à
  Resolução CVM 175 (fundo, classe e subclasse) e para os não adaptados, mais um histórico.
  Ligar o informe ao cadastro é um problema real. **Não assumir a chave de junção**: ler os
  dicionários de dados e confirmar.
- Licença ODbL: citar a CVM como fonte e não versionar os dados.
- Nomes de colunas: sempre ler o dicionário de dados oficial, nunca de memória.

## 5. Fases

Estimativa total: cerca de 235 horas (~195h das Fases 0 a 5, mais ~10h do experimento de Spark e do estudo de lakehouse, mais ~25 a 30h da Fase 6 opcional). É um palpite; recalibrar ao fim da Fase 1 com as horas reais.

### Fase 0 — Fundamentos e ambiente (~25h)
**Problema:** você não sabe se o seu resultado está certo porque ainda não domina SQL nem Python de dados.
- SQL: `SELECT`, `JOIN`, `GROUP BY`, CTEs, window functions (`ROW_NUMBER`, `LAG`, `SUM() OVER`), `EXPLAIN`.
- Python: ambiente isolado, ler CSV e Parquet, tipos, testes com pytest.
- Treino em cima de uma amostra pequena dos dados da CVM.
**Pronto quando:** você responde 10 perguntas de SQL sobre a amostra sem consultar, e o ambiente roda com um comando.
**Medir:** tempo para responder cada pergunta e linhas processadas.

### Fase 1 — Ingestão (bronze) (~32h)
**Problema:** baixar tudo toda vez é lento, e rodar duas vezes duplica dado.
- Baixar os ZIPs mensais, guardar o bruto sem alterar e registrar de onde veio e quando.
- Carga idempotente por partição (mês): rodar de novo substitui, nunca duplica.
- Tratar o fato de que o mês atual muda todo dia.
- Formato de armazenamento: CSV vs Parquet (medir tamanho e tempo).
- Conceito (~2h): data lake vs data warehouse vs lakehouse. Escrever uma página explicando o que cada um é, quando usar, e onde o FundLens se encaixa e por quê (ADR curto).
- Estudo (só leitura, sem implementar, ~2h): o que são Delta Lake e Iceberg e o que resolvem em cima do Parquet (transações, evolução de schema, viagem no tempo). Escrever 10 linhas com as diferenças.
**Pronto quando:** um comando ingere um mês; reexecutar não duplica; matar no meio não corrompe; a página de lake vs warehouse vs lakehouse está escrita.
**Medir:** tamanho CSV vs Parquet, tempo de carga, linhas por mês.

### Fase 2 — Limpeza, contratos e cadastro (silver) (~36h)
**Problema:** o dado chega com tipos errados, valores ausentes e fundos que mudaram de cadastro.
- Padronizar tipos, nomes e datas. Contrato de schema que barra dado quebrado.
- Ligar o informe ao cadastro (resolver a junção e documentar a decisão).
- Registros rejeitados vão para uma área de quarentena, com o motivo.
- Pergunta de negócio da fase (trilha de análise): ex.: quantos fundos têm informe mas não têm cadastro, e o que isso diz sobre a qualidade do dado? Com um gráfico.
**Pronto quando:** testes de contrato passam, o relatório de rejeitados existe e a junção está documentada em ADR.
**Medir:** % de linhas rejeitadas por motivo, % de fundos sem cadastro.

### Fase 3 — Modelo dimensional, SQL analítico e dashboard (gold) (~49h, sem contar o experimento de Spark)
**Problema:** duas pessoas calculam "captação líquida do fundo" e chegam a números diferentes.
- Tabela fato (fundo por dia) e dimensão (fundo), com a granularidade definida por escrito.
- **Dimensão com histórico (SCD tipo 2, ~6h):** o cadastro da CVM tem histórico. Um fundo que muda de nome, classe ou administrador não pode sobrescrever o passado, senão o relatório de ontem muda sozinho. Usar o arquivo histórico do cadastro (confirmar no dicionário de dados) e testar com um caso real de mudança.
- Métricas: captação líquida, variação da cota, retorno acumulado, volatilidade.
- Window functions e CTEs. Escolher o motor analítico (ADR).
- **Trilha de análise (~12h):** estatística aplicada aos dados (distribuição, outlier, correlação), um dashboard na ferramenta de BI gratuita escolhida (ADR) e um relatório de insights de 1 a 2 páginas com pelo menos 5 conclusões sobre os fundos e uma recomendação.
- **Experimento de um fim de semana (~8 a 10h): Spark.** Rodar a mesma agregação em PySpark local e no motor escolhido, sobre os mesmos dados. Comparar tempo, código e esforço. Objetivo: explicar quando Spark vale a pena e quando é exagero, e ter contato real com a ferramenta.
**Pronto quando:** 5 perguntas de negócio respondidas por SQL e os totais conferem com o dado bruto; a dimensão de fundo guarda histórico e um teste prova isso; o dashboard roda e o relatório de insights está escrito.
**Medir:** tempo das consultas antes e depois de otimizar (`EXPLAIN`); tempo e linhas de código do mesmo cálculo em PySpark vs motor escolhido.
**>>> MARCO 1:** pipeline de lote com camadas, dashboard e relatório de insights. Bom ponto para começar candidaturas de estágio, analista e BI.

### Fase 4 — Orquestração e reprocessamento (~26h)
**Problema:** o job roda de madrugada, falha e ninguém vê; descobre-se um erro e é preciso recalcular meses.
- Agendamento, dependências, retries, alerta de falha.
- Backfill de um intervalo sem duplicar.
- Escolher o orquestrador comparando Airflow e Prefect (ADR). Se der tempo, rodar o mesmo fluxo nos dois.
- Pergunta de negócio da fase: o resultado de um backfill muda alguma conclusão do relatório de insights? Com um gráfico antes e depois.
**Pronto quando:** roda agendado sozinho; reprocessar um mês dá o mesmo resultado; falha gera sinal visível.
**Medir:** tempo de backfill, execuções com falha recuperadas.

### Fase 5 — Qualidade, anomalias e painel de saúde (~27h)
**Problema:** o pipeline roda sem erro, mas o dado está errado (cota que não varia, fundo que some, patrimônio absurdo).
- Checagens: frescor, volume por dia, campos vazios, duplicados.
- Detecção estatística de anomalias (média e desvio, mediana e MAD, janela móvel).
- Um painel de saúde dos dados (frescor, rejeitados, anomalias) na mesma ferramenta de BI do Marco 1.
**Pronto quando:** uma anomalia injetada de propósito é detectada; o painel de saúde roda local.
**Medir:** anomalias detectadas vs injetadas, falsos positivos.
**>>> MARCO 2:** projeto completo e apresentável.

### Fase 6 — Nuvem (opcional, ~25 a 30h)
**Problema:** o pipeline só roda na sua máquina, e quase toda vaga pede experiência com nuvem.
- Guardar o dado em armazenamento de objetos na nuvem e consultar com um warehouse ou motor da nuvem, usando o free tier.
- Rodar a ingestão fora do seu computador.
- Controle de custo desde o começo: alerta de gasto e nada ligado sem necessidade.
- Escolher provedor e warehouse (ADR). AWS é o mais pedido nas vagas analisadas (12 de 18).
**Pronto quando:** o pipeline roda na nuvem sem a sua máquina, o custo está registrado e há um alerta de orçamento.
**Medir:** custo por execução, tempo local vs nuvem.
**Prioridade:** é a maior lacuna do plano frente às vagas. Se o tempo apertar, as outras fases não perdem escopo, mas esta é a que mais vale proteger.

## 6. Mapa de aulas

| Aula | Tema | Abre a fase |
|---|---|---|
| 1 | Por que dado analítico não fica no banco do app (OLTP vs OLAP, linha vs coluna) | 0 |
| 2 | Como o dado chega: carga incremental, idempotência, dado atrasado | 1 |
| 3 | Onde o dado fica guardado: CSV, Parquet, partições e lake vs warehouse vs lakehouse | 1 |
| 4 | Camadas, modelagem dimensional e dimensão com histórico (SCD tipo 2) | 2 e 3 |
| 5 | Orquestração, retries e backfill | 4 |
| 6 | Qualidade de dado e estatística para anomalias | 5 |
| 7 | Spark: quando processamento distribuído vale a pena | 3 |
| 8 | Dados na nuvem: armazenamento de objetos, warehouse e custo | 6 |

## 7. Regras de cada fase

- Começa com a aula, depois a prática (ver `AGENTS.md`).
- Termina com: critério de pronto cumprido, número medido registrado no README da fase e um ADR se houve decisão.
- Termina com uma pergunta de negócio respondida e um gráfico (trilha de análise).
- Post curto (5 linhas) opcional sobre o que foi aprendido.

## 8. Riscos conhecidos

- **Dividir foco com o FinCore.** Mitigação: 2:1 e fases pequenas com ponto de parada.
- **Estudar fundamentos sem produzir.** Mitigação: SQL e Python entram em doses curtas, ligados aos dados reais.
- **Projeto crescer demais.** Mitigação: nada de Kafka, Kubernetes ou streaming sem um problema concreto. Spark entra só como experimento comparativo (Fase 3) e a nuvem só na Fase 6.
- **Subestimar a sujeira do dado.** É esperado. Faz parte do aprendizado.
