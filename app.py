from flask import Flask, request

app = Flask(__name__)

LOGIN_PAGE = """
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <style>
        body { font-family: Arial, sans-serif; display: flex; justify-content: center; align-items: center; height: 100vh; background: #f4f4f4; margin: 0; }
        .card { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); width: 280px; }
        input { width: 100%; padding: 10px; margin: 8px 0; box-sizing: border-box; border: 1px solid #ccc; border-radius: 4px; }
        button { width: 100%; padding: 10px; background: #007bff; color: white; border: none; border-radius: 4px; cursor: pointer; font-size: 16px; }
        button:hover { background: #0056b3; }
        p { text-align: center; font-weight: bold; }
    </style>
</head>
<body>
    <div class="card">
        <h2 style="text-align:center;">Login</h2>
        <form method="POST">
            <input type="text" name="username" placeholder="Username" required>
            <input type="password" name="password" placeholder="Password" required>
            <button type="submit">Sign In</button>
        </form>
        <p style="color: {{ color }};">{{ msg }}</p>
    </div>
</body>
</html>
"""

@app.route("/", methods=["GET", "POST"])
def hello():
    msg = ""
    color = "red"
    if request.method == "POST":
        if request.form.get("username") == "admin" and request.form.get("password") == "password123":
            msg = "Login Successful!"
            color = "green"
        else:
            msg = "Invalid Credentials"
    return LOGIN_PAGE.replace("{{ msg }}", msg).replace("{{ color }}", color)

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=80)
