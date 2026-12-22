'''
# 1. Arithmetic + - * / // % **

a =int(input("enter the values:"))
b =int(input("enter the values:"))

print("addition:",a+b,
      "\nsubraction:",a-b,
      "\nmultiplication:",a*b,
      "\ndivision:",a/b,
      "\nfloor:",a//b,
      "\nmodulus:",a%b,
      "\nsqr:",a**b
      )
'''
#-------------------------------------------------------------

# 2. Comparison
'''
user_name = input("enter ur user name:")
psw = input("enter ur password:")
if(user_name == "test" and psw == "test@123"):
    print("successfully login")
else:
    print("check your credetials")
'''
#--------------------------------------------------------------

# 3. Assingnment
acc_bal = 10000
acc_bal += 200
print("Total=", acc_bal)
