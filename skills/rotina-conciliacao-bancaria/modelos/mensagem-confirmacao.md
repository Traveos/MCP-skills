# Modelo: confirmação de pagamento

Enviada quando a conciliação reconhece o pagamento de uma venda. Use exatamente este
formato, na mesma conversa em que a venda foi emitida (a mesma da cobrança).

```
Pagamento {LOCALIZADOR} confirmado.

Muito obrigado!
```

## Como preencher
- `{LOCALIZADOR}`: o localizador da venda paga.
- Um pagamento que quitou várias vendas da mesma conversa: liste os localizadores
  separados por vírgula ("Pagamento ABC123, XYZ789 confirmado.").
- Pagamento parcial não gera confirmação: a venda continua em aberto.
- Nada além disso. O CRM já coloca a assinatura do usuário (`*Nome*:`) no início.

## Exemplo
```
Pagamento YFMHYL confirmado.

Muito obrigado!
```
