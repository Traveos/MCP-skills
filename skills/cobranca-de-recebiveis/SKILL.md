---
name: cobranca-de-recebiveis
description: Lista parcelas vencidas e a vencer das vendas, agrupa por cliente e organiza a cobrança (lembretes, baixas, mensagens). Use quando o usuário perguntar "quem está devendo", "o que vence esta semana", "contas a receber", "cobrar clientes", "dar baixa" ou pedir lembrete de pagamento.
---

# Cobrança de recebíveis

## Quando usar
- Ver o que está em atraso ou vence num período.
- Preparar a cobrança de um cliente ou de uma lista.
- Dar baixa em parcelas pagas.

## Fluxo

1. **Filtros válidos.** Se não souber os valores aceitos de status ou forma de pagamento,
   chame `traveos_financeiro` com `consulta: "contas_a_receber_filtros"`.
2. **Buscar parcelas.** `traveos_financeiro` com `consulta: "contas_a_receber"`:
   - Atrasadas: `dueTo` = ontem e status de pendente/vencido.
   - A vencer: `dueFrom` = hoje, `dueTo` = fim do período pedido.
   - Use `agrupar_por` (ex.: cliente) e `somar` (valor) para o resumo, e `campos` quando
     precisar da lista.
   - Atenção: cada linha é uma **parcela**. `id` é o id da venda (repete por parcela) e
     `receivableId` é o da parcela. `receivableId` nulo = venda sem recebimento lançado,
     liste à parte como "sem lançamento".
3. **Detalhe.** Para um cliente ou parcela específica, `conta_a_receber_detalhe` com o `id`.
4. **Resumo ao usuário.** Total em atraso, total a vencer, top clientes por valor e
   dias de atraso.
5. **Ações (só com aprovação, uma por vez ou em lote):**
   - Lembrete de pagamento: `registrar_traveos_receber_lembrete`.
   - Baixa de parcela paga: `registrar_traveos_receber_baixar` (ou `_baixar_lote`).
     Confirme valor, data e forma de pagamento com o usuário antes.
   - Mensagem ao cliente pelo CRM: redija, mostre o texto e só use
     `registrar_mensagem_enviar` após o "pode enviar" (envia na hora).
   - Tarefa de follow-up: `registrar_tarefa_criar`.
   Todas as `registrar_traveos_*` mostram prévia: apresente e aguarde. Se o retorno vier
   com `sem_aprovacao`, diga que **já foi gravado**.

## Formato da resposta
- Título com o nome da agência e a data de referência.
- Tabela: cliente, nº de parcelas, valor total, vencimento mais antigo, dias de atraso.
- Separar "em atraso" de "a vencer".
- Sugerir a próxima ação em uma linha.

## Regras
- Tom de cobrança sempre cordial; nunca ameaçar nem citar dados de outros clientes.
- Não dar baixa sem o usuário confirmar o pagamento.
- Não cancelar recebível (`registrar_traveos_receber_cancelar`) sem pedido explícito.
