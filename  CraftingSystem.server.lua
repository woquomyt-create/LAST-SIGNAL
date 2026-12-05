-- LAST SIGNAL
-- Crafting System

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local craftEvent = Instance.new("RemoteEvent")
craftEvent.Name = "CraftItem"
craftEvent.Parent = ReplicatedStorage

local recipes = {
    Campfire = {
        Wood = 5,
        Stone = 3
    },

    MetalWall = {
        Wood = 2,
        Metal = 5
    },

    WaterBottle = {
        Metal = 1,
        Water = 1
    }
}

craftEvent.OnServerEvent:Connect(function(player, itemName)
    local recipe = recipes[itemName]
    local inventory = player:FindFirstChild("Inventory")

    if not recipe or not inventory then
        return
    end

    for resource, amount in pairs(recipe) do
        local item = inventory:FindFirstChild(resource)

        if not item or item.Value < amount then
            return
        end
    end

    for resource, amount in pairs(recipe) do
        inventory[resource].Value -= amount
    end

    local crafted = Instance.new("StringValue")
    crafted.Name = itemName
    crafted.Value = itemName
    crafted.Parent = inventory

    print(player.Name .. " crafted " .. itemName)
end)

print("LAST SIGNAL crafting system ready!")