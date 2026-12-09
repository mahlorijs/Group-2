"""Template-backed pages."""

from flask import Blueprint, render_template

bp = Blueprint("main", __name__)

@bp.route("/")
def home():
    return render_template("index.html")


@bp.route("/services")
def services():
    return render_template("services.html")


@bp.route("/contact")
def contact():
    return render_template("contact.html")


@bp.route("/announcements")
def announcements():
    return render_template("announcements.html")


@bp.route("/appointment-confirmation")
def appointment_confirmation():
    return render_template("appointment_confirmation.html")


@bp.route("/book")
def book():
    return render_template("book.html")


@bp.route("/doctors")
def doctors():
    return render_template("doctors.html")


@bp.route("/faq")
def faq():
    return render_template("faq.html")


@bp.route("/health-tips")
def health_tips():
    return render_template("health_tips.html")


@bp.route("/login")
def login():
    return render_template("login.html")


@bp.route("/appointments")
def my_appointments():
    return render_template("my_appointments.html")


@bp.route("/profile")
def profile():
    return render_template("profile.html")


@bp.route("/register")
def register():
    return render_template("register.html")


@bp.route("/reset-password")
def reset_password():
    return render_template("reset_password.html")


@bp.route("/admin")
def admin_dashboard():
    return render_template("admin/dashboard.html")


@bp.route("/admin/content")
def admin_content():
    return render_template("admin/content.html")


@bp.route("/admin/doctors")
def admin_doctors():
    return render_template("admin/doctors.html")


@bp.route("/admin/services")
def admin_services():
    return render_template("admin/services.html")


@bp.route("/admin/users")
def admin_users():
    return render_template("admin/users.html")


@bp.route("/staff/dashboard")
def staff_dashboard():
    return render_template("staff/dashboard.html")


@bp.route("/staff/walk-in")
def staff_walk_in():
    return render_template("staff/walk_in.html")

