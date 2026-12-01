---
name: cotacao-de-voos
description: Busca voos em milhas e em reais pelo buscador da Traveos, compara as opções e monta a cotação no CRM para o cliente. Use quando o usuário pedir para cotar, pesquisar ou comparar passagens ("cota GRU-LIS em março", "quanto sai em milhas", "monta uma cotação pro cliente X").
---

# Cotação de voos

## Quando usar
- Pedido de preço de passagem, em milhas ou pagante, para um cliente ou para conferência.
- Montar ou atualizar uma cotação no CRM a partir de uma busca.

Não use para emitir bilhete nem para registrar venda: isso é feito na Traveos.

## Fluxo

1. **Entender o pedido.** Origem, destino, datas (ida e volta ou só ida), passageiros
   (adultos, crianças, bebês de colo, no máximo um por adulto), flexibilidade de data e se
   o cliente quer milhas, pagante ou os dois. Pergunte só o que faltar para buscar.
2. **Aeroportos.** Se vier cidade em vez de IATA, use `buscador_aeroportos`. Se a cidade
   tiver mais de um aeroporto (SAO, RIO, LON), diga qual vai usar.
3. **Milheiro.** Antes da primeira busca da conversa, chame `buscador_milheiros`, mostre
   o valor de cada programa e pergunte se quer mudar algum. Mudança só para esta busca vai
   no parâmetro `milheiros`; mudar o padrão da agência é `registrar_milheiro_salvar` e
   só com pedido explícito.
4. **Buscar.** `buscador_buscar_voos`:
   - Milhas: `moeda: "PTS"`, fontes `azul`, `smiles`, e `tap`/`iberia` em rota internacional.
   - Referência pagante: `moeda: "BRL"` com `google_flights`.
   - Interline (Azul Pelo Mundo) é assíncrona: `buscador_interline_iniciar` e depois
     `buscador_interline_resultado`.
   - A busca pode levar até 3 minutos. Avise o usuário.
5. **Apresentar.** Mostre o campo `resumo` como vem e os itens de `diga_ao_usuario`.
   Depois, uma recomendação curta: a mais barata, a melhor relação preço/horário e
   qualquer ressalva. Entregue os links de `sem_busca_em_milhas` (AAdvantage, LATAM Pass,
   Livelo).
6. **Cotação no CRM (se pedirem).**
   - Ache o contato (`crm_buscar_contatos`) e, se houver, a oportunidade
     (`crm_listar_oportunidades`).
   - `registrar_cotacao_criar` com um item `passagem` por opção. Use `grupo_opcao` para
     separar alternativas (opção 1, opção 2) e `validade_ate` curta, pois tarifa muda.
   - Mostre a prévia e espere a aprovação. Só diga que foi criada quando o retorno confirmar.
7. **Enviar ao cliente (se pedirem).** Redija a mensagem, mostre o texto e só chame
   `registrar_mensagem_enviar` depois do "pode enviar", porque ela envia na hora.

## Regras de comparação
- Azul, Smiles, TAP e Iberia trazem ida e volta como voos separados (preço de um trecho).
  Total = uma ida + uma volta.
- Google Flights traz só a ida com o preço da viagem inteira (`preco_cobre = ida_e_volta`).
  Diga isso sempre que comparar com milhas.
- Em milhas, compare por `reais_pelo_milheiro` (milhas/1000 × milheiro + taxas).
- Conexão: mostre todos os números de voo ("AD2475 / AD4321") e o tempo de conexão.
- Preço é do momento da busca. Não prometa disponibilidade.

## Formato da resposta
1. Resumo da busca (rota, datas, passageiros, fontes, milheiros usados)
2. Tabela do `resumo`
3. Recomendação em 2 ou 3 linhas
4. Próximo passo sugerido (criar cotação, buscar outra data)
