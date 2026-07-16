local player
local game

function love.load()
    game = {}
    game.gameOver = false
    game.middleX = love.graphics.getWidth() / 2
    game.middleY = love.graphics.getHeight() / 2
    player = {}
    player.width = 50
    player.height = 50
    player.x = game.middleX - player.width / 2
    player.y = game.middleY - player.height / 2
end

function love.update(dt)

end

local function jump(obj, dt)
    obj.y = obj.y - 50 * dt
end

function love.draw()
    love.graphics.circle("fill", player.x, player.y, player.width / 2)
end
