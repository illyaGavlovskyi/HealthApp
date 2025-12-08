import os
import psycopg
import pandas as pd
from dotenv import load_dotenv

load_dotenv()
DATABASE_URL = os.getenv("DATABASE_URL")

EXERCISE_DATA_FILE = "data/Final_data.csv"
FOOD_DATA_FILE = "data/meal_metadata.csv"


def load_exercises(db_connection):
    print("Loading exercises from Final_data.csv")

    exercise_dataframe = pd.read_csv(EXERCISE_DATA_FILE)
    exercise_dataframe = exercise_dataframe.drop_duplicates(subset=["Name of Exercise"])

    with db_connection.cursor() as db_cursor:
        for _, row in exercise_dataframe.iterrows():
            name = row.get("Name of Exercise")
            category = row.get("Target Muscle Group")
            calories_per_30_min = row.get("Burns Calories (per 30 min)")
            
            default_calories_per_min = float(calories_per_30_min) / 30.0

            db_cursor.execute(
                """
                INSERT INTO exercises
                    (name, category, default_calories_per_min)
                VALUES (%s, %s, %s)
                ON CONFLICT (name) DO NOTHING;
                """,
                (name, category, default_calories_per_min),
            )

    db_connection.commit()
    print("Exercise catalog loaded")


def load_foods(db_connection):
    print("Loading foods from meal_metadata.csv")

    food_dataframe = pd.read_csv(FOOD_DATA_FILE)
    food_dataframe = food_dataframe.drop_duplicates(subset=["meal_name"])

    with db_connection.cursor() as db_cursor:
        for _, row in food_dataframe.iterrows():
            name = row.get("meal_name")
            serving_size_grams = row.get("serving_size_g")
            calories_per_serving = row.get("Calories")
            protein_g = row.get("Proteins")
            carbs_g = row.get("Carbs")
            fat_g = row.get("Fats")

            db_cursor.execute(
                """
                INSERT INTO foods
                    (name, serving_size_grams, calories_per_serving, protein_g_per_serving, carbs_g_per_serving, fat_g_per_serving)
                VALUES (%s, %s, %s, %s, %s, %s)
                ON CONFLICT (name) DO NOTHING;
                """,
                (
                    name,
                    serving_size_grams,
                    calories_per_serving,
                    protein_g,
                    carbs_g,
                    fat_g,
                ),
            )

    db_connection.commit()
    print("Food catalog loaded")

def main():
    print("Connecting to the database")
    with psycopg.connect(DATABASE_URL) as db_connection:
        load_exercises(db_connection)
        load_foods(db_connection)
    print("All CSV data has been loaded into exercises and foods.")


if __name__ == "__main__":
    main()