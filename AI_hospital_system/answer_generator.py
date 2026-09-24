import os
from groq import Groq
from dotenv import load_dotenv

load_dotenv()

client = Groq(
    api_key=os.getenv("GROQ_API_KEY")
)


def generate_answer(question, sql_results):

    prompt = f"""
You are a helpful hospital database assistant.

User Question:
{question}

Database Results:
{sql_results}

Convert the database results into a simple, clear natural language answer.

Do not invent information.
Only use the provided results.
"""

    response = client.chat.completions.create(
        model="openai/gpt-oss-120b",
        messages=[
            {
                "role": "user",
                "content": prompt
            }
        ],
        temperature=0
    )

    return response.choices[0].message.content