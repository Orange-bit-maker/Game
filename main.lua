local function wait(seconds)
    local start = os.clock()
    repeat until os.clock() > start + seconds
end

local function WINNER()
    wait(5)
    print("@! = Another bad Guy!")
    print("# = Player!       ")
    print("                  ")
    print("  @!               ")
    print("                  ")
    print("                  ")
    print("             #    ")
    print("                  ")
    print(" What do you choose?")
    print("  Fire or Rock?     ")

    Choice2 = io.read()

    if Choice2 == "Rock" then
        print("WINNER")
    else 
        print("loser")
    end 
end

print("@ = Bad Guy!      ")
print("# = Player!       ")
print("                  ")
print(" @                ")
print("                  ")
print("                  ")
print("             #    ")
print("                  ")
print(" What do you choose?")
print("  Fire or Rock?     ")

Choice = io.read()

if Choice == "Fire" then
    print("YOU WIN! Wait for next monster..")
    WINNER()
elseif Choice == "Rock" then
    print("You lost! Type lua main.lua in the terminal to try again!")
else
    print("WHAT?")
end