from db_connection import create_connection


def get_database_schema():

    connection = create_connection()

    if connection is None:
        return None

    cursor = connection.cursor()

    try:
        cursor.execute("SHOW TABLES;")
        tables = cursor.fetchall()

        schema_info = {}

        for table in tables:
            table_name = table[0]

            cursor.execute(f"DESCRIBE {table_name};")
            columns = cursor.fetchall()

            schema_info[table_name] = columns

        return schema_info

    finally:
        cursor.close()
        connection.close()


if __name__ == "__main__":

    schema = get_database_schema()

    for table, columns in schema.items():

        print(f"\nTABLE: {table}")

        for column in columns:
            print(column)