# ADR-0003 — Ferramenta de lint e formatação

- **Status:** aceita (2026-11-28)
- **Decisor:** Vitor

## Contexto

O projeto precisa de uma ferramenta que avise de problemas no código antes de ele rodar
(import não usado, nome errado) e que padronize a formatação, para ninguém discutir
estilo em revisão. Ela roda no comando único de setup (`scripts/setup.sh`), antes dos testes.

## Alternativas

- **flake8 + black:** o par clássico, muito usado em projetos antigos. Descartado porque
  são duas ferramentas com duas configurações para manter.
- **pylint:** análise mais profunda, mas mais lenta e com muitos avisos de estilo. Descartado
  porque o barulho atrapalha mais do que ajuda num projeto de estudo pequeno.
- **Ruff:** lint e formatação na mesma ferramenta.

## Decisão

Ruff. Escolhido por fazer lint (`ruff check`) e formatação (`ruff format --check`) em uma
ferramenta só, muito rápida e com uma configuração só. Entra no `requirements-dev.in`,
nunca no de produção.

## Consequências

- Ganho: uma ferramenta só para manter, rápida e com uma configuração só.
- Custo: o Ruff ainda está na versão 0.x, então regras e comportamento podem mudar entre
  versões. A versão fica travada no `requirements-dev.txt`, e a atualização é feita de
  propósito, não por acidente.
- Custo: é mais novo e tem menos histórico de uso do que flake8 + black.
