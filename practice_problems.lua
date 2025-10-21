-- ============================================
-- LUA PRACTICE PROBLEMS
-- ============================================
-- Try solving these problems on your own first!
-- Solutions are provided at the bottom.
-- Comment out the solutions and write your own!

print("=== LUA PRACTICE PROBLEMS ===\n")

--[[
PROBLEM 1: Temperature Converter
Write a function that converts Celsius to Fahrenheit
Formula: F = C * 9/5 + 32
]]

print("Problem 1: Temperature Converter")
-- YOUR CODE HERE

-- Solution:
function celsiusToFahrenheit(celsius)
    return celsius * 9/5 + 32
end

print("25°C =", celsiusToFahrenheit(25), "°F")
print("0°C =", celsiusToFahrenheit(0), "°F")
print()

--[[
PROBLEM 2: FizzBuzz
Print numbers 1-30, but:
- For multiples of 3, print "Fizz"
- For multiples of 5, print "Buzz"
- For multiples of both 3 and 5, print "FizzBuzz"
]]

print("Problem 2: FizzBuzz")
-- YOUR CODE HERE

-- Solution:
for i = 1, 30 do
    if i % 3 == 0 and i % 5 == 0 then
        print(i, "FizzBuzz")
    elseif i % 3 == 0 then
        print(i, "Fizz")
    elseif i % 5 == 0 then
        print(i, "Buzz")
    else
        print(i)
    end
end
print()

--[[
PROBLEM 3: Count Vowels
Write a function that counts the number of vowels in a string
]]

print("Problem 3: Count Vowels")
-- YOUR CODE HERE

-- Solution:
function countVowels(str)
    local count = 0
    local vowels = "aeiouAEIOU"
    
    for i = 1, #str do
        local char = string.sub(str, i, i)
        if string.find(vowels, char, 1, true) then
            count = count + 1
        end
    end
    
    return count
end

print("'Hello World' has", countVowels("Hello World"), "vowels")
print("'Lua Programming' has", countVowels("Lua Programming"), "vowels")
print()

--[[
PROBLEM 4: Find Maximum
Write a function that finds the maximum number in an array
]]

print("Problem 4: Find Maximum")
-- YOUR CODE HERE

-- Solution:
function findMax(numbers)
    if #numbers == 0 then
        return nil
    end
    
    local max = numbers[1]
    for i = 2, #numbers do
        if numbers[i] > max then
            max = numbers[i]
        end
    end
    
    return max
end

local nums = {5, 12, 3, 19, 7, 1}
print("Max of", table.concat(nums, ", "), "is", findMax(nums))
print()

--[[
PROBLEM 5: Palindrome Checker
Write a function that checks if a string is a palindrome
(reads the same forwards and backwards, ignore case and spaces)
]]

print("Problem 5: Palindrome Checker")
-- YOUR CODE HERE

-- Solution:
function isPalindrome(str)
    -- Remove spaces and convert to lowercase
    str = string.gsub(string.lower(str), " ", "")
    
    local len = #str
    for i = 1, math.floor(len / 2) do
        if string.sub(str, i, i) ~= string.sub(str, len - i + 1, len - i + 1) then
            return false
        end
    end
    
    return true
end

print("'racecar' is palindrome?", isPalindrome("racecar"))
print("'hello' is palindrome?", isPalindrome("hello"))
print("'A man a plan a canal Panama' is palindrome?", isPalindrome("A man a plan a canal Panama"))
print()

--[[
PROBLEM 6: Sum of Array
Write a function that calculates the sum of all numbers in an array
]]

print("Problem 6: Sum of Array")
-- YOUR CODE HERE

-- Solution:
function sumArray(numbers)
    local sum = 0
    for i = 1, #numbers do
        sum = sum + numbers[i]
    end
    return sum
end

local nums2 = {1, 2, 3, 4, 5}
print("Sum of", table.concat(nums2, ", "), "is", sumArray(nums2))
print()

--[[
PROBLEM 7: Remove Duplicates
Write a function that removes duplicate values from an array
]]

print("Problem 7: Remove Duplicates")
-- YOUR CODE HERE

-- Solution:
function removeDuplicates(arr)
    local seen = {}
    local result = {}
    
    for i = 1, #arr do
        if not seen[arr[i]] then
            seen[arr[i]] = true
            table.insert(result, arr[i])
        end
    end
    
    return result
end

local duplicates = {1, 2, 2, 3, 4, 4, 5, 1}
print("Original:", table.concat(duplicates, ", "))
local unique = removeDuplicates(duplicates)
print("Without duplicates:", table.concat(unique, ", "))
print()

--[[
PROBLEM 8: Word Counter
Write a function that counts how many times each word appears in a string
]]

print("Problem 8: Word Counter")
-- YOUR CODE HERE

-- Solution:
function countWords(text)
    local counts = {}
    
    -- Split text into words and count
    for word in string.gmatch(string.lower(text), "%w+") do
        counts[word] = (counts[word] or 0) + 1
    end
    
    return counts
end

local text = "the quick brown fox jumps over the lazy dog the fox"
local wordCounts = countWords(text)
print("Word counts in:", text)
for word, count in pairs(wordCounts) do
    print("  '" .. word .. "':", count)
end
print()

--[[
PROBLEM 9: Fibonacci Sequence
Write a function that generates the first n numbers of the Fibonacci sequence
(Each number is the sum of the previous two: 0, 1, 1, 2, 3, 5, 8, 13...)
]]

print("Problem 9: Fibonacci Sequence")
-- YOUR CODE HERE

-- Solution:
function fibonacci(n)
    if n <= 0 then return {} end
    if n == 1 then return {0} end
    
    local fib = {0, 1}
    
    for i = 3, n do
        fib[i] = fib[i-1] + fib[i-2]
    end
    
    return fib
end

local fib10 = fibonacci(10)
print("First 10 Fibonacci numbers:", table.concat(fib10, ", "))
print()

--[[
PROBLEM 10: Simple Password Validator
Write a function that validates a password based on these rules:
- At least 8 characters long
- Contains at least one uppercase letter
- Contains at least one lowercase letter
- Contains at least one number
]]

print("Problem 10: Password Validator")
-- YOUR CODE HERE

-- Solution:
function validatePassword(password)
    if #password < 8 then
        return false, "Password must be at least 8 characters"
    end
    
    if not string.find(password, "%u") then
        return false, "Password must contain an uppercase letter"
    end
    
    if not string.find(password, "%l") then
        return false, "Password must contain a lowercase letter"
    end
    
    if not string.find(password, "%d") then
        return false, "Password must contain a number"
    end
    
    return true, "Password is valid"
end

-- Test passwords
local passwords = {"weak", "StrongPass", "StrongPass1", "short1A"}
for _, pwd in ipairs(passwords) do
    local valid, message = validatePassword(pwd)
    print("Password '" .. pwd .. "':", message)
end
print()

--[[
PROBLEM 11: Grade Calculator
Write a function that takes a table of scores and returns statistics:
- Average score
- Highest score
- Lowest score
- Letter grade (A: 90+, B: 80-89, C: 70-79, D: 60-69, F: <60)
]]

print("Problem 11: Grade Calculator")
-- YOUR CODE HERE

-- Solution:
function calculateGrades(scores)
    if #scores == 0 then
        return nil
    end
    
    local sum = 0
    local highest = scores[1]
    local lowest = scores[1]
    
    for i = 1, #scores do
        sum = sum + scores[i]
        if scores[i] > highest then highest = scores[i] end
        if scores[i] < lowest then lowest = scores[i] end
    end
    
    local average = sum / #scores
    
    local grade
    if average >= 90 then
        grade = "A"
    elseif average >= 80 then
        grade = "B"
    elseif average >= 70 then
        grade = "C"
    elseif average >= 60 then
        grade = "D"
    else
        grade = "F"
    end
    
    return {
        average = average,
        highest = highest,
        lowest = lowest,
        grade = grade
    }
end

local scores = {85, 92, 78, 90, 88}
local stats = calculateGrades(scores)
print("Scores:", table.concat(scores, ", "))
print("Average:", string.format("%.2f", stats.average))
print("Highest:", stats.highest)
print("Lowest:", stats.lowest)
print("Grade:", stats.grade)
print()

--[[
PROBLEM 12: Shopping Cart
Create a shopping cart system with these functions:
- Add item to cart
- Remove item from cart
- Calculate total price
- Apply discount
]]

print("Problem 12: Shopping Cart")
-- YOUR CODE HERE

-- Solution:
ShoppingCart = {}

function ShoppingCart:new()
    local cart = {items = {}}
    setmetatable(cart, {__index = ShoppingCart})
    return cart
end

function ShoppingCart:addItem(name, price, quantity)
    quantity = quantity or 1
    table.insert(self.items, {
        name = name,
        price = price,
        quantity = quantity
    })
    print("Added:", quantity, "x", name, "@ $" .. price)
end

function ShoppingCart:removeItem(index)
    if self.items[index] then
        local item = table.remove(self.items, index)
        print("Removed:", item.name)
    end
end

function ShoppingCart:getTotal()
    local total = 0
    for _, item in ipairs(self.items) do
        total = total + (item.price * item.quantity)
    end
    return total
end

function ShoppingCart:applyDiscount(percentage)
    return self:getTotal() * (1 - percentage / 100)
end

function ShoppingCart:display()
    print("\n--- Shopping Cart ---")
    for i, item in ipairs(self.items) do
        print(i .. ".", item.quantity, "x", item.name, 
              "@ $" .. item.price, "= $" .. (item.price * item.quantity))
    end
    print("Total: $" .. string.format("%.2f", self:getTotal()))
    print("---------------------\n")
end

-- Test the shopping cart
local cart = ShoppingCart:new()
cart:addItem("Apple", 1.50, 3)
cart:addItem("Bread", 2.99, 1)
cart:addItem("Milk", 3.49, 2)
cart:display()
local discounted = cart:applyDiscount(10)
print("After 10% discount: $" .. string.format("%.2f", discounted))
print()

--[[
CHALLENGE PROBLEMS
Try these for extra practice!
]]

print("=== CHALLENGE PROBLEMS ===\n")

print([[
1. PRIME NUMBER CHECKER
   Write a function that checks if a number is prime

2. ARRAY ROTATION
   Write a function that rotates an array by k positions
   Example: rotate([1,2,3,4,5], 2) → [4,5,1,2,3]

3. ANAGRAM CHECKER
   Write a function that checks if two words are anagrams
   Example: "listen" and "silent" are anagrams

4. ROMAN NUMERAL CONVERTER
   Write a function that converts integers to Roman numerals
   Example: 58 → "LVIII", 1994 → "MCMXCIV"

5. SIMPLE TEXT ENCRYPTOR
   Write a function that encrypts text using Caesar cipher
   (shift each letter by n positions in the alphabet)

6. CONTACT BOOK
   Create a contact book with add, search, delete, and list functions

7. FREQUENCY SORT
   Sort an array by frequency (most common first)
   Example: [1,1,2,2,2,3] → [2,2,2,1,1,3]

8. MATRIX TRANSPOSE
   Write a function that transposes a 2D matrix (swap rows and columns)

9. BALANCED PARENTHESES
   Check if parentheses are balanced in a string
   Example: "((()))" is balanced, "(()" is not

10. SIMPLE JSON PARSER
    Parse a simple JSON string into a Lua table
    Example: '{"name":"Alice","age":30}' → {name="Alice", age=30}
]])

print("\n=== END OF PRACTICE PROBLEMS ===")
print("Keep practicing and experimenting!")
print("Try to solve the challenge problems on your own!")

