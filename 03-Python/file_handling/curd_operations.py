
# Write a new file (overwrites or creates)
# file = open("Notes.txt", "w")
# file.write("Welcome to Python File Handling\n")
# file.write("This is a new file.\n")
# file.close()

# Read the exist file (file must be exist)
# file = open("Notes.txt", "r")
# content = file.read()
# print("File Content:\n", content)
# file.close()

# Read using with 
# with open("Notes.txt", "r") as file:
#     for line in file:
#         print(line.strip())

# Append the data in file (adds to end of file)
# file = open("Notes.txt", "a")
# file.write("Adding a new line.\n")
# file.close()

# Feedback example
feedback = input("Enter the feedback:")

with open("feedback_log.txt", "a") as log:
    log.write(feedback + "\n")

print("Thanks! Your feedback is saved.")

# r+ read + write (file must exist)

# w+ write + read (overwrites or creates)

# a+ append + read (creates if not exists)