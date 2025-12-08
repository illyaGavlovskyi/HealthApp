DROP TABLE IF EXISTS meals;
DROP TABLE IF EXISTS workouts;
DROP TABLE IF EXISTS biometrics;
DROP TABLE IF EXISTS foods;
DROP TABLE IF EXISTS exercises;
DROP TABLE IF EXISTS users;

-- User
CREATE TABLE users (
    user_id    SERIAL PRIMARY KEY,
    username   TEXT NOT NULL UNIQUE,
    email      TEXT NOT NULL UNIQUE,
    password   TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Exercise
CREATE TABLE exercises (
    exercise_id            SERIAL PRIMARY KEY,
    name                   TEXT NOT NULL UNIQUE,
    category               TEXT,
    default_calories_per_min NUMERIC(8,2)
);

-- Food
CREATE TABLE foods (
    food_id              SERIAL PRIMARY KEY,
    name                 TEXT NOT NULL UNIQUE,
    serving_size_grams   NUMERIC(8,2),
    calories_per_serving NUMERIC(8,2),
    protein_g_per_serving NUMERIC(8,2),
    carbs_g_per_serving   NUMERIC(8,2),
    fat_g_per_serving     NUMERIC(8,2)
);

-- Workout
CREATE TABLE workouts (
    workout_id      SERIAL PRIMARY KEY,
    user_id         INTEGER NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    exercise_id     INTEGER NOT NULL REFERENCES exercises(exercise_id),
    workout_date    TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    duration_min    NUMERIC(6,2),
    calories_burned NUMERIC(10,2)
);

-- Meal
CREATE TABLE meals (
    meal_id          SERIAL PRIMARY KEY,
    user_id          INTEGER NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    food_id          INTEGER NOT NULL REFERENCES foods(food_id),
    meal_date        TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    meal_type        TEXT,
    servings         NUMERIC(6,2),
    calories_consumed NUMERIC(10,2)
);

-- Biometric
CREATE TABLE biometrics (
    biometric_id       SERIAL PRIMARY KEY,
    user_id            INTEGER NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    record_date        TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    weight_kg          NUMERIC(6,2),
    height_cm          NUMERIC(6,2),
    resting_heart_rate INTEGER,
    notes              TEXT
);
