-- LAST SIGNAL
-- Building System

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local buildEvent = Instance.new("RemoteEvent")
buildEvent.Name = "BuildObject"
buildEvent.Parent = ReplicatedStorage

local buildings = {
    Wall = {
        Wood = 5,
        Size = Vector3.new(12, 10, 1),
        Color = Color3.fromRGB(100, 70, 45)
    },

    Floor = {
        Wood = 4,
        Size = Vector3.new(12, 1, 12),
        Color = Color3.fromRGB(110, 80, 50)
    }
}

buildEvent.OnServerEvent:Connect(function(player, buildingName)
    local recipe = buildings[buildingName]
    local inventory = player:FindFirstChild("Inventory")
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")

    if not recipe or not inventory or not root then
        return
    end

    local wood = inventory:FindFirstChild("Wood")

    if not wood or wood.Value < recipe.Wood then
        return
    end

    wood.Value -= recipe.Wood

    local part = Instance.new("Part")
    part.Name = buildingName
    part.Size = recipe.Size
    part.Color = recipe.Color
    part.Anchored = true
    part.Position = root.Position + root.CFrame.LookVector * 10
    part.Parent = Workspace

    print(player.Name .. " built " .. buildingName)
end)

print("LAST SIGNAL building system ready!")