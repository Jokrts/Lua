-- NOVA HUB
-- GUI Prototype v1.1

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "NovaHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 440, 0, 320)
main.Position = UDim2.new(0.5, -220, 0.5, -160)
main.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
main.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundColor3 = Color3.fromRGB(40, 25, 65)
title.Text = "NOVA HUB | v1.1"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 20
title.Parent = main

local pages = {}

local function createPage(name)
    local page = Instance.new("Frame")
    page.Size = UDim2.new(1, -140, 1, -65)
    page.Position = UDim2.new(0, 130, 0, 55)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = main

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 40)
    label.BackgroundTransparency = 1
    label.Text = name .. " Settings"
    label.TextColor3 = Color3.new(1, 1, 1)
    label.TextSize = 18
    label.Parent = page

    pages[name] = page
end

createPage("Combat")
createPage("Visuals")
createPage("Misc")

local selected = "Combat"
pages[selected].Visible = true

for i, name in ipairs({"Combat", "Visuals", "Misc"}) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0, 110, 0, 40)
    button.Position = UDim2.new(0, 10, 0, 60 + (i-1)*50)
    button.BackgroundColor3 = Color3.fromRGB(65, 40, 100)
    button.Text = name
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 16
    button.Parent = main

    button.MouseButton1Click:Connect(function()
        for pageName, page in pairs(pages) do
            page.Visible = pageName == name
        end
    end)
end

print("NOVA HUB v1.1 loaded!")
