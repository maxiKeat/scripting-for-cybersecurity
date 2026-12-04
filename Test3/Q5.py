def longest_word(text):
    words = text.split()
    if not words:
        return None
    longest = words[0]
 
    
print(longest_word("scan the network quickly")) 
print(longest_word("cat dog"))                  
print(longest_word(""))      
