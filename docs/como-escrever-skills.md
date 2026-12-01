# Como escrever uma skill aqui

1. Crie `skills/<nome-em-kebab-case>/SKILL.md`.
2. Frontmatter:
   ```yaml
   ---
   name: <igual ao nome da pasta>
   description: <o que faz + QUANDO usar, com as palavras que o usuário diria>
   ---
   ```
   A `description` é o que faz o Claude escolher a skill. Escreva os gatilhos reais
   ("cota pra mim", "quanto vendemos", "quem está devendo").
3. Corpo, nesta ordem:
   - **Quando usar / quando não usar**
   - **Fluxo**: passos numerados, citando as ferramentas
   - **Regras**: o que nunca fazer, quando pedir aprovação
   - **Formato da resposta**
4. Mantenha o SKILL.md abaixo de ~300 linhas. Detalhe longo vai em arquivos ao lado
   (`referencia.md`, `modelos/`) e o SKILL.md diz quando ler.
5. Toda escrita passa pela prévia do `registrar_*`. Nunca prometa que algo foi gravado
   sem o retorno confirmar.
6. Rode `./scripts/validar.sh`.
