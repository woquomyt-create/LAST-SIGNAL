-- LAST SIGNAL
-- Mission UI

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local event = ReplicatedStorage:WaitForChild("MissionUpdate")

local gui = Instance.new("ScreenGui")
gui.Name = "MissionUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local panel = Instance.new("Frame")
panel.Size = UDim2.new(0.4, 0, 0, 120)
panel.Position = UDim2.new(0.03, 0, 0.7, 0)
panel.BackgroundColor3 = Color3.fromRGB(15, 20, 20)
panel.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0.4, 0)
title.BackgroundTransparency = 1
title.TextColor3 = Color3.fromRGB(100, 255, 150)
title.TextScaled = true
title.Text = "MISSIONS"
title.Parent = panel

local description = Instance.new("TextLabel")
description.Size = UDim2.new(1, -10, 0.6, 0)
description.Position = UDim2.new(0, 5, 0.4, 0)
description.BackgroundTransparency = 1
description.TextColor3 = Color3.new(1, 1, 1)
description.TextScaled = true
description.TextWrapped = true
description.Parent = panel

event.OnClientEvent:Connect(function(missionTitle, missionDescription)
    title.Text = missionTitle
    description.Text = missionDescription
end)