-- LAST SIGNAL
-- Resource System

local Workspace = game:GetService("Workspace")

local folder = Instance.new("Folder")
folder.Name = "Resources"
folder.Parent = Workspace

local resources = {
    {name = "Wood", color = Color3.fromRGB(100, 65, 35)},
    {name = "Stone", color = Color3.fromRGB(120, 120, 120)},
    {name = "Metal", color = Color3.fromRGB(90, 100, 110)}
}

for _, resource in ipairs(resources) do
    for i = 1, 10 do
        local part = Instance.new("Part")
        part.Name = resource.name
        part.Size = Vector3.new(3, 3, 3)
        part.Position = Vector3.new(
            math.random(-250, 250),
            2,
            math.random(-250, 250)
        )
        part.Anchored = true
        part.Color = resource.color
        part.Parent = folder

        local prompt = Instance.new("ProximityPrompt")
        prompt.ActionText = "Собрать"
        prompt.ObjectText = resource.name
        prompt.HoldDuration = 1
        prompt.Parent = part

        prompt.Triggered:Connect(function(player)
            local inventory = player:FindFirstChild("Inventory")
            local item = inventory and inventory:FindFirstChild(resource.name)

            if item then
                item.Value += 1
                part:Destroy()
            end
        end)
    end
end

print("LAST SIGNAL resources created!")