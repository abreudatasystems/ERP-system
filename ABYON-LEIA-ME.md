# ABYON — visão geral

Este projeto é o **ABYON**, um sistema de gestão empresarial construído como
**white-label sobre o ERPNext** (motor open-source, GPLv3). A marca, o visual e
a operação são ABYON; o motor continua sendo o ERPNext — o que garante que você
**recebe as atualizações** do ERPNext sem reescrever nada.

## Estrutura

| Pasta / arquivo            | O que é                                                        |
|----------------------------|----------------------------------------------------------------|
| `erpnext/`                 | Motor ERPNext (não alterado — atualizável).                    |
| `abyon/`                   | App de marca ABYON (logo, nome, cores, favicon, rodapé).       |
| `deploy/`                  | Subir tudo no PC ou no servidor com Docker.                    |
| `deploy/README.md`         | **Rodar no seu PC** (passo a passo).                           |
| `deploy/PUBLICAR-VPS.md`   | **Publicar em produção** (onde hospedar, domínio, HTTPS).      |

## Começo rápido (no PC)

```bash
cd deploy
cp .env.example .env
./iniciar.sh                # sobe ERPNext v15 (Docker)
./aplicar-marca-abyon.sh    # aplica a identidade ABYON
# abra http://localhost:8080  (Administrator / admin)
```

## Por que white-label e não "renomear tudo"

Renomear o ERPNext inteiro quebraria o sistema e impediria atualizações. O
white-label troca apenas a **camada de marca** por cima, mantendo o motor
intacto e atualizável. É como empresas profissionalizam um ERP open-source.

## Versão base

ERPNext **v15** (série estável, indicada para produção), fixada no
`deploy/.env` (`ERPNEXT_VERSION=v15`).

## Licença e marca

Baseado no ERPNext (**GPLv3** + política de marca). Ao publicar como ABYON,
mantenha o código aberto sob GPLv3 e remova as marcas "ERPNext"/"Frappe" do
material de divulgação. Detalhes em `deploy/PUBLICAR-VPS.md` (seção 7).
