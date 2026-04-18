<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
  <title>Tableau de bord — PetShop</title>
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body {
      font-family: 'Segoe UI', sans-serif;
      background: #f0f2f8;
      min-height: 100vh;
    }
    /* ── HEADER ── */
    header {
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      color: white;
      padding: 18px 40px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      box-shadow: 0 4px 15px rgba(102,126,234,0.4);
    }
    header .brand { font-size: 1.4rem; font-weight: 700; }
    header .brand span { margin-right: 8px; }
    header .user-info { font-size: 0.95rem; opacity: 0.9; }
    header a {
      color: white;
      text-decoration: none;
      background: rgba(255,255,255,0.2);
      padding: 8px 18px;
      border-radius: 20px;
      font-size: 0.88rem;
      transition: background 0.2s;
    }
    header a:hover { background: rgba(255,255,255,0.35); }

    /* ── CONTENU ── */
    .container { max-width: 900px; margin: 36px auto; padding: 0 20px; }

    /* ── BADGE ROLE ── */
    .badge {
      display: inline-block;
      padding: 4px 14px;
      border-radius: 20px;
      font-size: 0.8rem;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: 0.5px;
      margin-left: 8px;
    }
    .badge-vendeur  { background: #fff3cd; color: #856404; }
    .badge-acheteur { background: #d1ecf1; color: #0c5460; }

    /* ── SECTION CARD ── */
    .section-card {
      background: white;
      border-radius: 14px;
      padding: 28px 32px;
      margin-bottom: 28px;
      box-shadow: 0 4px 20px rgba(0,0,0,0.07);
    }
    .section-card h3 {
      color: #4a4a8a;
      margin-bottom: 20px;
      font-size: 1.15rem;
      border-left: 4px solid #667eea;
      padding-left: 12px;
    }

    /* ── FORMULAIRE AJOUT ── */
    .form-row { display: flex; gap: 14px; flex-wrap: wrap; align-items: flex-end; }
    .form-group { display: flex; flex-direction: column; flex: 1; min-width: 130px; }
    .form-group label { font-size: 0.85rem; color: #666; margin-bottom: 5px; font-weight: 600; }
    .form-group input {
      padding: 10px 13px;
      border: 1.5px solid #ddd;
      border-radius: 8px;
      font-size: 0.93rem;
      outline: none;
      transition: border-color 0.2s;
    }
    .form-group input:focus { border-color: #667eea; }
    .btn-add {
      background: linear-gradient(135deg, #667eea, #764ba2);
      color: white;
      border: none;
      padding: 10px 24px;
      border-radius: 8px;
      font-weight: 700;
      cursor: pointer;
      font-size: 0.93rem;
      white-space: nowrap;
      transition: opacity 0.2s;
    }
    .btn-add:hover { opacity: 0.88; }

    /* ── TABLE ── */
    table {
      width: 100%;
      border-collapse: collapse;
      font-size: 0.93rem;
    }
    thead tr { background: linear-gradient(135deg, #667eea, #764ba2); color: white; }
    thead th { padding: 12px 16px; text-align: left; font-weight: 600; }
    thead th:first-child { border-radius: 8px 0 0 0; }
    thead th:last-child  { border-radius: 0 8px 0 0; }
    tbody tr { border-bottom: 1px solid #f0f0f0; transition: background 0.15s; }
    tbody tr:hover { background: #f7f8ff; }
    tbody td { padding: 11px 16px; color: #444; }

    /* ── STATUT ── */
    .statut-dispo {
      background: #d4edda; color: #155724;
      padding: 4px 12px; border-radius: 12px;
      font-size: 0.82rem; font-weight: 700;
    }
    .statut-achete {
      background: #f8d7da; color: #721c24;
      padding: 4px 12px; border-radius: 12px;
      font-size: 0.82rem; font-weight: 700;
    }

    /* ── BOUTONS TABLE ── */
    .btn-supprimer {
      background: #ff4d4d;
      color: white;
      border: none;
      padding: 6px 16px;
      border-radius: 6px;
      cursor: pointer;
      font-size: 0.85rem;
      font-weight: 600;
      transition: background 0.2s;
    }
    .btn-supprimer:hover { background: #cc0000; }
    .btn-acheter {
      background: #28a745;
      color: white;
      border: none;
      padding: 6px 16px;
      border-radius: 6px;
      cursor: pointer;
      font-size: 0.85rem;
      font-weight: 600;
      transition: background 0.2s;
    }
    .btn-acheter:hover { background: #1e7e34; }

    /* ── VENDEUR SECTION (acheteur) ── */
    .vendeur-header {
      display: flex;
      align-items: center;
      gap: 10px;
      margin-bottom: 14px;
    }
    .vendeur-avatar {
      width: 42px; height: 42px;
      background: linear-gradient(135deg, #667eea, #764ba2);
      border-radius: 50%;
      display: flex; align-items: center; justify-content: center;
      color: white; font-weight: 700; font-size: 1.1rem;
    }
    .vendeur-name { font-weight: 700; color: #333; font-size: 1rem; }
    .vendeur-contact { color: #888; font-size: 0.85rem; }

    /* ── VIDE ── */
    .empty {
      text-align: center;
      padding: 30px;
      color: #aaa;
      font-style: italic;
    }
  </style>
</head>
<body>

<header>
  <div class="brand"><span>🐾</span>PetShop</div>
  <div class="user-info">
    👤 ${sessionScope.utilisateurConnecte.nom}
    <c:choose>
      <c:when test="${sessionScope.utilisateurConnecte.role == 'VENDEUR'}">
        <span class="badge badge-vendeur">🏪 Vendeur</span>
      </c:when>
      <c:otherwise>
        <span class="badge badge-acheteur">🛒 Acheteur</span>
      </c:otherwise>
    </c:choose>
  </div>
  <a href="connexion">🔄 Changer de compte</a>
</header>

<div class="container">

  <%-- ===== VUE VENDEUR ===== --%>
  <c:if test="${sessionScope.utilisateurConnecte.role == 'VENDEUR'}">

    <div class="section-card">
      <h3>➕ Mettre un animal en vente</h3>
      <form action="animaux" method="post">
        <div class="form-row">
          <div class="form-group">
            <label>Nom de l'animal</label>
            <input type="text" name="nom" placeholder="Ex: Rex" required/>
          </div>
          <div class="form-group">
            <label>Type</label>
            <input type="text" name="type" placeholder="Ex: Chien" required/>
          </div>
          <div class="form-group">
            <label>Prix (DT)</label>
            <input type="number" name="prix" placeholder="0.00" step="0.01" min="0" required/>
          </div>
          <button type="submit" class="btn-add">Ajouter</button>
        </div>
      </form>
    </div>

    <div class="section-card">
      <h3>📋 Mes animaux</h3>
      <c:choose>
        <c:when test="${empty animaux}">
          <div class="empty">🐾 Aucun animal en vente pour l'instant.</div>
        </c:when>
        <c:otherwise>
          <table>
            <thead>
              <tr>
                <th>Nom</th><th>Type</th><th>Prix</th><th>Statut</th><th>Action</th>
              </tr>
            </thead>
            <tbody>
              <c:forEach var="a" items="${animaux}">
                <tr>
                  <td><strong>${a.nom}</strong></td>
                  <td>${a.type}</td>
                  <td>${a.prix} DT</td>
                  <td>
                    <c:choose>
                      <c:when test="${a.achete}">
                        <span class="statut-achete">✔ Acheté</span>
                      </c:when>
                      <c:otherwise>
                        <span class="statut-dispo">● Disponible</span>
                      </c:otherwise>
                    </c:choose>
                  </td>
                  <td>
                    <c:if test="${not a.achete}">
                      <form action="supprimer" method="post">
                        <input type="hidden" name="id" value="${a.id}"/>
                        <button type="submit" class="btn-supprimer">🗑 Supprimer</button>
                      </form>
                    </c:if>
                  </td>
                </tr>
              </c:forEach>
            </tbody>
          </table>
        </c:otherwise>
      </c:choose>
    </div>

  </c:if>

  <%-- ===== VUE ACHETEUR ===== --%>
  <c:if test="${sessionScope.utilisateurConnecte.role == 'ACHETEUR'}">
    <c:choose>
      <c:when test="${empty vendeurs}">
        <div class="section-card">
          <div class="empty">🏪 Aucun vendeur enregistré pour l'instant.</div>
        </div>
      </c:when>
      <c:otherwise>
        <c:forEach var="v" items="${vendeurs}">
          <div class="section-card">
            <div class="vendeur-header">
              <div class="vendeur-avatar">
                ${v.nom.substring(0,1).toUpperCase()}
              </div>
              <div>
                <div class="vendeur-name">${v.nom}</div>
                <div class="vendeur-contact">📧 ${v.contact}</div>
              </div>
            </div>
            <table>
              <thead>
                <tr><th>Nom</th><th>Type</th><th>Prix</th><th>Action</th></tr>
              </thead>
              <tbody>
                <c:forEach var="a" items="${animaux}">
                  <c:if test="${a.idVendeur == v.id}">
                    <tr>
                      <td><strong>${a.nom}</strong></td>
                      <td>${a.type}</td>
                      <td>${a.prix} DT</td>
                      <td>
                        <c:choose>
                          <c:when test="${a.achete}">
                            <span class="statut-achete">✔ Déjà acheté</span>
                          </c:when>
                          <c:otherwise>
                            <form action="achat" method="post">
                              <input type="hidden" name="idAnimal" value="${a.id}"/>
                              <button type="submit" class="btn-acheter">🛒 Acheter</button>
                            </form>
                          </c:otherwise>
                        </c:choose>
                      </td>
                    </tr>
                  </c:if>
                </c:forEach>
              </tbody>
            </table>
          </div>
        </c:forEach>
      </c:otherwise>
    </c:choose>
  </c:if>

</div>
</body>
</html>