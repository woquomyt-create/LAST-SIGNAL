-- LAST SIGNAL
-- Day and Night System

local Lighting = game:GetService("Lighting")

local DAY_LENGTH = 720 -- 12 минут

Lighting.ClockTime = 8
Lighting.Brightness = 2
Lighting.GlobalShadows = true

local atmosphere = Instance.new("Atmosphere")
atmosphere.Density = 0.35
atmosphere.Offset = 0.1
atmosphere.Parent = Lighting

while true do
    local startTime = os.clock()

    while os.clock() - startTime < DAY_LENGTH do
        local progress = (os.clock() - startTime) / DAY_LENGTH

        Lighting.ClockTime = (8 + progress * 24) % 24

        task.wait(1)
    end
end