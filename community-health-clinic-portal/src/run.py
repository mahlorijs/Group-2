from dotenv import load_dotenv
load_dotenv()

from app import create_app


app = create_app()

def create_app():
    app = Flask(__name__)

    @app.route("/")
    def home():
        return template("index.html")

    return app
    @app.route("/register")
    def register():
        return template("register.html")

    return app
    @app.route("/profile")
    def profile():
        return template("profile.html")

    return app

if __name__ == "__main__":
    app.run(debug=True)
