-- LAST SIGNAL
-- Radio UI

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local radioEvent = ReplicatedStorage:WaitForChild("RadioSignal")

local gui = Instance.new("ScreenGui")
gui.Name = "LastSignalRadio"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local message = Instance.new("TextLabel")
message.Size = UDim2.new(0.8, 0, 0, 70)
message.Position = UDim2.new(0.1, 0, 0.08, 0)
message.BackgroundColor3 = Color3.fromRGB(10, 15, 15)
message.BackgroundTransparency = 0.2
message.TextColor3 = Color3.fromRGB(100, 255, 150)
message.TextScaled = true
message.Font = Enum.Font.Code
message.Text = "RADIO: WAITING FOR SIGNAL..."
message.Parent = gui

radioEvent.OnClientEvent:Connect(function(text)
    message.Text = "📡 " .. text

    task.wait(8)

    message.Text = "RADIO: WAITING FOR SIGNAL..."
end)