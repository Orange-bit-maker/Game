function love.load()
    -- Game states: "phase1", "win_wait", "phase2", "gameover"
    state = "phase1"
    message = "Bad Guy! Press [1] for 12, or [2] for 23"
    timer = 0
end

function love.update(dt)
    -- Replaces your wait(5) function without freezing the game window
    if state == "win_wait" then
        timer = timer + dt
        if timer >= 5 then
            state = "phase2"
            message = "Another bad guy! Press [1] for 12, or [2] for 23"
        end
    end
end

function love.keypressed(key)
    if state == "phase1" then
        if key == "1" then -- Choice 12
            state = "win_wait"
            timer = 0
            message = "Monster dead! YOU WIN!!!! (Next phase in 5s...)"
        elseif key == "2" then -- Choice 23
            state = "gameover"
            message = "You are dead! Press [R] to restart."
        else
            message = "What? Press [1] for 12, or [2] for 23."
        end

    elseif state == "phase2" then
        if key == "1" then -- Choice 12
            state = "gameover"
            message = "Dead! Press [R] to restart."
        elseif key == "2" then -- Choice 23
            state = "gameover"
            message = "Alive! You beat the game! Press [R] to restart."
        else
            message = "What? Press [1] for 12, or [2] for 23."
        end

    elseif state == "gameover" and key == "r" then
        love.load() -- Resets the game
    end
end

function love.draw()
    -- 1. Draw the status text at the top
    love.graphics.setColor(1, 1, 1)
    love.graphics.print(message, 50, 50)

    -- 2. Draw the Player (Blue Square)
    love.graphics.setColor(0.2, 0.6, 1)
    love.graphics.rectangle("fill", 200, 200, 50, 50)
    love.graphics.print("Player", 205, 180)

    -- 3. Draw the Enemy (Red Square) if still alive
    if state == "phase1" or state == "phase2" then
        love.graphics.setColor(1, 0.2, 0.2)
        love.graphics.rectangle("fill", 450, 200, 50, 50)
        love.graphics.print("Bad Guy", 448, 180)
    end
end
