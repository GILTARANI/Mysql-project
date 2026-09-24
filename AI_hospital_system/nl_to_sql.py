import os
from groq import Groq
from dotenv import load_dotenv
from schema_context import SCHEMA_DESCRIPTION

load_dotenv()

client = Groq(api_key=os.getenv("GROQ_API_KEY"))


def generate_sql(user_question):

    prompt = f"""
You are an expert SQL assistant.

Convert the user's natural language question into a valid MySQL SELECT query.

Database schema:
{SCHEMA_DESCRIPTION}

Rules:
1. Generate only SELECT queries.
2. Do not generate INSERT, UPDATE, DELETE, DROP, ALTER, or CREATE.
3. Use only the tables and columns provided in the schema.
4. Return only SQL without markdown formatting.

User Question:
{user_question}
"""

    response = client.chat.completions.create(
        model="openai/gpt-oss-20b",
        messages=[
            {
                "role": "user",
                "content": prompt
            }
        ],
        temperature=0
    )

    sql_query = response.choices[0].message.content.strip()

    return sql_query