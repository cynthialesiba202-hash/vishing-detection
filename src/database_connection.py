
import os
import mysql.connector
from mysql.connector import Error
from dotenv import load_dotenv

load_dotenv()


def create_connection():
    try:
        connection = mysql.connector.connect(
            host=os.getenv("DB_HOST"),
            user=os.getenv("DB_USER"),
            password=os.getenv("DB_PASSWORD"),
            database=os.getenv("DB_NAME")
        )

        if connection.is_connected():
            print("Successfully connected to MySQL!")
            return connection

    except Error as e:
        print(f"Database connection failed: {e}")

    return None


def retrieve_phrases(connection):
    cursor = connection.cursor(dictionary=True)

    query = """
        SELECT *
        FROM vishing_phrase_analysis
    """

    cursor.execute(query)

    results = cursor.fetchall()

    for phrase in results:
        print(phrase)

    print(f"\nTotal phrases retrieved: {len(results)}")

    cursor.close()


if __name__ == "__main__":
    connection = create_connection()

    if connection:
        retrieve_phrases(connection)
        connection.close()
        print("Database connection closed.")
