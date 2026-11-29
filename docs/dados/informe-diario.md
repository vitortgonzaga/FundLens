# Informe diário de fundos (CVM)

Fonte: https://dados.cvm.gov.br/dados/FI/DOC/INF_DIARIO/ (dicionário em `META/`).
Arquivo da amostra: `data/raw/informe_diario/inf_diario_fi_202610.csv` (outubro/2026, baixado em 28/11/2026).
Dicionário: `data/raw/informe_diario/meta_inf_diario_fi.txt`.

## Formato do arquivo (conferido no arquivo real)

- Separador: `;`
- Encoding: latin1 (ISO-8859-1), não UTF-8
- Fim de linha: CRLF
- Datas: `AAAA-MM-DD`
- Decimal: ponto

## Granularidade

Uma linha = o informe de uma classe (ou subclasse) de fundo em um dia (`DT_COMPTC`).

Chave natural: `TP_FUNDO_CLASSE`, `CNPJ_FUNDO_CLASSE`, `ID_SUBCLASSE`, `DT_COMPTC` (538.679 combinações únicas em 538.679 linhas).
Só `(CNPJ_FUNDO_CLASSE, DT_COMPTC)` repete 6.145 vezes: são subclasses do mesmo CNPJ no mesmo dia.

## Colunas

| coluna              | tipo esperado         | significado                                                                                           | dúvida                                                                                                                                 |
| ------------------- | --------------------- | ----------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------- |
| `TP_FUNDO_CLASSE`   | texto                 | Tipo do fundo/classe                                                                                  | 3 valores em out/2026: `CLASSES - FIF` (538.244 linhas), `CLASSE FIF/FAPI` (273), `FI` (162). Significado exato não está no dicionário. Provável: `FI` = fundo no formato antigo, antes da Resolução 175 (a confirmar) |
| `CNPJ_FUNDO_CLASSE` | texto (não número!)   | CNPJ da classe ou, em fundos de formato antigo (`FI`), do próprio fundo. Vem formatado (`00.017.024/0001-53`) | o cadastro usa só os 14 dígitos: normalizar antes do `JOIN` (ver `cadastro.md`) |
| `ID_SUBCLASSE`      | texto, pode ser vazio | id da subclasse, se existir. Vazio em 517.033 linhas, preenchido em 21.646 (todas em `CLASSES - FIF`) | vazio = "sem subclasse" ou dado faltando? Provável o primeiro, a confirmar                                                             |
| `DT_COMPTC`         | data                  | data de competência: o dia a que o informe se refere, não o dia da entrega                            | não existe coluna com a data de entrega no arquivo                                                                                     |
| `VL_TOTAL`          | decimal(17,2)         | valor total da carteira (o que o fundo tem aplicado, os ativos)                                       | difere do PL? há 262 valores negativos                                                                                                 |
| `VL_QUOTA`          | decimal(27,12)        | valor da cota                                                                                         | nenhuma                                                                                                                                |
| `VL_PATRIM_LIQ`     | decimal(17,2)         | valor que sobra pros cotistas (ativos menos o que o fundo deve)                                       | há 583 valores negativos: erro ou fundo deficitário?                                                                                   |
| `CAPTC_DIA`         | decimal(17,2)         | quanto o fundo captou de dinheiro nesse dia                                                           | nenhuma                                                                                                                                |
| `RESG_DIA`          | decimal(17,2)         | quanto foi resgatado (saiu de dinheiro) nesse dia. Valores positivos                                  | captação líquida = `CAPTC_DIA - RESG_DIA`, a confirmar                                                                                  |
| `NR_COTST`          | inteiro               | numero de cotistas                                                                                    | nenhuma                                                                                                                                |

## Números da amostra

- Linhas: 538.679
- Datas distintas: 23
- CNPJs distintos: 25.528

## Dúvidas em aberto

- Datas de entrega do informe: o arquivo só traz a data de competência.
- Valores negativos em `VL_PATRIM_LIQ` (583) e `VL_TOTAL` (262): erro de dado ou situação real? A investigar.
- `FI` vs `CLASSES - FIF`: confirmar o que mudou. Os 298 CNPJs do informe que só existem em `registro_fundo` são todos `Tipo_Fundo = FI` (ver `cadastro.md`).
