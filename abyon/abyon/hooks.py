app_name = "abyon"
app_title = "ABYON"
app_publisher = "Abyon Data Systems"
app_description = "ABYON - Sistema de Gestao Empresarial (white-label sobre ERPNext)"
app_email = "abreudatasystems@gmail.com"
app_license = "GNU General Public License (v3)"

# ---------------------------------------------------------------------------
# White-label / Identidade visual ABYON
# ---------------------------------------------------------------------------
# Logo exibido na barra de navegacao, tela de login e launcher de apps.
app_logo_url = "/assets/abyon/images/abyon-logo.svg"

# CSS e JS injetados em TODAS as paginas do desk (/app).
# E aqui que aplicamos as cores e escondemos a marca ERPNext/Frappe.
app_include_css = "/assets/abyon/css/abyon.css"
app_include_js = "/assets/abyon/js/abyon.js"

# CSS/JS do portal (site publico / paginas web).
web_include_css = "/assets/abyon/css/abyon.css"

# Favicon e splash do site publico.
website_context = {
	"favicon": "/assets/abyon/images/abyon-favicon.svg",
	"splash_image": "/assets/abyon/images/abyon-splash.svg",
	"brand_html": "ABYON",
}

# ---------------------------------------------------------------------------
# Apos instalar o app, aplica a marca ABYON nas configuracoes do site.
# ---------------------------------------------------------------------------
after_install = "abyon.install.after_install"
after_migrate = "abyon.install.after_install"
