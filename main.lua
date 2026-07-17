local player
local game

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
end

local function jump(obj, dt)
    obj.y = obj.y - 700 * dt * 2
end

local function gravity(obj, dt)
    obj.y = obj.y + 300 * dt
end

function love.update(dt)
    if game.state == "menu" then
        print("menu")
    elseif game.state == "game" then
        if love.keyboard.isDown("space") then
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
        love.graphics.print("Press space to start", game.middleX - 100, game.middleY)
    elseif game.state == "game" then
        love.graphics.circle("fill", player.x, player.y, player.width / 2, 64)
    end
end
