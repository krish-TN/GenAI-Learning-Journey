# list
# list creation methods -- CREATE
'''
empty_list = [] 

num = [1,2,3,4] 

char = ['a','b','c']

str1 = ['abc','sdf','wee']

mixed = [1,'krishna',True,2.233]

nested_list = [1,2,3,['krishna','thor','ironman']]

# list read methods -- READ
# eg 1
print(empty_list,num,char,str1,mixed,nested_list)
#eg 2 slicing
print(num [::-2])
#eg 3 read by index 
print(nested_list[3])
'''
# tuple

emt_tuple = ()

num_t = (4,3,2,1)

char_t = ('d','w','t')

str_t = ("i", "am", "the", "best")

mixed_t = (1,'krishna',True,2.233)

nest_t = (1,2,3,('krishna','thor','ironman'))

# delete & update is not possibel bcoz its immutable.
# read tuple 
#print(nest_t)

# read by for loop
for i in nest_t:
    print(i) 
print()
for index, e in enumerate(nest_t):
    print(index,e)
print()
# read by while loop
i = 0
while (i<len(nest_t)):
    print(nest_t[i])
    i += 1


