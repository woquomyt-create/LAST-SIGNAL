
-- LAST SIGNAL
-- Player Setup System

local Players = game:GetService("Players")

Players.PlayerAdded:Connect(function(player)

    local survival = Instance.new("Folder")
    survival.Name = "SurvivalStats"
    survival.Parent = player

    local function createStat(name, value)
        local stat = Instance.new("NumberValue")
        stat.Name = name
        stat.Value = value
        stat.Parent = survival
    end

    createStat("Hunger", 100)
    createStat("Thirst", 100)
    createStat("Stamina", 100)

    local inventory = Instance.new("Folder")
    inventory.Name = "Inventory"
    inventory.Parent = player

    for _, name in ipairs({
        "Wood",
        "Stone",
        "Metal",
        "Water",
        "CannedFood"
    }) do
        local item = Instance.new("IntValue")
        item.Name = name
        item.Value = 0
        item.Parent = inventory
    end

    local data = Instance.new("Folder")
    data.Name = "PlayerData"
    data.Parent = player

    for name, value in pairs({
        XP = 0,
        Level = 1,
        Money = 0
    }) do
        local stat = Instance.new("IntValue")
        stat.Name = name
        stat.Value = value
        stat.Parent = data
    end

    print("LAST SIGNAL: Player initialized!")
end)
