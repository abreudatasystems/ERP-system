# ABYON

Camada **white-label** (marca) que roda **sobre o ERPNext**. Este app não
substitui o ERPNext — ele apenas troca a identidade visual (logo, nome,
favicon, tela de login, cores e rodapé) para **ABYON**, mantendo todo o motor
ERPNext intacto e **atualizável**.

## O que este app faz

- Define o logo, o favicon e o splash como ABYON (`abyon/public/images/`).
- Aplica as cores da marca via CSS (`abyon/public/css/abyon.css`).
- Ajusta as configurações do site (Navbar Settings, Website Settings, System
  Settings) para exibir "ABYON" após a instalação (`abyon/install.py`).

## Como personalizar

| O que mudar        | Arquivo                                    |
|--------------------|--------------------------------------------|
| Logo               | `abyon/public/images/abyon-logo.svg`       |
| Favicon            | `abyon/public/images/abyon-favicon.svg`    |
| Cores da marca     | `abyon/public/css/abyon.css` (`:root`)     |
| Nome / rodapé      | `abyon/install.py` (constantes no topo)    |

Depois de alterar, rode `bench build` e `bench --site SEU_SITE migrate`.

## Instalação (em um bench já existente)

```sh
bench get-app abyon /caminho/para/abyon
bench --site seu-site.localhost install-app abyon
bench --site seu-site.localhost migrate
bench build
```

## Licença

GNU General Public License v3 — ver `license.txt`. Por usar o ERPNext (GPLv3),
qualquer redistribuição deve manter o código-fonte aberto sob a GPLv3 e remover
as marcas registradas "ERPNext"/"Frappe" do material de divulgação.
