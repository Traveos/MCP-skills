---
name: conciliacao-de-milhas
description: Revisa a conciliação de pontos da agência (contas de programa monitoradas × estoque de milhas), lista movimentações pendentes e ajuda a resolvê-las. Use quando o usuário falar em "conciliação de milhas", "conciliação de pontos", "saldo das contas de programa", "movimentação pendente", "estoque de milhas" ou "bater o estoque".
---

# Conciliação de milhas

## Quando usar
- Conferir se o estoque de milhas bate com o saldo das contas de programa.
- Revisar e resolver movimentações pendentes.

Conciliação **bancária** (Open Finance) é outro assunto: `traveos_conciliacao_bancaria`.

## Fluxo

1. **Resumo.** `traveos_financeiro` com `consulta: "conciliacao_resumo"`: diferença entre
   contas monitoradas e estoque.
2. **Contas.** `consulta: "conciliacao_contas"` para ver quais contas estão conectadas e
   a última atualização. Conta desatualizada explica muita divergência: aponte antes de
   tudo. Se o usuário quiser atualizar, `registrar_traveos_conciliacao_sincronizar`
   (com aprovação).
3. **Pendências.** `consulta: "conciliacao_movimentacoes"` com `filtros.status: "pendente"`.
   Agrupe por categoria e direção (entrada/saída) para o resumo.
4. **Detalhe.** Para cada pendência que o usuário quiser tratar,
   `consulta: "conciliacao_detalhe"` com o `id`: contexto, vínculos e histórico.
   Proponha a resolução com base no que o detalhe mostra (ex.: emissão já vendida,
   transferência entre contas, expiração, compra de pontos).
5. **Resolver.** `registrar_traveos_conciliacao_resolver` com a resolução proposta,
   mostrando a prévia. Para desfazer, `registrar_traveos_conciliacao_reabrir`.
   Uma movimentação por vez, salvo pedido explícito de lote.
6. **Estoque.** Para saldo e custo médio por programa, `traveos_milhas` e
   `traveos_listar_programas_fidelidade`.

## Formato da resposta
- Resumo: diferença total por programa (milhas e, se houver, R$ pelo milheiro).
- Contas desatualizadas em destaque.
- Tabela de pendências: data, programa, conta, direção, quantidade, categoria, sugestão.

## Regras
- Nunca resolver uma movimentação sem a confirmação do usuário.
- Na dúvida sobre o que a movimentação é, diga que não sabe e deixe pendente.
- Quantidades de milhas sem casas decimais, com ponto de milhar (125.000).
