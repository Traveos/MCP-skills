# Rotinas (tarefas agendadas)

Algumas skills são feitas para rodar sozinhas todo dia. A principal é
`rotina-conciliacao-bancaria` (sync do banco + conciliação). O usuário escolhe o horário.

## As duas rotinas de pagamento
- **Sync e conciliação** (`rotina-conciliacao-bancaria`): a cada 1 hora. Só trabalha se
  houver cobranças em aberto ou vendas novas; sem novidade, uma linha.
- **Cobrança** (`rotina-cobranca`): na frequência que o usuário escolher. Monta as
  mensagens para quem continua devendo, na conversa em que a venda foi emitida.

## Como a rotina funciona sem ninguém olhando
- Ela lê, sincroniza e **prepara prévias**. As ferramentas `registrar_*` da Traveos não
  gravam sem aprovação da pessoa; cada prévia devolve um link de aprovação.
- O resultado é um resumo com os links. O usuário aprova depois, em um clique.
- Mensagens de cobrança para as empresas ficam prontas no resumo e só são enviadas
  depois do "pode enviar" do usuário, porque `registrar_mensagem_enviar` envia na hora.
- Exceção: se o administrador liberou registro direto, o retorno vem com
  `sem_aprovacao` e o resumo avisa que já foi gravado.

## Onde agendar

**Claude Desktop / Claude Code (tarefas agendadas locais):** peça ao Claude
"agende a conciliação bancária a cada hora" ou "agende a cobrança todo dia às 10h". Ele cria a tarefa com o
prompt `Rode a skill rotina-conciliacao-bancaria em modo agendado.`
O computador precisa estar ligado no horário.

**Rotinas na nuvem (`/schedule` no Claude Code):** rodam mesmo com o computador
desligado. O conector MCP da Traveos precisa estar disponível para a rotina.

## Horário salvo no CRM
O horário escolhido também fica salvo com `registrar_contexto_salvar`, para que qualquer
IA conectada ao MCP saiba quando a rotina roda.

## Rotinas candidatas
| Rotina | Skill | Sugestão de horário |
|---|---|---|
| Sync e conciliação bancária | `rotina-conciliacao-bancaria` | a cada 1 hora |
| Cobrança das vendas em aberto | `rotina-cobranca` | escolhida pelo usuário |
| Revisão do funil | `follow-up-de-oportunidades` | início do expediente |
| Conciliação de milhas | `conciliacao-de-milhas` | semanal |
