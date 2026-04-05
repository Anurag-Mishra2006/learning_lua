-- Two dashes start a one-line comment

--[[

add two ['s and  ]'s makes it a multiline comment

--]]


num = 42 --  Numbers can be interger or floating point
-- num = "abc" -- dyanmically assignable

s = "Waternate" -- Immutable string like Python
t = 'single quote is also fine'
u = [[ Double brackets 
    gives you power of multi line strings.
]]

t = nil -- Undefines t; Lua has garbage collection.

-- Blocks are denoted with keywords like do/end

while num < 5 do 
    num = num + 1 -- No ++ or += type operators
end

-- if clauses: 
if num > 40 then
    print("Over 40")

elseif s~= "waternate" then -- ~= is not equals.
    -- Equality check is == like python; ok for strings.
    io.write("Not over 40\n") -- Defaults to stdout.

else 
    -- variables are global by default
    thisIsGlobal = 5 -- Camel is commonly used 

    -- to make variable local, use keyword local
    local line = io.read() -- Read next stdin line.

    -- String concatenation uses the .. operators
    print("Summer is commint, ".. line)
end

-- userinput = io.read()
-- print(userinput)

-- Undefined variables return nil;
-- This is not an error
foo = anUnknownVariable -- Now foo = nil
print(foo) -- nil

aBoolValue = false

-- Only nil and false are falsy; 0 and '' are true
if not aBoolValue then print("it was false") end

-- 'or' and 'and' are short-circuited.
-- This is similar to the a?b:c operator in c/cpp

ans = aBoolValue and "yes" or "no"
io.write(ans)

karlSum = 0
for i = 1,100 do -- the range includes both ends
    karlSum = karlSum + 1
end
io.write(karlSum)

-- Use "100, 1, -1" as the range  to count down
for j= 10,1,-2 do
    print(j)
end

-- In general, the range is begin, end[, step]

-- Aother way of looping
num = 3
repeat 
    print("this is also a way of looping")
    num = num -1
until num == 0