--=============================================================
--  REGENER GUI - MM2 ULTIMATE SCRIPT
--  by DeepSeek  |  Aimbot, ESP, Autofarm, Teleport...
--=============================================================

if game.PlaceId ~= 142823291 then
    return game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "Regener GUI",
        Text = "Ce script est fait pour Murder Mystery 2 !",
        Duration = 5
    })
end

-- SERVICES
local Players           = game:GetService("Players")
local RunService        = game:GetService("RunService")
local UserInputService  = game:GetService("UserInputService")
local TweenService      = game:GetService("TweenService")
local Workspace         = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting          = game:GetService("Lighting")

local LP = Players.LocalPlayer

--=============================================================
-- VARIABLES D'ÉTAT
--=============================================================
local Settings = {
    SheriffESP    = false,
    MurderESP     = false,
    InnocentESP   = false,
    GunESP        = false,
    CoinESP       = false,
    ChestESP      = false,
    ItemESP       = false,
    PlayerESP     = false,
    Aimbot        = false,
    AimbotFOV     = 150,
    AimbotSmooth  = 0.15,
    AimbotPart    = "Head",
    AutoFarm      = false,
    AutoFarmRadius= 25,
    AutoShoot     = false,
    Fullbright    = false,
    NoClip        = false,
    WalkSpeed     = 16,
    JumpPower     = 50,
    GunDropTP     = true,
}

local ESPFolder = Instance.new("Folder", Workspace)
ESPFolder.Name = "Regener_ESP"

local Connections = {}

--=============================================================
-- UTILITAIRES
--=============================================================
local function addConnection(name, conn)
    if Connections[name] then Connections[name]:Disconnect() end
    Connections[name] = conn
end

local function clearESP()
    for _, v in ipairs(ESPFolder:GetChildren()) do
        v:Destroy()
    end
end

local function createESP(adornee, color, name)
    if not adornee then return end
    local box = Instance.new("BoxHandleAdornment")
    box.Name = "Regener_" .. name
    box.Adornee = adornee
    box.AlwaysOnTop = true
    box.ZIndex = 5
    box.Size = adornee.Size + Vector3.new(0.1, 0.1, 0.1)
    box.Transparency = 0.6
    box.Color3 = color
    box.Parent = ESPFolder

    local label = Instance.new("BillboardGui")
    label.Name = "Regener_Label"
    label.Adornee = adornee
    label.AlwaysOnTop = true
    label.Size = UDim2.new(0, 100, 0, 20)
    label.StudsOffset = Vector3.new(0, 3, 0)
    label.Parent = ESPFolder

    local text = Instance.new("TextLabel")
    text.Size = UDim2.new(1, 0, 1, 0)
    text.BackgroundTransparency = 1
    text.Text = name
    text.TextColor3 = color
    text.TextStrokeTransparency = 0
    text.TextScaled = true
    text.Font = Enum.Font.GothamBold
    text.Parent = label

    return box, label
end

--=============================================================
-- GUI PRINCIPAL
--=============================================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RegenerGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = game:GetService("CoreGui")

-- Fenêtre
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 480, 0, 420)
Main.Position = UDim2.new(0.5, -240, 0.5, -210)
Main.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
Main.BorderSizePixel = 0
Main.Parent = ScreenGui

local UICorner = Instance.new("UICorner", Main)
UICorner.CornerRadius = UDim.new(0, 12)

local UIStroke = Instance.new("UIStroke", Main)
UIStroke.Color = Color3.fromRGB(140, 0, 255)
UIStroke.Thickness = 2

-- Gradient top bar
local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 45)
TopBar.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
TopBar.BorderSizePixel = 0
TopBar.Parent = Main
local TopBarCorner = Instance.new("UICorner", TopBar)
TopBarCorner.CornerRadius = UDim.new(0, 12)

-- Titre
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -100, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "🌀 REGENER GUI"
Title.TextColor3 = Color3.fromRGB(200, 120, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 20
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

-- Bouton close
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -80, 0, 7)
CloseBtn.BackgroundColor3 = Color3.fromRGB(60, 20, 20)
CloseBtn.Text = "✖"
CloseBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 16
CloseBtn.Parent = TopBar
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 6)

-- Bouton minimise
local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 30, 0, 30)
MinBtn.Position = UDim2.new(1, -45, 0, 7)
MinBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
MinBtn.Text = "—"
MinBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 16
MinBtn.Parent = TopBar
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 6)

-- Bottom bar (bouton toggle)
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 50, 0, 50)
ToggleBtn.Position = UDim2.new(0, 20, 0, 20)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(140, 0, 255)
ToggleBtn.Text = "R"
ToggleBtn.TextColor3 = Color3.new(1,1,1)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextSize = 24
ToggleBtn.Visible = false
ToggleBtn.Parent = ScreenGui
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 25)

-- Scroll container
local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1, -20, 1, -60)
Scroll.Position = UDim2.new(0, 10, 0, 50)
Scroll.BackgroundTransparency = 1
Scroll.BorderSizePixel = 0
Scroll.ScrollBarThickness = 6
Scroll.ScrollBarImageColor3 = Color3.fromRGB(140, 0, 255)
Scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
Scroll.Parent = Main

local UIListLayout = Instance.new("UIListLayout", Scroll)
UIListLayout.Padding = UDim.new(0, 6)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder

local function updateCanvas()
    Scroll.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + 10)
end
UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(updateCanvas)

--=============================================================
-- CRÉATION DES COMPOSANTS DE GUI
--=============================================================
local function createSection(text)
    local section = Instance.new("TextLabel")
    section.Size = UDim2.new(1, -10, 0, 26)
    section.BackgroundTransparency = 1
    section.Text = "▬ " .. text .. " ▬"
    section.TextColor3 = Color3.fromRGB(180, 100, 255)
    section.Font = Enum.Font.GothamBold
    section.TextSize = 14
    section.TextXAlignment = Enum.TextXAlignment.Left
    section.Parent = Scroll
    return section
end

local function createToggle(name, default, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
    btn.Text = ""
    btn.AutoButtonColor = false
    btn.Parent = Scroll
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -70, 1, 0)
    label.Position = UDim2.new(0, 12, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Color3.fromRGB(220, 220, 220)
    label.Font = Enum.Font.Gotham
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = btn

    local ind = Instance.new("Frame")
    ind.Size = UDim2.new(0, 40, 0, 20)
    ind.Position = UDim2.new(1, -52, 0.5, -10)
    ind.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
    ind.Parent = btn
    Instance.new("UICorner", ind).CornerRadius = UDim.new(0, 10)

    local dot = Instance.new("Frame")
    dot.Size = UDim2.new(0, 16, 0, 16)
    dot.Position = UDim2.new(0, 2, 0.5, -8)
    dot.BackgroundColor3 = Color3.fromRGB(150, 150, 160)
    dot.Parent = ind
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

    local state = default
    local function render()
        if state then
            TweenService:Create(ind, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(140, 0, 255)}):Play()
            TweenService:Create(dot, TweenInfo.new(0.2), {Position = UDim2.new(1, -18, 0.5, -8), BackgroundColor3 = Color3.new(1,1,1)}):Play()
        else
            TweenService:Create(ind, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(50, 50, 65)}):Play()
            TweenService:Create(dot, TweenInfo.new(0.2), {Position = UDim2.new(0, 2, 0.5, -8), BackgroundColor3 = Color3.fromRGB(150, 150, 160)}):Play()
        end
    end
    render()

    btn.MouseButton1Click:Connect(function()
        state = not state
        render()
        if callback then callback(state) end
    end)
    return btn
end

local function createSlider(name, min, max, default, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -10, 0, 50)
    frame.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
    frame.Parent = Scroll
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -20, 0, 20)
    label.Position = UDim2.new(0, 12, 0, 4)
    label.BackgroundTransparency = 1
    label.Text = name .. " : " .. tostring(default)
    label.TextColor3 = Color3.fromRGB(220, 220, 220)
    label.Font = Enum.Font.Gotham
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame

    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, -24, 0, 8)
    bar.Position = UDim2.new(0, 12, 0, 32)
    bar.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
    bar.Parent = frame
    Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 4)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(140, 0, 255)
    fill.Parent = bar
    Instance.new("UICorner", fill).CornerRadius = UDim.new(0, 4)

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.Parent = bar

    local dragging = false
    local function update(x)
        local rel = math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        local val = math.floor(min + (max - min) * rel + 0.5)
        fill.Size = UDim2.new(rel, 0, 1, 0)
        label.Text = name .. " : " .. val
        if callback then callback(val) end
    end
    btn.MouseButton1Down:Connect(function() dragging = true end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            update(input.Position.X)
        end
    end)
    return frame
end

local function createButton(name, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 0, 34)
    btn.BackgroundColor3 = Color3.fromRGB(45, 15, 75)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(220, 180, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 14
    btn.Parent = Scroll
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    btn.MouseButton1Click:Connect(callback)
    return btn
end

--=============================================================
-- LOGIQUE ESP
--=============================================================
local function updateESP()
    clearESP()
    local allPlayers = Players:GetPlayers()

    for _, p in ipairs(allPlayers) do
        if p ~= LP and p.Character then
            local role = p:GetAttribute("Role")
            if role then
                if role == "Sheriff" and Settings.SheriffESP then
                    createESP(p.Character:FindFirstChild("HumanoidRootPart"), Color3.fromRGB(0, 150, 255), "SHERIFF")
                elseif role == "Murderer" and Settings.MurderESP then
                    createESP(p.Character:FindFirstChild("HumanoidRootPart"), Color3.fromRGB(255, 0, 0), "MURDERER")
                elseif role == "Innocent" and Settings.InnocentESP then
                    createESP(p.Character:FindFirstChild("HumanoidRootPart"), Color3.fromRGB(0, 255, 0), "INNOCENT")
                end
            end

            if Settings.PlayerESP then
                createESP(p.Character:FindFirstChild("HumanoidRootPart"), Color3.fromRGB(220, 220, 220), p.Name)
            end
        end
    end

    -- Items
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj.Name == "GunDrop" and Settings.GunESP then
            createESP(obj, Color3.fromRGB(255, 200, 0), "GUN")
        elseif obj.Name == "CoinContainer" and Settings.CoinESP then
            createESP(obj, Color3.fromRGB(255, 255, 0), "COIN")
        elseif obj.Name == "Chest" and Settings.ChestESP then
            createESP(obj, Color3.fromRGB(200, 100, 0), "CHEST")
        elseif (obj.Name == "Knife" or obj.Name == "Gun") and Settings.ItemESP then
            createESP(obj, Color3.fromRGB(255, 0, 255), obj.Name:upper())
        end
    end
end

task.spawn(function()
    while task.wait(1) do
        if Settings.SheriffESP or Settings.MurderESP or Settings.InnocentESP
        or Settings.GunESP or Settings.CoinESP or Settings.ChestESP
        or Settings.ItemESP or Settings.PlayerESP then
            pcall(updateESP)
        end
    end
end)

--=============================================================
-- AIMBOT / AUTO-SHOOT
--=============================================================
local function getClosestTarget()
    local closest, dist = nil, Settings.AimbotFOV
    local mousePos = UserInputService:GetMouseLocation()
    local cam = Workspace.CurrentCamera
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local hum = p.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                local part = p.Character:FindFirstChild(Settings.AimbotPart) or p.Character.HumanoidRootPart
                local screenPos, onScreen = cam:WorldToViewportPoint(part.Position)
                if onScreen then
                    local d = (Vector2.new(screenPos.X, screenPos.Y) - Vector2.new(mousePos.X, mousePos.Y)).Magnitude
                    if d < dist then
                        closest = part
                        dist = d
                    end
                end
            end
        end
    end
    return closest
end

RunService.RenderStepped:Connect(function()
    if Settings.Aimbot then
        local target = getClosestTarget()
        if target then
            local cam = Workspace.CurrentCamera
            local goal = CFrame.new(cam.CFrame.Position, target.Position)
            cam.CFrame = cam.CFrame:Lerp(goal, Settings.AimbotSmooth)
        end
    end
end)

-- AutoShoot
addConnection("AutoShoot", RunService.RenderStepped:Connect(function()
    if Settings.AutoShoot then
        local tool = LP.Character and LP.Character:FindFirstChildOfClass("Tool")
        if tool and tool.Name == "Gun" and tool:FindFirstChild("Ammo") then
            local target = getClosestTarget()
            if target then
                local shoulder = LP.Character:FindFirstChild("RightShoulder") or LP.Character:FindFirstChild("RightUpperArm")
                if shoulder then
                    pcall(function()
                        shoulder.C0 = CFrame.new(shoulder.C0.Position, target.Position)
                    end)
                end
                local remote = tool:FindFirstChild("Remotes")
                if remote and remote:FindFirstChild("Shoot") then
                    pcall(function() remote.Shoot:FireServer(target.Position) end)
                end
            end
        end
    end
end))

--=============================================================
-- AUTO FARM
--=============================================================
local function getNearestCoin()
    local lpPos = LP.Character and LP.Character.HumanoidRootPart.Position
    if not lpPos then return nil end
    local closest, dist = nil, Settings.AutoFarmRadius
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj.Name == "CoinContainer" and obj:IsA("BasePart") then
            local d = (obj.Position - lpPos).Magnitude
            if d < dist then
                closest = obj
                dist = d
            end
        end
    end
    return closest
end

addConnection("AutoFarm", RunService.Heartbeat:Connect(function()
    if Settings.AutoFarm and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
        local coin = getNearestCoin()
        if coin then
            pcall(function()
                LP.Character.HumanoidRootPart.CFrame = CFrame.new(coin.Position + Vector3.new(0, 2, 0))
            end)
        end
    end
end))

--=============================================================
-- TELEPORT SUR GUN DROP
--=============================================================
task.spawn(function()
    local nearestDrop = false
    Workspace.DescendantAdded:Connect(function(obj)
        if Settings.GunDropTP and obj.Name == "GunDrop" and LP.Character then
            task.wait(0.3)
            if obj:IsA("BasePart") then
                pcall(function()
                    LP.Character.HumanoidRootPart.CFrame = CFrame.new(obj.Position + Vector3.new(0, 2, 0))
                end)
            end
        end
    end)
end)

--=============================================================
-- FULLBRIGHT / NOCLIP
--=============================================================
local function applyFullbright(bool)
    if bool then
        Lighting.Ambient = Color3.new(1,1,1)
        Lighting.OutdoorAmbient = Color3.new(1,1,1)
        Lighting.Brightness = 2
    else
        Lighting.Ambient = Color3.new(0.5,0.5,0.5)
        Lighting.OutdoorAmbient = Color3.new(0.5,0.5,0.5)
        Lighting.Brightness = 1
    end
end

addConnection("NoClip", RunService.Stepped:Connect(function()
    if Settings.NoClip and LP.Character then
        for _, part in ipairs(LP.Character:GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide then
                part.CanCollide = false
            end
        end
    end
end))

--=============================================================
-- CONSTRUCTION DU MENU
--=============================================================

-- SECTION ESP
createSection("ESP / VISUALS")
createToggle("Murder ESP (Rouge)", false, function(v) Settings.MurderESP = v end)
createToggle("Sheriff ESP (Bleu)", false, function(v) Settings.SheriffESP = v end)
createToggle("Innocent ESP (Vert)", false, function(v) Settings.InnocentESP = v end)
createToggle("Gun Drop ESP (Jaune)", false, function(v) Settings.GunESP = v end)
createToggle("Coin ESP", false, function(v) Settings.CoinESP = v end)
createToggle("Chest ESP", false, function(v) Settings.ChestESP = v end)
createToggle("Item ESP (Knife/Gun)", false, function(v) Settings.ItemESP = v end)
createToggle("Player ESP (Tous)", false, function(v) Settings.PlayerESP = v end)
createToggle("Fullbright", false, applyFullbright)

-- SECTION AIMBOT
createSection("AIMBOT")
createToggle("Aimbot (Head)", false, function(v) Settings.Aimbot = v end)
createToggle("Auto Shoot (Gun)", false, function(v) Settings.AutoShoot = v end)
createSlider("FOV Aimbot", 50, 400, 150, function(v) Settings.AimbotFOV = v end)
createSlider("Smooth Aimbot", 1, 30, 15, function(v) Settings.AimbotSmooth = v / 100 end)

-- SECTION MOUVEMENT
createSection("MOUVEMENT / UTILS")
createToggle("NoClip", false, function(v) Settings.NoClip = v end)
createSlider("WalkSpeed", 16, 200, 16, function(v)
    if LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") then
        LP.Character.Humanoid.WalkSpeed = v
    end
end)
createSlider("JumpPower", 50, 500, 50, function(v)
    if LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") then
        LP.Character.Humanoid.JumpPower = v
        LP.Character.Humanoid.UseJumpPower = true
    end
end)

-- SECTION FARM
createSection("FARM / DROP")
createToggle("Auto Farm (Coins)", false, function(v) Settings.AutoFarm = v end)
createSlider("Rayon Auto Farm", 5, 100, 25, function(v) Settings.AutoFarmRadius = v end)
createToggle("Auto TP Gun Drop", true, function(v) Settings.GunDropTP = v end)
createButton("🔫 Téléport au Gun Drop (manuel)", function()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj.Name == "GunDrop" and obj:IsA("BasePart") then
            LP.Character.HumanoidRootPart.CFrame = CFrame.new(obj.Position + Vector3.new(0, 2, 0))
            break
        end
    end
end)
createButton("💎 Téléport au Coin le plus proche", function()
    local coin = getNearestCoin()
    if coin then
        LP.Character.HumanoidRootPart.CFrame = CFrame.new(coin.Position + Vector3.new(0, 2, 0))
    end
end)

-- SECTION ROLE INFO
createSection("INFO JOUEUR")
createButton("🎭 Afficher mon rôle (console)", function()
    local role = LP:GetAttribute("Role")
    print("[REGENER] Ton rôle :", role)
end)
createButton("📊 Liste joueurs + rôles (console)", function()
    for _, p in ipairs(Players:GetPlayers()) do
        print(p.Name, "→", p:GetAttribute("Role"))
    end
end)

--=============================================================
-- DRAG DU MENU
--=============================================================
local dragging, dragStart, startPos
TopBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

--=============================================================
-- MINIMIZE / CLOSE / TOGGLE
--=============================================================
local minimized = false
MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    Scroll.Visible = not minimized
    if minimized then
        Main:TweenSize(UDim2.new(0, 480, 0, 45), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)
    else
        Main:TweenSize(UDim2.new(0, 480, 0, 420), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)
    end
end)

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui.Enabled = false
    ToggleBtn.Visible = true
end)

ToggleBtn.MouseButton1Click:Connect(function()
    ScreenGui.Enabled = true
    ToggleBtn.Visible = false
end)

--=============================================================
-- NOTIFICATION DE BIENVENUE
--=============================================================
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "🌀 REGENER GUI",
    Text = "Chargé avec succès ! Menu ouvert.",
    Duration = 4
})

print("[REGENER GUI] Script chargé ✔")
print("[REGENER GUI] Version 1.0 - MM2 Edition")
