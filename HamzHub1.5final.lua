--// HamzHub 1.5 FINAL
--// Sidebar UI + Instant Fishing + Teleport
--// Mobile Friendly | By Hamz

local Players = game:GetService("Players")
local LP = Players.LocalPlayer

--// STATE
_G.InstantFish = false
_G.InstantDelay = 0.25

--// ISLANDS
local Islands = {
    ["Fisherman Island"] = CFrame.new(26.05, 3.25, 2764.43),
    ["Kohana"] = CFrame.new(-612.55, 1.34, 561.03),
    ["Kohana Volcano"] = CFrame.new(-647.53, 40.99, 148.43),
    ["Ancient Jungle"] = CFrame.new(1482.88, 5.94, -339.56),
    ["Ancient Ruin"] = CFrame.new(6010.29, -585.93, 4641.64),
    ["Coral Reef"] = CFrame.new(-3074.15, 3.63, 2356.52),
    ["Crater Island"] = CFrame.new(1025.22, 14.13, 5088.76),
    ["Crystal Depth"] = CFrame.new(5721.09, -907.93, 15328.36),
    ["Esoteric Depth"] = CFrame.new(3298.39, -1302.86, 1369.86),
    ["Secret Temple"] = CFrame.new(1488.65, -30.11, -694.77),
    ["Pirate Island"] = CFrame.new(3431, 4.06, 3431),
    ["Sisyphus Statue"] = CFrame.new(-3738.77, -135.08, -1009.51),
    ["Treasure Room"] = CFrame.new(-3594.6, -283.83, -1649.68),
    ["Tropical Grove"] = CFrame.new(-2073.76, 5.96, 3821.63),
}

--// UI ROOT
local gui = Instance.new("ScreenGui", LP.PlayerGui)
gui.Name = "HamzHubUI"
gui.ResetOnSpawn = false

local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0, 480, 0, 300)
main.Position = UDim2.new(0.5, -240, 0.5, -150)
main.BackgroundColor3 = Color3.fromRGB(18,25,40)
main.Active = true
main.Draggable = true
main.BorderSizePixel = 0

--// TITLE
local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1,0,0,35)
title.BackgroundColor3 = Color3.fromRGB(22,32,55)
title.Text = "HamzHub | Fish It"
title.Font = Enum.Font.GothamBold
title.TextSize = 15
title.TextColor3 = Color3.fromRGB(200,220,255)
title.BorderSizePixel = 0

--// SIDEBAR
local sidebar = Instance.new("Frame", main)
sidebar.Size = UDim2.new(0,130,1,-35)
sidebar.Position = UDim2.new(0,0,0,35)
sidebar.BackgroundColor3 = Color3.fromRGB(15,22,36)
sidebar.BorderSizePixel = 0

local sideLayout = Instance.new("UIListLayout", sidebar)
sideLayout.Padding = UDim.new(0,6)

--// PAGES
local pages = Instance.new("Folder", main)

local function createPage(name)
    local page = Instance.new("ScrollingFrame", main)
    page.Name = name
    page.Size = UDim2.new(1,-140,1,-45)
    page.Position = UDim2.new(0,135,0,40)
    page.CanvasSize = UDim2.new(0,0,0,0)
    page.ScrollBarImageTransparency = 0.2
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = pages

    local layout = Instance.new("UIListLayout", page)
    layout.Padding = UDim.new(0,8)
    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.CanvasSize = UDim2.new(0,0,0,layout.AbsoluteContentSize.Y + 10)
    end)
    return page
end

local FishingPage = createPage("Fishing")
local TeleportPage = createPage("Teleport")
FishingPage.Visible = true

--// SIDEBAR BUTTON
local function SideButton(text, pageName)
    local b = Instance.new("TextButton", sidebar)
    b.Size = UDim2.new(1,-10,0,36)
    b.Text = "  "..text
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.Font = Enum.Font.Gotham
    b.TextSize = 14
    b.TextColor3 = Color3.fromRGB(200,220,255)
    b.BackgroundColor3 = Color3.fromRGB(25,35,60)
    b.BorderSizePixel = 0

    b.MouseButton1Click:Connect(function()
        for _,p in pairs(pages:GetChildren()) do p.Visible = false end
        pages[pageName].Visible = true
    end)
end

SideButton("Fishing", "Fishing")
SideButton("Teleport", "Teleport")

--// ACTION BUTTON
local function ActionButton(parent, text, callback)
    local b = Instance.new("TextButton", parent)
    b.Size = UDim2.new(1,-10,0,34)
    b.Text = text
    b.Font = Enum.Font.Gotham
    b.TextSize = 13
    b.TextColor3 = Color3.fromRGB(20,30,40)
    b.BackgroundColor3 = Color3.fromRGB(90,160,255)
    b.BorderSizePixel = 0
    b.MouseButton1Click:Connect(function() callback(b) end)
    return b
end

--// FISHING PAGE
ActionButton(FishingPage, "Instant Fishing : OFF", function(btn)
    _G.InstantFish = not _G.InstantFish
    btn.Text = "Instant Fishing : "..(_G.InstantFish and "ON" or "OFF")
end)

ActionButton(FishingPage, "Instant Delay : 0.25", function(btn)
    if _G.InstantDelay > 0.12 then _G.InstantDelay -= 0.05 end
    btn.Text = ("Instant Delay : %.2f"):format(_G.InstantDelay)
end)

--// TELEPORT PAGE
for name,cf in pairs(Islands) do
    ActionButton(TeleportPage, "Teleport → "..name, function()
        pcall(function()
            LP.Character.HumanoidRootPart.CFrame = cf
        end)
    end)
end

--// MINI TOGGLE
local mini = Instance.new("TextButton", gui)
mini.Size = UDim2.new(0,50,0,50)
mini.Position = UDim2.new(0,20,0.5,-25)
mini.Text = "🎣"
mini.TextSize = 22
mini.BackgroundColor3 = Color3.fromRGB(22,32,55)
mini.TextColor3 = Color3.fromRGB(200,220,255)
mini.Active = true
mini.Draggable = true
mini.BorderSizePixel = 0
mini.MouseButton1Click:Connect(function()
    main.Visible = not main.Visible
end)

--// INSTANT FISH LOOP
task.spawn(function()
    while task.wait(_G.InstantDelay) do
        if not _G.InstantFish then continue end
        pcall(function()
            local char = LP.Character
            if not char then return end
            local hum = char:FindFirstChildOfClass("Humanoid")
            if not hum then return end
            local tool = char:FindFirstChildOfClass("Tool") or LP.Backpack:FindFirstChildOfClass("Tool")
            if not tool then return end
            hum:EquipTool(tool)
            tool:Activate()
            task.wait(0.12)
            tool:Activate()
        end)
    end
end)

print("HamzHub FINAL Loaded ✅")
