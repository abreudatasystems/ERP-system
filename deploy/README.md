# ABYON — rodar no seu PC

Sobe o **ERPNext v15** (motor) com a marca **ABYON** por cima, usando Docker.
É o caminho "ligar e funcionar".

## Pré-requisitos (instale uma vez)

- **Docker Desktop** (Windows/Mac) ou **Docker Engine + Compose** (Linux)
  → https://docs.docker.com/get-docker/
- 4 GB de RAM livres recomendados.

> No Windows, abra o **Docker Desktop** e espere ficar "Running" antes de continuar.

## Passo a passo

```bash
cd deploy
cp .env.example .env        # ajuste senhas/porta se quiser
./iniciar.sh                # sobe tudo (1ª vez baixa ~2 GB, demora alguns min)
```

Quando aparecer **"ABYON no ar!"**, abra no navegador:

- **http://localhost:8080**
- Usuário: `Administrator`
- Senha: a do `.env` (`admin` por padrão)

Depois aplique a identidade visual ABYON:

```bash
./aplicar-marca-abyon.sh    # troca logo, nome, favicon e rodapé para ABYON
```

Recarregue a página com **Ctrl+Shift+R**.

## Comandos do dia a dia

| Ação                                   | Comando                        |
|----------------------------------------|--------------------------------|
| Subir                                  | `./iniciar.sh`                 |
| Parar (mantém os dados)                | `./parar.sh`                   |
| Parar e **apagar tudo** (zera o banco) | `./parar.sh --apagar-tudo`     |
| **Atualizar** (ERPNext v15 + migrar)   | `git pull` e depois `./atualizar.sh` |
| Reaplicar a marca ABYON                | `./aplicar-marca-abyon.sh`     |
| Ver logs                               | `docker compose -p abyon logs -f` |

## O que cada coisa faz

- `docker-compose.yml` — sobe banco (MariaDB), Redis, workers e o ERPNext v15.
- `.env` — versão, nome do site, senhas e porta.
- `aplicar-marca-abyon.sh` — aplica logo/nome/favicon/rodapé **ABYON** no site.
- `branding/` — os arquivos de logo (troque por sua arte e rode o script de novo).

## Observações sobre o white-label

Este caminho rápido troca **logo, nome, favicon e rodapé** (nível de dados).
Para o white-label **completo** (cores e CSS dentro do sistema, esconder 100%
das marcas), use o app `../abyon` numa imagem customizada — veja
[`PUBLICAR-VPS.md`](./PUBLICAR-VPS.md).

## Problemas comuns

- **Porta 8080 ocupada** → mude `HTTP_PORT` no `.env` e rode `./iniciar.sh` de novo.
- **Site demora a criar** → acompanhe com `docker compose -p abyon logs -f create-site`.
- **Docker não encontrado** → confirme que o Docker Desktop está aberto/rodando.
