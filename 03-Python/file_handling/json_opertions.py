# JSON file handling
#function
# 1.dump  --> python       --> JSON file(write)
# 2.load  --> Json file    --> python data(read)
# 3.dumps --> python data  --> json string
# 4.loads --> json strings --> python data

import json

# students = [
#     {"name": "krishna", "id": 7, "course": "genai"},
#     {"name": "kumar", "id": 72, "course": "ai"},
#     {"name": "kanna", "id": 23, "course": "ml"},
#     {"name": "kaviyan", "id": 22, "course": "dl"}
# ]

# staffs = [
#     {"name": "Einstin", "id": 101, "course": "genai"},
#     {"name": "Ramanujam", "id": 102, "course": "ai"},
#     {"name": "Abdul kalam", "id": 103, "course": "ml"},
#     {"name": "John", "id": 104, "course": "dl"}
# ]

# # Store both lists in a dictionary
# data = {
#     "students": students,
#     "staffs": staffs
# }

# #Write data into JSON file
# with open("json_files/students.json", "w") as file:
#     json.dump(data, file, indent=4)

# #Read data from JSON file
# with open("json_files/students.json", "r") as file:
#     result = json.load(file)

# Display students
def display_students():
    print("STUDENTS DETAILS")

    for student in result["students"]:
        print(f"Name: {student['name']}, ID: {student['id']}, Course: {student['course']}")

# Display staffs
def display_staffs():
    print("\nSTAFF DETAILS")

    for staff in result["staffs"]:
        print(f"Name: {staff['name']}, ID: {staff['id']}, Course: {staff['course']}")

# Update: first read(load) the file exist json 
with open("json_files/students.json", "r") as file:
    result = json.load(file)

# make changes through loop    
for student in result['students']:
    if student['name'] == "kaviyan":
        student['id'] = 16
        break
else:
    print("kaviyan not found")

# Display students
display_students()

# update the result to exist json file
with open("json_files/students.json", "w") as file:
    json.dump(result, file, indent=4)