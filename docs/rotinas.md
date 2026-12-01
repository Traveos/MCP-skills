# Rotinas (tarefas agendadas)

Algumas skills são feitas para rodar sozinhas todo dia. A principal é
`rotina-conciliacao-bancaria` (sync do banco + conciliação). O usuário escolhe o horário.

## Como a rotina funciona sem ninguém olhando
- Ela lê, sincroniza e **prepara prévias**. As ferramentas `registrar_*` da Traveos não
  gravam sem aprovação da pessoa; cada prévia devolve um link de aprovação.
- O resultado é um resumo com os links. O usuário aprova depois, em um clique.
- Exceção: se o administrador liberou registro direto, o retorno vem com
  `sem_aprovacao` e o resumo avisa que já foi gravado.

## Onde agendar

**Claude Desktop / Claude Code (tarefas agendadas locais):** peça ao Claude
"agende a rotina de conciliação bancária todo dia útil às 9h". Ele cria a tarefa com o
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
| Sync e conciliação bancária | `rotina-conciliacao-bancaria` | escolhido pelo usuário |
| Cobranças vencidas do dia | `cobranca-de-recebiveis` | logo após a conciliação |
| Revisão do funil | `follow-up-de-oportunidades` | início do expediente |
| Conciliação de milhas | `conciliacao-de-milhas` | semanal |
