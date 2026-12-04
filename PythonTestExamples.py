def triple_all(numbers): #Q1
    tripled = []
    for n in numbers:
        tripled.append(n * 3)
    return tripled


def clean_scores(scores): #Q2
    return sorted(set(scores))

def same_backwards(word): #Q3
    cleaned = word.replace(" ", "").lower()
    return cleaned == cleaned[::-1]

def flip_pairs(d): #Q4
    mapping = {}
    for key, value in d.items():
        mapping[value] = key
    return mapping

def word_tally(phrase): #Q5
    words = {}
    for word in phrase.lower().split():
        if word in words:
            words[word] += 1
        else:
            words[word] = 1
    return words

def find_pair(values, goal): #Q6
    for i in range(len(values)):
        for j in range(i +1, len(values)):
            if values[i] + values[j] == goal:
             return [i, j]
    return[]

def load_hosts(filepath): #Q7
    hostnames = set()
    with open(filepath, encoding="utf-8") as f:
        for line in f:
         cleaned = line.strip()
         if not cleaned or cleaned.startswith("#"):
             continue
        hostnames.add(cleaned)
    return hostnames

    import csv #Q8


def department_counts(path): #Q8
    counts = {}
    with open(path, encoding="utf-8", newline="") as f:
        reader = csv.DictReader(f)
        for row in reader:
            dept = row["department"].strip()
            if not dept:
                continue

            if dept in counts:
                counts[dept] += 1
            else:
                counts[dept] = 1
    return counts

print(department_counts("staff.csv"))

import re #Q9


def is_valid_email(address):
  cleaned = address.strip()
  pattern = r"^[^\s@]+@[^\s@]+\.[^\s@]+$"
  return re.search(pattern, cleaned) is not None


print(is_valid_email("aoife.byrne@setu.ie"))  # True
print(is_valid_email("liam.murphy@setu"))  # False
print(is_valid_email("niamh kelly@setu.ie"))  # False
print(is_valid_email("tom.walsh@@setu.ie"))  # False

import csv          #q10
import re


def invalid_email_staff(path):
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


print(invalid_email_staff("staff.csv"))
