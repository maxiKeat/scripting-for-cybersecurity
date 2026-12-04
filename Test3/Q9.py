import csv

def find_emails(text):
  pattern = r"^[^\s@]+@[^\s@]+\.[^\s@]+$"
  flagged = []

  with open(path, encoding="utf-8", newline="") as f:
    reader = csv.DictReader(f)
    for row in reader:
      email = (row.get("email") or "").strip()
      name = (row.get("name") or "").strip()

      if not re.search(pattern, email):
        flagged.append(name)

  return flagged

print(find_emails("login.csv"("Contact first.last@setu.ie or admin@example.com today.")))
print(find_emails("login.csv"("no email here")))
