# Unidade 3 — Function Calling e Tool Use

**Tese da unidade:** o cérebro da U2 ganha **mãos**, e toda fronteira externa é tratada como não confiável.

## Aulas
1. Especificando a integração com banco de dados
2. Criando e consultando incidentes no banco com o agente
3. Validando disponibilidade de provedores externos
4. Disponibilizando o agente via MCP

## O que aprendi
- **Persistência real:** da store em memória para **SQLite** (`node:sqlite`) com tabelas `services`, `alerts`, `incidents`, `runbooks`, DDL idempotente, *prepared statements*, `CHECK` de domínio (severidade, status) e `:memory:` nos testes. A Constitution foi atualizada **antes** da nova spec.
- **Um só mundo:** a operação feita pelo agente altera o mesmo estado que a API e o terminal consultam depois.
- **"Schema é prompt":** as descrições das tools foram reescritas seguindo regras de design de schema.
- **Erro como observação:** falha de rede não derruba a execução; vira uma observação que o agente lê para tentar outro caminho ou informar a limitação.
- **Defesas básicas de toda tool externa:** timeout (`AbortSignal`), retry único, validação da resposta com **zod**, falha final sem lançar exceção para fora da tool, `fetch` injetável para testar sem internet.
- **MCP (Model Context Protocol):** o servidor MCP **não é um novo backend**, é outra porta para a mesma store, os mesmos schemas e as mesmas regras. Regra do transporte **stdio**: *stdout pertence ao protocolo*, então logs arbitrários ali corrompem a comunicação.

## Evidências no código
| Conceito | Onde ver |
| --- | --- |
| Store SQLite | [`src/store/sqlite-ops-store.ts`](../../opspilot/src/store/sqlite-ops-store.ts) |
| Tools | [`src/tools/`](../../opspilot/src/tools/) (`list-incidents`, `consultar-runbook`, `check-provider-status`, …) |
| Tool externa resiliente | [`src/tools/check-provider-status.ts`](../../opspilot/src/tools/check-provider-status.ts) |
| Servidor MCP | [`src/mcp/server.ts`](../../opspilot/src/mcp/server.ts) |
| Specs | [`004-sqlite-ops-store`](../../opspilot/specs/004-sqlite-ops-store/), [`005-provider-status-tool`](../../opspilot/specs/005-provider-status-tool/), [`006-mcp-ops-server`](../../opspilot/specs/006-mcp-ops-server/) |

## Como reproduzir
```bash
cd opspilot
npm run dev   # POST /chat
npm run mcp   # servidor MCP (stdio) — registre em .vscode/mcp.json ou .cursor/mcp.json
```
