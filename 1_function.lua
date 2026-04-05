-- for function we need to use 'function' keyword
function fibo(n)
    if n < 2 then
        return 1
    end
    return fibo(n - 1) + fibo(n - 2)
end

-- Closures and anonymous functions are ok
function adder(x)
    -- The return function is created when added is called,
    ---and remember the value of x

    return function(y)
        return x + y
    end
end

a1 = adder(6)
a2 = adder(1)
print(a1(4)) -- this print 10

-- if variable is more then the variable name
-- then, the unmatched value is thrown away or
-- if variable is less then variable names then
-- the unmatched variable assigned nil
a, b, c = 1, 2, 23, 3 -- define param num(3) < assign param num(4) error
print(c) -- 3 is thrown away

p, q, r, s = 1, 2, 3 --  define param num(4) > assign param num(3) error
print(s) -- s = nil

-- global function, what we're normally defining till now
function func(a, b, c, d)
    print(a, c, d)
end
func("ram", "2", 2)
-- func(a="ram", b="2", c=2); -- lua doesn't support the named arguments like python
-- Lua developers simulate named arguments by passing a table
function func2(params)
    print(params.a, b, params.d) -- this print the global value of b - 2,

end
func2({
    a = "ram",
    c = "shayam",
    d = "pigeon"
})

-- local function : use keyword local
local function f(x)
    io.write(x)
end
f(3)

-- Trigonomerty functions work in radians.

-- Calls with one string param don't need parens:
print '\nhello'
print "hello" -- this is also ok
