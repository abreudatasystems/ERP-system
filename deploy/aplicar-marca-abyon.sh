#!/usr/bin/env bash
# Aplica a identidade visual ABYON ao site ERPNext que esta rodando.
# (logo, nome, favicon e rodape). Nao precisa reconstruir imagem.
# Uso: ./aplicar-marca-abyon.sh
set -euo pipefail
cd "$(dirname "$0")"

PROJECT="abyon"
# shellcheck disable=SC1091
[ -f .env ] && { set -a; . ./.env; set +a; }
SITE="${SITE_NAME:-abyon.localhost}"

echo "==> Enviando os arquivos de marca para o conteiner..."
docker compose -p "$PROJECT" cp branding/abyon-logo.svg    backend:/tmp/abyon-logo.svg
docker compose -p "$PROJECT" cp branding/abyon-favicon.svg backend:/tmp/abyon-favicon.svg

echo "==> Aplicando a marca ABYON no site '$SITE'..."
docker compose -p "$PROJECT" exec -T backend bench --site "$SITE" console <<'PYEOF'
import frappe

def upload(path, name):
    with open(path, "rb") as fh:
        content = fh.read()
    f = frappe.get_doc({
        "doctype": "File",
        "file_name": name,
        "is_private": 0,
        "content": content,
    })
    f.save(ignore_permissions=True)
    return f.file_url

logo = upload("/tmp/abyon-logo.svg", "abyon-logo.svg")
favicon = upload("/tmp/abyon-favicon.svg", "abyon-favicon.svg")

def set_single(dt, values):
    doc = frappe.get_single(dt)
    for k, v in values.items():
        if hasattr(doc, k):
            doc.set(k, v)
    doc.flags.ignore_permissions = True
    doc.flags.ignore_mandatory = True
    doc.save(ignore_permissions=True)

set_single("Navbar Settings", {
    "app_logo": logo,
    "brand_html": '<span style="font-weight:700;letter-spacing:.5px">ABYON</span>',
})
set_single("Website Settings", {
    "app_name": "ABYON",
    "app_logo": logo,
    "banner_image": logo,
    "favicon": favicon,
    "footer_powered": "&copy; Abyon Data Systems",
    "copyright": "Abyon Data Systems",
    "brand_html": "ABYON",
})
try:
    set_single("System Settings", {"app_name": "ABYON"})
except Exception:
    pass

frappe.db.commit()
frappe.clear_cache()
print(">> Marca ABYON aplicada com sucesso.")
PYEOF

echo "==> Limpando cache..."
docker compose -p "$PROJECT" exec -T backend bench --site "$SITE" clear-cache >/dev/null 2>&1 || true

echo ""
echo "OK! Recarregue o navegador (Ctrl+Shift+R) para ver a marca ABYON."
