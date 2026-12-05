local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "ITACHI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(320, 380)
main.Position = UDim2.new(0, 20, 0.5, -190)
main.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 55)
title.BackgroundTransparency = 1
title.Text = "ITACHI"
title.TextColor3 = Color3.fromRGB(200, 35, 35)
title.TextSize = 28
title.Font = Enum.Font.GothamBold
title.Parent = main

local tabs = {
    "Home",
    "Grinding",
    "TP",
    "Gacha Luck",
    "Player",
    "Weapon Mastery",
    "Fruit",
    "Beli",
    "Haki",
    "Sword",
    "Settings"
}

for i, name in ipairs(tabs) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0, 135, 0, 35)
    button.Position = UDim2.new(0, 10, 0, 60 + (i - 1) * 40)
    button.BackgroundColor3 = Color3.fromRGB(42, 42, 42)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Text = name
    button.TextSize = 13
    button.Font = Enum.Font.GothamMedium
    button.Parent = main

    local buttonCorner = Instance.new("UICorner")
    buttonCorner.CornerRadius = UDim.new(0, 6)
    buttonCorner.Parent = button
end
local content = Instance.new("Frame")
content.Size = UDim2.new(1, -165, 1, -70)
content.Position = UDim2.new(0, 155, 0, 60)
content.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
content.BorderSizePixel = 0
content.Parent = main

local contentCorner = Instance.new("UICorner")
contentCorner.CornerRadius = UDim.new(0, 8)
contentCorner.Parent = content

local pageTitle = Instance.new("TextLabel")
pageTitle.Size = UDim2.new(1, -20, 0, 45)
pageTitle.Position = UDim2.fromOffset(10, 5)
pageTitle.BackgroundTransparency = 1
pageTitle.Text = "HOME"
pageTitle.TextColor3 = Color3.fromRGB(200, 35, 35)
pageTitle.TextSize = 20
pageTitle.Font = Enum.Font.GothamBold
pageTitle.TextXAlignment = Enum.TextXAlignment.Left
pageTitle.Parent = content

for _, button in ipairs(main:GetChildren()) do
    if button:IsA("TextButton") then
        button.MouseButton1Click:Connect(function()
            pageTitle.Text = string.upper(button.Text)
        end)
    end
end
