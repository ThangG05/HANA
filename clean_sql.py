import csv

with open("schema.csv", mode="r", encoding="utf-8") as f:
    reader = csv.DictReader(f)
    statements = [row["sql_script"] for row in reader if row.get("sql_script")]

# Tách riêng CREATE TABLE chạy trước, ALTER TABLE và CREATE POLICY chạy sau
create_tables = [s for s in statements if s.strip().startswith("CREATE TABLE")]
others = [s for s in statements if not s.strip().startswith("CREATE TABLE")]

clean_sql = 'CREATE EXTENSION IF NOT EXISTS "uuid-ossp";\n\n'
clean_sql += "\n\n".join(create_tables) + "\n\n"
clean_sql += "\n".join(others)

with open("clean_schema.sql", mode="w", encoding="utf-8") as out:
    out.write(clean_sql)

print(f"Đã tạo xong file clean_schema.sql với {len(create_tables)} bảng và {len(others)} ràng buộc!")