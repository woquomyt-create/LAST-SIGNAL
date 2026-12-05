
-- LAST SIGNAL
-- MainServer.server.lua

local Workspace = game:GetService("Workspace")

local oldMap = Workspace:FindFirstChild("LAST_SIGNAL_MAP")
if oldMap then
	oldMap:Destroy()
end

local map = Instance.new("Folder")
map.Name = "LAST_SIGNAL_MAP"
map.Parent = Workspace

local function createPart(name, size, position, color)
	local part = Instance.new("Part")
	part.Name = name
	part.Size = size
	part.Position = position
	part.Anchored = true
	part.Color = color
	part.Parent = map
	return part
end

-- Ground
createPart(
	"Ground",
	Vector3.new(600, 2, 600),
	Vector3.new(0, -1, 0),
	Color3.fromRGB(65, 85, 55)
)

-- Road
createPart(
	"AbandonedRoad",
	Vector3.new(18, 0.3, 600),
	Vector3.new(0, 0.15, 0),
	Color3.fromRGB(45, 45, 45)
)

-- Spawn
local spawn = Instance.new("SpawnLocation")
spawn.Name = "PlayerSpawn"
spawn.Size = Vector3.new(8, 1, 8)
spawn.Position = Vector3.new(0, 2, 0)
spawn.Anchored = true
spawn.Parent = map

-- Trees
math.randomseed(2099)

for i = 1, 65 do
	local x = math.random(-280, 280)
	local z = math.random(-280, 280)

	if math.abs(x) > 15 then
		local tree = Instance.new("Part")
		tree.Name = "DeadTree"
		tree.Size = Vector3.new(3, 18, 3)
		tree.Position = Vector3.new(x, 9, z)
		tree.Anchored = true
		tree.Color = Color3.fromRGB(75, 55, 40)
		tree.Parent = map
	end
end

-- Abandoned house
local house = createPart(
	"AbandonedHouse",
	Vector3.new(30, 18, 25),
	Vector3.new(45, 9, 35),
	Color3.fromRGB(75, 75, 75)
)

print("LAST SIGNAL MAP CREATED!")
