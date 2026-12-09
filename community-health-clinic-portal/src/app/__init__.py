"""Community Health Clinic Portal - Flask application factory."""
import os
from datetime import timedelta
from flask import Flask


from flask import Flask


def create_app():
    app = Flask(__name__)

    # Import route modules
    from .routes import main, auth, booking, doctors, health, staff, admin

    # Register website routes
    app.register_blueprint(main.bp)
    app.register_blueprint(auth.bp)
    app.register_blueprint(booking.bp)
    app.register_blueprint(doctors.bp)
    app.register_blueprint(health.bp)
    app.register_blueprint(staff.bp)
    app.register_blueprint(admin.bp)

    return app



def create_app():
    app = Flask(__name__)
    app.config["SECRET_KEY"] = os.getenv("SECRET_KEY", "dev-only")
    # Automatic logout after inactivity (Module A)
    minutes = int(os.getenv("SESSION_TIMEOUT_MINUTES", "15"))
    app.config["PERMANENT_SESSION_LIFETIME"] = timedelta(minutes=minutes)

    from .routes import main, auth, booking, doctors, health, staff, admin
    for module in (main, auth, booking, doctors, health, staff, admin):
        app.register_blueprint(module.bp)

    return app
