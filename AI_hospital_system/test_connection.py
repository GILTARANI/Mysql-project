from db_connection import create_connection


connection = create_connection()

if connection:
    print("Connection test successful.")
    connection.close()
else:
    print("Connection failed.")