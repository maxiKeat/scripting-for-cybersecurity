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
