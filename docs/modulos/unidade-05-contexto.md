# Unidade 5 — Gerenciamento de Contextos

**Tese da unidade:** contexto é um **orçamento**, e uma janela grande não é um plano.

## Aulas
1. O contexto como orçamento: anatomia, medição e sumarização
2. Context stitching e os paralelos com a ferramenta

## O que aprendi
- **Contexto ativo** é tudo que o modelo enxerga: system prompt, memórias recuperadas, histórico, definições de tools, mensagem atual e observações acumuladas.
- **Context rot:** mais tokens não significam resposta melhor, e a informação do meio do contexto degrada (*Lost in the Middle*, Liu et al.).
- **Duas medições com papéis diferentes:** a contagem **real** informada pelo modelo (depois da chamada) e uma **estimativa** (~chars/4) usada *antes* do envio para decidir cortes. Métricas `promptTokens` e `contextBreakdown` por fonte, com evento `context` no trace.
- **Sumarização em rolo:** mensagens que saem da janela não são apagadas, viram um resumo curto que preserva decisões, fatos, datas, preferências e pendências, **mesclado ao resumo anterior** e refeito só quando necessário.
- **Context stitching:** cada seção tem teto, prioridade e regra de corte. O system prompt é intocável; histórico perde as mais antigas; memórias perdem as de menor score. Tetos configuráveis por env (`CONTEXT_BUDGET_*`).
- **Ponto único de montagem** (`ContextBuilder`): todas as estratégias usam a mesma política.

## Evidências no código
| Conceito | Onde ver |
| --- | --- |
| Medição de tokens | [`src/context/tokens.ts`](../../opspilot/src/context/tokens.ts) |
| Sumarização | [`src/chat/history-summarizer.ts`](../../opspilot/src/chat/history-summarizer.ts) |
| ContextBuilder | [`src/context/context-builder.ts`](../../opspilot/src/context/context-builder.ts) |
| Demonstração do context rot | [`scripts/conversa-longa.sh`](../../opspilot/scripts/conversa-longa.sh) (decisão "freeze de deploys" recuperada após a sumarização) |
| Specs | [`010`](../../opspilot/specs/010-context-measurement/), [`011`](../../opspilot/specs/011-history-summarization/), [`012`](../../opspilot/specs/012-context-builder-budget/) |

## Observação honesta
O exercício de memória global × local (`scope` user/shared) ficou como exercício, não implementado.
