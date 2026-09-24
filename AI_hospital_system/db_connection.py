import mysql.connector
from mysql.connector import Error
import os
from dotenv import load_dotenv

load_dotenv()


def create_connection():
    """
    Creates and returns a MySQL database connection.
    """

    try:
        connection = mysql.connector.connect(
            host=os.getenv("DB_HOST"),
            user=os.getenv("DB_USER"),
            password=os.getenv("DB_PASSWORD"),
            database=os.getenv("DB_NAME")
        )

        if connection.is_connected():
            print("Database connected successfully.")
            return connection

    except Error as e:
        print(f"Connection failed: {e}")

    return None


def execute_query(query, params=None):
    """
    Executes a SELECT query and returns results.
    """

    connection = create_connection()

    if connection is None:
        return None

    cursor = connection.cursor(dictionary=True)

    try:
        cursor.execute(query, params or ())
        results = cursor.fetchall()
        return results

    except Error as e:
        print(f"Query failed: {e}")
        return None

    finally:
        cursor.close()
        connection.close()