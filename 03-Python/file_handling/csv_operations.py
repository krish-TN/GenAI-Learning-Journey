# file = open("Data/customers.txt", "r+")
# file.write("This the example for file handling write mode")
# file.write("\nCUSTOMER1 INFO")
# file.write("\nCustomer Name: sounder")
# file.write("\nCustomer age: 35")
# file.seek(0)
# data = file.read()
# print(data)
# file.close()
# print("file created successfully!!!1")

# #read the csv file
# import csv
# with open("data/customer.csv", "r") as file:
#     reader = csv.reader(file)
#     for row in reader:
#         print(row)

#write the csv file
import csv
with open("data/customer.csv", "w", newline = "") as file:
    writer = csv.writer(file)
    writer.writerow(["Name", "Age", "City"])
    writer.writerow(["Alice", 30, "New York"])
    writer.writerow(["Bob", 25, "Los Angeles"])
print("CSV file created successfully!")