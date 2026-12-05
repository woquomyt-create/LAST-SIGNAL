-- LAST SIGNAL
-- Sound System

local SoundService = game:GetService("SoundService")

local sounds = {
    {
        name = "ForestWind",
        id = "rbxassetid://0",
        volume = 0.4,
        looped = true
    },
    {
        name = "RadioStatic",
        id = "rbxassetid://0",
        volume = 0.2,
        looped = true
    },
    {
        name = "MonsterSound",
        id = "rbxassetid://0",
        volume = 0.7,
        looped = false
    }
}

for _, data in ipairs(sounds) do
    local sound = Instance.new("Sound")
    sound.Name = data.name
    sound.SoundId = data.id
    sound.Volume = data.volume
    sound.Looped = data.looped
    sound.Parent = SoundService

    if data.looped then
        sound:Play()
    end
end

print("LAST SIGNAL SOUND SYSTEM READY!")