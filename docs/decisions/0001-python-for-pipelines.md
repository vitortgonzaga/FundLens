# ADR-0001 — Python para os pipelines

- **Status:** aceita (2026-11-05)
- **Decisor:** Vitor

## Contexto

Projeto de engenharia de dados para portfolio. O FinCore (backend) é em Java.
Era preciso escolher a linguagem dos pipelines.

## Alternativas

- **Python:** é o padrão da área, tem o ecossistema de dados (DuckDB, Polars, Pandas,
  Prefect, Airflow) e é o que a maioria das vagas de engenharia de dados pede.
- **Java:** é o stack principal do desenvolvedor, mas tem menos bibliotecas de dados
  e menos vagas específicas de dados.

## Decisão

Python. Java continua no FinCore (backend). Os dois repositórios ficam separados,
cada um com uma história limpa.

## Consequências

- Mais aprendizado novo (linguagem e ecossistema) no começo.
- Melhor alinhamento com vagas de engenharia de dados.
- O FinCore pode virar uma fonte de dados deste pipeline mais tarde, sem misturar linguagens.
