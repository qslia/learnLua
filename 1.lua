-- ============================================
-- WELCOME TO LUA! A Beginner's Guide
-- ============================================
-- Lua is a lightweight, fast scripting language
-- Run this file with: lua 1.lua

print("=== WELCOME TO LUA ===\n")

-- ============================================
-- 1. COMMENTS
-- ============================================
-- This is a single-line comment

--[[
  This is a
  multi-line comment
]]

-- ============================================
-- 2. PRINTING OUTPUT
-- ============================================
print("Hello, Lua!")  -- prints text to console
print(42)             -- prints numbers
print("The answer is:", 42)  -- prints multiple values

-- ============================================
-- 3. VARIABLES AND DATA TYPES
-- ============================================
-- Lua has dynamic typing (no need to declare types)

-- Numbers (Lua treats all numbers as floating point by default)
local age = 25
local pi = 3.14159
local scientific = 1.5e-3  -- scientific notation

-- Strings
local name = "Alice"
local greeting = 'Hello'  -- single or double quotes work
local multiline = [[
  This is a
  multi-line string
]]

-- Booleans
local isActive = true
local isComplete = false

-- Nil (represents "no value")
local nothing = nil

-- Print variable types
print("\n=== VARIABLE TYPES ===")
print("Type of age:", type(age))           -- number
print("Type of name:", type(name))         -- string
print("Type of isActive:", type(isActive)) -- boolean
print("Type of nothing:", type(nothing))   -- nil

-- Variables without 'local' are global (avoid this in most cases)
globalVar = "I'm global!"

-- ============================================
-- 4. OPERATORS
-- ============================================
print("\n=== OPERATORS ===")

-- Arithmetic operators
print("10 + 5 =", 10 + 5)   -- addition
print("10 - 5 =", 10 - 5)   -- subtraction
print("10 * 5 =", 10 * 5)   -- multiplication
print("10 / 5 =", 10 / 5)   -- division
print("10 % 3 =", 10 % 3)   -- modulo (remainder)
print("2 ^ 3 =", 2 ^ 3)     -- exponentiation

-- Comparison operators
print("5 == 5:", 5 == 5)    -- equal to
print("5 ~= 3:", 5 ~= 3)    -- not equal to (~= is Lua's !=)
print("5 > 3:", 5 > 3)      -- greater than
print("5 < 3:", 5 < 3)      -- less than
print("5 >= 5:", 5 >= 5)    -- greater or equal
print("5 <= 3:", 5 <= 3)    -- less or equal

-- Logical operators
print("true and false:", true and false)  -- AND
print("true or false:", true or false)    -- OR
print("not true:", not true)              -- NOT

-- String concatenation
print("Hello " .. "World")  -- .. is the concatenation operator
print("Number " .. 42)      -- auto-converts numbers to strings

-- ============================================
-- 5. CONTROL STRUCTURES - IF/ELSE
-- ============================================
print("\n=== IF/ELSE STATEMENTS ===")

local score = 85

if score >= 90 then
    print("Grade: A")
elseif score >= 80 then
    print("Grade: B")
elseif score >= 70 then
    print("Grade: C")
else
    print("Grade: F")
end

-- Short conditional using 'and' and 'or'
local status = (score >= 60) and "Pass" or "Fail"
print("Status:", status)

-- ============================================
-- 6. LOOPS
-- ============================================
print("\n=== LOOPS ===")

-- While loop
print("While loop:")
local i = 1
while i <= 5 do
    print("  Count:", i)
    i = i + 1  -- Lua doesn't have i++ or i+=1
end

-- Repeat-until loop (like do-while)
print("\nRepeat-until loop:")
local j = 1
repeat
    print("  Count:", j)
    j = j + 1
until j > 5

-- For loop (numeric)
print("\nFor loop (numeric):")
for k = 1, 5 do
    print("  Count:", k)
end

-- For loop with step
print("\nFor loop (with step of 2):")
for k = 0, 10, 2 do
    print("  Count:", k)
end

-- For loop (counting down)
print("\nFor loop (counting down):")
for k = 5, 1, -1 do
    print("  Count:", k)
end

-- ============================================
-- 7. FUNCTIONS
-- ============================================
print("\n=== FUNCTIONS ===")

-- Basic function
function greet(name)
    print("Hello, " .. name .. "!")
end

greet("Alice")
greet("Bob")

-- Function with return value
function add(a, b)
    return a + b
end

local sum = add(10, 5)
print("10 + 5 =", sum)

-- Multiple return values
function getMinMax(a, b, c)
    local min = math.min(a, b, c)
    local max = math.max(a, b, c)
    return min, max
end

local minimum, maximum = getMinMax(5, 2, 8)
print("Min:", minimum, "Max:", maximum)

-- Anonymous functions (lambda)
local multiply = function(x, y)
    return x * y
end
print("3 * 4 =", multiply(3, 4))

-- Default parameters using 'or'
function sayHello(name)
    name = name or "Guest"  -- if name is nil, use "Guest"
    print("Hello, " .. name)
end

sayHello("Charlie")
sayHello()  -- uses default value

-- ============================================
-- 8. TABLES (Lua's main data structure)
-- ============================================
print("\n=== TABLES ===")

-- Arrays (1-indexed in Lua!)
local fruits = {"apple", "banana", "cherry"}
print("First fruit:", fruits[1])   -- Lua uses 1-based indexing!
print("Second fruit:", fruits[2])
print("Third fruit:", fruits[3])

-- Add items to array
fruits[4] = "date"
table.insert(fruits, "elderberry")  -- adds to end
print("Fifth fruit:", fruits[5])

-- Loop through array
print("\nAll fruits:")
for i = 1, #fruits do  -- # gets the length
    print("  " .. i .. ":", fruits[i])
end

-- Dictionaries (key-value pairs)
local person = {
    name = "Alice",
    age = 30,
    city = "New York"
}

print("\nPerson info:")
print("Name:", person.name)  -- dot notation
print("Age:", person["age"])  -- bracket notation
print("City:", person.city)

-- Add new key-value pair
person.job = "Developer"
person["hobby"] = "Reading"

-- Loop through dictionary
print("\nAll person data:")
for key, value in pairs(person) do
    print("  " .. key .. ":", value)
end

-- Mixed table (array + dictionary)
local student = {
    name = "Bob",           -- dictionary part
    grade = "A",
    "Math",                 -- array part (index 1)
    "Science",              -- array part (index 2)
    "History"               -- array part (index 3)
}

print("\nStudent name:", student.name)
print("First subject:", student[1])

-- Nested tables
local classroom = {
    {name = "Alice", age = 20},
    {name = "Bob", age = 21},
    {name = "Charlie", age = 19}
}

print("\nClassroom roster:")
for i, student in ipairs(classroom) do
    print("  Student " .. i .. ":", student.name, "Age:", student.age)
end

-- ============================================
-- 9. STRING MANIPULATION
-- ============================================
print("\n=== STRING MANIPULATION ===")

local text = "Hello, Lua!"
print("Original:", text)
print("Length:", #text)  -- or string.len(text)
print("Uppercase:", string.upper(text))
print("Lowercase:", string.lower(text))
print("Substring:", string.sub(text, 1, 5))  -- characters 1-5
print("Find 'Lua':", string.find(text, "Lua"))  -- returns start, end positions
print("Replace:", string.gsub(text, "Lua", "World"))

-- String formatting
local formatted = string.format("Pi is approximately %.2f", pi)
print(formatted)

-- ============================================
-- 10. USEFUL BUILT-IN FUNCTIONS
-- ============================================
print("\n=== USEFUL BUILT-IN FUNCTIONS ===")

-- Math functions
print("Absolute value:", math.abs(-5))
print("Floor:", math.floor(3.7))
print("Ceiling:", math.ceil(3.2))
print("Random (0-1):", math.random())
print("Random (1-10):", math.random(1, 10))
print("Square root:", math.sqrt(16))

-- Table functions
local numbers = {3, 1, 4, 1, 5, 9, 2, 6}
table.sort(numbers)
print("Sorted numbers:", table.concat(numbers, ", "))

-- ============================================
-- 11. ERROR HANDLING
-- ============================================
print("\n=== ERROR HANDLING ===")

-- pcall (protected call)
function riskyFunction(x)
    if x < 0 then
        error("x must be non-negative!")
    end
    return math.sqrt(x)
end

local success, result = pcall(riskyFunction, 16)
if success then
    print("Result:", result)
else
    print("Error:", result)
end

local success2, result2 = pcall(riskyFunction, -4)
if success2 then
    print("Result:", result2)
else
    print("Caught error:", result2)
end

-- ============================================
-- 12. SCOPE AND CLOSURES
-- ============================================
print("\n=== SCOPE AND CLOSURES ===")

function makeCounter()
    local count = 0  -- this is captured by the returned function
    return function()
        count = count + 1
        return count
    end
end

local counter1 = makeCounter()
print("Counter1:", counter1())  -- 1
print("Counter1:", counter1())  -- 2
print("Counter1:", counter1())  -- 3

local counter2 = makeCounter()
print("Counter2:", counter2())  -- 1 (independent counter)

-- ============================================
-- PRACTICE EXERCISES
-- ============================================
print("\n=== PRACTICE EXERCISES ===")
print([[
Try these exercises to practice what you've learned:

1. Create a function that checks if a number is even or odd
2. Write a function that calculates the factorial of a number
3. Create a table of your favorite movies and loop through them
4. Write a function that reverses a string
5. Create a simple calculator that can add, subtract, multiply, and divide

Below are example solutions:
]])

-- Exercise 1: Even or Odd
function isEven(num)
    return num % 2 == 0
end

print("\nExercise 1 - Is 7 even?", isEven(7))
print("Is 8 even?", isEven(8))

-- Exercise 2: Factorial
function factorial(n)
    if n <= 1 then
        return 1
    else
        return n * factorial(n - 1)
    end
end

print("\nExercise 2 - Factorial of 5:", factorial(5))

-- Exercise 3: Loop through favorites
local movies = {"Inception", "The Matrix", "Interstellar"}
print("\nExercise 3 - My favorite movies:")
for i, movie in ipairs(movies) do
    print("  " .. i .. ". " .. movie)
end

-- Exercise 4: Reverse string
function reverseString(str)
    local reversed = ""
    for i = #str, 1, -1 do
        reversed = reversed .. string.sub(str, i, i)
    end
    return reversed
end

print("\nExercise 4 - Reverse 'Lua':", reverseString("Lua"))

-- Exercise 5: Simple calculator
function calculator(operation, a, b)
    if operation == "add" then
        return a + b
    elseif operation == "subtract" then
        return a - b
    elseif operation == "multiply" then
        return a * b
    elseif operation == "divide" then
        if b ~= 0 then
            return a / b
        else
            return "Error: Division by zero"
        end
    else
        return "Unknown operation"
    end
end

print("\nExercise 5 - Calculator:")
print("10 + 5 =", calculator("add", 10, 5))
print("10 - 5 =", calculator("subtract", 10, 5))
print("10 * 5 =", calculator("multiply", 10, 5))
print("10 / 5 =", calculator("divide", 10, 5))

-- ============================================
print("\n=== END OF TUTORIAL ===")
print("You've learned the basics of Lua!")
print("Keep practicing and exploring. Happy coding!")
print("==========================================")

