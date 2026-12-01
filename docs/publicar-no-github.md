# Como publicar este portfólio no GitHub

## 1. Criar o repositório
No GitHub, crie um repositório **vazio** (sem README), por exemplo `portfolio-agentes-autonomos`.

## 2. Enviar o código
Dentro da pasta deste projeto:

```bash
git init
git add .
git commit -m "feat: portfólio de Criação de Agentes Autônomos"
git branch -M main
git remote add origin https://github.com/<seu-usuario>/portfolio-agentes-autonomos.git
git push -u origin main
```

## 3. Ativar o GitHub Pages
**Settings → Pages → Build and deployment → Source = GitHub Actions.**
O workflow [`pages.yml`](../.github/workflows/pages.yml) roda a cada push na `main` e publica:

- `https://<seu-usuario>.github.io/<repo>/`: página de portfólio (`site/`)
- `https://<seu-usuario>.github.io/<repo>/war-room/`: War Room do OpsPilot

O `base` do Vite é calculado a partir do nome do repositório, então nada precisa ser editado.

## 4. Conferir o CI
O workflow [`ci.yml`](../.github/workflows/ci.yml) roda typecheck e testes dos três pacotes. Na aba **Actions** deve aparecer verde. Dois testes de embeddings reais (`MiniLM`) precisam de internet para baixar o modelo; se o runner bloquear, eles podem falhar. Nesse caso, veja a seção abaixo.

## 5. Usar a War Room publicada
O Pages hospeda **só o front-end**. Para a demo completa:

1. Rode a API local (`cd opspilot && npm run dev`).
2. Exponha-a temporariamente (por exemplo, `cloudflared tunnel --url http://localhost:3000`).
3. Na War Room publicada, clique na **engrenagem** e cole a URL da API.
4. Defina `OPSPILOT_CORS_ORIGINS` no `.env` se quiser restringir a origem (padrão: `*`).

## 6. Personalizar antes de divulgar
- Troque `<seu-usuario>` e o nome do repo no `README.md`.
- Adicione uma seção "O que eu fiz além da aula" (suas extensões, exercícios feitos, aprendizados).
- Adicione prints ou um GIF da War Room em `docs/img/` e referencie no README.
- Considere uma licença (`LICENSE`) e revise os créditos da seção "Créditos e procedência".
