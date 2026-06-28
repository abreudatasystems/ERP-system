// ABYON - ajustes de marca no desk.
// Garante o titulo "ABYON" na aba do navegador mesmo antes do carregamento
// completo das configuracoes do site.
frappe.provide("abyon");

$(document).ready(function () {
	if (document.title === "Frappe" || document.title === "ERPNext") {
		document.title = "ABYON";
	}
});
