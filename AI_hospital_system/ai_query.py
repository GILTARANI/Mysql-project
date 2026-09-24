from nl_to_sql import generate_sql
from db_connection import execute_query
from sql_validator import validate_sql
from answer_generator import generate_answer


def ask_database(question):

    sql_query = generate_sql(question)

    print("\nGenerated SQL:")
    print(sql_query)

    is_valid, message = validate_sql(sql_query)

    if not is_valid:
        return f"Query rejected: {message}"

    results = execute_query(sql_query)

    if not results:
        return "No matching records found."

    final_answer = generate_answer(question, results)

    return final_answer


if __name__ == "__main__":

    question = input("Ask your hospital database a question: ")

    answer = ask_database(question)

    print("\nAI Answer:")
    print(answer)