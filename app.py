import os
from datetime import datetime, timezone

from dotenv import load_dotenv
import psycopg
from flask import Flask, request, redirect, url_for, render_template

load_dotenv()
DATABASE_URL = os.getenv("DATABASE_URL")

app = Flask(__name__)


class User:
    def __init__(self, user_id, username, email):
        self.user_id = user_id
        self.username = username
        self.email = email


class Workout:
    def __init__(self, workout_id, user_id, exercise_name, workout_date, duration_min, calories_burned):
        self.workout_id = workout_id
        self.user_id = user_id
        self.exercise_name = exercise_name
        self.workout_date = workout_date
        self.duration_min = duration_min
        self.calories_burned = calories_burned


class Meal:
    def __init__(self, meal_id, meal_date, meal_type, servings, calories_consumed, food_name):
        self.meal_id = meal_id
        self.meal_date = meal_date
        self.meal_type = meal_type
        self.servings = servings
        self.calories_consumed = calories_consumed
        self.food_name = food_name


class Biometric:
    def __init__(self, biometric_id, record_date, weight_kg, height_cm, resting_heart_rate, notes):
        self.biometric_id = biometric_id
        self.record_date = record_date
        self.weight_kg = weight_kg
        self.height_cm = height_cm
        self.resting_heart_rate = resting_heart_rate
        self.notes = notes


def get_db_connection():
    return psycopg.connect(DATABASE_URL)


def get_user(db_connection):
    username = "user"

    with db_connection.cursor() as db_cursor:
        db_cursor.execute(
            "SELECT user_id, username, email FROM users WHERE username = %s;",
            (username,),
        )
        row = db_cursor.fetchone()
        if row:
            return User(user_id=row[0], username=row[1], email=row[2])

        db_cursor.execute(
            """
            INSERT INTO users (username, email)
            VALUES (%s, %s)
            RETURNING user_id, username, email;
            """,
            (username, "none"),
        )
        row = db_cursor.fetchone()
        db_connection.commit()
        return User(user_id=row[0], username=row[1], email=row[2])


def handle_workout_form(db_connection, user):
    exercise_id = int(request.form["exercise_id"])
    duration_min = float(request.form["duration_min"])

    with db_connection.cursor() as db_cursor:
        db_cursor.execute(
            "SELECT default_calories_per_min FROM exercises WHERE exercise_id = %s;",
            (exercise_id,),
        )
        row = db_cursor.fetchone()

    if row and row[0] is not None:
        default_calories_per_min = float(row[0])
        calories_burned = duration_min * default_calories_per_min
    else:
        calories_burned = None

    with db_connection.cursor() as db_cursor:
        db_cursor.execute(
            """
            INSERT INTO workouts
                (user_id, exercise_id, workout_date, duration_min, calories_burned)
            VALUES (%s, %s, %s, %s, %s);
            """,
            (
                user.user_id,
                exercise_id,
                datetime.now(timezone.utc),
                duration_min,
                calories_burned,
            ),
        )
        db_connection.commit()


def handle_biometric_form(db_connection, user):
    weight_kg = float(request.form["weight_kg"])
    height_text = request.form.get("height_cm")
    heart_text = request.form.get("resting_heart_rate")
    notes_text = request.form.get("notes", "")

    height_cm = float(height_text)
    resting_heart_rate = int(heart_text)

    with db_connection.cursor() as db_cursor:
        db_cursor.execute(
            """
            INSERT INTO biometrics
                (user_id, record_date, weight_kg, height_cm, resting_heart_rate, notes)
            VALUES (%s, %s, %s, %s, %s, %s);
            """,
            (
                user.user_id,
                datetime.now(timezone.utc),
                weight_kg,
                height_cm,
                resting_heart_rate,
                notes_text,
            ),
        )
        db_connection.commit()


def handle_meal_form(db_connection, user):
    food_id = int(request.form["food_id"])
    servings = float(request.form["servings"])
    meal_type = request.form.get("meal_type")

    with db_connection.cursor() as db_cursor:
        db_cursor.execute(
            "SELECT calories_per_serving FROM foods WHERE food_id = %s;",
            (food_id,),
        )
        row = db_cursor.fetchone()

    if row and row[0] is not None:
        calories_per_serving = float(row[0])
        calories_consumed = servings * calories_per_serving
    else:
        calories_consumed = None

    with db_connection.cursor() as db_cursor:
        db_cursor.execute(
            """
            INSERT INTO meals
                (user_id, food_id, meal_date, meal_type, servings, calories_consumed)
            VALUES (%s, %s, %s, %s, %s, %s);
            """,
            (
                user.user_id,
                food_id,
                datetime.now(timezone.utc),
                meal_type,
                servings,
                calories_consumed,
            ),
        )
        db_connection.commit()


def load_recent_workouts(db_connection, user):
    with db_connection.cursor() as db_cursor:
        db_cursor.execute(
            """
            SELECT w.workout_id, w.user_id, w.workout_date, w.duration_min, w.calories_burned, e.name
            FROM workouts w
            JOIN exercises e ON w.exercise_id = e.exercise_id
            WHERE w.user_id = %s
            ORDER BY w.workout_date DESC
            LIMIT 10;
            """,
            (user.user_id,),
        )
        rows = db_cursor.fetchall()

    workouts = []
    for workout_id, user_id, workout_date, duration_min, calories_burned, exercise_name in rows:
        workouts.append(
            Workout(
                workout_id=workout_id,
                user_id=user_id,
                exercise_name=exercise_name,
                workout_date=workout_date,
                duration_min=float(duration_min),
                calories_burned=float(calories_burned),
            )
        )
    return workouts


def load_recent_meals(db_connection, user):
    with db_connection.cursor() as db_cursor:
        db_cursor.execute(
            """
            SELECT m.meal_id, m.meal_date, m.meal_type, m.servings, m.calories_consumed, f.name
            FROM meals m
            JOIN foods f ON m.food_id = f.food_id
            WHERE m.user_id = %s
            ORDER BY m.meal_date DESC
            LIMIT 10;
            """,
            (user.user_id,),
        )
        rows = db_cursor.fetchall()

    meals = []
    for meal_id, meal_date, meal_type, servings, calories_consumed, food_name in rows:
        meals.append(
            Meal(
                meal_id=meal_id,
                meal_date=meal_date,
                meal_type=meal_type,
                servings=float(servings),
                calories_consumed=float(calories_consumed),
                food_name=food_name,
            )
        )
    return meals


def load_recent_biometrics(db_connection, user):
    with db_connection.cursor() as db_cursor:
        db_cursor.execute(
            """
            SELECT biometric_id, record_date, weight_kg, height_cm, resting_heart_rate, notes
            FROM biometrics
            WHERE user_id = %s
            ORDER BY record_date DESC
            LIMIT 10;
            """,
            (user.user_id,),
        )
        rows = db_cursor.fetchall()

    biometrics = []
    for biometric_id, record_date, weight_kg, height_cm, heart_rate, notes in rows:
        biometrics.append(
            Biometric(
                biometric_id=biometric_id,
                record_date=record_date,
                weight_kg=float(weight_kg),
                height_cm=float(height_cm),
                resting_heart_rate=heart_rate,
                notes=notes,
            )
        )
    return biometrics


def load_exercise_options():
    with get_db_connection() as db_connection:
        with db_connection.cursor() as db_cursor:
            db_cursor.execute(
                "SELECT exercise_id, name FROM exercises ORDER BY name ASC;"
            )
            rows = db_cursor.fetchall()
    return rows


def load_food_options():
    with get_db_connection() as db_connection:
        with db_connection.cursor() as db_cursor:
            db_cursor.execute(
                "SELECT food_id, name FROM foods ORDER BY name ASC LIMIT 50;"
            )
            rows = db_cursor.fetchall()
    return rows


@app.route("/", methods=["GET", "POST"])
def home_page():
    with get_db_connection() as db_connection:
        user = get_user(db_connection)

        if request.method == "POST":
            form_type = request.form.get("form_type")
            if form_type == "workout":
                handle_workout_form(db_connection, user)
                return redirect(url_for("home_page"))
            if form_type == "biometric":
                handle_biometric_form(db_connection, user)
                return redirect(url_for("home_page"))
            if form_type == "meal":
                handle_meal_form(db_connection, user)
                return redirect(url_for("home_page"))

        workouts = load_recent_workouts(db_connection, user)
        meals = load_recent_meals(db_connection, user)
        biometrics = load_recent_biometrics(db_connection, user)

    exercise_options = load_exercise_options()
    food_options = load_food_options()

    return render_template(
        "home.html",
        user=user,
        workouts=workouts,
        meals=meals,
        biometrics=biometrics,
        exercise_options=exercise_options,
        food_options=food_options,
    )


if __name__ == "__main__":
    app.run(debug=True)
