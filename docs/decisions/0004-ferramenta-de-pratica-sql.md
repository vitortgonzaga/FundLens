# ADR-0004 — Ferramenta para praticar SQL

- **Status:** provisória (2026-11-29). O motor analítico definitivo é decidido na Fase 3.
- **Decisor:** Vitor

## Contexto

As próximas aulas da Fase 0 são de SQL (filtros, agregação, JOIN, CTE, window functions)
sobre o informe diário da CVM. Um mês tem cerca de 54 MB e 538.679 linhas, separadas por `;`.
A ferramenta precisa deixar o tempo da aula no SQL, não em subir e operar um banco, e
precisa aguentar consultas analíticas (agregar colunas inteiras, agrupar por fundo).

## Alternativas

Medido em 2026-11-29 no Mac, com `inf_diario_fi_202610.csv`:

| | DuckDB 2.0.1 | SQLite 3.54 |
|---|---|---|
| Carregar o CSV | 0,112 s (`CREATE TABLE AS SELECT * FROM read_csv(...)`) | `.import`, não cronometrado |
| `GROUP BY` por CNPJ com `AVG` e `MAX` | 0,014 s | 0,132 s |
| Tipos das colunas | deduzidos por coluna (`varchar`, `double`, `int64`) | `ANY` em todas: cada valor guarda o próprio tipo |

- **PostgreSQL em Docker:** banco cliente-servidor, já conhecido. Descartado para a prática
  porque cada sessão de estudo exige Docker rodando, criar a tabela à mão e carregar com
  `COPY`. A vantagem dele (vários programas lendo e gravando ao mesmo tempo) não serve para
  quem treina sozinho.
- **SQLite:** embarcado, já vem no macOS. Descartado porque é orientado a linha (feito para
  OLTP), foi cerca de 9x mais lento no `GROUP BY` e não define tipo por coluna, então um
  valor ruim entra calado.
- **DuckDB:** embarcado e orientado a coluna (feito para OLAP). Consulta o CSV direto, sem
  `CREATE TABLE`.

## Decisão

DuckDB. Roda sem servidor, lê o CSV da CVM direto, deduz o tipo de cada coluna e foi o
mais rápido na consulta analítica. Para a prática, usa a CLI (`brew install duckdb`);
o pacote Python entra no `requirements.in` só quando o código do projeto precisar dele
(F0.12, junto com a decisão da biblioteca de DataFrame).

## Consequências

- Ganho: começar a praticar é uma linha (`SELECT ... FROM 'arquivo.csv'`), sem servidor nem schema manual.
- Ganho: tipos deduzidos por coluna, e um valor que não encaixa no tipo dá erro em vez de entrar calado.
- Custo: só um processo grava no arquivo do banco por vez. Serve para estudo, não para um
  app e um painel usando o mesmo banco ao mesmo tempo.
- Custo: a CLI instalada pelo Homebrew não fica travada no lockfile do projeto, então a
  versão pode variar entre máquinas até o pacote Python entrar no `requirements.in`.
- Custo: a dedução de tipos é por amostra. Vale conferir os tipos (`DESCRIBE`) antes de
  confiar numa coluna, e declarar os tipos quando o dado vier sujo (Fase 2).
- Ressalva: com 538 mil linhas tudo cabe na RAM e a diferença é pequena em valor absoluto.
  A comparação vale ser refeita com vários meses na Fase 3.
