# Ferramentas do MCP da Traveos (mapa)

Nomes curtos. No Claude elas aparecem com o prefixo do servidor (`mcp__<id>__nome`).
Confira sempre o schema real; este mapa é um guia de onde cada coisa mora.

## Contexto e ajuda
- `crm_o_que_posso_fazer`, `crm_quem_sou_eu`, `crm_meu_contexto`, `crm_minhas_dicas`
- `registrar_contexto_salvar` / `registrar_contexto_descartar`: preferências que valem em qualquer IA

## Buscador de voos e milhas
- `buscador_aeroportos`: acha IATA
- `buscador_milheiros`: valor do milheiro por programa (chamar antes da 1ª busca)
- `buscador_buscar_voos`: Azul, Smiles, TAP, Iberia, Google Flights; PTS ou BRL
- `buscador_interline_iniciar` / `buscador_interline_resultado`: Azul Pelo Mundo (assíncrono)
- `buscador_links`: links dos programas que o buscador não pesquisa
- `registrar_milheiro_salvar`: muda o milheiro padrão da agência (com prévia)
- `traveos_milhas`, `traveos_listar_programas_fidelidade`

## CRM
- Leitura: `crm_painel`, `crm_painel_por_funil`, `crm_relatorios`, `crm_relatorio_atendimento`,
  `crm_buscar_contatos`, `crm_ver_contato`, `crm_listar_oportunidades`, `crm_ver_oportunidade`,
  `crm_listar_tarefas`, `crm_listar_conversas`, `crm_ver_mensagens`, `crm_ver_cotacao`
- Escrita (prévia + aprovação): `registrar_contato_*`, `registrar_oportunidade_*`,
  `registrar_tarefa_*`, `registrar_cotacao_*`, `registrar_anotacao_criar`,
  `registrar_conversa_*`, `registrar_arquivo_enviar`
- **Envia na hora:** `registrar_mensagem_enviar`

## Vendas (Traveos)
- `traveos_metricas_vendas`: totais oficiais (receita, lucro, pendentes)
- `traveos_panorama`, `traveos_analises`, `traveos_agrupar_vendas`
- `traveos_listar_vendas`, `traveos_vendas`, `traveos_bilhetes`

## Financeiro (Traveos)
- `traveos_financeiro` (consultas: visao_geral, fluxo_de_caixa, contas_a_receber,
  contas_a_pagar, despesas, conciliacao_*, cartoes, ...)
- Escrita: `registrar_traveos_receber_*`, `registrar_traveos_despesa_*`,
  `registrar_traveos_conciliacao_*`, `registrar_traveos_banco_*`
- `traveos_conciliacao_bancaria`, `traveos_sincronizar_banco`

## Cadastros
- `registrar_traveos_cliente_final_*`, `registrar_traveos_comprador_*`
- `traveos_fornecedores`, `traveos_listar_fornecedores`, `traveos_listar_usuarios_agencia`
