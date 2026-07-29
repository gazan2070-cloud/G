--[[
    GG HUB v11.0 - ALL FIXED
    Аим v7 + ESP v8 + ТриггерБот новый
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

-- Настройки
local Settings = {
    Aimbot = false,
    AimbotFOV = 300,
    WallCheck = true,
    
    TriggerBot = false,
    TriggerBotDelay = 0.08,
    
    ESP = true,
    ESPMaxDistance = 600
}

-- ============== ОПРЕДЕЛЕНИЕ КОМАНД ==============
local function getPlayerTeam(player)
    if player.Team then return player.Team end
    local f = player:FindFirstChild("Team")
    if f and (f:IsA("Folder") or f:IsA("StringValue")) then return f end
    local ls = player:FindFirstChild("leaderstats")
    if ls then
        local r = ls:FindFirstChild("Role") or ls:FindFirstChild("Team")
        if r then return r end
    end
    if player.TeamColor then return player.TeamColor end
    return nil
end

local function isEnemy(player)
    if player == LocalPlayer then return false end
    local mt = getPlayerTeam(LocalPlayer)
    local ot = getPlayerTeam(player)
    if not mt or not ot then
        local mc = LocalPlayer.Character
        local oc = player.Character
        if mc and oc then
            local mt2 = mc:FindFirstChild("UpperTorso") or mc:FindFirstChild("Torso")
            local ot2 = oc:FindFirstChild("UpperTorso") or oc:FindFirstChild("Torso")
            if mt2 and ot2 and mt2.BrickColor ~= ot2.BrickColor then return true end
        end
        return true
    end
    return tostring(mt):lower() ~= tostring(ot):lower()
end

-- ============== GUI ==============
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GGHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local GGButton = Instance.new("TextButton")
GGButton.Size = UDim2.new(0, 45, 0, 45)
GGButton.Position = UDim2.new(1, -55, 0.01, 10)
GGButton.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
GGButton.BorderSizePixel = 0
GGButton.Text = "GG"
GGButton.TextSize = 18
GGButton.Font = Enum.Font.GothamBold
GGButton.TextColor3 = Color3.fromRGB(255, 0, 100)
GGButton.Parent = ScreenGui

Instance.new("UICorner", GGButton).CornerRadius = UDim.new(0, 12)
Instance.new("UIStroke", GGButton).Thickness = 2
GGButton.UIStroke.Color = Color3.fromRGB(255, 0, 100)

local MainMenu = Instance.new("Frame")
MainMenu.Size = UDim2.new(0, 280, 0, 420)
MainMenu.Position = UDim2.new(0.5, -140, 0.5, -210)
MainMenu.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
MainMenu.BorderSizePixel = 0
MainMenu.Visible = false
MainMenu.Active = true
MainMenu.Draggable = true
MainMenu.Parent = ScreenGui

Instance.new("UICorner", MainMenu).CornerRadius = UDim.new(0, 14)
Instance.new("UIStroke", MainMenu).Thickness = 2
MainMenu.UIStroke.Color = Color3.fromRGB(255, 0, 100)

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 45)
Header.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
Header.BorderSizePixel = 0
Header.Parent = MainMenu
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 14)

local HeaderGrad = Instance.new("UIGradient", Header)
HeaderGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 100)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 0, 60))
})

local HeaderText = Instance.new("TextLabel")
HeaderText.Size = UDim2.new(1, 0, 1, 0)
HeaderText.BackgroundTransparency = 1
HeaderText.Text = "GG HUB v11.0"
HeaderText.TextSize = 20
HeaderText.Font = Enum.Font.GothamBold
HeaderText.TextColor3 = Color3.fromRGB(255, 255, 255)
HeaderText.Parent = Header

local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Size = UDim2.new(1, -10, 1, -55)
ScrollFrame.Position = UDim2.new(0, 5, 0, 50)
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.ScrollBarThickness = 3
ScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(255, 0, 100)
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 500)
ScrollFrame.Parent = MainMenu

-- Функции GUI
local function MakeSection(name, y)
    local sec = Instance.new("TextLabel")
    sec.Size = UDim2.new(1, 0, 0, 28)
    sec.Position = UDim2.new(0, 0, 0, y)
    sec.BackgroundColor3 = Color3.fromRGB(255, 0, 100)
    sec.BackgroundTransparency = 0.8
    sec.BorderSizePixel = 0
    sec.Text = "  " .. name
    sec.TextSize = 14
    sec.Font = Enum.Font.GothamBold
    sec.TextColor3 = Color3.fromRGB(255, 255, 255)
    sec.TextXAlignment = Enum.TextXAlignment.Left
    sec.Parent = ScrollFrame
    Instance.new("UICorner", sec).CornerRadius = UDim.new(0, 6)
    return y + 32
end

local function MakeToggle(name, y, default, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 44)
    frame.Position = UDim2.new(0, 0, 0, y)
    frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    frame.BorderSizePixel = 0
    frame.Parent = ScrollFrame
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.6, 0, 1, 0)
    label.Position = UDim2.new(0, 12, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextSize = 13
    label.Font = Enum.Font.Gotham
    label.TextColor3 = Color3.fromRGB(240, 240, 240)
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 50, 0, 26)
    btn.Position = UDim2.new(1, -60, 0.5, -13)
    btn.BackgroundColor3 = default and Color3.fromRGB(255, 0, 100) or Color3.fromRGB(45, 45, 45)
    btn.BorderSizePixel = 0
    btn.Text = ""
    btn.AutoButtonColor = false
    btn.Parent = frame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(1, 0)
    
    local dot = Instance.new("Frame")
    dot.Size = UDim2.new(0, 22, 0, 22)
    dot.Position = default and UDim2.new(1, -24, 0, 2) or UDim2.new(0, 2, 0, 2)
    dot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    dot.BorderSizePixel = 0
    dot.Parent = btn
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
    
    local enabled = default
    if callback then callback(enabled) end
    
    btn.MouseButton1Click:Connect(function()
        enabled = not enabled
        btn.BackgroundColor3 = enabled and Color3.fromRGB(255, 0, 100) or Color3.fromRGB(45, 45, 45)
        dot:TweenPosition(enabled and UDim2.new(1, -24, 0, 2) or UDim2.new(0, 2, 0, 2), "Out", "Quad", 0.2)
        callback(enabled)
    end)
    
    return y + 48
end

local function MakeSlider(name, y, min, max, default, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 56)
    frame.Position = UDim2.new(0, 0, 0, y)
    frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    frame.BorderSizePixel = 0
    frame.Parent = ScrollFrame
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -24, 0, 18)
    label.Position = UDim2.new(0, 12, 0, 6)
    label.BackgroundTransparency = 1
    label.Text = name .. ": " .. default
    label.TextSize = 12
    label.Font = Enum.Font.Gotham
    label.TextColor3 = Color3.fromRGB(200, 200, 200)
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    
    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(1, -24, 0, 8)
    bg.Position = UDim2.new(0, 12, 0, 32)
    bg.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    bg.BorderSizePixel = 0
    bg.Parent = frame
    Instance.new("UICorner", bg).CornerRadius = UDim.new(1, 0)
    
    local fill = Instance.new("Frame")
    local pct = (default - min) / (max - min)
    fill.Size = UDim2.new(pct, 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(255, 0, 100)
    fill.BorderSizePixel = 0
    fill.Parent = bg
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)
    
    local drag = false
    local function update()
        local mp = UserInputService:GetMouseLocation()
        local sp = bg.AbsolutePosition.X
        local ss = bg.AbsoluteSize.X
        local a = math.clamp((mp.X - sp) / ss, 0, 1)
        local v = math.floor((min + (max - min) * a) * 100) / 100
        fill.Size = UDim2.new(a, 0, 1, 0)
        label.Text = name .. ": " .. v
        callback(v)
    end
    
    bg.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            drag = true
            update()
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if drag then update() end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            drag = false
        end
    end)
    
    return y + 60
end

local y = 8
y = MakeSection("🎯 АИМБОТ", y)
y = MakeToggle("Включить", y, false, function(v) Settings.Aimbot = v end)
y = MakeToggle("Проверка стен", y, true, function(v) Settings.WallCheck = v end)
y = MakeSlider("ФОВ", y, 100, 800, 300, function(v) Settings.AimbotFOV = v end)
y = y + 10

y = MakeSection("🔫 ТРИГГЕР БОТ", y)
y = MakeToggle("Включить", y, false, function(v) Settings.TriggerBot = v end)
y = MakeSlider("Задержка", y, 0.01, 0.5, 0.08, function(v) Settings.TriggerBotDelay = v end)
y = y + 10

y = MakeSection("👁 ESP", y)
y = MakeToggle("Включить", y, true, function(v) Settings.ESP = v end)
y = MakeSlider("Дистанция", y, 100, 800, 600, function(v) Settings.ESPMaxDistance = v end)

ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, y + 30)

GGButton.MouseButton1Click:Connect(function()
    MainMenu.Visible = not MainMenu.Visible
end)

-- ============== ESP (v8.0) ==============
local ESPCache = {}

local function CreateESP(player)
    if player == LocalPlayer then return end
    
    local hl = Instance.new("Highlight")
    hl.FillTransparency = 1
    hl.OutlineColor = Color3.fromRGB(255, 0, 0)
    hl.OutlineTransparency = 0
    hl.Enabled = false
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    
    if player.Character then
        hl.Parent = player.Character
    end
    
    ESPCache[player] = hl
    
    player.CharacterAdded:Connect(function(char)
        hl.Parent = char
    end)
end

for _, p in ipairs(Players:GetPlayers()) do CreateESP(p) end
Players.PlayerAdded:Connect(CreateESP)
Players.PlayerRemoving:Connect(function(p)
    if ESPCache[p] then ESPCache[p]:Destroy(); ESPCache[p] = nil end
end)

local function UpdateESP()
    for player, hl in pairs(ESPCache) do
        pcall(function()
            if not isEnemy(player) then hl.Enabled = false; return end
            if not player.Character or not player.Character:FindFirstChild("HumanoidRootPart") then hl.Enabled = false; return end
            
            local hum = player.Character:FindFirstChildOfClass("Humanoid")
            if not hum or hum.Health <= 0 then hl.Enabled = false; return end
            
            local hrp = player.Character.HumanoidRootPart
            local dist = (hrp.Position - Camera.CFrame.Position).Magnitude
            if dist > Settings.ESPMaxDistance then hl.Enabled = false; return end
            
            hl.Enabled = Settings.ESP
            hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            
            if dist < 50 then hl.OutlineColor = Color3.fromRGB(255, 0, 0)
            elseif dist < 200 then hl.OutlineColor = Color3.fromRGB(255, 150, 0)
            else hl.OutlineColor = Color3.fromRGB(255, 255, 0) end
        end)
    end
end

-- ============== ПРОВЕРКА ВИДИМОСТИ ==============
local function IsVisible(targetPos)
    if not Settings.WallCheck then return true end
    local char = LocalPlayer.Character
    if not char then return false end
    
    local camPos = Camera.CFrame.Position
    local dir = (targetPos - camPos)
    local dist = dir.Magnitude
    
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Blacklist
    rp.FilterDescendantsInstances = {char}
    
    local result = Workspace:Raycast(camPos, dir.Unit * dist, rp)
    if result then
        local parent = result.Instance.Parent
        while parent do
            if Players:GetPlayerFromCharacter(parent) then return true end
            parent = parent.Parent
        end
        return false
    end
    return true
end

-- ============== АИМБОТ (МГНОВЕННЫЙ v7) ==============
local function GetBestTarget()
    local best = nil
    local bestDist = Settings.AimbotFOV
    local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    
    for _, player in ipairs(Players:GetPlayers()) do
        if isEnemy(player) and player.Character then
            local head = player.Character:FindFirstChild("Head")
            local hum = player.Character:FindFirstChildOfClass("Humanoid")
            if head and hum and hum.Health > 0 and IsVisible(head.Position) then
                local sp, on = Camera:WorldToViewportPoint(head.Position)
                if on then
                    local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                    if d < bestDist then bestDist = d; best = player end
                end
            end
        end
    end
    return best
end

local function AimbotLoop()
    if not Settings.Aimbot then return end
    local target = GetBestTarget()
    if target and target.Character then
        local head = target.Character:FindFirstChild("Head")
        if head then
            Camera.CFrame = CFrame.new(Camera.CFrame.Position, head.Position)
        end
    end
end

-- ============== ТРИГГЕР БОТ (ПОЛНОСТЬЮ НОВЫЙ) ==============
local lastShot = 0

local function hasWeapon()
    local char = LocalPlayer.Character
    if not char then return false end
    return char:FindFirstChildOfClass("Tool") ~= nil
end

local function fireWeapon()
    local char = LocalPlayer.Character
    if not char then return end
    
    local tool = char:FindFirstChildOfClass("Tool")
    if not tool then return end
    
    -- Активируем инструмент
    pcall(function() tool:Activate() end)
    
    -- Ищем RemoteEvent для выстрела
    for _, v in ipairs(tool:GetDescendants()) do
        if v:IsA("RemoteEvent") then
            pcall(function() v:FireServer() end)
        end
    end
end

local function TriggerBotLoop()
    if not Settings.TriggerBot then return end
    if not hasWeapon() then return end
    
    local now = tick()
    if now - lastShot < Settings.TriggerBotDelay then return end
    
    local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    
    for _, player in ipairs(Players:GetPlayers()) do
        if isEnemy(player) and player.Character then
            local target = player.Character:FindFirstChild("Head") or
                          player.Character:FindFirstChild("UpperTorso") or
                          player.Character:FindFirstChild("HumanoidRootPart")
            local hum = player.Character:FindFirstChildOfClass("Humanoid")
            
            if target and hum and hum.Health > 0 and IsVisible(target.Position) then
                local sp, on = Camera:WorldToViewportPoint(target.Position)
                if on then
                    local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                    if d < Settings.AimbotFOV then
                        fireWeapon()
                        lastShot = now
                        return
                    end
                end
            end
        end
    end
end

-- ============== ГЛАВНЫЙ ЦИКЛ ==============
RunService.RenderStepped:Connect(function()
    UpdateESP()
    AimbotLoop()
    TriggerBotLoop()
end)

print("GG HUB v11.0 - ALL FIXED | DeltaX Ready")
print("Aimbot v7 | ESP v8 | TriggerBot NEW")
