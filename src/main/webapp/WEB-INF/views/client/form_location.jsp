<%@ page import="java.util.List" %>
<%@ page import="ma.estkhenifra.location.model.Voiture" %>
<%@ page import="ma.estkhenifra.location.model.Categorie" %>
<%@ page import="java.math.BigDecimal" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Louer une Voiture - Atlas Location</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <!-- Top Navbar -->
    <nav class="navbar" role="navigation" aria-label="Navigation principale">
        <a href="${pageContext.request.contextPath}/home" class="navbar-brand" aria-label="Atlas Location - Accueil">
            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="#ffffff" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="margin-right: 8px;">
                <path d="M19 17h2c.6 0 1-.4 1-1v-3c0-.9-.7-1.7-1.5-1.9C18.7 10.6 16 10 16 10s-1.3-1.4-2.2-2.3c-.5-.4-1.1-.7-1.8-.7H5c-.6 0-1.1.4-1.4.9l-1.4 2.9A3.7 3.7 0 0 0 2 12v4c0 .6.4 1 1 1h2"/>
                <circle cx="7" cy="17" r="2"/>
                <path d="M9 17h6"/>
                <circle cx="17" cy="17" r="2"/>
            </svg>
            <span>Atlas Location</span>
        </a>
        <div class="navbar-actions">
            <div style="display: flex; align-items: center; gap: 15px;">
                <% if (session.getAttribute("user") != null) { %>
                    <span style="color: white;">
                        ${sessionScope.client.prenom} ${sessionScope.client.nom}
                    </span>
                    <form method="POST" action="${pageContext.request.contextPath}/auth/logout" style="display: inline;">
                        <input type="hidden" name="action" value="logout">
                        <button type="submit" class="btn btn-outline">Déconnexion</button>
                    </form>
                <% } else { %>
                    <a href="${pageContext.request.contextPath}/auth/login" class="btn btn-primary">Connexion</a>
                <% } %>
            </div>
        </div>
    </nav>

    <div class="page-container" style="padding: 40px 20px 20px;">
        <main class="main-content" role="main" style="padding: 0; max-width: 700px; margin: 0 auto;">
            <header class="content-header" style="margin-bottom: 24px;">
                <h1 style="font-size: 1.25rem;">Louer une Voiture</h1>
            </header>

            <div class="table-card" style="padding: 24px;">
                <%
                    String error = (String) request.getAttribute("error");
                    if (error != null && !error.isEmpty()) {
                %>
                <div class="error-box">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line></svg>
                    <span>${error}</span>
                </div>
                <%
                    }
                %>

                <form method="POST" action="${pageContext.request.contextPath}/client/location?action=confirm" style="display: flex; flex-direction: column; gap: 20px;">
                    <div>
                        <label for="idVoiture" style="display: block; font-size: 12px; font-weight: 600; color: #1e293b; margin-bottom: 6px; text-transform: uppercase; letter-spacing: 0.025em;">Voiture</label>
                        <select name="id_voiture" id="idVoiture" required onchange="calculatePrice()" class="form-control">
                            <option value="">-- Selectionner une voiture --</option>
                            <%
                                List<Voiture> voitures = (List<Voiture>) request.getAttribute("voitures");
                                if (voitures != null) {
                                    for (int i = 0; i < voitures.size(); i++) {
                                        Voiture v = voitures.get(i);
                                        String prixStr = "";
                                        if (v.getCategorie() != null && v.getCategorie().getPrixBaseJour() != null) {
                                            prixStr = v.getCategorie().getPrixBaseJour().toString();
                                        }
                            %>
                            <option value="<%= v.getIdVoiture() %>" data-prix="<%= prixStr %>"><%= v.getMarque() %> <%= v.getModele() %> - <%= v.getImmatriculation() %> (<%= v.getStatut() %>)</option>
                            <%
                                    }
                                }
                            %>
                        </select>
                    </div>

                    <div id="priceCalculatorCard" class="price-calculator-overlay" style="position: relative; display: block; opacity: 1; visibility: visible; background: var(--bg-primary); padding: 20px; border-radius: var(--radius-lg); border: 1px solid var(--border-color); margin-top: 16px;">
                        <h3 style="margin: 0 0 16px 0; font-size: 1rem; font-weight: 600;">Calcul du Prix de Location</h3>

                        <div class="price-calculator-row" style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px; padding-bottom: 12px; border-bottom: 1px solid var(--border-color);">
                            <span class="price-calculator-label" style="font-size: 13px; color: #64748b;">Voiture :</span>
                            <span class="price-calculator-value" id="priceCarName" style="font-size: 14px; font-weight: 600; color: #1e293b;">
                                <%
                                    Voiture selectedVoiture = (Voiture) request.getAttribute("selectedVoiture");
                                    if (selectedVoiture != null) {
                                        out.print(selectedVoiture.getMarque() + " " + selectedVoiture.getModele());
                                    } else {
                                        out.print("Non selectionnee");
                                    }
                                %>
                            </span>
                        </div>

                        <div class="price-calculator-row" style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px; padding-bottom: 12px; border-bottom: 1px solid var(--border-color);">
                            <span class="price-calculator-label" style="font-size: 13px; color: #64748b;">Prix par jour :</span>
                            <span class="price-calculator-value" id="pricePricePerDay" style="font-size: 14px; font-weight: 600; color: #1e293b;">
                                <%
                                    BigDecimal prixParJour = (BigDecimal) request.getAttribute("prixParJour");
                                    if (prixParJour != null) {
                                        out.print(prixParJour.toString());
                                    } else {
                                        out.print("Non disponible");
                                    }
                                %>
                            </span>
                            <span style="color: #64748b;">DH</span>
                        </div>

                        <div class="price-calculator-row" style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px; padding-bottom: 12px; border-bottom: 1px solid var(--border-color);">
                            <span class="price-calculator-label" style="font-size: 13px; color: #64748b;">Date de debut :</span>
                            <input type="date" id="dateDebut" name="date_debut" required onchange="calculatePrice()" class="form-control" style="width: auto; margin-bottom: 0; padding: 8px 12px; font-size: 14px;">
                        </div>

                        <div class="price-calculator-row" style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px; padding-bottom: 12px; border-bottom: 1px solid var(--border-color);">
                            <span class="price-calculator-label" style="font-size: 13px; color: #64748b;">Date de fin :</span>
                            <input type="date" id="dateFin" name="date_fin" required onchange="calculatePrice()" class="form-control" style="width: auto; margin-bottom: 0; padding: 8px 12px; font-size: 14px;">
                        </div>

                        <div class="price-calculator-row" style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px; padding-bottom: 12px; border-bottom: 1px solid var(--border-color);">
                            <span class="price-calculator-label" style="font-size: 13px; color: #64748b;">Nombre de jours :</span>
                            <span class="price-calculator-value" id="priceNbDays" style="font-size: 14px; font-weight: 600; color: #1e293b;">0</span>
                        </div>

                        <div class="price-calculator-row" style="display: flex; justify-content: space-between; align-items: center; border-top: 1px solid var(--border-color); padding-top: 16px; margin-top: 16px;">
                            <span class="price-calculator-label" style="font-size: 13px; color: #64748b;">Prix Total :</span>
                            <strong class="price-calculator-value" id="priceTotal" style="font-size: 1.25rem; font-weight: 700; color: #2563eb;">0</strong>
                            <span style="color: #64748b;">DH</span>
                        </div>
                    </div>

                    <input type="hidden" name="montant_total" id="hiddenMontantTotal" value="">

                    <div style="display: flex; gap: 12px; margin-top: 8px;">
                        <button type="submit" class="btn btn-primary" style="flex: 1; padding: 12px;">Reserver</button>
                        <a href="${pageContext.request.contextPath}/client/location?action=dashboard" class="btn btn-outline" style="flex: 1; text-align: center; padding: 12px;">Annuler</a>
                    </div>
                </form>
            </div>

            <div style="margin-top: 20px; text-align: center;">
                <a href="${pageContext.request.contextPath}/client/location?action=dashboard" class="btn btn-outline">Retour au tableau de bord</a>
            </div>
        </main>
    </div>

    <script>
        // Price Calculator Logic - Pure JavaScript
        function calculatePrice() {
            const voitureSelect = document.getElementById('idVoiture');
            const dateDebutInput = document.getElementById('dateDebut');
            const dateFinInput = document.getElementById('dateFin');
            const priceNbDays = document.getElementById('priceNbDays');
            const priceTotal = document.getElementById('priceTotal');
            const hiddenMontantTotal = document.getElementById('hiddenMontantTotal');
            const priceCarName = document.getElementById('priceCarName');
            const pricePricePerDay = document.getElementById('pricePricePerDay');

            // Get selected option's data-prix attribute
            const selectedOption = voitureSelect.options[voitureSelect.selectedIndex];
            const idVoiture = parseInt(voitureSelect.value);

            // Update car name display
            if (selectedOption && selectedOption.text) {
                priceCarName.textContent = selectedOption.text.split(' - ')[0];
            } else {
                priceCarName.textContent = 'Non selectionnee';
            }

            // Get daily price from data attribute
            const prixParJour = selectedOption && selectedOption.dataset ? parseFloat(selectedOption.dataset.prix) : 0;

            // Update daily price display
            if (prixParJour > 0) {
                pricePricePerDay.textContent = prixParJour.toFixed(2);
            } else {
                pricePricePerDay.textContent = 'Non disponible';
            }

            // Calculate days between dates
            const debutStr = dateDebutInput.value;
            const finStr = dateFinInput.value;

            if (!debutStr || !finStr) {
                priceNbDays.textContent = '0';
                priceTotal.textContent = '0';
                hiddenMontantTotal.value = '';
                return;
            }

            const debut = new Date(debutStr);
            const fin = new Date(finStr);

            if (isNaN(debut) || isNaN(fin)) {
                priceNbDays.textContent = '0';
                priceTotal.textContent = '0';
                hiddenMontantTotal.value = '';
                return;
            }

            // Calculate number of days (inclusive)
            const diffTime = Math.abs(fin - debut);
            const diffDays = Math.max(Math.ceil(diffTime / (1000 * 60 * 60 * 24)), 1);

            priceNbDays.textContent = diffDays;

            // Calculate total price
            const totalPrice = (prixParJour * diffDays).toFixed(2);
            priceTotal.textContent = totalPrice;
            hiddenMontantTotal.value = totalPrice;
        }

        // Initialize on page load
        window.onload = calculatePrice;

        // Add event listeners
        document.getElementById('idVoiture').addEventListener('change', calculatePrice);
        document.getElementById('dateDebut').addEventListener('change', calculatePrice);
        document.getElementById('dateFin').addEventListener('change', calculatePrice);
    </script>

</body>
</html>