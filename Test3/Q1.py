def square(numbers):
    squared = []
    for n in numbers:
        squared.append(n ** 2)
    return squared

print(square([1, -2, 3, 4]))
print(square([-2, 8, 6]))
print(square([]))
