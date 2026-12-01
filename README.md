# Portfólio — Criação de Agentes Autônomos

Pós-graduação **UniPDS · Engenharia de IA Aplicada** · Disciplina 4: *Criação de Agentes Autônomos*

Este repositório reúne o que construí e aprendi na disciplina: **dois projetos funcionais**, **notas de estudo por unidade** e **uma página de portfólio publicada no GitHub Pages**.

> **Demo:** `https://RickAmorim87.github.io/portifolio-Agentes-Aut-nomos/` (portfólio) · `…/war-room/` (interface do OpsPilot)

## Projetos

| Projeto | O que é | Stack |
| --- | --- | --- |
| [`notas-api/`](./notas-api/) | API REST + CLI de tarefas, feita com um agente de código (GitHub Copilot) usando método: instructions, permissões, spec-driven development, guardrails | Node 22, TypeScript, zod, `node:test` |
| [`opspilot/`](./opspilot/) | Copiloto de plantão para incidentes de um e-commerce fictício: 3 padrões de raciocínio, tools, MCP, memória semântica, orçamento de contexto, grafo com roteador e fallback, observabilidade, human-in-the-loop, War Room web e modo multiagente | LangChain, LangGraph, Express, SQLite, MCP SDK, React + Vite |

## Trilha de estudo (9 unidades, 25 aulas)

| # | Unidade | Ideia central | Notas |
| --- | --- | --- | --- |
| 1 | Arquitetura de agentes de código | Operar um agente de código com método: contexto, permissões, spec e revisão | [ver](./docs/modulos/unidade-01-agentes-de-codigo.md) |
| 2 | Padrões de raciocínio e execução | ReAct, Plan-and-Execute e Reflection comparados com métricas e estado real | [ver](./docs/modulos/unidade-02-padroes-de-raciocinio.md) |
| 3 | Function calling e tool use | SQLite, tools resilientes, erro como observação e servidor MCP | [ver](./docs/modulos/unidade-03-tool-use-e-mcp.md) |
| 4 | Memória e reflexão | Memória episódica, memória semântica com embeddings locais e refletor de aprendizado | [ver](./docs/modulos/unidade-04-memoria.md) |
| 5 | Gerenciamento de contextos | Contexto como orçamento: medição, sumarização em rolo e `ContextBuilder` | [ver](./docs/modulos/unidade-05-contexto.md) |
| 6 | LangGraph e workflows | Grafo de produção, roteador estruturado, retry e fallback de modelo | [ver](./docs/modulos/unidade-06-langgraph.md) |
| 7 | Observabilidade e limites de autonomia | Trace persistido, logs sem conteúdo, `/stats` e aprovação humana | [ver](./docs/modulos/unidade-07-observabilidade.md) |
| 8 | OpsPilot publicado | War Room (React) e deploy no GitHub Pages com Actions | [ver](./docs/modulos/unidade-08-war-room.md) |
| 9 | Multi-agent systems | Supervisor, papéis restritos, blackboard e handoffs rastreáveis | [ver](./docs/modulos/unidade-09-multiagentes.md) |

Visão de arquitetura do OpsPilot: [`docs/arquitetura.md`](./docs/arquitetura.md).

## Competências demonstradas
- **Engenharia de contexto e spec-driven development** (Spec Kit, constitution, specs/plan/tasks versionados em `opspilot/specs/`).
- **Agentes com LLM:** ReAct, Plan-and-Execute, Reflection, roteamento, multiagente.
- **Integração:** function calling, tools com timeout/retry/zod, MCP.
- **Memória e contexto:** embeddings locais, dedup, recall com threshold, sumarização, budgets por seção.
- **Produção:** fallback de modelo, trace persistido, logs estruturados, human-in-the-loop, CI/CD.
- **Guardrails determinísticos:** allow/deny list, pre-commit hook, testes, typecheck.

## Como rodar

```bash
# 1) OpsPilot (API)
cd opspilot
npm ci
cp .env.example .env      # preencha OPENROUTER_API_KEY (modelos ":free" custam zero)
npm run dev               # API em http://localhost:3000
npm test && npm run typecheck

# 2) War Room (front) em outro terminal
cd opspilot/web
npm ci && npm run dev     # http://localhost:5173/opspilot/

# 3) notas-api
cd notas-api && npm ci && npm test
```

Requer **Node 22+**. Na primeira execução da memória semântica, o modelo de embeddings é baixado localmente. Os testes que usam o modelo real exigem internet; os demais rodam offline com fakes.

## Como publicar este repositório
Passo a passo em [`docs/publicar-no-github.md`](./docs/publicar-no-github.md).

## Créditos e procedência
O código-base de `notas-api/` e `opspilot/` vem do material oficial da disciplina (repositório de Thiago Bussola, UniPDS), acompanhando as aulas gravadas. Este portfólio acrescenta a organização, as notas de estudo, a documentação de arquitetura, a página de portfólio e os workflows de CI/Pages. Os `UNIDADE.md` dentro de cada projeto registram o que mudou em relação ao roteiro original. Se você alterou ou estendeu o código por conta própria, descreva suas contribuições em uma seção "O que eu fiz além da aula" aqui.

## Referências
HUYEN, *AI Engineering* (2025) · ALAMMAR; GROOTENDORST, *Hands-On Large Language Models* (2024) · NYGARD, *Release It!* (2018) · RUSSELL; NORVIG, *AIMA* (4ª ed.) · YAO et al., *ReAct* (2023) · WANG et al., *Plan-and-Solve* (2023) · SHINN et al., *Reflexion* (2023) · LIU et al., *Lost in the Middle* (2024) · PARK et al., *Generative Agents* (2023) · Anthropic, *Building Effective Agents* (2024).
