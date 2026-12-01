# Unidade 7 — Observabilidade e Limites de Autonomia

**Tese da unidade:** quanto mais autônomo o agente, mais ele precisa de instrumentos e de freios.

## Aulas
1. Criando estratégias de observabilidade

## O que aprendi
- **Observabilidade num sistema probabilístico:** três sinais (traces, logs, métricas) correlacionados por **`requestId`**, o eixo da auditoria.
- **Trace persistido** (tabelas `requests` e `trace_events`): `GET /requests/:id` reconstrói o *porquê* de uma decisão passada (rota, modelo, tokens, nós, tools, resposta).
- **Logs estruturados em JSON que registram só metadados, nunca conteúdo.** A regra virou teste.
- **Métricas agregadas:** `GET /stats` com requisições e tokens por rota e por modelo.
- **Matriz de autonomia:** ações livres, ações registradas, ações com aprovação humana e capacidades que não devem existir (como apagar a própria trilha de auditoria).
- **Human-in-the-loop:** um chat com `awaitHumanApproval: true` não executa. O `/chat` responde `202` com `approvalId`, e `POST /approvals/:id` executa ou descarta.

## Evidências no código
| Conceito | Onde ver |
| --- | --- |
| Persistência de trace | [`src/store/sqlite-request-store.ts`](../../opspilot/src/store/sqlite-request-store.ts) |
| Logger sem conteúdo | [`src/obs/logger.ts`](../../opspilot/src/obs/logger.ts) |
| Estatísticas | [`src/obs/request-stats.ts`](../../opspilot/src/obs/request-stats.ts) |
| Aprovação humana | [`src/store/memory-approval-store.ts`](../../opspilot/src/store/memory-approval-store.ts) |
| Spec | [`015-persistent-trace-logs`](../../opspilot/specs/015-persistent-trace-logs/) |

## Como reproduzir
```bash
curl -X POST localhost:3000/chat -H 'content-type: application/json' \
  -d '{"message":"resolva o incidente X","awaitHumanApproval":true}'   # 202 + approvalId
curl -X POST localhost:3000/approvals/<id> -H 'content-type: application/json' -d '{"approve":true}'
curl localhost:3000/requests/<requestId>
curl localhost:3000/stats
```

## Observação honesta
O roteiro previa `interrupt()` do LangGraph, teto de custo (429) e cálculo de custo em dólares; a implementação decide a aprovação **antes** de executar e não inclui esses itens.
