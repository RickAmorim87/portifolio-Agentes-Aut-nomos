# Unidade 2 — Padrões de Raciocínio e Execução

**Projeto:** nasce o **OpsPilot**, copiloto de plantão / incident commander do e-commerce fictício "Mercadinho" ([`opspilot/`](../../opspilot/)).
**Tese da unidade:** comparar padrões de raciocínio com **métricas e estado real**, não com opinião.

## Aulas
1. Raciocínio e tomada de decisão em agentes — os três padrões
2. Configurando o Spec Kit
3. Criando a estrutura inicial do projeto com Spec Kit
4. Definindo o padrão ReAct
5. Definindo o padrão Plan-and-Execute
6. Críticas e benchmark com o padrão Reflection
7. Uma API que também é um agente

## O que aprendi
- **Raciocínio como trace estruturado.** O trace é tipado (`thought | action | observation | plan | critique | answer`) e faz parte do contrato desde o início, junto com métricas (chamadas ao modelo, latência, tokens).
- **ReAct** (Thought → Action → Observation): adequado a pedidos diretos, reage ao retorno das tools. Limite de recursão como guardrail.
- **Plan-and-Execute** (planner → executor → replanner): sequência explícita de passos, com teto de 8 passos. O plano melhora a coerência global, mas envelhece, e o replanner existe para isso.
- **Reflection:** uma camada crítica sobre outra estratégia, com feedback estruturado e **teto de iterações** como critério de parada.
- **Benchmark honesto:** o acerto é medido no **estado do store**, não no texto da resposta. Uma resposta convincente não basta se a tool alterou o estado errado, e uma estratégia sofisticada pode custar muito mais para um problema simples.
- **"A descrição da ferramenta também orienta o modelo"**: o schema da tool é parte do prompt.
- **Uma fábrica única de modelo** (LangChain `ChatOpenAI` → OpenRouter) e **Spec Kit** como processo (`/speckit.*`).
- **A API também é um agente:** `POST /chat` com contrato de resposta (resposta + trace + métricas), registry de estratégias e teste de integração **sem rede**.

## Evidências no código
| Conceito | Onde ver |
| --- | --- |
| ReAct | [`src/strategies/react.ts`](../../opspilot/src/strategies/react.ts) |
| Plan-and-Execute | [`src/strategies/plan-execute.ts`](../../opspilot/src/strategies/plan-execute.ts) |
| Reflection | [`src/strategies/reflect.ts`](../../opspilot/src/strategies/reflect.ts) |
| Trace tipado | [`src/trace/builder.ts`](../../opspilot/src/trace/builder.ts) |
| Arena e benchmark | [`src/arena.ts`](../../opspilot/src/arena.ts), [`src/bench.ts`](../../opspilot/src/bench.ts) |
| Specs | [`specs/001-reasoning-nucleus`](../../opspilot/specs/001-reasoning-nucleus/), [`specs/002-reflection-layer`](../../opspilot/specs/002-reflection-layer/), [`specs/003-chat-api`](../../opspilot/specs/003-chat-api/) |

## Como reproduzir
```bash
cd opspilot && npm ci && cp .env.example .env   # preencha OPENROUTER_API_KEY
npm run arena -- --strategies react,plan-execute
npm run bench
```

## Leituras de apoio
Yao et al., *ReAct* (2023); Wang et al., *Plan-and-Solve* (2023); Shinn et al., *Reflexion* (2023).
