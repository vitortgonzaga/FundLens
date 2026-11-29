# Cadastro de fundos (CVM)

Fonte: https://dados.cvm.gov.br/dados/FI/CAD/ (dicionários em `META/`).
Arquivos usados: `data/raw/cadastro/registro_fundo_classe/` (extraído de `registro_fundo_classe.zip`, baixado em 28/11/2026).
Dicionários: `data/raw/cadastro/meta_registro_fundo_classe/`.

## Qual cadastro usar

| arquivo | situação | decisão |
|---|---|---|
| `registro_fundo_classe.zip` | cadastro atual (modelo novo, Resolução 175: fundo > classe > subclasse) | **usar** |
| `cad_fi.csv` | cadastro antigo, só 21 de 46.805 linhas "em funcionamento normal" | não usar (guardado em `legado/`) |
| `cad_fi_hist.zip` | histórico do cadastro antigo | não baixado; avaliar se precisar de histórico de situação |

Teste que justificou: dos 25.528 CNPJs do informe de out/2026, **só 1.455** casam com `cad_fi.csv`; com o cadastro novo, **25.498** casam com `registro_fundo` e **25.230** com `registro_classe` (depois de normalizar o CNPJ).

## Formato dos arquivos (conferido nos arquivos reais)

- Separador: `;`
- Encoding: latin1 (ISO-8859-1)
- Fim de linha: CRLF
- Datas: `AAAA-MM-DD`
- **CNPJ: só 14 dígitos, sem pontos, barra ou traço** (`00332266000131`). No informe o CNPJ vem formatado (`00.017.024/0001-53`). Comparar direto dá **0 casamentos**: é preciso normalizar (tirar tudo que não é dígito) antes do `JOIN`.

## Os 3 arquivos

Hierarquia: **fundo** (1) → **classe** (N) → **subclasse** (N).

| arquivo | linhas | o que uma linha representa | chave candidata | liga com |
|---|---|---|---|---|
| `registro_fundo.csv` | 91.358 | um registro de fundo | `ID_Registro_Fundo`? ver dúvidas | `registro_classe.ID_Registro_Fundo` |
| `registro_classe.csv` | 37.202 | uma classe de cotas de um fundo | `ID_Registro_Classe`? ver dúvidas | `registro_subclasse.ID_Registro_Classe` |
| `registro_subclasse.csv` | 12.039 | uma subclasse de uma classe | `ID_Subclasse` (única: 12.039 de 12.039) | `informe.ID_SUBCLASSE` |

Como o informe se liga ao cadastro (granularidade do informe: tipo + CNPJ + subclasse + data):
- `informe.CNPJ_FUNDO_CLASSE` (normalizado) → `registro_classe.CNPJ_Classe`, **ou** (fundos de formato antigo, `Tipo_Fundo = FI`) → `registro_fundo.CNPJ_Fundo`.
- `informe.ID_SUBCLASSE` → `registro_subclasse.ID_Subclasse` (1.078 de 1.091 casam).

## Colunas principais

Significados vêm do dicionário (`META`) quando ele tem descrição; o resto é inferência e está marcado na dúvida.

### registro_fundo.csv
| coluna | tipo esperado | significado | dúvida |
|---|---|---|---|
| `ID_Registro_Fundo` | inteiro | identificador interno do registro do fundo na CVM | não é único (90.204 distintos em 91.358 linhas) |
| `CNPJ_Fundo` | texto (14 dígitos) | CNPJ do fundo | não é único (82.421 distintos) |
| `Tipo_Fundo` | texto | tipo do fundo (`FI`, `FIDC`, `FIF`, `FACFIF`...) | `FI` é o formato antigo? |
| `Denominacao_Social` | texto | nome oficial do fundo | |
| `Situacao` | texto | situação do registro (ex.: Cancelado) | lista completa de valores |
| `Data_Adaptacao_RCVM175` | data, pode ser vazio | data em que o fundo se adaptou às regras novas (Resolução 175), inferido pelo nome | vazio = ainda não adaptou? |
| `Patrimonio_Liquido` / `Data_Patrimonio_Liquido` | decimal / data | PL do fundo e a data a que se refere | vazio em 22.944 linhas; sem descrição no dicionário |

### registro_classe.csv
| coluna | tipo esperado | significado | dúvida |
|---|---|---|---|
| `ID_Registro_Classe` | inteiro | identificador do registro da classe | 4 repetidos em 37.202 linhas |
| `ID_Registro_Fundo` | inteiro | fundo ao qual a classe pertence | |
| `CNPJ_Classe` | texto (14 dígitos) | CNPJ da classe, é o que o informe novo usa em `CNPJ_FUNDO_CLASSE` | 12 CNPJs repetidos |
| `Tipo_Classe` | texto | tipo da classe (ex.: Classes de Cotas de Fundos FIF, FIDC, FII) | |
| `Situacao` | texto | situação (Em Funcionamento Normal, Fase Pré-Operacional, Em Liquidação, Cancelado) | |
| `Classificacao` / `Classificacao_Anbima` | texto, muito vazio | classificação do fundo, regulatória e da Anbima (associação do mercado) | muito vazio; sem descrição |
| `Patrimonio_Liquido` / `Data_Patrimonio_Liquido` | decimal / data | PL da classe e data de referência | vazio em 3.045 linhas; difere do informe? |

### registro_subclasse.csv
| coluna | tipo esperado | significado | dúvida |
|---|---|---|---|
| `ID_Subclasse` | texto | identificador da subclasse (única); é o `ID_SUBCLASSE` do informe | |
| `ID_Registro_Classe` | inteiro | classe à qual a subclasse pertence | só 4.620 classes têm subclasse |
| `Denominacao_Social` | texto | nome da subclasse | |
| `Situacao` | texto | situação da subclasse | |

## Dúvidas em aberto (medidas em 28/11/2026)

- `registro_fundo`: `ID_Registro_Fundo` tem 90.204 valores distintos em 91.358 linhas e `CNPJ_Fundo` 82.421 distintos. Nenhum dos dois é único, então **uma linha não é um fundo**. O que representa uma linha repetida (versão histórica? reativação?)?
- `registro_classe`: `CNPJ_Classe` tem 12 CNPJs repetidos e `ID_Registro_Classe` 4 repetidos. Um `JOIN` por CNPJ duplica linhas do informe (fan-out).
- O informe usa, na mesma coluna, ora o CNPJ do fundo ora o da classe: 298 CNPJs do informe só existem em `registro_fundo` (todos `Tipo_Fundo = FI`). Por quê?
- `Patrimonio_Liquido` do cadastro vs `VL_PATRIM_LIQ` do informe: qual é a data de referência? Podem divergir?
- Vários campos do dicionário (`META`) estão sem descrição.
- 13 das 1.091 subclasses do informe não estão em `registro_subclasse`.
