marks = int(input("Enter Your marks out of 100 : "))

grade = ""

if marks >= 90:
          grade = "A"

elif marks >= 80:
          grade = "B"

elif marks >= 70:
          grade = "C"

elif marks >= 60:
          grade = "D"

else:
          grade = "F"

print("Grade : " + grade)