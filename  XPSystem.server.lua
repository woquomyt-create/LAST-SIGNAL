local Players = game:GetService("Players")

Players.PlayerAdded:Connect(function(player)
    local data = Instance.new("Folder")
    data.Name = "PlayerData"
    data.Parent = player

    local xp = Instance.new("IntValue")
    xp.Name = "XP"
    xp.Value = 0
    xp.Parent = data

    local level = Instance.new("IntValue")
    level.Name = "Level"
    level.Value = 1
    level.Parent = data
end)