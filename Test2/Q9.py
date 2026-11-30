with encoding="utf-8"

find_ips("Blocked 203.0.113.45 and 10.0.0.5, allowed 192.168.1.10.")
# ['203.0.113.45', '10.0.0.5', '192.168.1.10']

find_ips("no addresses here")
# []
