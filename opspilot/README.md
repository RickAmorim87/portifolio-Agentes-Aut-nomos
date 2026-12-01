# OpsPilot

Copiloto de plantão para alertas e incidentes: agente LangGraph/Express + **War Room** web (chat com raciocínio auditável).
Este diretório é o estado final do projeto (Unidade 9). O contexto completo está no [README do portfólio](../README.md) e nas [notas por unidade](../docs/modulos/).

```bash
npm ci
cp .env.example .env     # OPENROUTER_API_KEY (+ OPENROUTER_MODEL e OPENROUTER_MODEL_FALLBACK)
npm run dev              # API em :3000
npm test && npm run typecheck

cd web && npm ci && npm run dev   # War Room em :5173/opspilot/
```

| Comando | Descrição |
| --- | --- |
| `npm run dev` | API OpsPilot |
| `npm run arena` / `npm run bench` | Compara estratégias de raciocínio / benchmark por estado do store |
| `npm run mcp` | Servidor MCP via stdio |
| `npm run web:dev` | War Room (Vite) |

O deploy da War Room no GitHub Pages é feito pelo workflow na raiz do portfólio (`.github/workflows/pages.yml`).
