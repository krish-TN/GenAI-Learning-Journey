# indexing & slicing
'''
# ex 1
data = "gen ai"
print("length: ",len(data))
'''
email = 'abc@gmail.com'
'''
# ex 2
print(email[:])
print(email[::])
print(email[::-2])
print(email[::2])

#ex 3
print(email)
for e in email:
    print(e)

# ex 4 - enumerate
for index,e in enumerate(email):
    print(index,e)
'''
# ex 5 - immutability
course = 'Gen AI'
# course[0] = "G"

# ex 5 - concatination (+) & repitation (*)
ex_course = course + course
ex1_course = course * 2
print("+ operation:",ex_course,"\nrepitation str:", ex1_course)


# ex 6
#case conversion - upper(), lower(), title(), capitalize(), casefold()
#searching methods - find(), index(), count(), startswith(), endswith() 
#removing space methods - lstrip(), rstrip() 
#replace and split methods - replace(), split(), partion(), rpartion()
#joing method - join()
#checking methods - isalpha(), isdigit(), isalnum(), isspace(), islower(), isupper(), istitle(),isdecimal(), isnumeric() 

# pratices with all methods...