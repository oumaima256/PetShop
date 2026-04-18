<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
  <title>PetShop</title>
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
      padding: 50px 60px;
      text-align: center;
      box-shadow: 0 20px 60px rgba(0,0,0,0.2);
    }
    .logo { font-size: 60px; margin-bottom: 10px; }
    h1 { color: #4a4a8a; font-size: 2.2rem; margin-bottom: 8px; }
    p  { color: #888; margin-bottom: 30px; }
    a {
      background: linear-gradient(135deg, #667eea, #764ba2);
      color: white;
      text-decoration: none;
      padding: 14px 36px;
      border-radius: 30px;
      font-size: 1rem;
      font-weight: 600;
      transition: opacity 0.2s;
    }
    a:hover { opacity: 0.85; }
  </style>
</head>
<body>
  <div class="card">
    <div class="logo">🐾</div>
    <h1>PetShop</h1>
    <p>Achetez et vendez vos animaux en toute simplicité</p>
    <a href="connexion">Se connecter</a>
  </div>
</body>
</html>