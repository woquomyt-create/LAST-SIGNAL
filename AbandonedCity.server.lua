-- LAST SIGNAL
-- Abandoned City System

local Workspace = game:GetService("Workspace")

local oldCity = Workspace:FindFirstChild("AbandonedCity")
if oldCity then
    oldCity:Destroy()
end

local city = Instance.new("Folder")
city.Name = "AbandonedCity"
city.Parent = Workspace

local function createBuilding(name, position, size, color)
    local building = Instance.new("Part")
    building.Name = name
    building.Position = position
    building.Size = size
    building.Anchored = true
    building.Material = Enum.Material.Concrete
    building.Color = color
    building.Parent = city

    return building
end

-- Destroyed buildings
for i = 1, 12 do
    local x = math.random(-120, 120)
    local z = math.random(-120, 120)

    createBuilding(
        "DestroyedBuilding",
        Vector3.new(x, 12, z),
        Vector3.new(
            math.random(15, 30),
            math.random(12, 25),
            math.random(15, 30)
        ),
        Color3.fromRGB(75, 75, 75)
    )
end

-- Military checkpoint
createBuilding(
    "MilitaryCheckpoint",
    Vector3.new(150, 6, 0),
    Vector3.new(35, 12, 25),
    Color3.fromRGB(65, 75, 55)
)

-- Radio tower
createBuilding(
    "RadioTower",
    Vector3.new(180, 30, 100),
    Vector3.new(4, 60, 4),
    Color3.fromRGB(90, 90, 90)
)

print("LAST SIGNAL CITY CREATED!")