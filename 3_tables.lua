-- tables = Lua's only compound data structure;
--              they are associative arrays.
-- Similar to php arrays or js objects, they are
-- hash-lookup dicts that can also be used as lists

-- Using tables as disctionaries/map

-- Dist literals have string keys by default:
t = {key1= "value1", key2= false}
print(t) -- this print the address of the table t
print(t.key1) -- print the value associated with key1
t.newKey = {} -- Adds a new key/value pair
t.key2 = nil -- Removes key2 from the table

-- Literal notation for any (non-nil) value as key:
u = {['@!#'] = 'qbert', [{}] = 1729, [6.28] = 'tau'}
print(u[6.28]) -- print "tau"

-- key matching is basically by value for numbers
-- and strings, but by identity for tables
a = u['@!#'] -- Now a = 'qbert'.
b = u[{}] -- We might expert 1729, but it's nil.
-- b = nil
print(b)

-- #dist_name = the size of dist_name
v1 = {'value1', 'value2', 'optimusPrime', 3124}
for i = 1,#v1 do 
    print(v1[i])
end

-- _G is a special table of all globals.
print(_G['_G'] == _G) -- print true
print(_G['_A'] == _G) -- print false

-- another way of iteration in disctionaries
for key,value in pairs(v1) do -- table iteration
    print(key,value)
end
-- NOTE: indeces start with 1.
