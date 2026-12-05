local Players = game:GetService("Players")

Players.PlayerAdded:Connect(function(player)
    local money = Instance.new("IntValue")
    money.Name = "Money"
    money.Value = 0
    money.Parent = player
end)