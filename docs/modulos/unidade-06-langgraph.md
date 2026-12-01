# Unidade 6 — LangGraph e Workflows Complexos

**Tese da unidade:** com várias estratégias disponíveis, o cliente não deveria precisar saber qual escolher.

## Aulas
1. LangGraph e fallback de modelo

## O que aprendi
- **Por que um grafo:** cada nó é uma etapa conhecida e as transições são explícitas, o que melhora tracing e resiliência.
- **Grafo de produção:** contexto → **roteador** → estratégia (ReAct / Plan-and-Execute / Reflection) → resposta.
- **Roteamento com saída estruturada** (`withStructuredOutput({route, reason})`) baseado na tabela de decisão da U2. O campo `strategy` do `/chat` continua existindo como **override** para testes e depuração.
- **Estado e carimbo de nó:** todo evento do trace informa o nó que o produziu.
- **Resiliência de modelo:** `withRetry` + `withFallbacks` (modelo reserva via `OPENROUTER_MODEL_FALLBACK`), evento `fallback` no trace, `metrics.modelUsed` e **503 honesto** quando primário e fallback caem, em vez de esconder a falha.

## Evidências no código
| Conceito | Onde ver |
| --- | --- |
| Grafo de produção | [`src/graph/production-graph.ts`](../../opspilot/src/graph/production-graph.ts) |
| Roteador | [`src/graph/router.ts`](../../opspilot/src/graph/router.ts), [`router-prompt.ts`](../../opspilot/src/graph/router-prompt.ts) |
| Retry e fallback | [`src/agents/model.ts`](../../opspilot/src/agents/model.ts) |
| Specs | [`013-unified-production-graph`](../../opspilot/specs/013-unified-production-graph/), [`014-model-resilience`](../../opspilot/specs/014-model-resilience/) |

## Observação honesta
O executor "em ondas" (paralelismo com `dependsOn`) e o `graph:draw` ficaram como exercício.
