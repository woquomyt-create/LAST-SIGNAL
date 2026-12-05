-- LAST SIGNAL
-- Radio Signal System

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local radioEvent = Instance.new("RemoteEvent")
radioEvent.Name = "RadioSignal"
radioEvent.Parent = ReplicatedStorage

local messages = {
    "SIGNAL DETECTED...",
    "YEAR: 2099",
    "DO NOT TRUST THE MILITARY.",
    "WE ARE STILL UNDERGROUND.",
    "THE SIGNAL IS WATCHING YOU.",
    "LAST SIGNAL... END TRANSMISSION."
}

while true do
    task.wait(60)

    local message = messages[math.random(1, #messages)]

    radioEvent:FireAllClients(message)

    print("[RADIO 2099]: " .. message)
end