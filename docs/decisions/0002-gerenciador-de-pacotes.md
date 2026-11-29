# ADR-0002 — Gerenciador de pacotes

- **Status:** aceita (2026-11-23)
- **Decisor:** Vitor

## Contexto

O FundLens precisa instalar dependências de forma reproduzível: a mesma versão de cada
biblioteca, inclusive das transitivas, em qualquer máquina. É um projeto de estudo, então
a ferramenta também precisa deixar visíveis os passos que acontecem por baixo.

## Alternativas

- **pip + venv + pip-tools:** pip é o padrão da comunidade. O pip não gera lockfile sozinho,
  então é preciso o pip-tools (`pip-compile`) para travar as transitivas.
- **Poetry:** gerencia venv, lock e versões sozinho, num único `pyproject.toml`. Descartado
  porque esconde esses passos, e o objetivo aqui é aprendê-los.
- **uv:** também gerencia venv e lock sem mostrar os passos, e o foco dele é velocidade.
  Descartado porque o objetivo aqui é aprender os passos.

## Decisão

pip com venv, e pip-tools para gerar o lockfile `requirements.txt` a partir do
`requirements.in`. Escolhido porque é o padrão da comunidade e porque mostra os passos
que outras ferramentas escondem.

## Consequências

- venv, dependências transitivas e lock ficam visíveis nos próprios comandos.
- Mais uma ferramenta: para mudar uma versão, é preciso editar o `requirements.in` e rodar
  `pip-compile` de novo. Esquecer disso deixa o lock desatualizado.
- Mais passos manuais no setup, que precisam entrar no comando único.

## Nota (2026-11-29)

O `requirements.in` já traz o pandas, usado só pelo teste trivial do ambiente. É **provisório**:
a biblioteca de DataFrame (pandas, Polars ou só SQL via DuckDB) ainda vai ser decidida em um ADR
próprio. Se a escolha for outra, o pandas sai do `requirements.in` e o lock é gerado de novo.
