-- LAST SIGNAL
-- Mission System

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local missionEvent = Instance.new("RemoteEvent")
missionEvent.Name = "MissionUpdate"
missionEvent.Parent = ReplicatedStorage

local missions = {
    {
        title = "FIRST CONTACT",
        description = "Найди заброшенную радиостанцию.",
        reward = 10
    },
    {
        title = "SURVIVOR",
        description = "Собери 5 единиц дерева.",
        reward = 20
    },
    {
        title = "UNKNOWN SIGNAL",
        description = "Исследуй заброшенный город.",
        reward = 30
    }
}

Players.PlayerAdded:Connect(function(player)
    local mission = Instance.new("Folder")
    mission.Name = "MissionData"
    mission.Parent = player

    local current = Instance.new("IntValue")
    current.Name = "CurrentMission"
    current.Value = 1
    current.Parent = mission

    task.wait(3)

    local data = missions[1]

    missionEvent:FireClient(
        player,
        data.title,
        data.description
    )
end)

print("LAST SIGNAL MISSIONS READY!")