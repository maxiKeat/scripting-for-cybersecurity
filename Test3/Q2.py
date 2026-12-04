def common_items(a, b):
	return sorted(set(a) & set(b))

print(common_items([3, 1, 2, 3], [2, 3, 4]))
print(common_items(["ssh", "ftp"], ["http", "ssh"]))
print(common_items([1], []))