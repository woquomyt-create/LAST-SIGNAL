-- LAST SIGNAL
-- Survival System

local Players = game:GetService("Players")

Players.PlayerAdded:Connect(function(player)
    local stats = Instance.new("Folder")
    stats.Name = "SurvivalStats"
    stats.Parent = player

    local function createStat(name, value)
        local stat = Instance.new("NumberValue")
        stat.Name = name
        stat.Value = value
        stat.Parent = stats
    end

    createStat("Hunger", 100)
    createStat("Thirst", 100)
    createStat("Stamina", 100)

    task.spawn(function()
        while player.Parent do
            task.wait(10)

            local hunger = stats.Hunger
            local thirst = stats.Thirst
            local stamina = stats.Stamina

            hunger.Value = math.max(0, hunger.Value - 1)
            thirst.Value = math.max(0, thirst.Value - 2)
            stamina.Value = math.min(100, stamina.Value + 5)

            if hunger.Value <= 0 or thirst.Value <= 0 then
                local character = player.Character
                local humanoid = character and character:FindFirstChildOfClass("Humanoid")

                if humanoid then
                    humanoid:TakeDamage(5)
                end
            end
        end
    end)
end)