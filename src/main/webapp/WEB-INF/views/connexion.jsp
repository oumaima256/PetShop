<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
  <title>Connexion — PetShop</title>
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body {
      font-family: 'Segoe UI', sans-serif;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
    }
    .card {
      background: white;
      border-radius: 16px;
      padding: 40px 50px;
      width: 380px;
      box-shadow: 0 20px 60px rgba(0,0,0,0.2);
    }
    .logo { text-align: center; font-size: 40px; margin-bottom: 6px; }
    h2 { text-align: center; color: #4a4a8a; margin-bottom: 28px; font-size: 1.5rem; }
    label { display: block; margin-bottom: 5px; color: #555; font-weight: 600; font-size: 0.9rem; }
    input, select {
      width: 100%;
      padding: 11px 14px;
      margin-bottom: 18px;
      border: 1.5px solid #ddd;
      border-radius: 8px;
      font-size: 0.95rem;
      transition: border-color 0.2s;
      outline: none;
    }
    input:focus, select:focus { border-color: #667eea; }
    button {
      width: 100%;
      padding: 13px;
      background: linear-gradient(135deg, #667eea, #764ba2);
      color: white;
      border: none;
      border-radius: 30px;
      font-size: 1rem;
      font-weight: 700;
      cursor: pointer;
      transition: opacity 0.2s;
    }
    button:hover { opacity: 0.88; }
  </style>
</head>
<body>
  <div class="card">
    <div class="logo">🐾</div>
    <h2>Connexion</h2>
    <form action="connexion" method="post">
      <label>Nom</label>
      <input type="text" name="nom" placeholder="Votre nom" required/>

      <label>Email</label>
      <input type="email" name="contact" placeholder="exemple@email.com" required/>

      <label>Rôle</label>
      <select name="role">
        <option value="ACHETEUR">🛒 Acheteur</option>
        <option value="VENDEUR">🏪 Vendeur</option>
      </select>

      <button type="submit">Se connecter →</button>
    </form>
  </div>
</body>
</html>