-- ============================================
-- LUA QUICK REFERENCE GUIDE
-- ============================================
-- A condensed cheat sheet for Lua syntax

-- VARIABLES
local x = 10                    -- local variable (preferred)
global_var = 20                 -- global variable (avoid)

-- DATA TYPES
local num = 42                  -- number
local str = "text"              -- string
local bool = true               -- boolean
local nothing = nil             -- nil
local tbl = {}                  -- table

-- OPERATORS
-- Arithmetic: +  -  *  /  %  ^
-- Comparison: ==  ~=  <  >  <=  >=
-- Logical: and  or  not
-- Concatenation: ..
-- Length: #

-- CONTROL STRUCTURES
if condition then
    -- code
elseif other_condition then
    -- code
else
    -- code
end

-- LOOPS
while condition do
    -- code
end

repeat
    -- code
until condition

for i = 1, 10 do        -- start, end
    -- code
end

for i = 1, 10, 2 do     -- start, end, step
    -- code
end

for index, value in ipairs(array) do
    -- code
end

for key, value in pairs(table) do
    -- code
end

-- FUNCTIONS
function name(param1, param2)
    return value
end

local func = function(x)
    return x * 2
end

-- TABLES (Arrays - 1-indexed!)
local arr = {10, 20, 30}
print(arr[1])                   -- prints 10
table.insert(arr, 40)           -- add to end
table.remove(arr, 1)            -- remove at index
local len = #arr                -- get length

-- TABLES (Dictionaries)
local dict = {
    key1 = "value1",
    key2 = "value2"
}
print(dict.key1)                -- dot notation
print(dict["key2"])             -- bracket notation
dict.key3 = "value3"            -- add new key

-- STRING FUNCTIONS
string.len(s)                   -- length
string.upper(s)                 -- uppercase
string.lower(s)                 -- lowercase
string.sub(s, i, j)             -- substring from i to j
string.find(s, pattern)         -- find pattern
string.gsub(s, old, new)        -- replace
string.format(fmt, ...)         -- format string
s1 .. s2                        -- concatenate

-- MATH FUNCTIONS
math.abs(x)                     -- absolute value
math.floor(x)                   -- round down
math.ceil(x)                    -- round up
math.sqrt(x)                    -- square root
math.random()                   -- random 0-1
math.random(n)                  -- random 1-n
math.random(m, n)               -- random m-n
math.min(x, y, ...)             -- minimum
math.max(x, y, ...)             -- maximum
math.pi                         -- π constant

-- ERROR HANDLING
local success, result = pcall(function_name, args)
if not success then
    print("Error:", result)
end

-- USEFUL PATTERNS
-- Default value: x = x or default_value
-- Ternary-like: result = condition and true_value or false_value
-- Check if table key exists: if tbl[key] ~= nil then ... end
-- Safe navigation: local val = tbl and tbl.key or default

-- COMMENTS
-- Single line comment
--[[ Multi-line
     comment ]]

