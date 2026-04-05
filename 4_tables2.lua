-- Metatables and metamethods
-- A table can have a metatable that gives the table
-- operator-overloadish behaviour. Later we'll single quote is also fine
-- how metatables support js-prototype behaviour.
-- Define two tables (they represent fractions a/b)
-- Metatables and metamethods
-- A metatable lets you define custom behavior for tables
-- (like operator overloading: +, -, *, etc.)

-- Define two tables (they represent fractions a/b)
f1 = {
    a = 1,
    b = 3
} -- represents fraction 1/3

f2 = {
    a = 2,
    b = 3
} -- represents fraction 2/3


-- If you try this directly, it will FAIL:
-- s = f1 + f2
-- Because Lua does NOT know how to add tables by default


-- Create a metatable (this will hold custom behaviors)
metafraction = {}

-- Define a metamethod for addition
-- __add is automatically called when we use '+' on tables
function metafraction.__add(f1, f2)
    -- create a new table to store the result
    local sum = {}

    -- denominator of result = b1 * b2
    sum.b = f1.b * f2.b

    -- numerator of result = (a1 * b2) + (a2 * b1)
    -- this follows fraction addition formula:
    -- a/b + c/d = (ad + bc) / bd
    sum.a = f1.a * f2.b + f2.a * f1.b

    -- return the resulting fraction table
    return sum
end


-- Attach the metatable to both fraction tables
-- Now f1 and f2 "know" how to handle '+' using __add
setmetatable(f1, metafraction)
setmetatable(f2, metafraction)


-- This will print the table reference (memory address)
-- Not very useful for understanding content
print(metafraction)


-- Now this works!
-- Lua sees f1 + f2 and:
-- 1. checks metatable of f1
-- 2. finds __add
-- 3. calls metafraction.__add(f1, f2)
s = f1 + f2


-- You can print result like this:
print(s.a, s.b)  -- output: 9   9 (which represents 9/9 = 1)
