local player
local game
local controls
local startButton
function love.load()
    love.graphics.setDefaultFilter("linear", "linear")
    game = {}
    game.state = "menu"
    game.gameOver = false
    game.middleX = love.graphics.getWidth() / 2
    game.middleY = love.graphics.getHeight() / 2
    player = {}
    player.width = 50
    player.height = 50
    player.x = game.middleX - player.width / 2
    player.y = game.middleY - player.height / 2
    player.upperLimit = player.height / 2
    player.bottomLimit = love.graphics.getHeight() - player.height / 2
    controls = {
        listening = true,
        jump = nil
    }
    startButton = {
        x = game.middleX - 100,
        y = game.middleY + 100,
        width = 200,
        height = 40
    }
end

local function isMouseOver(btn, mx, my)
    return mx > btn.x and mx < btn.x + btn.width and
           my > btn.y and my < btn.y + btn.height
end

function love.mousepressed(x, y, mouseButton)
    if mouseButton == 1 and isMouseOver(startButton, x, y) and controls.jump then
        controls.listening = false
        game.state = "game"
    end
end

function love.keypressed(key)
    if controls.listening then
        controls.jump = key
        print("Jump is now bound to: " .. key)
    end
end

local function jump(obj, dt)
    obj.y = obj.y - 800 * dt * 2
end

local function gravity(obj, dt)
    obj.y = obj.y + 200 * dt
end

function love.update(dt)
    if game.state == "game" then
        if love.keyboard.isDown(controls.jump) then
            jump(player, dt)
        end
        if player.y <= player.upperLimit then
            player.y = player.upperLimit
        elseif player.y >= player.bottomLimit then
            player.y = player.bottomLimit
        end
        gravity(player, dt)
    end
end

function love.draw()
    if game.state == "menu" then
        love.graphics.print("Press a key to choose your main key: <" .. (controls.jump or "") .. ">", game.middleX - 100,
            game.middleY)
        love.graphics.rectangle("fill", startButton.x, startButton.y, startButton.width, startButton.height)
        love.graphics.setColor(0, 0, 0)
        love.graphics.print("Start", game.middleX - 100, game.middleY + 100)
        love.graphics.setColor(1, 1, 1)
    elseif game.state == "game" then
        love.graphics.circle("fill", player.x, player.y, player.width / 2, 64)
    end
end
