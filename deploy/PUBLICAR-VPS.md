# Publicar o ABYON em produção (VPS)

Guia para colocar o ABYON no ar na internet, com domínio e HTTPS.

## 1. Onde hospedar — recomendação

Para ERPNext, um **VPS Linux** é o melhor custo-benefício. Sugestões por perfil:

| Provedor          | Plano inicial sugerido        | Preço aprox. | Quando escolher                 |
|-------------------|-------------------------------|--------------|---------------------------------|
| **Hetzner Cloud** | CX22 — 2 vCPU / 4 GB / 40 GB  | ~€5/mês      | **Melhor custo-benefício** (UE) |
| **DigitalOcean**  | Droplet 2 vCPU / 4 GB         | ~US$24/mês   | Painel simples, docs em PT      |
| **Contabo**       | VPS S — 4 vCPU / 8 GB         | ~€6/mês      | Mais RAM por menos $            |
| **AWS Lightsail** | 2 GB (mínimo) / 4 GB (ideal)  | ~US$12+/mês  | Já usa AWS                      |

**Mínimo realista para produção:** 2 vCPU e **4 GB de RAM** (8 GB se vários
usuários). Sistema: **Ubuntu 22.04 LTS**.

> Alternativa gerenciada: **Frappe Cloud** (frappecloud.com) cuida de tudo, mas
> o white-label completo é limitado e o custo mensal é maior. Bom se você não
> quer administrar servidor.

## 2. Preparar o servidor

Conecte por SSH e instale o Docker:

```bash
ssh root@SEU_IP
curl -fsSL https://get.docker.com | sh
```

Envie a pasta `deploy/` para o servidor (do seu PC):

```bash
scp -r deploy root@SEU_IP:/opt/abyon
```

## 3. Configurar para produção

No servidor, em `/opt/abyon`, edite o `.env`:

```bash
cd /opt/abyon
cp .env.example .env
nano .env
```

Defina:

```ini
SITE_NAME=erp.suaempresa.com.br      # seu domínio real
ADMIN_PASSWORD=UMA_SENHA_FORTE        # troque!
DB_ROOT_PASSWORD=OUTRA_SENHA_FORTE    # troque!
HTTP_PORT=8080
```

Suba:

```bash
./iniciar.sh
./aplicar-marca-abyon.sh
```

## 4. Domínio + HTTPS (Caddy — HTTPS automático)

Aponte o DNS do seu domínio (registro **A**) para o IP do VPS. Depois adicione
um proxy reverso com HTTPS automático criando `/opt/abyon/caddy-compose.yml`:

```yaml
services:
  caddy:
    image: caddy:2-alpine
    restart: unless-stopped
    ports: ["80:80", "443:443"]
    volumes:
      - ./Caddyfile:/etc/caddy/Caddyfile
      - caddy-data:/data
    networks: ["abyon_abyon"]
volumes:
  caddy-data:
networks:
  abyon_abyon:
    external: true
```

E o `/opt/abyon/Caddyfile`:

```
erp.suaempresa.com.br {
    reverse_proxy frontend:8080
}
```

Suba o Caddy:

```bash
docker compose -f caddy-compose.yml -p abyon-proxy up -d
```

Pronto: **https://erp.suaempresa.com.br** com certificado automático.

> Por segurança, em produção troque a porta do frontend para escutar só
> localmente: no `docker-compose.yml`, em `frontend.ports`, use
> `"127.0.0.1:${HTTP_PORT:-8080}:8080"` (assim só o Caddy acessa).

## 5. Backups (essencial!)

Backup diário do banco + arquivos:

```bash
docker compose -p abyon exec backend \
  bench --site erp.suaempresa.com.br backup --with-files
```

Os backups ficam no volume `sites`. Agende com cron e copie para fora do
servidor (S3, Backblaze, etc.).

## 6. White-label COMPLETO (cores/CSS dentro do sistema)

O `aplicar-marca-abyon.sh` cobre logo/nome/favicon/rodapé. Para incluir as
**cores e o CSS** do app `../abyon` dentro do sistema, gere uma imagem
customizada com o ERPNext **+ o app abyon** seguindo o processo oficial do
[frappe_docker — Custom Apps](https://github.com/frappe/frappe_docker/blob/main/docs/custom-apps.md):

1. Coloque o app `abyon` num repositório git (ex.: o seu).
2. Crie um `apps.json` com `erpnext` (version-15) **e** `abyon`.
3. Faça o build da imagem e aponte `ERPNEXT_IMAGE`/`ERPNEXT_VERSION` no `.env`
   para a sua imagem.
4. No site: `bench --site SEU_SITE install-app abyon`.

## 7. Aviso legal (GPL + marca)

O ERPNext é **GPLv3** com **política de marca registrada**. Ao publicar como
"ABYON" você precisa:

- Manter o **código-fonte aberto** sob a GPLv3 (incluindo suas modificações).
- **Remover** os nomes/logos "ERPNext" e "Frappe" do material de divulgação.
- Pode usar e revender o serviço; **não** pode dizer que é um produto próprio
  fechado nem usar as marcas de terceiros.

Ver `../TRADEMARK_POLICY.md` e `../license.txt`.
