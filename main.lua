-- NOVA HUB
-- GUI Prototype v1.0

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "NovaHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 420, 0, 300)
main.Position = UDim2.new(0.5, -210, 0.5, -150)
main.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
main.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundColor3 = Color3.fromRGB(35, 25, 55)
title.Text = "NOVA HUB | v1.0"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 20
title.Parent = main

local tabs = {"Combat", "Visuals", "Misc"}

for i, name in ipairs(tabs) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0, 120, 0, 40)
    button.Position = UDim2.new(0, 10 + (i-1)*130, 0, 60)
    button.BackgroundColor3 = Color3.fromRGB(65, 40, 100)
    button.Text = name
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 16
    button.Parent = main
end

local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, -20, 0, 100)
info.Position = UDim2.new(0, 10, 0, 120)
info.BackgroundTransparency = 1
info.Text = "Welcome to NOVA HUB!"
info.TextColor3 = Color3.new(1, 1, 1)
info.TextSize = 18
info.Parent = main

print("NOVA HUB loaded!")
