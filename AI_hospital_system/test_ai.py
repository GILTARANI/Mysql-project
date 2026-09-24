from nl_to_sql import generate_sql


question = "Which doctors have more than 5 appointments?"

sql = generate_sql(question)

print("Generated SQL:")
print(sql)