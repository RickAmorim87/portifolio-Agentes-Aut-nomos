# Arquitetura do OpsPilot (estado final, Unidade 9)

## Visão geral

```mermaid
flowchart LR
    subgraph Clientes
      WR[War Room<br/>React + Vite]
      CURL[curl / testes]
      MCPC[Copilot / Cursor<br/>via MCP]
    end

    WR -->|POST /chat| API
    CURL -->|POST /chat| API
    MCPC -->|stdio| MCP[Servidor MCP]

    subgraph Backend
      API[API Express<br/>zod + CORS + timeout]
      GRAPH[Grafo de produção<br/>LangGraph]
      STORE[(SQLite<br/>ops · conversas · memórias · traces)]
      MCP --> TOOLS
      API --> GRAPH
      GRAPH --> TOOLS[Tools<br/>alertas · incidentes · runbooks · status de provedor]
      TOOLS --> STORE
      GRAPH --> STORE
    end

    GRAPH --> LLM[OpenRouter<br/>modelo primário → fallback]
```

O MCP e a API HTTP são **portas diferentes para a mesma aplicação**: mesma store, mesmos schemas e mesmas regras.

## Fluxo de uma requisição

```mermaid
flowchart TD
    A[POST /chat] --> H{awaitHumanApproval?}
    H -- sim --> P[202 + approvalId<br/>aguarda POST /approvals/:id]
    H -- não --> C[ContextBuilder<br/>system · resumo · janela · memórias]
    P -- aprovado --> C
    C --> R{Roteador<br/>saída estruturada}
    R -->|direto| RE[ReAct]
    R -->|multi-passo| PE[Plan-and-Execute]
    R -->|qualidade| RF[Reflection]
    R -->|incidente completo| T[Equipe: supervisor ⇄ analista · planejador · executor]
    RE --> ANS[Resposta + trace + métricas]
    PE --> ANS
    RF --> ANS
    T --> ANS
    ANS --> L[Refletor de aprendizado<br/>assíncrono → memória semântica]
    ANS --> O[(requests + trace_events<br/>GET /requests/:id · GET /stats)]
```

## Decisões de engenharia

| Decisão | Motivo | Unidade |
| --- | --- | --- |
| Trace tipado desde o início | Auditoria e comparação de estratégias | 2 |
| Acerto do benchmark medido no estado do store | Resposta convincente ≠ ação correta | 2 |
| Schema da tool é prompt | A descrição orienta o modelo | 3 |
| Erro de tool vira observação | A falha de rede não derruba a execução | 3 |
| MCP reutiliza a mesma store | Evita um segundo backend | 3 |
| Embeddings locais + threshold | Sem serviço externo e sem ruído no contexto | 4 |
| Contexto com orçamento por seção | Evita *context rot* | 5 |
| Roteador com saída estruturada | O cliente não precisa escolher a estratégia | 6 |
| Fallback e 503 honesto | Resiliência sem esconder falhas | 6 |
| Logs só com metadados | Privacidade; a regra é testada | 7 |
| Aprovação humana antes de agir | Ação destrutiva exige um humano | 7 |
| Interface como cliente da API | Lógica centralizada no backend | 8 |
| Supervisor não executa; papéis restritos | Separação de responsabilidades | 9 |
