import frappe

print("Checking available Portuguese languages...")
langs = frappe.get_all("Language", fields=["name", "language_name"])
for l in langs:
    if "port" in l.language_name.lower() or "pt" in l.name.lower():
        print(f"Found language: {l.name} - {l.language_name}")

doc = frappe.get_single("System Settings")
print(f"Current language is: {doc.language}")

try:
    doc.language = "pt-BR"
    doc.flags.ignore_permissions = True
    doc.flags.ignore_mandatory = True
    doc.save()
    frappe.db.commit()
    frappe.clear_cache()
    print("Language successfully set to pt-BR in System Settings.")
except Exception as e:
    print(f"Error setting language: {e}")
