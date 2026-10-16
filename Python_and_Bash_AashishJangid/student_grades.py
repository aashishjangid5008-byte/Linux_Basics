stud = {
          "Priya" : "A",
          "John" : "B",
          "Alice" : "D"
}

while True:

          print("\t Menu \t")
          print("1. Add Student")
          print("2. Update the Grades")
          print("3. Print All Grades")

          choice = int(input("Enter your Choice : "))

          if(choice == 1):
                    name = input("Enter the name of the Student : ")
                    grade = input("Enter the grade of the Student : ")
                    stud[name] = grade
                    print("Value Added!")

          elif(choice == 2):
                    name = input("Enter the name of the Student : ")

                    if name in stud:
                              grade = input("Enter the updated Grade : ")
                              stud[name] = grade
                    else:
                              print("Student not found!")

          elif(choice == 3):
                    print(stud)

          else:
                    print("Invalid Choice!")
                    break;