def common_items([3, 1, 2, 3], [2, 3, 4]):
	return sorted(set(3, 1, 2, 3) & set(2, 3, 4))

def common_items2(["ssh", "ftp"], ["http", "ssh"]):
	return sorted(set("ssh", "ftp") & set("http", "ssh"))

def common_items3([1], []):
	return sorted(set(1) & ())