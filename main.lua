-- ============================================
-- KAIRO DRILL V32 - SEAT EXIT FIX (ANTI DELAY)
-- Reset Velocity & PlatformStand saat turun
-- ============================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")
local Lighting = game:GetService("Lighting")
local LP = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local State = { Drill = false, Godmode = false, Noclip = false, FastFall = false, AutoMine = false, AntiStun = false, AutoEquip = false, HitboxMob = false, HitboxSize = 10, Fullbright = false, WalkSpeedOn = false, JumpPowerOn = false, CustomWalkSpeed = 50, CustomJumpPower = 100, Speed = 400 }

local parent = (gethui and gethui()) or game:GetService("CoreGui") or LP:WaitForChild("PlayerGui")
pcall(function() local old = parent:FindFirstChild("KairoFinal"); if old then old:Destroy() end end)

-- ================= GUI SETUP =================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KairoFinal"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = parent

local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 45, 0, 45)
ToggleBtn.Position = UDim2.new(0, 15, 0.5, -22)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
ToggleBtn.Text = "K"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 50, 50)
ToggleBtn.Font = Enum.Font.GothamBlack
ToggleBtn.TextSize = 22
ToggleBtn.BorderSizePixel = 0
ToggleBtn.Parent = ScreenGui
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(1, 0)

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 420, 0, 280)
Main.Position = UDim2.new(0.5, -210, 0.5, -140)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
Main.BorderSizePixel = 0
Main.Visible = false
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)

-- HEADER
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 35)
Header.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
Header.BorderSizePixel = 0
Header.Parent = Main
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 10)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0, 150, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "KAIRO // DRILLBETA"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 12
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local ClockLabel = Instance.new("TextLabel")
ClockLabel.Size = UDim2.new(0, 80, 1, 0)
ClockLabel.Position = UDim2.new(0.5, -40, 0, 0)
ClockLabel.BackgroundTransparency = 1
ClockLabel.Text = "00:00:00"
ClockLabel.TextColor3 = Color3.fromRGB(255, 200, 100)
ClockLabel.Font = Enum.Font.GothamBold
ClockLabel.TextSize = 13
ClockLabel.Parent = Header

task.spawn(function()
    while task.wait(1) do
        if ClockLabel and ClockLabel.Parent then
            ClockLabel.Text = os.date("%H:%M:%S")
        end
    end
end)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -35, 0, 2.5)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 12
CloseBtn.BorderSizePixel = 0
CloseBtn.Parent = Header
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 6)

-- SIDEBAR
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 100, 1, -35)
Sidebar.Position = UDim2.new(0, 0, 0, 35)
Sidebar.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 10)

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0, 5)
SideLayout.SortOrder = Enum.SortOrder.LayoutOrder
SideLayout.Parent = Sidebar

local spacer = Instance.new("Frame")
spacer.Size = UDim2.new(1, 0, 0, 10)
spacer.BackgroundTransparency = 1
spacer.LayoutOrder = 0
spacer.Parent = Sidebar

-- CONTENT AREA
local ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(1, -110, 1, -45)
ContentArea.Position = UDim2.new(0, 105, 0, 40)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = Main

local function CreateTab(name, order)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 0, 35)
    btn.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    btn.Text = "  " .. name
    btn.TextColor3 = Color3.fromRGB(150, 150, 150)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.BorderSizePixel = 0
    btn.LayoutOrder = order
    btn.Parent = Sidebar
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    
    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 2
    page.ScrollBarImageColor3 = Color3.fromRGB(255, 50, 50)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Visible = false
    page.Parent = ContentArea
    
    local pageLayout = Instance.new("UIListLayout")
    pageLayout.Padding = UDim.new(0, 5)
    pageLayout.SortOrder = Enum.SortOrder.LayoutOrder
    pageLayout.Parent = page
    
    btn.MouseButton1Click:Connect(function()
        for _, child in ipairs(Sidebar:GetChildren()) do
            if child:IsA("TextButton") then
                child.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
                child.TextColor3 = Color3.fromRGB(150, 150, 150)
            end
        end
        for _, child in ipairs(ContentArea:GetChildren()) do
            if child:IsA("ScrollingFrame") then
                child.Visible = false
            end
        end
        btn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        page.Visible = true
    end)
    return page, btn
end

local pageMovement, btnMovement = CreateTab("Movement", 1)
local pageCombat, btnCombat = CreateTab("Combat", 2)
local pageVisual, btnVisual = CreateTab("Visual", 3)

local function AddToggle(parentPage, text, key, callback)
    local container = Instance.new("TextButton")
    container.Size = UDim2.new(1, 0, 0, 35)
    container.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    container.Text = ""
    container.Parent = parentPage
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 6)
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -50, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(200, 200, 200)
    label.Font = Enum.Font.Gotham
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = container
    
    local switch = Instance.new("Frame")
    switch.Size = UDim2.new(0, 34, 0, 18)
    switch.Position = UDim2.new(1, -44, 0.5, -9)
    switch.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    switch.Parent = container
    Instance.new("UICorner", switch).CornerRadius = UDim.new(1, 0)
    
    local circle = Instance.new("Frame")
    circle.Size = UDim2.new(0, 14, 0, 14)
    circle.Position = UDim2.new(0, 2, 0.5, -7)
    circle.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
    circle.Parent = switch
    Instance.new("UICorner", circle).CornerRadius = UDim.new(1, 0)
    
    container.MouseButton1Click:Connect(function()
        State[key] = not State[key]
        if State[key] then
            switch.BackgroundColor3 = Color3.fromRGB(0, 150, 50)
            circle.Position = UDim2.new(1, -16, 0.5, -7)
            circle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        else
            switch.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
            circle.Position = UDim2.new(0, 2, 0.5, -7)
            circle.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
        end
        if callback then callback(State[key]) end
    end)
end

AddToggle(pageMovement, "Fast Drill", "Drill")
AddToggle(pageMovement, "Noclip", "Noclip")
AddToggle(pageMovement, "Fast Fall", "FastFall")
AddToggle(pageMovement, "Auto Equip", "AutoEquip")
AddToggle(pageMovement, "Anti-Stun", "AntiStun")

-- WalkSpeed
local wsContainer = Instance.new("Frame")
wsContainer.Size = UDim2.new(1, 0, 0, 75)
wsContainer.BackgroundTransparency = 1
wsContainer.Parent = pageMovement

local wsToggle = Instance.new("TextButton")
wsToggle.Size = UDim2.new(1, 0, 0, 35)
wsToggle.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
wsToggle.Text = ""
wsToggle.Parent = wsContainer
Instance.new("UICorner", wsToggle).CornerRadius = UDim.new(0, 6)

local wsLabel = Instance.new("TextLabel")
wsLabel.Size = UDim2.new(1, -50, 1, 0)
wsLabel.Position = UDim2.new(0, 10, 0, 0)
wsLabel.BackgroundTransparency = 1
wsLabel.Text = "WalkSpeed"
wsLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
wsLabel.Font = Enum.Font.Gotham
wsLabel.TextSize = 12
wsLabel.TextXAlignment = Enum.TextXAlignment.Left
wsLabel.Parent = wsToggle

local wsSwitch = Instance.new("Frame")
wsSwitch.Size = UDim2.new(0, 34, 0, 18)
wsSwitch.Position = UDim2.new(1, -44, 0.5, -9)
wsSwitch.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
wsSwitch.Parent = wsToggle
Instance.new("UICorner", wsSwitch).CornerRadius = UDim.new(1, 0)

local wsCircle = Instance.new("Frame")
wsCircle.Size = UDim2.new(0, 14, 0, 14)
wsCircle.Position = UDim2.new(0, 2, 0.5, -7)
wsCircle.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
wsCircle.Parent = wsSwitch
Instance.new("UICorner", wsCircle).CornerRadius = UDim.new(1, 0)

local wsInput = Instance.new("TextBox")
wsInput.Size = UDim2.new(1, 0, 0, 30)
wsInput.Position = UDim2.new(0, 0, 0, 40)
wsInput.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
wsInput.Text = "Speed: " .. tostring(State.CustomWalkSpeed)
wsInput.TextColor3 = Color3.fromRGB(255, 200, 100)
wsInput.Font = Enum.Font.Gotham
wsInput.TextSize = 12
wsInput.Visible = false
wsInput.Parent = wsContainer
Instance.new("UICorner", wsInput).CornerRadius = UDim.new(0, 6)

wsToggle.MouseButton1Click:Connect(function()
    State.WalkSpeedOn = not State.WalkSpeedOn
    if State.WalkSpeedOn then
        wsSwitch.BackgroundColor3 = Color3.fromRGB(0, 150, 50)
        wsCircle.Position = UDim2.new(1, -16, 0.5, -7)
        wsCircle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        wsInput.Visible = true
    else
        wsSwitch.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        wsCircle.Position = UDim2.new(0, 2, 0.5, -7)
        wsCircle.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
        wsInput.Visible = false
    end
end)

wsInput.FocusLost:Connect(function()
    local num = tonumber(wsInput.Text:match("%d+"))
    if num and num > 0 and num <= 500 then
        State.CustomWalkSpeed = num
        wsInput.Text = "Speed: " .. tostring(num)
    else
        wsInput.Text = "Speed: " .. tostring(State.CustomWalkSpeed)
    end
end)

-- JumpPower
local jpContainer = Instance.new("Frame")
jpContainer.Size = UDim2.new(1, 0, 0, 75)
jpContainer.BackgroundTransparency = 1
jpContainer.Parent = pageMovement

local jpToggle = Instance.new("TextButton")
jpToggle.Size = UDim2.new(1, 0, 0, 35)
jpToggle.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
jpToggle.Text = ""
jpToggle.Parent = jpContainer
Instance.new("UICorner", jpToggle).CornerRadius = UDim.new(0, 6)

local jpLabel = Instance.new("TextLabel")
jpLabel.Size = UDim2.new(1, -50, 1, 0)
jpLabel.Position = UDim2.new(0, 10, 0, 0)
jpLabel.BackgroundTransparency = 1
jpLabel.Text = "JumpPower"
jpLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
jpLabel.Font = Enum.Font.Gotham
jpLabel.TextSize = 12
jpLabel.TextXAlignment = Enum.TextXAlignment.Left
jpLabel.Parent = jpToggle

local jpSwitch = Instance.new("Frame")
jpSwitch.Size = UDim2.new(0, 34, 0, 18)
jpSwitch.Position = UDim2.new(1, -44, 0.5, -9)
jpSwitch.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
jpSwitch.Parent = jpToggle
Instance.new("UICorner", jpSwitch).CornerRadius = UDim.new(1, 0)

local jpCircle = Instance.new("Frame")
jpCircle.Size = UDim2.new(0, 14, 0, 14)
jpCircle.Position = UDim2.new(0, 2, 0.5, -7)
jpCircle.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
jpCircle.Parent = jpSwitch
Instance.new("UICorner", jpCircle).CornerRadius = UDim.new(1, 0)

local jpInput = Instance.new("TextBox")
jpInput.Size = UDim2.new(1, 0, 0, 30)
jpInput.Position = UDim2.new(0, 0, 0, 40)
jpInput.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
jpInput.Text = "Power: " .. tostring(State.CustomJumpPower)
jpInput.TextColor3 = Color3.fromRGB(255, 200, 100)
jpInput.Font = Enum.Font.Gotham
jpInput.TextSize = 12
jpInput.Visible = false
jpInput.Parent = jpContainer
Instance.new("UICorner", jpInput).CornerRadius = UDim.new(0, 6)

jpToggle.MouseButton1Click:Connect(function()
    State.JumpPowerOn = not State.JumpPowerOn
    if State.JumpPowerOn then
        jpSwitch.BackgroundColor3 = Color3.fromRGB(0, 150, 50)
        jpCircle.Position = UDim2.new(1, -16, 0.5, -7)
        jpCircle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        jpInput.Visible = true
    else
        jpSwitch.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        jpCircle.Position = UDim2.new(0, 2, 0.5, -7)
        jpCircle.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
        jpInput.Visible = false
    end
end)

jpInput.FocusLost:Connect(function()
    local num = tonumber(jpInput.Text:match("%d+"))
    if num and num > 0 and num <= 500 then
        State.CustomJumpPower = num
        jpInput.Text = "Power: " .. tostring(num)
    else
        jpInput.Text = "Power: " .. tostring(State.CustomJumpPower)
    end
end)

-- TP Vehicle (SMART)
local tpDrillBtn = Instance.new("TextButton")
tpDrillBtn.Size = UDim2.new(1, 0, 0, 35)
tpDrillBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
tpDrillBtn.Text = "Teleport to Vehicle"
tpDrillBtn.TextColor3 = Color3.fromRGB(255, 200, 100)
tpDrillBtn.Font = Enum.Font.GothamBold
tpDrillBtn.TextSize = 12
tpDrillBtn.Parent = pageMovement
Instance.new("UICorner", tpDrillBtn).CornerRadius = UDim.new(0, 6)

tpDrillBtn.MouseButton1Click:Connect(function()
    local char = LP.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        local bestTarget = nil
        local shortestDist = math.huge
        
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("Model") and obj:FindFirstChildWhichIsA("VehicleSeat", true) then
                local targetPart = obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
                if targetPart then
                    local dist = (char.HumanoidRootPart.Position - targetPart.Position).Magnitude
                    if dist < shortestDist then
                        shortestDist = dist
                        bestTarget = targetPart
                    end
                end
            end
        end
        
        if not bestTarget then
            for _, obj in ipairs(workspace:GetDescendants()) do
                local n = obj.Name:lower()
                if obj:IsA("Model") and (n == "drill" or n == "vehicle" or n == "tank" or n == "car") then
                    local targetPart = obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
                    if targetPart then
                        bestTarget = targetPart
                        break
                    end
                end
            end
        end

        if bestTarget then
            char.HumanoidRootPart.CFrame = bestTarget.CFrame + Vector3.new(0, 5, 0)
        end
    end
end)

-- Fitur Combat & Visual
AddToggle(pageCombat, "Godmode", "Godmode")
AddToggle(pageCombat, "Auto Mine (Fix)", "AutoMine")

local hitboxToggleContainer = Instance.new("Frame")
hitboxToggleContainer.Size = UDim2.new(1, 0, 0, 75)
hitboxToggleContainer.BackgroundTransparency = 1
hitboxToggleContainer.Parent = pageCombat

local hitboxToggle = Instance.new("TextButton")
hitboxToggle.Size = UDim2.new(1, 0, 0, 35)
hitboxToggle.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
hitboxToggle.Text = ""
hitboxToggle.Parent = hitboxToggleContainer
Instance.new("UICorner", hitboxToggle).CornerRadius = UDim.new(0, 6)

local hbLabel = Instance.new("TextLabel")
hbLabel.Size = UDim2.new(1, -50, 1, 0)
hbLabel.Position = UDim2.new(0, 10, 0, 0)
hbLabel.BackgroundTransparency = 1
hbLabel.Text = "Hitbox Mob (Universal)"
hbLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
hbLabel.Font = Enum.Font.Gotham
hbLabel.TextSize = 12
hbLabel.TextXAlignment = Enum.TextXAlignment.Left
hbLabel.Parent = hitboxToggle

local hbSwitch = Instance.new("Frame")
hbSwitch.Size = UDim2.new(0, 34, 0, 18)
hbSwitch.Position = UDim2.new(1, -44, 0.5, -9)
hbSwitch.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
hbSwitch.Parent = hitboxToggle
Instance.new("UICorner", hbSwitch).CornerRadius = UDim.new(1, 0)

local hbCircle = Instance.new("Frame")
hbCircle.Size = UDim2.new(0, 14, 0, 14)
hbCircle.Position = UDim2.new(0, 2, 0.5, -7)
hbCircle.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
hbCircle.Parent = hbSwitch
Instance.new("UICorner", hbCircle).CornerRadius = UDim.new(1, 0)

local hbInput = Instance.new("TextBox")
hbInput.Size = UDim2.new(1, 0, 0, 30)
hbInput.Position = UDim2.new(0, 0, 0, 40)
hbInput.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
hbInput.Text = "Size: " .. tostring(State.HitboxSize)
hbInput.TextColor3 = Color3.fromRGB(255, 200, 100)
hbInput.Font = Enum.Font.Gotham
hbInput.TextSize = 12
hbInput.Visible = false
hbInput.Parent = hitboxToggleContainer
Instance.new("UICorner", hbInput).CornerRadius = UDim.new(0, 6)

hitboxToggle.MouseButton1Click:Connect(function()
    State.HitboxMob = not State.HitboxMob
    if State.HitboxMob then
        hbSwitch.BackgroundColor3 = Color3.fromRGB(0, 150, 50)
        hbCircle.Position = UDim2.new(1, -16, 0.5, -7)
        hbCircle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        hbInput.Visible = true
    else
        hbSwitch.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        hbCircle.Position = UDim2.new(0, 2, 0.5, -7)
        hbCircle.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
        hbInput.Visible = false
        RevertHitbox()
    end
end)

hbInput.FocusLost:Connect(function()
    local num = tonumber(hbInput.Text:match("%d+"))
    if num and num > 0 and num <= 100 then
        State.HitboxSize = num
        hbInput.Text = "Size: " .. tostring(num)
    else
        hbInput.Text = "Size: " .. tostring(State.HitboxSize)
    end
end)

AddToggle(pageVisual, "Fullbright (No Fog)", "Fullbright", function(isOn)
    if isOn then
        Lighting.FogEnd = 100000
        Lighting.Brightness = 2
    else
        Lighting.FogEnd = 1000
        Lighting.Brightness = 1
    end
end)

pcall(function() btnMovement.MouseButton1Click:Fire() end)

-- ================= LOGIKA SCRIPT =================
local DrillConn = nil
local MineThread = nil
local EquipThread = nil
local HitboxThread = nil
local OriginalSizes = {}

local function RevertHitbox()
    for part, origSize in pairs(OriginalSizes) do
        if part and part.Parent then
            pcall(function()
                part.Size = origSize.size
                part.Transparency = origSize.transparency
            end)
        end
    end
    OriginalSizes = {}
end

local function ResetCharacterState(char)
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if hrp then hrp.Velocity = Vector3.zero; hrp.RotVelocity = Vector3.zero end
    if hum then hum.PlatformStand = false end
    for _, p in ipairs(char:GetDescendants()) do
        if p:IsA("BasePart") and not p.CanCollide then p.CanCollide = true end
    end
    RevertHitbox() 
end

local function LootDrops(hrp, originalPos)
    task.wait(0.3)
    if not hrp or not hrp.Parent then return end 
    local params = OverlapParams.new()
    params.FilterType = Enum.RaycastFilterType
