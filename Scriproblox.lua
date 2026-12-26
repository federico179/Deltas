# Deltas
Scrip roblox
-- [[ its.luxury - Delta Mobile Safe Script ]] --
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

local Config = {
    AimbotEnabled = false,
    ShowFOV = false,
    FOVSize = 145,
    Smoothness = 4,
    TargetPart = "Head",

    HitboxEnabled = false,
    HitboxSize = 4.5,

    ESP_Box = false,
    ESP_Name = false,
    ESP_Tracers = false
}

-- 1. Círculo FOV seguro (no detiene el script si Drawing no existe)
local DrawingOK, DrawingLib = pcall(function()
    return Drawing
end)

local FOVCircle = nil
if DrawingOK and DrawingLib and DrawingLib.new then
    pcall(function()
        FOVCircle = DrawingLib.new("Circle")
        FOVCircle.Thickness = 1.5
        FOVCircle.Color = Color3.fromRGB(235, 25, 45)
        FOVCircle.Filled = false
        FOVCircle.Transparency = 0.8
        FOVCircle.NumSides = 64
        FOVCircle.Visible = false
    end)
end

-- 2. Contenedor UI seguro (CoreGui con fallback a PlayerGui)
local function GetGuiParent()
    local ok, cg = pcall(function()
        return game:GetService("CoreGui")
    end)
    if ok and cg then
        local testOk = pcall(function()
            local f = Instance.new("Folder")
            f.Parent = cg
            f:Destroy()
        end)
        if testOk then return cg end
    end
    return LocalPlayer:WaitForChild("PlayerGui")
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "LuxuryMobileUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = GetGuiParent()

-- Botón flotante para abrir/cerrar en móvil
local ToggleBtn = Instance.new("ImageButton")
ToggleBtn.Size = UDim2.new(0, 46, 0, 46)
ToggleBtn.Position = UDim2.new(0, 14, 0.5, -23)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(20, 12, 14)
ToggleBtn.Image = "rbxassetid://139688463941426" -- Reemplaza por tu asset ID aprobado
ToggleBtn.ScaleType = Enum.ScaleType.Crop
ToggleBtn.Active = true
ToggleBtn.Draggable = true
ToggleBtn.Parent = ScreenGui

local tCorner = Instance.new("UICorner")
tCorner.CornerRadius = UDim.new(1, 0)
tCorner.Parent = ToggleBtn

local tStroke = Instance.new("UIStroke")
tStroke.Thickness = 1.5
tStroke.Color = Color3.fromRGB(220, 30, 50)
tStroke.Parent = ToggleBtn

-- Ventana compacta
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 390, 0, 245)
MainFrame.Position = UDim2.new(0.5, -195, 0.5, -122)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 12, 14)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local uiScale = Instance.new("UIScale")
uiScale.Parent = MainFrame

local function UpdateScale()
    local vp = Camera.ViewportSize
    local s = math.clamp(math.min(vp.X / 740, vp.Y / 400), 0.72, 1.05)
    uiScale.Scale = s
end
UpdateScale()
Camera:GetPropertyChangedSignal("ViewportSize"):Connect(UpdateScale)

local mCorner = Instance.new("UICorner")
mCorner.CornerRadius = UDim.new(0, 10)
mCorner.Parent = MainFrame

local mStroke = Instance.new("UIStroke")
mStroke.Thickness = 1.4
mStroke.Color = Color3.fromRGB(190, 25, 40)
mStroke.Parent = MainFrame

-- Barra superior
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 42)
TitleBar.BackgroundColor3 = Color3.fromRGB(24, 14, 17)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local Logo = Instance.new("ImageLabel")
Logo.Size = UDim2.new(0, 30, 0, 30)
Logo.Position = UDim2.new(0, 8, 0.5, -15)
Logo.BackgroundTransparency = 1
Logo.Image = "rbxassetid://139688463941426"
Logo.ScaleType = Enum.ScaleType.Crop
Logo.Parent = TitleBar

local lCorner = Instance.new("UICorner")
lCorner.CornerRadius = UDim.new(1, 0)
lCorner.Parent = Logo

local TitleLbl = Instance.new("TextLabel")
TitleLbl.Size = UDim2.new(1, -90, 1, 0)
TitleLbl.Position = UDim2.new(0, 46, 0, 0)
TitleLbl.BackgroundTransparency = 1
TitleLbl.Text = "its.luxury  •  Mobile"
TitleLbl.Font = Enum.Font.GothamBold
TitleLbl.TextSize = 14
TitleLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLbl.TextXAlignment = Enum.TextXAlignment.Left
TitleLbl.Parent = TitleBar

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -35, 0.5, -14)
CloseBtn.BackgroundColor3 = Color3.fromRGB(140, 20, 32)
CloseBtn.Text = "X"
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 12
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Parent = TitleBar

local cCorner = Instance.new("UICorner")
cCorner.CornerRadius = UDim.new(0, 6)
cCorner.Parent = CloseBtn

ToggleBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)
CloseBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
end)

-- Sidebar + Contenido
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 96, 1, -42)
Sidebar.Position = UDim2.new(0, 0, 0, 42)
Sidebar.BackgroundColor3 = Color3.fromRGB(12, 8, 10)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = MainFrame

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -106, 1, -50)
Content.Position = UDim2.new(0, 101, 0, 46)
Content.BackgroundTransparency = 1
Content.Parent = MainFrame

local Tabs = { "AIMBOT", "ESP", "HITBOX" }
local Pages = {}

for i, name in ipairs(Tabs) do
    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.ScrollBarThickness = 3
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Visible = (i == 1)
    page.Parent = Content
    Pages[name] = page

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 6)
    layout.Parent = page

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 0, 32)
    btn.Position = UDim2.new(0, 5, 0, 6 + (i - 1) * 38)
    btn.BackgroundColor3 = (i == 1) and Color3.fromRGB(45, 14, 20) or Color3.fromRGB(18, 12, 14)
    btn.Text = name
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.TextColor3 = (i == 1) and Color3.fromRGB(240, 40, 60) or Color3.fromRGB(170, 160, 162)
    btn.Parent = Sidebar

    local bCorner = Instance.new("UICorner")
    bCorner.CornerRadius = UDim.new(0, 5)
    bCorner.Parent = btn

    btn.MouseButton1Click:Connect(function()
        for tName, p in pairs(Pages) do
            p.Visible = (tName == name)
        end
        for _, child in ipairs(Sidebar:GetChildren()) do
            if child:IsA("TextButton") then
                local active = (child == btn)
                child.BackgroundColor3 = active and Color3.fromRGB(45, 14, 20) or Color3.fromRGB(18, 12, 14)
                child.TextColor3 = active and Color3.fromRGB(240, 40, 60) or Color3.fromRGB(170, 160, 162)
            end
        end
    end)
end

local function AddToggle(parent, label, default, cb)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -4, 0, 34)
    row.BackgroundColor3 = Color3.fromRGB(24, 17, 20)
    row.Parent = parent

    local rc = Instance.new("UICorner")
    rc.CornerRadius = UDim.new(0, 6)
    rc.Parent = row

    local txt = Instance.new("TextLabel")
    txt.Size = UDim2.new(1, -72, 1, 0)
    txt.Position = UDim2.new(0, 10, 0, 0)
    txt.BackgroundTransparency = 1
    txt.Text = label
    txt.Font = Enum.Font.GothamMedium
    txt.TextSize = 12
    txt.TextColor3 = Color3.fromRGB(235, 235, 235)
    txt.TextXAlignment = Enum.TextXAlignment.Left
    txt.Parent = row

    local state = default
    local sw = Instance.new("TextButton")
    sw.Size = UDim2.new(0, 52, 0, 22)
    sw.Position = UDim2.new(1, -60, 0.5, -11)
    sw.BackgroundColor3 = state and Color3.fromRGB(195, 25, 42) or Color3.fromRGB(48, 36, 40)
    sw.Text = state and "ON" or "OFF"
    sw.Font = Enum.Font.GothamBold
    sw.TextSize = 10
    sw.TextColor3 = Color3.fromRGB(255, 255, 255)
    sw.Parent = row

    local sc = Instance.new("UICorner")
    sc.CornerRadius = UDim.new(0, 5)
    sc.Parent = sw

    sw.MouseButton1Click:Connect(function()
        state = not state
        sw.Text = state and "ON" or "OFF"
        sw.BackgroundColor3 = state and Color3.fromRGB(195, 25, 42) or Color3.fromRGB(48, 36, 40)
        cb(state)
    end)
end

local function AddSlider(parent, label, minV, maxV, default, step, cb)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -4, 0, 44)
    row.BackgroundColor3 = Color3.fromRGB(24, 17, 20)
    row.Parent = parent

    local rc = Instance.new("UICorner")
    rc.CornerRadius = UDim.new(0, 6)
    rc.Parent = row

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.7, -10, 0, 18)
    lbl.Position = UDim2.new(0, 10, 0, 3)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.Font = Enum.Font.GothamMedium
    lbl.TextSize = 11
    lbl.TextColor3 = Color3.fromRGB(235, 235, 235)
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local val = Instance.new("TextLabel")
    val.Size = UDim2.new(0.3, -10, 0, 18)
    val.Position = UDim2.new(0.7, 0, 0, 3)
    val.BackgroundTransparency = 1
    val.Text = tostring(default)
    val.Font = Enum.Font.GothamBold
    val.TextSize = 11
    val.TextColor3 = Color3.fromRGB(235, 45, 65)
    val.TextXAlignment = Enum.TextXAlignment.Right
    val.Parent = row

    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, -20, 0, 7)
    bar.Position = UDim2.new(0, 10, 0, 28)
    bar.BackgroundColor3 = Color3.fromRGB(52, 38, 42)
    bar.Parent = row

    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(1, 0)
    bc.Parent = bar

    local pct = math.clamp((default - minV) / (maxV - minV), 0, 1)
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(pct, 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(205, 30, 48)
    fill.Parent = bar

    local fc = Instance.new("UICorner")
    fc.CornerRadius = UDim.new(1, 0)
    fc.Parent = fill

    local dragging = false
    local function setFromX(x)
        local alpha = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
        local raw = minV + alpha * (maxV - minV)
        local snapped = math.clamp(math.floor((raw / step) + 0.5) * step, minV, maxV)
        local finalAlpha = (snapped - minV) / (maxV - minV)
        fill.Size = UDim2.new(finalAlpha, 0, 1, 0)
        val.Text = tostring(snapped)
        cb(snapped)
    end

    bar.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            setFromX(inp.Position.X)
        end
    end)

    UserInputService.InputChanged:Connect(function(inp)
        if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
            setFromX(inp.Position.X)
        end
    end)

    UserInputService.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

-- Controles
AddToggle(Pages.AIMBOT, "Aimbot (Cámara)", Config.AimbotEnabled, function(v) Config.AimbotEnabled = v end)
AddToggle(Pages.AIMBOT, "Mostrar Círculo FOV", Config.ShowFOV, function(v) Config.ShowFOV = v end)
AddSlider(Pages.AIMBOT, "Tamaño FOV", 60, 280, Config.FOVSize, 5, function(v) Config.FOVSize = v end)
AddSlider(Pages.AIMBOT, "Suavizado", 1, 12, Config.Smoothness, 0.5, function(v) Config.Smoothness = v end)

AddToggle(Pages.ESP, "Box ESP", Config.ESP_Box, function(v) Config.ESP_Box = v end)
AddToggle(Pages.ESP, "Nombre y Vida", Config.ESP_Name, function(v) Config.ESP_Name = v end)
AddToggle(Pages.ESP, "Tracers", Config.ESP_Tracers, function(v) Config.ESP_Tracers = v end)

AddToggle(Pages.HITBOX, "Hitbox Expander", Config.HitboxEnabled, function(v) Config.HitboxEnabled = v end)
AddSlider(Pages.HITBOX, "Tamaño Hitbox", 2, 12, Config.HitboxSize, 0.5, function(v) Config.HitboxSize = v end)

-- 3. Aimbot móvil por cámara (sin mousemoverel)
local function GetCenter()
    local vp = Camera.ViewportSize
    return Vector2.new(vp.X * 0.5, vp.Y * 0.5)
end

local function GetBestTarget()
    local center = GetCenter()
    local bestPart, bestDist = nil, Config.FOVSize

    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local sameTeam = LocalPlayer.Team and p.Team and (p.Team == LocalPlayer.Team)
            if not sameTeam then
                local part = p.Character:FindFirstChild(Config.TargetPart) or p.Character:FindFirstChild("HumanoidRootPart")
                local hum = p.Character:FindFirstChildOfClass("Humanoid")
                if part and hum and hum.Health > 0 then
                    local sp, onScreen = Camera:WorldToViewportPoint(part.Position)
                    if onScreen then
                        local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                        if d <= bestDist then
                            bestDist = d
                            bestPart = part
                        end
                    end
                end
            end
        end
    end
    return bestPart
end

-- 4. ESP seguro con limpieza automática
local ESP = {}
local function MakeESP(p)
    if p == LocalPlayer or ESP[p] or not DrawingOK then return end
    local ok, obj = pcall(function()
        local box = DrawingLib.new("Square")
        box.Thickness = 1.2
        box.Color = Color3.fromRGB(235, 30, 50)
        box.Filled = false

        local tracer = DrawingLib.new("Line")
        tracer.Thickness = 1
        tracer.Color = Color3.fromRGB(255, 50, 70)

        local label = DrawingLib.new("Text")
        label.Size = 13
        label.Center = true
        label.Outline = true
        label.Color = Color3.fromRGB(255, 255, 255)

        return { Box = box, Tracer = tracer, Label = label }
    end)
    if ok then ESP[p] = obj end
end

local function ClearESP(p)
    local obj = ESP[p]
    if not obj then return end
    for _, d in pairs(obj) do
        pcall(function() d:Remove() end)
    end
    ESP[p] = nil
end

for _, p in ipairs(Players:GetPlayers()) do MakeESP(p) end
Players.PlayerAdded:Connect(MakeESP)
Players.PlayerRemoving:Connect(ClearESP)

-- 5. Hitbox con restauración limpia
local OriginalSizes = {}
task.spawn(function()
    while task.wait(0.5) do
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                local sameTeam = LocalPlayer.Team and p.Team and (p.Team == LocalPlayer.Team)
                if hrp then
                    if not OriginalSizes[p] then
                        OriginalSizes[p] = hrp.Size
                    end
                    if Config.HitboxEnabled and not sameTeam then
                        pcall(function()
                            hrp.Size = Vector3.new(Config.HitboxSize, Config.HitboxSize, Config.HitboxSize)
                            hrp.Transparency = 0.7
                            hrp.CanCollide = false
                        end)
                    elseif OriginalSizes[p] then
                        pcall(function()
                            hrp.Size = OriginalSizes[p]
                            hrp.Transparency = 1
                        end)
                    end
                end
            end
        end
    end
end)

-- Loop principal
RunService.RenderStepped:Connect(function(dt)
    local center = GetCenter()

    if FOVCircle then
        pcall(function()
            FOVCircle.Position = center
            FOVCircle.Radius = Config.FOVSize
            FOVCircle.Visible = Config.ShowFOV and Config.AimbotEnabled
        end)
    end

    if Config.AimbotEnabled then
        local target = GetBestTarget()
        if target then
            local alpha = math.clamp(dt * (14 / math.max(Config.Smoothness, 1)), 0.04, 0.45)
            local desired = CFrame.new(Camera.CFrame.Position, target.Position)
            Camera.CFrame = Camera.CFrame:Lerp(desired, alpha)
        end
    end

    if DrawingOK then
        for p, obj in pairs(ESP) do
            local char = p.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local sameTeam = LocalPlayer.Team and p.Team and (p.Team == LocalPlayer.Team)
            local valid = hrp and hum and hum.Health > 0 and not sameTeam

            local rootPos, onScreen = Camera:WorldToViewportPoint(hrp and hrp.Position or Vector3.zero)
            if valid and onScreen then
                local head = char:FindFirstChild("Head") or hrp
                local top = Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 1.2, 0))
                local bot = Camera:WorldToViewportPoint(hrp.Position - Vector3.new(0, 2.8, 0))
                local h = math.max(math.abs(top.Y - bot.Y), 10)
                local w = h * 0.55

                pcall(function()
                    obj.Box.Visible = Config.ESP_Box
                    if Config.ESP_Box then
                        obj.Box.Size = Vector2.new(w, h)
                        obj.Box.Position = Vector2.new(rootPos.X - w * 0.5, rootPos.Y - h * 0.5)
                    end

                    obj.Tracer.Visible = Config.ESP_Tracers
                    if Config.ESP_Tracers then
                        obj.Tracer.From = Vector2.new(center.X, Camera.ViewportSize.Y)
                        obj.Tracer.To = Vector2.new(rootPos.X, rootPos.Y)
                    end

                    obj.Label.Visible = Config.ESP_Name
                    if Config.ESP_Name then
                        obj.Label.Text = string.format("%s [%d]", p.Name, math.round(hum.Health))
                        obj.Label.Position = Vector2.new(rootPos.X, top.Y - 12)
                    end
                end)
            else
                pcall(function()
                    obj.Box.Visible = false
                    obj.Tracer.Visible = false
                    obj.Label.Visible = false
                end)
            end
        end
    end
end)
