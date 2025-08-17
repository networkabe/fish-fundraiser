<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Fish Fundraiser</title>
  <style>
    :root {
      --bg: #0f172a;
      --card: #111827;
      --text: #e5e7eb;
      --accent: #22c55e;
    }
    body {
      margin: 0;
      min-height: 100vh;
      font-family: system-ui, -apple-system, Segoe UI, Roboto, Helvetica, Arial;
      background: radial-gradient(1200px 800px at 20% 10%, #111827, var(--bg));
      color: var(--text);
      display: grid;
      place-items: center;
    }
    .card {
      width: min(92vw, 500px);
      background: rgba(255,255,255,0.03);
      border: 1px solid rgba(255,255,255,0.1);
      border-radius: 20px;
      padding: 28px;
      box-shadow: 0 20px 60px rgba(0,0,0,.35);
      text-align: center;
      backdrop-filter: blur(6px);
    }
    h1 {
      margin: 0 0 12px;
      font-size: 1.8rem;
    }
    p { opacity: .85; margin: 6px 0 22px; }
    button {
      background: var(--accent);
      border: none;
      color: #0b1320;
      font-size: 16px;
      font-weight: 700;
      padding: 14px 22px;
      border-radius: 999px;
      cursor: pointer;
      transition: transform .08s ease;
    }
    button:active { transform: translateY(1px) scale(.98); }
  </style>
</head>
<body>
  <div class="card">
    <h1>Would you like to buy a fish plate?</h1>
    <p>Each plate is $15. Payment accepted by Cash or Zelle only. 💛</p>
    <button onclick="askToBuy()">Yes, I'm interested</button>
  </div>

  <script>
    function askToBuy() {
      let qty = prompt("Awesome! How many plates would you like? Each is $15.");
      if (qty && !isNaN(qty) && Number(qty) > 0) {
        const total = Number(qty) * 15;
        alert(`Great! You ordered ${qty} plate(s). Total: $${total}. Please pay via Cash or Zelle. Thank you for supporting!`);
      } else {
        alert("No problem! Thanks for checking out our fundraiser.");
      }
    }
  </script>
</body>
</html>
