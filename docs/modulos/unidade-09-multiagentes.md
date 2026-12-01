# Unidade 9 — Multi-Agent Systems

**Tese da unidade:** multiagente não é uma arquitetura nova. É reorganizar responsabilidades sobre uma base que já tem controle e auditabilidade.

## Aulas
1. Implementando multiagentes

## O que aprendi
- **Por que dividir o trabalho:** uma resposta completa a incidente envolve investigação, planejamento e execução, e pedir tudo isso a um único agente mistura responsabilidades.
- **Supervisor** coordena e **não executa**. Decide o próximo papel com saída estruturada (`{next, brief}`).
- **Papéis restritos:** **analista** (somente leitura), **planejador** (sem tools, transforma fatos em mitigação) e **executor** (age em incidentes, sem contornar a aprovação humana da U7).
- **Blackboard:** o estado do grafo é a memória de trabalho compartilhada.
- **Handoff** como passagem de trabalho, com **teto de handoffs** e registro no trace (`from/to/brief`), visível no "ver raciocínio" da War Room.
- O modo equipe entra como **rota `team`** no roteador da U6. Grafo, memória, tools, budgets, persistência e guardrails foram todos reaproveitados.
- Contraprova útil: *Building Effective Agents* (Anthropic) recomenda começar pelo mais simples e só então compor padrões.

## Evidências no código
| Conceito | Onde ver |
| --- | --- |
| Supervisor | [`src/team/supervisor.ts`](../../opspilot/src/team/supervisor.ts) |
| Blackboard | [`src/team/blackboard.ts`](../../opspilot/src/team/blackboard.ts) |
| Papéis | [`src/team/roles.ts`](../../opspilot/src/team/roles.ts) |
| Grafo da equipe | [`src/team/team-graph.ts`](../../opspilot/src/team/team-graph.ts) |
| Spec | [`018-team-mode`](../../opspilot/specs/018-team-mode/) |

## Observação honesta
O exercício de **consenso** (dois pareceres independentes + juiz) não foi implementado, e o modo equipe é o estado de trabalho mais recente do projeto, que passa em typecheck e testes com fakes.
