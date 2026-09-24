from db_connection import execute_query


query = "SELECT * FROM patients LIMIT 5;"

results = execute_query(query)

if results:
    for row in results:
        print(row)
else:
    print("No data found.")