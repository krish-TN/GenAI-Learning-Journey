# file = open("Data/customer1.txt", "x")
# file.write("This the example for file handling writh mode")
# file.write("\nCUSTOMER1 INFO")
# file.write("\nCustomer Name: Tony Stark")
# file.write("\nCustomer age: RIP")
# file.close()
# print("file created successfully!!!1")

# #read 1
# file = open("Data/customers.txt", "r")
# data = file.read()
# print(data)
# file.close()

# #read 2
# with open("Data/customers.txt", "r") as file:
#     data = file.read()
#     print(data)

# #append
# file = open("Data/customer1.txt", "a")
# file.write("This the example for the file handling write mode")
# file.close()

#delete
import os
os.remove("Data/customer1.txt")
print("File deleted successfully!!!")