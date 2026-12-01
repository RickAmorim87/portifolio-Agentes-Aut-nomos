# Unidade 8 — Projeto Prático: OpsPilot publicado

**Tese da unidade:** a interface é só mais um cliente. Raciocínio, memória, banco, grafo e tools continuam no backend.

## Aulas
1. Implementando a War Room e modificando a memória do agente
2. Publicando a War Room no GitHub Pages

## O que aprendi
- **Instruções de design para o agente de código:** instruction com escopo `applyTo: "web/**"`, uma especialização sob demanda.
- **War Room** (React + Vite + TypeScript): chat sobre o `POST /chat`, "ver raciocínio" renderizando o trace tipado (rota, motivo, tools), e o `202` da U7 virando um **cartão de aprovar/negar**.
- **URL da API configurável** (engrenagem, guardada em `localStorage`) e **CORS configurável** no backend.
- **Validação da memória na própria UI:** uma preferência aprendida passa a influenciar o pedido de organizar o plantão.
- **CI/CD com GitHub Actions → GitHub Pages:** build do front, upload do artefato, deploy. Permissões `pages: write` e `id-token: write`, e o **`base` do Vite** igual ao caminho do project site. Falhas de build foram corrigidas com o próprio agente.
- **Arquitetura de demo:** o Pages hospeda só o front estático; o backend roda local, exposto temporariamente por um túnel.

## Evidências no código
| Conceito | Onde ver |
| --- | --- |
| Front | [`opspilot/web/`](../../opspilot/web/) |
| Cartão de aprovação / trace | [`ApprovalCard.tsx`](../../opspilot/web/src/components/ApprovalCard.tsx), [`TraceDrawer.tsx`](../../opspilot/web/src/components/TraceDrawer.tsx) |
| CORS | [`src/http/cors.ts`](../../opspilot/src/http/cors.ts) |
| Deploy (neste portfólio) | [`.github/workflows/pages.yml`](../../.github/workflows/pages.yml) |
| Specs | [`016-war-room-web`](../../opspilot/specs/016-war-room-web/), [`017-pages-web-deploy`](../../opspilot/specs/017-pages-web-deploy/) |

## Como reproduzir
```bash
cd opspilot && npm run dev                     # API em :3000
cd opspilot/web && npm ci && npm run dev       # War Room em :5173/opspilot/
```
