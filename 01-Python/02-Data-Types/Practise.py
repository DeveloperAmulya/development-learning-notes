'''
Exercise 1: Given a total number of minutes, print it as hours and minutes. For example, 135 becomes 2 hours 15 minutes.
'''
total_min = int(input("please enter total number of minutes to check : \n"))

hours = total_min / 60

min = total_min - hours

print(f"{hours} hours and {min}")
'''
Exercise 2: Write a condition that checks whether a year is a leap year. A year is a leap year if it’s divisible by 4 and not by 100, unless it’s also divisible by 400.
'''

'''
Exercise 3: Swap two variables without a temporary variable, and then check whether a character is a vowel using a membership operator.
'''

a =98
b =78

print("Before swapping: ", a, b)
print("after swapping: ", b,a)