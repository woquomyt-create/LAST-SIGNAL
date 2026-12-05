local Players = game:GetService("Players")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "SurvivalHUD"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local panel = Instance.new("TextLabel")
panel.Size = UDim2.new(0, 260, 0, 130)
panel.Position = UDim2.new(0, 15, 1, -150)
panel.BackgroundColor3 = Color3.fromRGB(15, 20, 20)
panel.TextColor3 = Color3.new(1, 1, 1)
panel.TextScaled = true
panel.TextWrapped = true
panel.Parent = gui

local stats = player:WaitForChild("SurvivalStats")

local function update()
    panel.Text = "LAST SIGNAL\n" ..
        "🍖 Hunger: " .. stats.Hunger.Value ..
        "\n💧 Thirst: " .. stats.Thirst.Value ..
        "\n⚡ Stamina: " .. stats.Stamina.Value
end

for _, stat in ipairs(stats:GetChildren()) do
    stat.Changed:Connect(update)
end

update()# LAST-SIGNAL