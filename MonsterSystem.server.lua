-- LAST SIGNAL
-- Monster System

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")

local monsters = Instance.new("Folder")
monsters.Name = "Monsters"
monsters.Parent = Workspace

local function createMonster(position)
    local monster = Instance.new("Part")
    monster.Name = "ForestMonster"
    monster.Size = Vector3.new(4, 7, 4)
    monster.Position = position
    monster.Anchored = true
    monster.CanCollide = true
    monster.Color = Color3.fromRGB(90, 15, 15)
    monster.Parent = monsters

    local humanoid = Instance.new("Humanoid")
    humanoid.MaxHealth = 100
    humanoid.Health = 100
    humanoid.Parent = monster

    return monster
end

local monster = createMonster(Vector3.new(50, 4, 50))

while true do
    task.wait(0.2)

    local nearestPlayer = nil
    local shortestDistance = 100

    for _, player in ipairs(Players:GetPlayers()) do
        local character = player.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")

        if root then
            local distance = (root.Position - monster.Position).Magnitude

            if distance < shortestDistance then
                shortestDistance = distance
                nearestPlayer = root
            end
        end
    end

    if nearestPlayer then
        local direction = (nearestPlayer.Position - monster.Position).Unit
        monster.Position += direction * 0.5

        if shortestDistance < 5 then
            local character = nearestPlayer.Parent
            local humanoid = character:FindFirstChildOfClass("Humanoid")

            if humanoid then
                humanoid:TakeDamage(5)
            end
        end
    end
end