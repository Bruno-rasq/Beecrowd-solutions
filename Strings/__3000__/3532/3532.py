n = int(input())

for _ in range(n):
    word = input()
    if word[-1] in "aeiou":
        word += "h"
    print(word)