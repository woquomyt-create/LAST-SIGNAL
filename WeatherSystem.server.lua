-- LAST SIGNAL
-- Weather System

local Lighting = game:GetService("Lighting")

local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")

if not atmosphere then
    atmosphere = Instance.new("Atmosphere")
    atmosphere.Parent = Lighting
end

local weather = {
    Clear = {
        density = 0.2,
        brightness = 2
    },

    Fog = {
        density = 0.65,
        brightness = 1
    },

    Rain = {
        density = 0.4,
        brightness = 1
    },

    RadiationStorm = {
        density = 0.8,
        brightness = 0.5
    }
}

while true do
    local names = {"Clear", "Fog", "Rain", "RadiationStorm"}
    local selected = names[math.random(1, #names)]
    local settings = weather[selected]

    atmosphere.Density = settings.density
    Lighting.Brightness = settings.brightness

    print("LAST SIGNAL WEATHER: " .. selected)

    task.wait(120)
end