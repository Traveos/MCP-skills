---
name: relatorio-de-vendas
description: Monta relatório de vendas, receita e lucro da agência para um período, com os números oficiais da Traveos e quebras por programa, origem, vendedor ou cliente. Use quando o usuário perguntar "quanto vendemos", "fecha o mês", "lucro da semana", "relatório de vendas", "ranking de vendedores" ou pedir comparação entre períodos.
---

# Relatório de vendas

## Quando usar
- Totais de vendas, receita, lucro, pendentes de pagamento num período.
- Quebras e rankings (por programa de fidelidade, origem da venda, vendedor, cliente, mês).
- Comparação entre períodos.

Para recebimentos e inadimplência use a skill `cobranca-de-recebiveis`.

## Fluxo

1. **Período.** Converta "este mês", "semana passada" etc. em `data_inicio`/`data_fim`
   (AAAA-MM-DD). Vendas são filtradas pela **data de emissão**. Diga o período usado.
2. **Contexto.** `crm_meu_contexto` para o nome da agência (vai no título) e preferências
   salvas (ex.: formato de relatório favorito).
3. **Totais oficiais.** `traveos_metricas_vendas` no período. Receita e lucro já vêm com
   cupom e taxa financeira descontados e contam só vendas concluídas. Nunca recalcule
   esses totais somando vendas cruas.
4. **Visão geral pronta.** `traveos_panorama` e `traveos_analises` quando o pedido for
   amplo ("como foi o mês").
5. **Quebras.** Use `traveos_agrupar_vendas` (agrupa no servidor). Só liste vendas cruas
   (`traveos_listar_vendas` com `campos`) se o usuário pedir as vendas uma a uma.
6. **Comparação.** Repita o passo 3 para o período anterior equivalente e mostre a
   variação em valor e em %.
7. **Conferir o lote.** Em listagens, veja `lote.completo`. Se vier `false`, avise e siga
   a instrução de continuação. Diga quantos registros foram considerados.

## Formato da resposta
- Título: **"Vendas <Nome da agência> — <período>"** (nunca "Traveos" ou "CRM").
- Primeiro os 4 números: quantidade, receita, lucro bruto, pendentes de pagamento.
- Depois as quebras pedidas em tabela, ordenadas do maior para o menor.
- Fechar com 2 ou 3 observações (o que subiu, o que caiu, o que chama atenção).
- Valores em R$ com separador brasileiro (R$ 12.345,67).
- Se o usuário quiser documento, planilha ou apresentação, mantenha o mesmo título.

## Regras
- Só leitura. Esta skill não grava nada.
- Não invente meta nem projeção. Se o usuário quiser projeção, use
  `traveos_financeiro` com `consulta: "projecoes"` e diga de onde vem.
