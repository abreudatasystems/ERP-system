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
