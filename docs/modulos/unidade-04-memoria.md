# Unidade 4 — Memória e Reflexão em Agentes Autônomos

**Tese da unidade:** o modelo não tem memória própria. Quem dá continuidade ao agente é a **engenharia ao redor dele**.

## Aulas
1. Memória episódica para o agente
2. O vector store: spec, implementação e a memória funcionando

## O que aprendi
- **Camadas de memória:** *working memory* (o contexto atual), memória de longa duração e memória **episódica** (histórico de conversa).
- **Memória episódica:** cada conversa tem um `conversationId`, as mensagens são persistidas no SQLite e uma **janela das mensagens recentes** volta ao prompt, sobrevivendo ao reinício da aplicação.
- **Memória semântica:** fatos e preferências por `userId`, recuperados **por significado** com **embeddings locais** (`all-MiniLM-L6-v2`, via `@huggingface/transformers`) e similaridade por produto escalar. Sem serviço vetorial externo, porque a escala do projeto não justifica.
- **Qualidade da recuperação:** `remember` com **deduplicação por similaridade**, `recall` com **top-k e gate de relevância** (limiar mínimo para não injetar ruído) e `forget`.
- **Refletor de aprendizado:** a Reflection da U2 reaproveitada como **loop de aprendizado**. Depois da resposta, de forma assíncrona e com saída estruturada (`{hasLearning, fact}`), ele destila fatos duráveis, ao estilo de *Generative Agents* (observação → reflexão → planejamento).
- Resultado prático: uma preferência aprendida num episódio anterior (por exemplo, "críticos primeiro") influencia uma conversa nova, mesmo sem as mesmas palavras.

## Evidências no código
| Conceito | Onde ver |
| --- | --- |
| Conversa persistente | [`src/store/sqlite-conversation-store.ts`](../../opspilot/src/store/sqlite-conversation-store.ts), [`src/chat/`](../../opspilot/src/chat/) |
| Embeddings e memória | [`src/memory/embeddings.ts`](../../opspilot/src/memory/embeddings.ts), [`src/memory/memory-store.ts`](../../opspilot/src/memory/memory-store.ts) |
| Refletor | [`src/memory/learning-reflector.ts`](../../opspilot/src/memory/learning-reflector.ts) |
| Specs | [`007`](../../opspilot/specs/007-persistent-conversation/), [`008`](../../opspilot/specs/008-semantic-memory/), [`009`](../../opspilot/specs/009-learning-reflector/) |
| Script de 30 turnos | [`scripts/conversa-longa.sh`](../../opspilot/scripts/conversa-longa.sh) |

## Nota
Na primeira execução, o modelo de embeddings é baixado localmente (precisa de internet). Os testes com *fake embedder* rodam offline.
