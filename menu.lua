-- =========================================================================
--  REGENER GUI - MM2 ULTIMATE (Interface Custom & Massive Features)
--  Remplace tout le contenu de ton fichier menu.lua sur GitHub par ce code.
-- =========================================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local LP = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

-- ================= [ CONFIG & STATE ] =================
local State = {
    WalkSpeed = 16, JumpPower = 50, InfJump = false, Noclip = false,
    ESP_Sheriff = false, ESP_Murder = false, ESP_Innocent = false, ESP_Items = false, ESP_Coins = false,
    Aimbot = false, SilentAim = false, AutoShoot = false,
    AutoFarm = false, AutoDrop = false, FullBright = false,
    Fly = false, FlySpeed = 50
}

-- ================= [ CRÉATION DE L'INTERFACE ] =================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RegenerGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = LP:WaitForChild("PlayerGui")

local Colors = {
    Main = Color3.fromRGB(15, 15, 20),
    Tab = Color3.fromRGB(25, 25, 30),
    Element = Color3.fromRGB(35, 35, 45),
    Accent = Color3.fromRGB(0, 255, 150), -- Vert Néon Regener
    Text = Color3.fromRGB(240, 240, 240),
    Red = Color3.fromRGB(255, 50, 50)
}

-- Bouton Toggle
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 50, 0, 50)
ToggleBtn.Position = UDim2.new(0, 20, 0, 20)
ToggleBtn.BackgroundColor3 = Colors.Accent
ToggleBtn.Text = "R"
ToggleBtn.TextColor3 = Colors.Main
ToggleBtn.Font = Enum.Font.GothamBlack
ToggleBtn.TextSize = 28
ToggleBtn.BorderSizePixel = 0
ToggleBtn.Parent = ScreenGui
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 12)

-- Frame Principale
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 500, 0, 350)
MainFrame.Position = UDim2.new(0.5, -250, 0.5, -175)
MainFrame.BackgroundColor3 = Colors.Main
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)
local Stroke = Instance.new("UIStroke", MainFrame)
Stroke.Color = Colors.Accent
Stroke.Thickness = 1

-- Barre Latérale (Onglets)
local SideBar = Instance.new("Frame")
SideBar.Size = UDim2.new(0, 120, 1, 0)
SideBar.BackgroundColor3 = Colors.Tab
SideBar.BorderSizePixel = 0
SideBar.Parent = MainFrame
Instance.new("UICorner", SideBar).CornerRadius = UDim.new(0, 10)
-- Fix pour les coins arrondis de la sidebar
local SidebarFix = Instance.new("Frame")
SidebarFix.Size = UDim2.new(0, 10, 1, 0)
SidebarFix.Position = UDim2.new(1, -10, 0, 0)
SidebarFix.BackgroundColor3 = Colors.Tab
SidebarFix.BorderSizePixel = 0
SidebarFix.Parent = SideBar

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 50)
Title.BackgroundTransparency = 1
Title.Text = "REGENER"
Title.TextColor3 = Colors.Accent
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 20
Title.Parent = SideBar

local TabContainer = Instance.new("Frame")
TabContainer.Size = UDim2.new(1, -20, 1, -60)
TabContainer.Position = UDim2.new(0, 10, 0, 50)
TabContainer.BackgroundTransparency = 1
TabContainer.Parent = SideBar

local TabLayout = Instance.new("UIListLayout")
TabLayout.Parent = TabContainer
TabLayout.SortOrder = Enum.SortOrder.LayoutOrder
TabLayout.Padding = UDim.new(0, 5)

-- Zone de Contenu
local ContentFrame = Instance.new("Frame")
ContentFrame.Size = UDim2.new(1, -120, 1, 0)
ContentFrame.Position = UDim2.new(0, 120, 0, 0)
ContentFrame.BackgroundTransparency = 1
ContentFrame.Parent = MainFrame
local ContentPadding = Instance.new("UIPadding", ContentFrame)
ContentPadding.PaddingTop = UDim.new(0, 20)
ContentPadding.PaddingLeft = UDim.new(0, 20)
ContentPadding.PaddingRight = UDim.new(0, 20)

-- ================= [ SYSTÈME D'ONGLETS ET D'ÉLÉMENTS ] =================
local Pages = {}
local CurrentPage = nil

local function CreateTab(name)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 35)
    btn.BackgroundColor3 = Colors.Element
    btn.BackgroundTransparency = 1
    btn.Text = name
    btn.TextColor3 = Colors.Text
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 14
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.BorderSizePixel = 0
    btn.Parent = TabContainer
    Instance.new("UIPadding", btn).PaddingLeft = UDim.new(0, 10)

    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.ScrollBarThickness = 2
    page.ScrollBarImageColor3 = Colors.Accent
    page.Visible = false
    page.Parent = ContentFrame
    
    local pageLayout = Instance.new("UIListLayout", page)
    pageLayout.Padding = UDim.new(0, 8)

    Pages[name] = page

    btn.MouseButton1Click:Connect(function()
        for _, p in pairs(Pages) do p.Visible = false end
        for _, child in pairs(TabContainer:GetChildren()) do
            if child:IsA("TextButton") then child.BackgroundTransparency = 1 end
        end
        page.Visible = true
        btn.BackgroundTransparency = 0
    end)

    if not CurrentPage then
        CurrentPage = name
        page.Visible = true
        btn.BackgroundTransparency = 0
    end
end

local function CreateSection(parent, text)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 0, 20)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Colors.Accent
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = parent
end

local function CreateToggle(parent, text, default, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 30)
    frame.BackgroundColor3 = Colors.Element
    frame.BorderSizePixel = 0
    frame.Parent = parent
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -50, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Colors.Text
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = frame

    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Size = UDim2.new(0, 40, 0, 20)
    toggleBtn.Position = UDim2.new(1, -50, 0.5, -10)
    toggleBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    toggleBtn.Text = ""
    toggleBtn.BorderSizePixel = 0
    toggleBtn.Parent = frame
    Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(0, 10)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = UDim2.new(0, 2, 0.5, -8)
    knob.BackgroundColor3 = Colors.Text
    knob.Parent = toggleBtn
    Instance.new("UICorner", knob).CornerRadius = UDim.new(0, 8)

    local toggled = default
    if toggled then
        toggleBtn.BackgroundColor3 = Colors.Accent
        knob.Position = UDim2.new(1, -18, 0.5, -8)
    end

    toggleBtn.MouseButton1Click:Connect(function()
        toggled = not toggled
        if toggled then
            TweenService:Create(toggleBtn, TweenInfo.new(0.2), {BackgroundColor3 = Colors.Accent}):Play()
            TweenService:Create(knob, TweenInfo.new(0.2), {Position = UDim2.new(1, -18, 0.5, -8)}):Play()
        else
            TweenService:Create(toggleBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(50, 50, 60)}):Play()
            TweenService:Create(knob, TweenInfo.new(0.2), {Position = UDim2.new(0, 2, 0.5, -8)}):Play()
        end
        callback(toggled)
    end)
end

local function CreateButton(parent, text, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 30)
    btn.BackgroundColor3 = Colors.Element
    btn.Text = text
    btn.TextColor3 = Colors.Text
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 13
    btn.BorderSizePixel = 0
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    btn.MouseButton1Click:Connect(callback)
end

-- ================= [ LOGIQUE MM2 ] =================
local function GetRolePlayer(role)
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local bp = p:FindFirstChild("Backpack")
            if role == "Sheriff" and (p.Character:FindFirstChild("Gun") or (bp and bp:FindFirstChild("Gun"))) then return p end
            if role == "Murder" and (p.Character:FindFirstChild("Knife") or (bp and bp:FindFirstChild("Knife"))) then return p end
            if role == "Innocent" then
                local isS = p.Character:FindFirstChild("Gun") or (bp and bp:FindFirstChild("Gun"))
                local isM = p.Character:FindFirstChild("Knife") or (bp and bp:FindFirstChild("Knife"))
                if not isS and not isM then return p end
            end
        end
    end
    return nil
end

-- ================= [ ONGLETS ET FONCTIONS ] =================

-- TAB 1: VISUELS
CreateTab("Visuals")
local visPage = Pages["Visuals"]
CreateSection(visPage, "ESP Joueurs")
CreateToggle(visPage, "ESP Sheriff (Bleu)", false, function(v) State.ESP_Sheriff = v end)
CreateToggle(visPage, "ESP Murder (Rouge)", false, function(v) State.ESP_Murder = v end)
CreateToggle(visPage, "ESP Innocent (Vert)", false, function(v) State.ESP_Innocent = v end)
CreateSection(visPage, "ESP Objets")
CreateToggle(visPage, "ESP Items (Armes)", false, function(v) State.ESP_Items = v end)
CreateToggle(visPage, "ESP Coins", false, function(v) State.ESP_Coins = v end)
CreateSection(visPage, "Ambiance")
CreateToggle(visPage, "FullBright", false, function(v) 
    State.FullBright = v
    if v then Lighting.Brightness = 3; Lighting.ClockTime = 14; Lighting.GlobalShadows = false; Lighting.FogEnd = 100000
    else Lighting.Brightness = 1; Lighting.GlobalShadows = true end
end)

-- TAB 2: COMBAT
CreateTab("Combat")
local combatPage = Pages["Combat"]
CreateSection(combatPage, "Armes")
CreateToggle(combatPage, "Aimbot (Clic Droit)", false, function(v) State.Aimbot = v end)
CreateToggle(combatPage, "Silent Aim", false, function(v) State.SilentAim = v end)
CreateToggle(combatPage, "Auto-Shoot (Tire auto)", false, function(v) State.AutoShoot = v end)
CreateSection(combatPage, "Actions")
CreateButton(combatPage, "Fling Murder", function()
    local target = GetRolePlayer("Murder")
    if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            for i = 1, 15 do
                hrp.CFrame = target.Character.HumanoidRootPart.CFrame
                hrp.Velocity = Vector3.new(math.random(-9999, 9999), math.random(5000, 9999), math.random(-9999, 9999))
                task.wait(0.1)
            end
        end
    end
end)
CreateButton(combatPage, "Fling Sheriff", function()
    local target = GetRolePlayer("Sheriff")
    if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            for i = 1, 15 do
                hrp.CFrame = target.Character.HumanoidRootPart.CFrame
                hrp.Velocity = Vector3.new(math.random(-9999, 9999), math.random(5000, 9999), math.random(-9999, 9999))
                task.wait(0.1)
            end
        end
    end
end)

-- TAB 3: TÉLÉPORTATION
CreateTab("Teleport")
local tpPage = Pages["Teleport"]
CreateSection(tpPage, "Vers les Joueurs")
CreateButton(tpPage, "TP vers Murder", function()
    local target = GetRolePlayer("Murder")
    if target and target.Character then
        LP.Character.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
    end
end)
CreateButton(tpPage, "TP vers Sheriff", function()
    local target = GetRolePlayer("Sheriff")
    if target and target.Character then
        LP.Character.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
    end
end)
CreateSection(tpPage, "Vers les Objets")
CreateButton(tpPage, "TP vers une arme au sol", function()
    local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if hrp then
        for _, obj in pairs(Workspace:GetDescendants()) do
            if obj:IsA("Tool") and obj:FindFirstChild("Handle") then
                hrp.CFrame = obj.Handle.CFrame + Vector3.new(0, 3, 0)
                break
            end
        end
    end
end)
CreateButton(tpPage, "TP vers un Coin", function()
    local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if hrp then
        for _, obj in pairs(Workspace:GetDescendants()) do
            if obj.Name == "Coin" and obj:IsA("BasePart") then
                hrp.CFrame = obj.CFrame + Vector3.new(0, 3, 0)
                break
            end
        end
    end
end)

-- TAB 4: FARM
CreateTab("Farm")
local farmPage = Pages["Farm"]
CreateSection(farmPage, "Automatisation")
CreateToggle(farmPage, "Auto-Farm Coins", false, function(v) State.AutoFarm = v end)
CreateToggle(farmPage, "Auto-Drop Items", false, function(v) State.AutoDrop = v end)
CreateButton(farmPage, "Débloquer le GUI Inventaire", function()
    for _, gui in pairs(LP.PlayerGui:GetChildren()) do
        if gui.Name == "Backpack" then gui.Enabled = true end
    end
end)

-- TAB 5: MOUVEMENT
CreateTab("Movement")
local movePage = Pages["Movement"]
CreateSection(movePage, "Vitesse & Physique")
local speedSlider = Instance.new("TextButton") -- Simulation de slider simple
speedSlider.Size = UDim2.new(1, 0, 0, 30)
speedSlider.BackgroundColor3 = Colors.Element
speedSlider.Text = "Vitesse : 16 (Cliquer pour changer)"
speedSlider.TextColor3 = Colors.Text
speedSlider.Font = Enum.Font.Gotham
speedSlider.TextSize = 13
speedSlider.BorderSizePixel = 0
speedSlider.Parent = movePage
Instance.new("UICorner", speedSlider).CornerRadius = UDim.new(0, 6)

speedSlider.MouseButton1Click:Connect(function()
    if State.WalkSpeed == 16 then State.WalkSpeed = 50
    elseif State.WalkSpeed == 50 then State.WalkSpeed = 100
    elseif State.WalkSpeed == 100 then State.WalkSpeed = 150
    else State.WalkSpeed = 16 end
    speedSlider.Text = "Vitesse : " .. State.WalkSpeed
end)

CreateToggle(movePage, "Noclip", false, function(v) State.Noclip = v end)
CreateToggle(movePage, "Infinite Jump", false, function(v) State.InfJump = v end)
CreateToggle(movePage, "Fly", false, function(v) State.Fly = v end)

-- ================= [ BOUCLES DE LOGIQUE GLOBALE ] =================

-- ESP
task.spawn(function()
    while task.wait(1) do
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LP and p.Character then
                local char = p.Character
                local bp = p:FindFirstChild("Backpack")
                local hasGun = char:FindFirstChild("Gun") or (bp and bp:FindFirstChild("Gun"))
                local hasKnife = char:FindFirstChild("Knife") or (bp and bp:FindFirstChild("Knife"))

                if State.ESP_Sheriff and hasGun and not char:FindFirstChild("ESP_Regener") then
                    local hl = Instance.new("Highlight", char); hl.Name = "ESP_Regener"; hl.FillColor = Color3.new(0, 0.5, 1); hl.OutlineColor = Color3.new(1, 1, 1)
                elseif State.ESP_Murder and hasKnife and not char:FindFirstChild("ESP_Regener") then
                    local hl = Instance.new("Highlight", char); hl.Name = "ESP_Regener"; hl.FillColor = Color3.new(1, 0, 0); hl.OutlineColor = Color3.new(1, 1, 1)
                elseif State.ESP_Innocent and not hasGun and not hasKnife and not char:FindFirstChild("ESP_Regener") then
                    local hl = Instance.new("Highlight", char); hl.Name = "ESP_Regener"; hl.FillColor = Color3.new(0, 1, 0); hl.OutlineColor = Color3.new(1, 1, 1)
                end
            end
        end
    end
end)

-- Auto Farm
task.spawn(function()
    while task.wait(0.3) do
        if State.AutoFarm then
            local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                local nearest, dist = nil, math.huge
                for _, obj in pairs(Workspace:GetDescendants()) do
                    if (obj.Name == "Coin" or obj.Name == "CoinBag") and obj:IsA("BasePart") then
                        local d = (obj.Position - hrp.Position).Magnitude
                        if d < dist then dist = d; nearest = obj end
                    end
                end
                if nearest then pcall(function() hrp.CFrame = nearest.CFrame + Vector3.new(0, 3, 0) end) end
            end
        end
    end
end)

-- Auto Drop
task.spawn(function()
    while task.wait(1) do
        if State.AutoDrop then
            local bp = LP:FindFirstChild("Backpack")
            if bp then
                for _, tool in pairs(bp:GetChildren()) do
                    if tool:IsA("Tool") and tool.Name ~= "Knife" and tool.Name ~= "Gun" then
                        tool.Parent = Workspace
                    end
                end
            end
        end
    end
end)

-- Aimbot & Combat
local mouse = LP:GetMouse()
RunService.RenderStepped:Connect(function()
    if State.Aimbot and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        local closest, dist = nil, 200
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LP and p.Character and p.Character:FindFirstChild("Head") then
                local screenPos, onScreen = Camera:WorldToViewportPoint(p.Character.Head.Position)
                if onScreen then
                    local d = (Vector2.new(screenPos.X, screenPos.Y) - UserInputService:GetMouseLocation()).Magnitude
                    if d < dist then dist = d; closest = p.Character.Head end
                end
            end
        end
        if closest then
            Camera.CFrame = Camera.CFrame:Lerp(CFrame.new(Camera.CFrame.Position, closest.Position), 0.3)
        end
    end
end)

-- Auto-Shoot (Spam clic gauche si arme équipée)
task.spawn(function()
    while task.wait(0.1) do
        if State.AutoShoot then
            local char = LP.Character
            if char then
                local tool = char:FindFirstChildOfClass("Tool")
                if tool and (tool.Name == "Gun" or tool.Name == "Revolver") then
                    pcall(function() tool:Activate() end)
                end
            end
        end
    end
end)

-- Mouvement
RunService.Stepped:Connect(function()
    local char = LP.Character
    if char then
        local hum = char:FindFirstChild("Humanoid")
        if hum then hum.WalkSpeed = State.WalkSpeed end
        if State.Noclip then
            for _, p in pairs(char:GetDescendants()) do
                if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end
            end
        end
    end
end)

UserInputService.JumpRequest:Connect(function()
    if State.InfJump then
        local hum = LP.Character and LP.Character:FindFirstChild("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

-- ================= [ BOUTONS UI ] =================
ToggleBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

-- Drag UI
local dragging, dragInput, dragStart, startPos
MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
MainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
