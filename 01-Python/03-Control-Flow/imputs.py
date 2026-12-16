'''Practice Problem: Write a program that accepts two integer numbers from the user and calculates their multiplication. Print the final result to the console.
Exercise Purpose: This exercise introduces the fundamental concept of user interaction. 
It teaches how to use the input() function to capture data and the importance of “type casting” (converting strings to integers) since all input starts as text.

Given Input:

First Number: 10
Second Number: 20
'''

n1 = int(input("please enter first number \n"))
n2 = int(input("please enter second number \n"))

print(f"the multiplication of n1 and n2 are :", {n1*n2})