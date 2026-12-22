'''
#condition statment
#eg weather
weather = input("today whether hot or rain:")

if ( weather == "rain"):
    print("we will go for movie")
elif(weather == "hot"):
    print("we will go for beach")
else:
    print("select only hot or rain")
'''
'''
# get pin, amount and balance(default)

user_pin = 1234
balance = 20000
fixed_bal= 0

atm_pin = int(input("enter the acc pin:"))
atm_amount = int(input("enter the withdraw_amount:"))

#first step check pin to acc your acc
if (user_pin == atm_pin):
    
    #second step check user enter amount available
    if(fixed_bal >atm_amount and balance <= atm_amount):
'''     
'''
for i in range(2,51,2):
    print(i,end=" ")
    if i == 30:
        break
'''
students = ["Arun", "Kumar", "Priya", "Divya", "Rahul"]

for student in students:
    if student == "Rahul":
        print("Student found")
        break
    else:
        print("Student not found")









