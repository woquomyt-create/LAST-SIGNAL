-- LAST SIGNAL
-- Main Menu

local Players = game:GetService("Players")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "LastSignalMenu"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local background = Instance.new("Frame")
background.Size = UDim2.fromScale(1, 1)
background.BackgroundColor3 = Color3.fromRGB(10, 13, 15)
background.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 100)
title.Position = UDim2.new(0, 0, 0.25, 0)
title.BackgroundTransparency = 1
title.Text = "LAST SIGNAL"
title.TextColor3 = Color3.fromRGB(180, 30, 30)
title.TextScaled = true
title.Font = Enum.Font.GothamBlack
title.Parent = background

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, 0, 0, 40)
subtitle.Position = UDim2.new(0, 0, 0.43, 0)
subtitle.BackgroundTransparency = 1
subtitle.Text = "YEAR 2099 — SURVIVE THE UNKNOWN"
subtitle.TextColor3 = Color3.fromRGB(180, 180, 180)
subtitle.TextScaled = true
subtitle.Parent = background

local play = Instance.new("TextButton")
play.Size = UDim2.new(0.35, 0, 0, 65)
play.Position = UDim2.new(0.325, 0, 0.62, 0)
play.BackgroundColor3 = Color3.fromRGB(100, 20, 20)
play.Text = "PLAY"
play.TextColor3 = Color3.new(1, 1, 1)
play.TextScaled = true
play.Font = Enum.Font.GothamBold
play.Parent = background

play.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

print("LAST SIGNAL MENU READY!")