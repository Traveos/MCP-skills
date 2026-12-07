# Modelo: mensagem de cobrança de vendas em aberto

Uma mensagem por conversa de destino (normalmente a conversa em que as vendas foram
emitidas; ver o passo 17 da skill). Use exatamente este formato (WhatsApp: `*texto*`
fica em negrito).

```
Valores em aberto: {DATA}

{LOCALIZADOR_1} - {VALOR_1}
{LOCALIZADOR_2} - {VALOR_2}

*Total:* {TOTAL}

{CHAVE_PIX}
```

## Como preencher
- `{DATA}`: data de referência da cobrança (hoje), `dd/mm/aaaa`.
- Uma linha por venda em aberto: localizador, espaço, hífen, espaço, valor.
  Ordene pela data de emissão (mais antiga primeiro).
- Valores em reais no formato brasileiro: `R$ 1.234,56`.
- `{TOTAL}`: soma das linhas, `R$ 1.234,56`. Confira que bate com a soma do servidor.
- `{CHAVE_PIX}`: a chave salva no contexto da agência, sem rótulo extra.
- Nada além disso: sem saudação inventada, sem dados de outras empresas.

## Exemplo
```
Valores em aberto: 07/12/2026

ABC123 - R$ 1.250,00
XYZ789 - R$ 830,40

*Total:* R$ 2.080,40

financeiro@agencia.com.br
```
