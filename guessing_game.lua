-- ============================================
-- NUMBER GUESSING GAME
-- ============================================
-- A practical example using multiple Lua concepts
-- This demonstrates: functions, loops, conditionals,
-- user input, random numbers, and more!

-- Set random seed for better randomness
math.randomseed(os.time())

-- Game configuration
local MIN_NUMBER = 1
local MAX_NUMBER = 100
local MAX_ATTEMPTS = 7

-- Function to get player's guess
function getGuess()
    io.write("Enter your guess (" .. MIN_NUMBER .. "-" .. MAX_NUMBER .. "): ")
    local input = io.read()
    local guess = tonumber(input)  -- convert string to number
    
    if guess == nil then
        print("Invalid input! Please enter a number.")
        return nil
    end
    
    if guess < MIN_NUMBER or guess > MAX_NUMBER then
        print("Please guess between " .. MIN_NUMBER .. " and " .. MAX_NUMBER)
        return nil
    end
    
    return guess
end

-- Function to give hints
function giveHint(guess, target, attempts_left)
    local difference = math.abs(guess - target)
    
    if guess < target then
        print("📈 Too low!")
    else
        print("📉 Too high!")
    end
    
    -- Give proximity hints
    if difference <= 5 then
        print("🔥 You're very close!")
    elseif difference <= 15 then
        print("🌡️  You're getting warm!")
    elseif difference <= 30 then
        print("❄️  You're cold!")
    else
        print("🧊 You're freezing!")
    end
    
    print("Attempts remaining: " .. attempts_left)
    print()
end

-- Function to play one round
function playGame()
    local target = math.random(MIN_NUMBER, MAX_NUMBER)
    local attempts = 0
    local won = false
    
    print("\n🎮 Welcome to the Number Guessing Game!")
    print("=====================================")
    print("I'm thinking of a number between " .. MIN_NUMBER .. " and " .. MAX_NUMBER)
    print("You have " .. MAX_ATTEMPTS .. " attempts to guess it!")
    print()
    
    while attempts < MAX_ATTEMPTS do
        local guess = getGuess()
        
        if guess ~= nil then
            attempts = attempts + 1
            
            if guess == target then
                won = true
                break
            else
                local attempts_left = MAX_ATTEMPTS - attempts
                if attempts_left > 0 then
                    giveHint(guess, target, attempts_left)
                end
            end
        end
    end
    
    -- Show results
    print("\n=====================================")
    if won then
        print("🎉 Congratulations! You won!")
        print("You guessed the number " .. target .. " in " .. attempts .. " attempts!")
        
        -- Score rating
        if attempts == 1 then
            print("🏆 PERFECT! Lucky guess or mind reader?")
        elseif attempts <= 3 then
            print("⭐⭐⭐ EXCELLENT! Great guessing!")
        elseif attempts <= 5 then
            print("⭐⭐ GOOD! Nice work!")
        else
            print("⭐ You made it! Better luck next time!")
        end
    else
        print("😔 Game Over! You've run out of attempts.")
        print("The number was: " .. target)
    end
    print("=====================================\n")
    
    return won, attempts
end

-- Function to show statistics
function showStats(games_played, games_won, total_attempts)
    if games_played == 0 then
        return
    end
    
    print("\n📊 Your Statistics:")
    print("-------------------")
    print("Games played: " .. games_played)
    print("Games won: " .. games_won)
    print("Win rate: " .. string.format("%.1f%%", (games_won / games_played) * 100))
    
    if games_won > 0 then
        local avg_attempts = total_attempts / games_won
        print("Average attempts per win: " .. string.format("%.1f", avg_attempts))
    end
    print()
end

-- Main game loop
function main()
    local games_played = 0
    local games_won = 0
    local total_attempts = 0
    local play_again = true
    
    print("\n" .. string.rep("=", 50))
    print("🎲  NUMBER GUESSING GAME  🎲")
    print(string.rep("=", 50))
    
    while play_again do
        local won, attempts = playGame()
        
        games_played = games_played + 1
        if won then
            games_won = games_won + 1
            total_attempts = total_attempts + attempts
        end
        
        -- Ask to play again
        io.write("Play again? (y/n): ")
        local response = io.read():lower()
        play_again = (response == "y" or response == "yes")
        
        if not play_again then
            showStats(games_played, games_won, total_attempts)
            print("Thanks for playing! Goodbye! 👋")
        end
    end
end

-- Start the game!
main()

