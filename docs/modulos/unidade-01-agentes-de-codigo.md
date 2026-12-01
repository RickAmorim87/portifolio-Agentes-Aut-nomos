# Unidade 1 — Arquitetura de Agentes de Código (GitHub Copilot)

**Projeto:** [`notas-api`](../../notas-api/) — API REST + CLI de tarefas (Node 22, TypeScript ESM, zod, `node:test`).
**Tese da unidade:** a API é simples de propósito. O objetivo é aprender a **operar um agente de código com método profissional**, e não a escrever a API.

## Aulas
1. O agente de código por dentro (GitHub Copilot)
2. Context Engineering e o contrato de permissões
3. Spec-Driven Development do zero — parte 1
4. Spec-Driven Development do zero — parte 2
5. Guardrails, revisor e delegação

## O que aprendi
- **Agente, skill e autonomia.** O Copilot funciona como *harness*: o ambiente que cerca o modelo (ferramentas, permissões, diffs, revisão humana) tanto quanto o modelo em si.
- **Três modos de interação** (Ask, Edit, Agent) e quando usar cada um. O modo Agent cria o esqueleto do projeto, mas cada diff passa por revisão humana.
- **Context engineering.** A qualidade do agente depende de tudo que entra na janela de contexto (instruções, arquivos, restrições, permissões), e não só do prompt do momento. A memória permanente do projeto fica em `copilot-instructions.md`, com instruções curtas e factuais: stack, comandos, camadas, convenções.
- **Instrução ≠ permissão.** Uma instrução *pede*; uma allow/deny list no ambiente *impede*. Por isso o contrato de permissões fica em `.vscode/settings.json`.
- **Spec-Driven Development (5 fases):** Constitution → Spec → Plan → Tasks → Implement. A spec registra intenção e critérios, o plano vira arquitetura, as tasks quebram em unidades pequenas, e a implementação vem por último, uma tarefa por vez.
- **Guardrails independentes do modelo:** testes, type checking e um hook de `pre-commit` que roda typecheck + testes. Um mecanismo determinístico continua funcionando quando a parte probabilística falha.
- **Validação nas fronteiras** (zod) e **erros como conceitos de domínio**.
- **Evolução guiada por limitação real:** a CLI com persistência em memória não servia para nada, o que motivou a spec 002 (persistência em arquivo JSON).

## Evidências no código
| Conceito | Onde ver |
| --- | --- |
| Memória do projeto | [`.github/copilot-instructions.md`](../../notas-api/.github/copilot-instructions.md) |
| Instruction com escopo (`applyTo`) | [`.github/instructions/service.instructions.md`](../../notas-api/.github/instructions/service.instructions.md) |
| SDD artesanal (`/especificar`, `/planejar`, `/tarefas`, `/implementar`) | [`.github/prompts/`](../../notas-api/.github/prompts/) |
| Allow/deny list de terminal | [`.vscode/settings.json`](../../notas-api/.vscode/settings.json) |
| Guardrail determinístico | [`.githooks/pre-commit`](../../notas-api/.githooks/pre-commit) |
| Constitution e specs 001/002 | [`specs/`](../../notas-api/specs/) |

## Como reproduzir
```bash
cd notas-api
npm ci
npm test
npm run dev                          # API HTTP
git config core.hooksPath .githooks  # ativa o guardrail de pre-commit
```

## Observações honestas
O chat mode "revisor" previsto no roteiro não ficou no repositório final. Mais detalhes em [`notas-api/UNIDADE.md`](../../notas-api/UNIDADE.md).
