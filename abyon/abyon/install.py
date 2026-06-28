import frappe

# Identidade da marca ABYON aplicada nas configuracoes do site.
BRAND = "ABYON"
LOGO = "/assets/abyon/images/abyon-logo.svg"
FAVICON = "/assets/abyon/images/abyon-favicon.svg"
SPLASH = "/assets/abyon/images/abyon-splash.svg"
COPYRIGHT = "Abyon Data Systems"


def _set_single(doctype: str, values: dict) -> None:
	"""Define campos de um Single DocType, ignorando campos inexistentes."""
	try:
		doc = frappe.get_single(doctype)
	except Exception:
		return

	changed = False
	for field, value in values.items():
		if hasattr(doc, field):
			try:
				doc.set(field, value)
				changed = True
			except Exception:
				continue

	if changed:
		try:
			doc.flags.ignore_permissions = True
			doc.flags.ignore_mandatory = True
			doc.save(ignore_permissions=True)
		except Exception:
			# Nao deixa a instalacao falhar por causa da marca.
			frappe.clear_messages()


def after_install() -> None:
	"""Aplica a identidade ABYON ao site (logo, nome, favicon, rodape)."""
	# Barra de navegacao (logo e marca do desk).
	_set_single(
		"Navbar Settings",
		{
			"app_logo": LOGO,
			"brand_html": f'<span style="font-weight:700;letter-spacing:.5px">{BRAND}</span>',
		},
	)

	# Configuracoes do site / portal publico.
	_set_single(
		"Website Settings",
		{
			"app_name": BRAND,
			"app_logo": LOGO,
			"banner_image": LOGO,
			"favicon": FAVICON,
			"splash_image": SPLASH,
			"footer_powered": f"&copy; {COPYRIGHT}",
			"copyright": COPYRIGHT,
			"brand_html": BRAND,
			"hide_footer_signup": 1,
			"disable_signup": 0,
		},
	)

	# Nome da aplicacao exibido no titulo do navegador / login.
	_set_single("System Settings", {"app_name": BRAND})

	frappe.db.commit()
