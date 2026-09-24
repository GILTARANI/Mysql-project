FORBIDDEN_KEYWORDS = [
    "DROP",
    "DELETE",
    "UPDATE",
    "INSERT",
    "ALTER",
    "CREATE",
    "TRUNCATE",
    "RENAME"
]


def validate_sql(query):

    query_upper = query.upper().strip()

    for keyword in FORBIDDEN_KEYWORDS:

        if keyword in query_upper:
            return False, f"Unsafe SQL detected: {keyword}"

    if not query_upper.startswith("SELECT"):
        return False, "Only SELECT queries are allowed."

    return True, "SQL is safe."