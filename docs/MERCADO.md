# Mercado: o que as vagas de engenharia de dados pedem

> Coletado em 2026-11-05 no LinkedIn (Brasil, busca "engenheiro de dados", últimos 30 dias,
> níveis júnior e pleno). Foram abertas 20 vagas, **18 únicas** (2 estavam duplicadas).
> Título com "júnior"/"entry-level" em 5; as outras 13 são pleno ou sem nível explícito.

## Método e limites (ler antes de confiar nos números)

- Contei menções de palavras-chave no texto de cada vaga, por busca automática de texto.
- Amostra pequena (18), ordenada pela relevância do LinkedIn, concentrada em São Paulo e em
  consultorias e empresas grandes. Serve como indicação, não como estatística do mercado.
- Pode haver falso positivo (texto de outras seções da página) e falso negativo (vaga que
  escreve "banco de dados relacional" em vez de "SQL").
- A palavra "Scala" foi descartada: a busca confundia com "escalável".

## Frequência (de 18 vagas)

| Item | Vagas | % |
|---|---|---|
| SQL | 16 | 89% |
| Alguma nuvem (AWS, Azure ou GCP) | 15 | 83% |
| Python | 13 | 72% |
| Spark ou Databricks | 13 | 72% |
| Modelagem de dados | 12 | 67% |
| AWS | 12 | 67% |
| ETL/ELT | 11 | 61% |
| Orquestração (qualquer ferramenta) | 11 | 61% |
| Data lake / lakehouse / Delta | 10 | 56% |
| Spark | 10 | 56% |
| Databricks | 10 | 56% |
| Airflow | 8 | 44% |
| Azure | 7 | 39% |
| Git | 6 | 33% |
| Inglês citado | 6 | 33% |
| Power BI | 5 | 28% |
| Java | 5 | 28% |
| GCP | 5 | 28% |
| Serviços AWS de dados (S3, Glue, Athena, EMR) | 5 | 28% |
| Snowflake ou Redshift | 4 | 22% |
| CI/CD | 3 | 17% |
| Kubernetes | 3 | 17% |
| dbt | 2 | 11% |
| Kafka | 1 | 6% |
| Terraform | 1 | 6% |
| Docker | 1 | 6% |

## Cobertura do plano FundLens (antes do ajuste)

- **Coberto:** SQL, Python, modelagem, ETL/ELT, orquestração (conceito), qualidade de dado.
- **Parcial:** Git, testes, Docker (aparecem no desenvolvimento, não como fase).
- **Fora do plano:** nuvem, Spark/Databricks, data lake/lakehouse (Delta), warehouse de nuvem, dbt, Airflow como ferramenta.

## Ajustes feitos no plano em 2026-11-05

- Experimento de Spark (PySpark vs motor escolhido) na Fase 3.
- Estudo de Delta Lake/Iceberg (só leitura) na Fase 1.
- Comparação Airflow vs Prefect na Fase 4.
- Fase 6 (nuvem, opcional) depois do Marco 2.
