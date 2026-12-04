

-- =========================================================
-- ⛩️ ALPHA EMPIRE V2 (FULL FIXED + ALPHA EMPIRE TAB) - PART 1 OF 3
-- =========================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TextChatService = game:GetService("TextChatService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TeleportService = game:GetService("TeleportService")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local VirtualUser = game:GetService("VirtualUser")

local player = Players.LocalPlayer
local CoreGui = game:GetService("CoreGui")

if CoreGui:FindFirstChild("ALPHA_EMPIRE_V2") then CoreGui.ALPHA_EMPIRE_V2:Destroy() end

local sg = Instance.new("ScreenGui")
sg.Name = "ALPHA_EMPIRE_V2"
sg.ResetOnSpawn = false
sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
sg.Parent = CoreGui

_G.MaxHubConfig = {
    CurrentTroll = nil,
    Spin = false,
    InfJump = false,
    AntiVoid = false,
    AntiSit = false,
    AntiFling = false,
    Spd = false,
    Noclip = false,
    SoundEnabled = true,
    ScreenGui = sg
}

local Config = _G.MaxHubConfig

_G.getChar = function() return player.Character or player.CharacterAdded:Wait() end
_G.getRoot = function() return _G.getChar():FindFirstChild("HumanoidRootPart") end
_G.getHum = function() return _G.getChar():FindFirstChildOfClass("Humanoid") end

_G.playSound = function(soundId, vol)
    if not Config.SoundEnabled then return end
    task.spawn(function()
        local s = Instance.new("Sound")
        s.SoundId = soundId:find("rbxassetid://") and soundId or ("rbxassetid://" .. soundId)
        s.Volume = vol or 5
        s.Parent = CoreGui
        s:Play()
        Debris:AddItem(s, 5)
    end)
end

_G.playSound("1842506172", 8)

function _G.sendChatIntro()
    local intro1 = [[⛩️ SCRIPT BY ALPHA EMPIRE _________________________________________________________________________________________________________________________________LOADED..]]
    local intro2 = [["👑 ONE & ONLY BEST GANG IS ALPHA EMPIRE🌚//NO FEAR WHEN ALPHA EMPIRE V2 IS HERE 😂/THE REAL AURA KING OF NEW SMITH 🌚//👺ARE DEKHO YE BACCHA TO ABHI INTRO DEKH KE HI RO DIYA 😨"]]
    local intro3 = [[😭MEAWWW GHOP GHOP GHOOP🤣]]
    
    task.spawn(function()
        local textChannel = TextChatService and TextChatService:FindFirstChild("TextChannels") and TextChatService.TextChannels:FindFirstChild("RBXGeneral")
        local legacyChat = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents") and ReplicatedStorage.DefaultChatSystemChatEvents:FindFirstChild("SayMessageRequest")

        if textChannel then
            textChannel:SendAsync(intro1) task.wait(0.6)
            textChannel:SendAsync(intro2) task.wait(0.6)
            textChannel:SendAsync(intro3)
        elseif legacyChat then
            legacyChat:FireServer(intro1, "All") task.wait(0.6)
            legacyChat:FireServer(intro2, "All") task.wait(0.6)
            legacyChat:FireServer(intro3, "All")
        end
    end)
end

_G.makeDraggable = function(p1)
    local v1, v2, v3
    p1.InputBegan:Connect(function(p2)
        if p2.UserInputType == Enum.UserInputType.MouseButton1 or p2.UserInputType.Touch then
            v1 = true
            v2 = p2.Position
            v3 = p1.Position
            p2.Changed:Connect(function()
                if p2.UserInputState == Enum.UserInputState.End then v1 = false end
            end)
        end
    end)
    p1.InputChanged:Connect(function(input)
        if v1 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local v4 = input.Position - v2
            p1.Position = UDim2.new(v3.X.Scale, v3.X.Offset + v4.X, v3.Y.Scale, v3.Y.Offset + v4.Y)
        end
    end)
end

-- Floating Toggle Image Button (Rotates 360°, Clean Texture ID)
local ToggleBtn = Instance.new("ImageButton", Config.ScreenGui)
ToggleBtn.Size = UDim2.new(0, 48, 0, 48)
ToggleBtn.Position = UDim2.new(0, 15, 0.5, -24)
ToggleBtn.BackgroundTransparency = 1
ToggleBtn.Image = "rbxassetid://139869430288569"
ToggleBtn.Visible = true
ToggleBtn.ZIndex = 50

_G.MaxHubToggleBtn = ToggleBtn
_G.makeDraggable(ToggleBtn)

-- PREMIUM: a soft purple glow ring pulsing behind the toggle
local toggleGlow = Instance.new("Frame", Config.ScreenGui)
toggleGlow.Size = UDim2.new(0, 64, 0, 64)
toggleGlow.AnchorPoint = Vector2.new(0.5, 0.5)
toggleGlow.BackgroundColor3 = Color3.fromRGB(150, 60, 255)
toggleGlow.BackgroundTransparency = 0.55
toggleGlow.BorderSizePixel = 0
toggleGlow.ZIndex = 49
Instance.new("UICorner", toggleGlow).CornerRadius = UDim.new(1, 0)
ToggleBtn:GetPropertyChangedSignal("Position"):Connect(function()
    toggleGlow.Position = UDim2.new(
        ToggleBtn.Position.X.Scale, ToggleBtn.Position.X.Offset + ToggleBtn.Size.X.Offset / 2,
        ToggleBtn.Position.Y.Scale, ToggleBtn.Position.Y.Offset + ToggleBtn.Size.Y.Offset / 2
    )
end)
toggleGlow.Position = UDim2.new(
    ToggleBtn.Position.X.Scale, ToggleBtn.Position.X.Offset + ToggleBtn.Size.X.Offset / 2,
    ToggleBtn.Position.Y.Scale, ToggleBtn.Position.Y.Offset + ToggleBtn.Size.Y.Offset / 2
)
task.spawn(function()
    while toggleGlow and toggleGlow.Parent do
        TweenService:Create(toggleGlow, TweenInfo.new(1.1, Enum.EasingStyle.Sine), { BackgroundTransparency = 0.8, Size = UDim2.new(0, 56, 0, 56) }):Play()
        task.wait(1.1)
        TweenService:Create(toggleGlow, TweenInfo.new(1.1, Enum.EasingStyle.Sine), { BackgroundTransparency = 0.5, Size = UDim2.new(0, 70, 0, 70) }):Play()
        task.wait(1.1)
    end
end)

-- Continuous Rotating Loop
task.spawn(function()
    while ToggleBtn and ToggleBtn.Parent do
        TweenService:Create(ToggleBtn, TweenInfo.new(3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {Rotation = ToggleBtn.Rotation + 360}):Play()
        task.wait(3)
    end
end)

-- Main Frame (400x300)
local Main = Instance.new("Frame", sg)
Main.Size = UDim2.new(0, 400, 0, 300) 
Main.Position = UDim2.new(0.5, -200, 0.5, -150)
Main.BackgroundColor3 = Color3.fromRGB(15, 10, 28)
Main.BackgroundTransparency = 0.25
Main.Visible = true
Main.Active = true
Main.ClipsDescendants = true
Main.ZIndex = 10

_G.MaxHubMainFrame = Main
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 16)
_G.makeDraggable(Main)

-- Smooth Toggle Animation
local isAnimating = false
local function toggleUI()
    if isAnimating then return end
    isAnimating = true

    if Main.Visible then
        local tweenInfo = TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        local tweenScale = TweenService:Create(Main, tweenInfo, {
            Size = UDim2.new(0, 0, 0, 0),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            BackgroundTransparency = 1
        })
        tweenScale:Play()
        tweenScale.Completed:Wait()
        Main.Visible = false
    else
        Main.Size = UDim2.new(0, 0, 0, 0)
        Main.Position = UDim2.new(0.5, 0, 0.5, 0)
        Main.BackgroundTransparency = 1
        Main.Visible = true

        local tweenInfo = TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        local tweenScale = TweenService:Create(Main, tweenInfo, {
            Size = UDim2.new(0, 400, 0, 300),
            Position = UDim2.new(0.5, -200, 0.5, -150),
            BackgroundTransparency = 0.25
        })
        tweenScale:Play()
        tweenScale.Completed:Wait()
    end
    isAnimating = false
end

ToggleBtn.MouseButton1Click:Connect(function()
    _G.playSound("139869430288569", 4)
    toggleUI()
end)

-- Purple Cyan Gradient
local MainGradient = Instance.new("UIGradient", Main)
MainGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(110, 15, 180)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 180, 240))
})
MainGradient.Rotation = 45

local MainStroke = Instance.new("UIStroke", Main)
MainStroke.Thickness = 2
MainStroke.Color = Color3.fromRGB(150, 60, 255)

-- PREMIUM: slow glowing pulse on the border, staying inside the purple theme
task.spawn(function()
    while Main and Main.Parent do
        local t = tick() * 1.2
        local a = (math.sin(t) + 1) / 2
        MainStroke.Color = Color3.fromRGB(
            math.floor(130 + a * 70), math.floor(40 + a * 90), 255
        )
        MainStroke.Thickness = 2 + a * 1.4
        task.wait(0.05)
    end
end)

-- Header Bar
local HeaderBar = Instance.new("Frame", Main)
HeaderBar.Size = UDim2.new(1, -16, 0, 30)
HeaderBar.Position = UDim2.new(0, 8, 0, 8)
HeaderBar.BackgroundTransparency = 1
HeaderBar.ZIndex = 15

local TitleHeader = Instance.new("TextLabel", HeaderBar)
TitleHeader.Size = UDim2.new(0.5, 0, 1, 0)
TitleHeader.Position = UDim2.new(0, 4, 0, 0)
TitleHeader.BackgroundTransparency = 1
TitleHeader.Text = "ALPHA EMPIRE V2 ⛩️"
TitleHeader.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleHeader.Font = Enum.Font.GothamBold
TitleHeader.TextSize = 13
TitleHeader.TextXAlignment = Enum.TextXAlignment.Left

-- PREMIUM: a soft glowing outline on the title that pulses purple
local titleGlow = Instance.new("UIStroke", TitleHeader)
titleGlow.Thickness = 1
titleGlow.Color = Color3.fromRGB(190, 110, 255)
titleGlow.Transparency = 0.3
task.spawn(function()
    while titleGlow and titleGlow.Parent do
        local t = tick() * 1.4
        local a = (math.sin(t) + 1) / 2
        titleGlow.Transparency = 0.15 + a * 0.5
        task.wait(0.05)
    end
end)

local CloseBtn = Instance.new("TextButton", HeaderBar)
CloseBtn.Size = UDim2.new(0, 24, 0, 24)
CloseBtn.Position = UDim2.new(1, -26, 0, 3)
CloseBtn.BackgroundColor3 = Color3.fromRGB(40, 10, 20)
CloseBtn.BackgroundTransparency = 0.3
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 80, 100)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 12
CloseBtn.ZIndex = 16
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 6)

CloseBtn.MouseButton1Click:Connect(function()
    _G.playSound("139869430288569", 4)
    toggleUI()
end)

-- Sidebar
local Sidebar = Instance.new("ScrollingFrame", Main)
Sidebar.Size = UDim2.new(0, 105, 1, -68)
Sidebar.Position = UDim2.new(0, 8, 0, 40)
Sidebar.BackgroundColor3 = Color3.fromRGB(10, 8, 20)
Sidebar.BackgroundTransparency = 0.4
Sidebar.BorderSizePixel = 0
Sidebar.ScrollBarThickness = 2
Sidebar.CanvasSize = UDim2.new(0, 0, 0, 0)
Sidebar.AutomaticCanvasSize = Enum.AutomaticSize.Y
Sidebar.ZIndex = 15
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 10)

local sideList = Instance.new("UIListLayout", Sidebar)
sideList.Padding = UDim.new(0, 5)

local Pages = Instance.new("Frame", Main)
Pages.Size = UDim2.new(1, -127, 1, -68)
Pages.Position = UDim2.new(0, 119, 0, 40)
Pages.BackgroundTransparency = 1
Pages.ZIndex = 15

local function createPage()
    local p = Instance.new("ScrollingFrame", Pages)
    p.Size = UDim2.new(1, 0, 1, 0)
    p.CanvasSize = UDim2.new(0, 0, 0, 0)
    p.AutomaticCanvasSize = Enum.AutomaticSize.Y
    p.BackgroundTransparency = 1
    p.BorderSizePixel = 0
    p.ScrollBarThickness = 2
    p.Visible = false
    p.ZIndex = 20

    local grid = Instance.new("UIGridLayout", p)
    grid.CellSize = UDim2.new(0.48, 0, 0, 32)
    grid.CellPadding = UDim2.new(0.04, 0, 0, 6)
    grid.SortOrder = Enum.SortOrder.LayoutOrder

    return p
end

local activeTabBtn = nil

local function addShine(obj, interval)
    obj.ClipsDescendants = true
    local shine = Instance.new("Frame")
    shine.Name = "PremiumShine"
    shine.Size = UDim2.new(0.3, 0, 2, 0)
    shine.Position = UDim2.new(-0.5, 0, -0.5, 0)
    shine.Rotation = 18
    shine.BackgroundColor3 = Color3.new(1, 1, 1)
    shine.BorderSizePixel = 0
    shine.ZIndex = (obj.ZIndex or 1) + 5
    shine.Parent = obj
    local grad = Instance.new("UIGradient", shine)
    grad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5, 0.4),
        NumberSequenceKeypoint.new(1, 1),
    })
    task.spawn(function()
        while obj and obj.Parent do
            shine.Position = UDim2.new(-0.5, 0, -0.5, 0)
            TweenService:Create(shine, TweenInfo.new(1.15, Enum.EasingStyle.Sine), { Position = UDim2.new(1.3, 0, -0.5, 0) }):Play()
            task.wait(interval or 2)
        end
    end)
end

local function addTab(icon, text, p)
    local b = Instance.new("TextButton", Sidebar)
    b.Size = UDim2.new(1, -4, 0, 32)
    b.BackgroundColor3 = Color3.fromRGB(15, 12, 30)
    b.BackgroundTransparency = 0.4
    b.Text = icon .. " " .. text
    b.TextColor3 = Color3.fromRGB(180, 200, 230)
    b.Font = Enum.Font.Gotham
    b.TextSize = 10.5
    b.ZIndex = 18
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)

    local bScale = Instance.new("UIScale", b)
    addShine(b, 2)

    local tabStroke = Instance.new("UIStroke", b)
    tabStroke.Thickness = 1.2
    tabStroke.Color = Color3.fromRGB(190, 110, 255)
    tabStroke.Transparency = 1

    local accent = Instance.new("Frame", b)
    accent.Name = "AccentBar"
    accent.AnchorPoint = Vector2.new(0, 0.5)
    accent.Position = UDim2.new(0, 0, 0.5, 0)
    accent.Size = UDim2.new(0, 3, 0.6, 0)
    accent.BackgroundColor3 = Color3.fromRGB(200, 130, 255)
    accent.BorderSizePixel = 0
    accent.Visible = false
    accent.ZIndex = 19
    Instance.new("UICorner", accent).CornerRadius = UDim.new(1, 0)

    b.MouseEnter:Connect(function()
        if activeTabBtn ~= b then
            TweenService:Create(tabStroke, TweenInfo.new(0.2), { Transparency = 0.25 }):Play()
            TweenService:Create(bScale, TweenInfo.new(0.15), { Scale = 1.03 }):Play()
        end
    end)
    b.MouseLeave:Connect(function()
        if activeTabBtn ~= b then
            TweenService:Create(tabStroke, TweenInfo.new(0.2), { Transparency = 1 }):Play()
            TweenService:Create(bScale, TweenInfo.new(0.15), { Scale = 1 }):Play()
        end
    end)

    b.MouseButton1Click:Connect(function()
        _G.playSound("139719503904449", 3)

        bScale.Scale = 0.9
        TweenService:Create(bScale, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()

        for _, v in pairs(Pages:GetChildren()) do
            if v:IsA("ScrollingFrame") or v:IsA("Frame") then v.Visible = false end
        end
        for _, v in pairs(Sidebar:GetChildren()) do
            if v:IsA("TextButton") then
                local vAccent = v:FindFirstChild("AccentBar")
                local vStroke = v:FindFirstChildOfClass("UIStroke")
                if v == b then
                    TweenService:Create(v, TweenInfo.new(0.2), { BackgroundColor3 = Color3.fromRGB(0, 180, 240), BackgroundTransparency = 0.1 }):Play()
                    v.TextColor3 = Color3.fromRGB(255, 255, 255)
                    if vAccent then vAccent.Visible = true end
                else
                    TweenService:Create(v, TweenInfo.new(0.2), { BackgroundColor3 = Color3.fromRGB(15, 12, 30), BackgroundTransparency = 0.4 }):Play()
                    v.TextColor3 = Color3.fromRGB(180, 200, 230)
                    if vAccent then vAccent.Visible = false end
                    if vStroke then vStroke.Transparency = 1 end
                end
            end
        end

        activeTabBtn = b
        p.Position = UDim2.new(0, 16, 0, 0)
        p.Visible = true
        TweenService:Create(p, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Position = UDim2.new(0, 0, 0, 0) }):Play()
    end)
    return b
end

_G.AlphaPages = {
    P1  = createPage(),
    P2  = Instance.new("ScrollingFrame", Pages), -- Custom Scroll Page for Credit
    P3  = createPage(),
    P4  = createPage(),
    P5  = createPage(),
    P6  = createPage(),
    P7  = createPage(),
    P8  = createPage(),
    P9  = createPage(), -- MUSIC TAB
    P10 = createPage(),
    P11 = createPage(), -- PHONK TAB
    P12 = createPage()  -- ALPHA EMPIRE TAB
}

local P = _G.AlphaPages

-- Setup Custom Credit Scroll Page
P.P2.Size = UDim2.new(1, 0, 1, 0)
P.P2.CanvasSize = UDim2.new(0, 0, 0, 0)
P.P2.AutomaticCanvasSize = Enum.AutomaticSize.Y
P.P2.BackgroundTransparency = 1
P.P2.BorderSizePixel = 0
P.P2.ScrollBarThickness = 2
P.P2.Visible = false
P.P2.ZIndex = 20

local firstTabBtn = addTab("⚔", "TROLL", P.P1)
addTab("👑", "CREDIT", P.P2)
addTab("🌪️", "FAKEOUT", P.P3)
addTab("🌀", "SPAM", P.P4)
addTab("💥", "BANG", P.P5)
addTab("✨", "EXTRA", P.P6)
addTab("🤖", "SHIELD", P.P7)
addTab("🎮", "GAME", P.P8)
addTab("🎵", "MUSIC", P.P9)
addTab("☣", "OTHER", P.P10)
addTab("🎶", "PHONK", P.P11)
addTab("⛩️", "ALPHA EMPIRE", P.P12)

activeTabBtn = firstTabBtn
firstTabBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 240)
firstTabBtn.BackgroundTransparency = 0.1
firstTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
local firstAccent = firstTabBtn:FindFirstChild("AccentBar")
if firstAccent then firstAccent.Visible = true end
P.P1.Visible = true

_G.addHubButton = function(txt, parent, func, customColor)
    local b = Instance.new("TextButton", parent)
    b.BackgroundColor3 = customColor or Color3.fromRGB(20, 15, 38)
    b.BackgroundTransparency = 0.3
    b.Text = txt:upper()
    b.TextColor3 = Color3.fromRGB(255, 255, 255)
    b.Font = Enum.Font.Gotham
    b.TextSize = 10
    b.ZIndex = 25
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)

    local stroke = Instance.new("UIStroke", b)
    stroke.Thickness = 1
    stroke.Color = Color3.fromRGB(150, 70, 255)

    local bScale = Instance.new("UIScale", b)
    addShine(b, 2)

    b.MouseEnter:Connect(function()
        TweenService:Create(stroke, TweenInfo.new(0.15), { Thickness = 1.8, Color = Color3.fromRGB(200, 130, 255) }):Play()
        TweenService:Create(bScale, TweenInfo.new(0.15), { Scale = 1.03 }):Play()
    end)
    b.MouseLeave:Connect(function()
        TweenService:Create(stroke, TweenInfo.new(0.15), { Thickness = 1, Color = Color3.fromRGB(150, 70, 255) }):Play()
        TweenService:Create(bScale, TweenInfo.new(0.15), { Scale = 1 }):Play()
    end)

    b.MouseButton1Click:Connect(function()
        _G.playSound("139869430288569", 4)

        bScale.Scale = 0.88
        TweenService:Create(bScale, TweenInfo.new(0.3, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), { Scale = 1 }):Play()
        local origColor = b.BackgroundColor3
        TweenService:Create(b, TweenInfo.new(0.1), { BackgroundColor3 = Color3.fromRGB(150, 60, 255) }):Play()
        task.delay(0.15, function()
            if b and b.Parent then
                TweenService:Create(b, TweenInfo.new(0.25), { BackgroundColor3 = origColor }):Play()
            end
        end)

        func(b)
    end)
    return b
end

-- Stats HUD
local StatsHUD = Instance.new("Frame", Main)
StatsHUD.Size = UDim2.new(1, -16, 0, 18)
StatsHUD.Position = UDim2.new(0, 8, 1, -22)
StatsHUD.BackgroundColor3 = Color3.fromRGB(18, 14, 28)
StatsHUD.BorderSizePixel = 0
StatsHUD.ZIndex = 25
Instance.new("UICorner", StatsHUD).CornerRadius = UDim.new(0, 6)

local StatsStroke = Instance.new("UIStroke", StatsHUD)
StatsStroke.Thickness = 0.8
StatsStroke.Color = Color3.fromRGB(100, 50, 180)
local FpsLabel = Instance.new("TextLabel", StatsHUD)
FpsLabel.Size = UDim2.new(0.3, 0, 1, 0)
FpsLabel.Position = UDim2.new(0, 6, 0, 0)
FpsLabel.BackgroundTransparency = 1
FpsLabel.Text = "⚡ FPS: --"
FpsLabel.TextColor3 = Color3.fromRGB(0, 255, 180)
FpsLabel.Font = Enum.Font.Gotham
FpsLabel.TextSize = 9.5
FpsLabel.TextXAlignment = Enum.TextXAlignment.Left
FpsLabel.ZIndex = 26

local PlayersLabel = Instance.new("TextLabel", StatsHUD)
PlayersLabel.Size = UDim2.new(0.3, 0, 1, 0)
PlayersLabel.Position = UDim2.new(0.33, 0, 0, 0)
PlayersLabel.BackgroundTransparency = 1
PlayersLabel.Text = "👤 PLRS: 0"
PlayersLabel.TextColor3 = Color3.fromRGB(240, 240, 255)
PlayersLabel.Font = Enum.Font.Gotham
PlayersLabel.TextSize = 9.5
PlayersLabel.TextXAlignment = Enum.TextXAlignment.Center
PlayersLabel.ZIndex = 26

local TimeLabel = Instance.new("TextLabel", StatsHUD)
TimeLabel.Size = UDim2.new(0.35, -6, 1, 0)
TimeLabel.Position = UDim2.new(0.65, 0, 0, 0)
TimeLabel.BackgroundTransparency = 1
TimeLabel.Text = "⏱ --:--:-- PM"
TimeLabel.TextColor3 = Color3.fromRGB(180, 180, 220)
TimeLabel.Font = Enum.Font.Gotham
TimeLabel.TextSize = 9.5
TimeLabel.TextXAlignment = Enum.TextXAlignment.Right
TimeLabel.ZIndex = 26

local FrameCount = 0
local LastCheck = tick()

RunService.RenderStepped:Connect(function()
    FrameCount = FrameCount + 1
    local now = tick()
    if now - LastCheck >= 0.5 then
        FpsLabel.Text = "⚡ FPS: " .. tostring(math.floor(FrameCount / (now - LastCheck)))
        FrameCount = 0
        LastCheck = now
        PlayersLabel.Text = "👤 PLRS: " .. tostring(#Players:GetPlayers())
        TimeLabel.Text = "⏱ " .. os.date("%I:%M:%S %p")
    end
end)
-- =========================================================
-- ⛩️ ALPHA EMPIRE V2 (FULL FIXED + ALPHA EMPIRE TAB) - PART 2 OF 3
-- =========================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local VirtualUser = game:GetService("VirtualUser")

local player = Players.LocalPlayer
local P = _G.AlphaPages
local Config = _G.MaxHubConfig
local btn = _G.addHubButton

local function loadScript(url)
    task.spawn(function() pcall(function() loadstring(game:HttpGet(url))() end) end)
end

-----------------------------------------------------------
-- ⚔️ TAB 1: TROLL
-----------------------------------------------------------
local targetBox = Instance.new("TextBox", P.P1)
targetBox.LayoutOrder = 0
targetBox.Size = UDim2.new(1, 0, 0, 32)
targetBox.PlaceholderText = "[ENTER TARGET NAME]"
targetBox.BackgroundColor3 = Color3.fromRGB(15, 12, 30)
targetBox.BackgroundTransparency = 0.3
targetBox.TextColor3 = Color3.fromRGB(0, 255, 220)
targetBox.Font = Enum.Font.Gotham
targetBox.TextSize = 10.5
Instance.new("UICorner", targetBox).CornerRadius = UDim.new(0, 8)

local targetStroke = Instance.new("UIStroke", targetBox)
targetStroke.Thickness = 1
targetStroke.Color = Color3.fromRGB(140, 30, 220)

local function getT()
    local n = targetBox.Text:lower()
    if n == "" then return nil end
    for _, v in pairs(Players:GetPlayers()) do 
        if v ~= player and (v.Name:lower():find(n) or v.DisplayName:lower():find(n)) then return v end 
    end
end

local function startTroll(mode)
    Config.CurrentTroll = mode
    task.spawn(function()
        while Config.CurrentTroll == mode do
            local t = getT()
            local root = _G.getRoot()
            local hum = _G.getHum()

            if t and t.Character and root and hum then
                local tRoot = t.Character:FindFirstChild("HumanoidRootPart")
                local tHead = t.Character:FindFirstChild("Head")

                if mode == "facebang" and tHead then
                    root.CFrame = tHead.CFrame * CFrame.new(0, 0, -0.8) * CFrame.Angles(0, math.pi, 0) + tHead.CFrame.LookVector * math.sin(tick() * 25) * 0.6
                elseif mode == "bang" and tRoot then
                    root.CFrame = tRoot.CFrame * CFrame.new(0, 0, 1.2 + math.sin(tick() * 25) * 0.8)
                elseif mode == "headsit" and tHead then
                    hum.Sit = true
                    root.CFrame = tHead.CFrame * CFrame.new(0, 1, 0)
                elseif mode == "frontsit" and tHead then
                    hum.Sit = true
                    root.CFrame = tHead.CFrame * CFrame.new(0, 0.5, -1) * CFrame.Angles(0, math.pi, 0)
                elseif mode == "annoy" and tRoot then
                    root.CFrame = tRoot.CFrame * CFrame.new(math.random(-4, 4), math.random(-2, 4), math.random(-4, 4))
                elseif mode == "orbit" and tRoot then
                    local angle = tick() * 5
                    root.CFrame = tRoot.CFrame * CFrame.new(math.cos(angle) * 4, 2, math.sin(angle) * 4)
                elseif mode == "dogpaws" and tRoot then
                    root.CFrame = tRoot.CFrame * CFrame.new(0, 0, -1.5) * CFrame.Angles(math.rad(45), 0, 0)
                elseif mode == "sereer" and tRoot then
                    root.CFrame = tRoot.CFrame * CFrame.new(0, 2, 0) * CFrame.Angles(math.rad(90), 0, 0)
                elseif mode == "aeroplane" and tRoot then
                    root.CFrame = tRoot.CFrame * CFrame.new(0, 4, 0) * CFrame.Angles(0, tick() * 10, 0)
                elseif mode == "butterpaws" and tRoot then
                    root.CFrame = tRoot.CFrame * CFrame.new(math.sin(tick()*10)*2, 1, math.cos(tick()*10)*2)
                end
            end
            RunService.Heartbeat:Wait()
        end
    end)
end

btn("BANG ⚠️", P.P1, function() startTroll("bang") end)
btn("FACE BANG 👄", P.P1, function() startTroll("facebang") end)
btn("SPECTATE 👁️", P.P1, function() 
    local t = getT() 
    if t and t.Character and t.Character:FindFirstChildOfClass("Humanoid") then workspace.CurrentCamera.CameraSubject = t.Character:FindFirstChildOfClass("Humanoid") end
end)
btn("GO TO 👤", P.P1, function() 
    local t = getT() 
    local root = _G.getRoot()
    if t and t.Character and t.Character:FindFirstChild("HumanoidRootPart") and root then root.CFrame = t.Character.HumanoidRootPart.CFrame end 
end)
btn("HEADSIT 👽", P.P1, function() startTroll("headsit") end)
btn("FRONT SIT 💢", P.P1, function() startTroll("frontsit") end)
btn("ANNOY 🍁", P.P1, function() startTroll("annoy") end)
btn("ORBIT 🪐", P.P1, function() startTroll("orbit") end)
btn("DOG PAWS 🐾", P.P1, function() startTroll("dogpaws") end)
btn("SEREER 😢", P.P1, function() startTroll("sereer") end)
btn("AEROPLANE ✈️", P.P1, function() startTroll("aeroplane") end)
btn("BUTTER PAWS 🦋", P.P1, function() startTroll("butterpaws") end)
btn("STOP TROLL 💢", P.P1, function() 
    Config.CurrentTroll = nil
    local hum = _G.getHum()
    if hum then hum.Sit = false workspace.CurrentCamera.CameraSubject = hum end 
end, Color3.fromRGB(150, 20, 50))

-----------------------------------------------------------
-- 👑 TAB 2: CREDIT PANEL
-----------------------------------------------------------
local infoCard = Instance.new("Frame", P.P2)
infoCard.Size = UDim2.new(1, -4, 0, 260)
infoCard.Position = UDim2.new(0, 2, 0, 0)
infoCard.BackgroundColor3 = Color3.fromRGB(15, 10, 30)
infoCard.BackgroundTransparency = 0.3
Instance.new("UICorner", infoCard).CornerRadius = UDim.new(0, 10)

local infoStroke = Instance.new("UIStroke", infoCard)
infoStroke.Thickness = 1
infoStroke.Color = Color3.fromRGB(0, 220, 255)

local infoList = Instance.new("UIListLayout", infoCard)
infoList.HorizontalAlignment = Enum.HorizontalAlignment.Center
infoList.Padding = UDim.new(0, 4)

local function createCreditLine(txt, color, size, bold)
    local l = Instance.new("TextLabel", infoCard)
    l.Size = UDim2.new(1, -12, 0, 18)
    l.BackgroundTransparency = 1
    l.Text = txt
    l.TextColor3 = color or Color3.fromRGB(255, 255, 255)
    l.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
    l.TextSize = size or 10.5
    l.TextXAlignment = Enum.TextXAlignment.Center
    return l
end

createCreditLine("⛩️ ALPHA EMPIRE CREDIT ⛩️", Color3.fromRGB(0, 255, 220), 12, true)
createCreditLine("", Color3.fromRGB(255, 255, 255), 4)
createCreditLine("💢 MADE BY — AE_MAX X U 👺", Color3.fromRGB(255, 215, 0), 11, true)
createCreditLine("💤 SNAP — snapuser78432", Color3.fromRGB(200, 200, 255), 10)
createCreditLine("😞 INSTA — ae._.maxu", Color3.fromRGB(200, 200, 255), 10)
createCreditLine("🌚 ROBLOX — @mr_king7809", Color3.fromRGB(200, 200, 255), 10)
createCreditLine("──────────────────────", Color3.fromRGB(100, 100, 150), 8)
createCreditLine("🗡️ HELPER X LEADER ⛩️", Color3.fromRGB(0, 255, 180), 11, true)
createCreditLine("⚔️ HELPER — AAYANZZ", Color3.fromRGB(255, 180, 220), 10, true)
createCreditLine("👀 SNAP — AAYANZZ123", Color3.fromRGB(200, 200, 255), 10)
createCreditLine("🙂 INSTA — ae._.aayanzz", Color3.fromRGB(200, 200, 255), 10)
createCreditLine("⛩️ ROBLOX — AAYAN_ZZZZ", Color3.fromRGB(200, 200, 255), 10)
createCreditLine("━━━━━━━━━━━━━━━━━━", Color3.fromRGB(100, 100, 150), 8)
createCreditLine("👺 TOH DER KIS BAAT KI, MERE CHIETOO AAG LAGA DO 🔥", Color3.fromRGB(255, 80, 80), 10, true)
createCreditLine("⚡ ALPHA EMPIRE — ON TOP ⛩️", Color3.fromRGB(255, 255, 0), 11, true)

-----------------------------------------------------------
-- 🌪️ TAB 3: FAKEOUT
-----------------------------------------------------------
btn("PROTECT SHIELD", P.P3, function() loadScript("https://gist.githubusercontent.com/hellovivo55698-lgtm/5bff445deb37d9c0650eefd12af6f1d0/raw/48a30385839ec9e2bd966ef98c9ef2b081f88670/MEAW") end)

btn("2", P.P3, function() loadScript("https://pastebin.com/raw/c3R861CE") end)

btn("FLING", P.P3, function() loadScript("https://pastebin.com/raw/dGgHDVkx") end)

btn("VOIDSTRIKER 🗿", P.P3, function() loadScript("https://pastebin.com/raw/c3R861CE") end)

btn("AURA GLITCH 🎭", P.P3, function() loadScript("https://pastebin.com/raw/Uq7htgyG") end)

btn("FAKEOUT 1 🌚", P.P3, function() loadScript("https://pastebin.com/raw/67KEqzjv") end)

btn("FAKEOUT 2 🗿", P.P3, function() loadScript("https://pastebin.com/raw/meJYGz4a") end)

btn("FAKEOUT 3🤬", P.P3, function() loadScript("https://pastebin.com/raw/y8H6TqE6") end)

btn("ULTIMATE FAKEOUT 👺👀", P.P3, function() loadScript("https://pastebin.com/raw/X0ehhyKc") end)

btn("VOID FALLER 🕳️", P.P3, function() loadScript("https://pastefy.app/m48WKxUJ/raw") end)

btn("SNAKE FAKEOUT 🐍", P.P3, function() loadScript("https://pastebin.com/raw/6G05EvDE") end)

btn("FAKEOUT + ANTI BANG 😎", P.P3, function() loadScript("https://pastebin.com/raw/bDSvuPb4") end)

btn("VOIDSTRIKER 🗿", P.P3, function() loadScript("https://pastebin.com/raw/c3R861CE") end)

btn("🪐 LOW GRAVITY", P.P3, function() workspace.Gravity = 15 end)

btn("🌌 ZERO GRAVITY", P.P3, function() workspace.Gravity = 0 end)

btn("🌍 NORMAL GRAVITY", P.P3, function() workspace.Gravity = 196.2 end)

btn("AURA GLOW 🌟", P.P3, function() loadScript("https://pastebin.com/raw/SEEgQyMg") end)

btn("PATROL👽", P.P3, function() loadScript("https://pastebin.com/raw/XhKJMEqj") end)

btn("PATROL V2 👽", P.P3, function() loadScript("https://pastebin.com/raw/QZgf1Veu") end)

btn("VOID WALKER ✨👀", P.P3, function() loadScript("https://pastefy.app/RdQmPLSO/raw") end)

btn("TELEPORTER V1 👾", P.P3, function() loadScript("https://pastebin.com/raw/EUSknnAF") end)

btn("TELEPORTER V2 👾", P.P3, function() loadScript("https://pastebin.com/raw/216FSAFS") end)
-----------------------------------------------------------
-- 🌀 TAB 4: SPAM
-----------------------------------------------------------
btn("AUTO REPLY 🌚", P.P4, function() loadScript("https://pastebin.com/raw/GJHtXJDP") end)
btn("CUSTOM SPAM ⛩️", P.P4, function() loadScript("https://pastebin.com/raw/0GxxWYGr") end)
btn("OG SPAM ⚡", P.P4, function() loadScript("https://pastebin.com/raw/Nec3d1z6") end)
btn("SEC CUSTOM SPAM 💥", P.P4, function() loadScript("https://pastebin.com/raw/DLTe92fB") end)
btn("ALPHA SPAM 👾", P.P4, function() loadScript("https://pastebin.com/raw/d5kpB5Dj") end)
btn("3️⃣ TARGET SPAM", P.P4, function() loadScript("https://pastebin.com/raw/wwHsSEv2") end)
btn("FORBID 🚫☣️", P.P4, function() loadScript("https://gist.githubusercontent.com/forbidtherobloxscripter/3e1a67cdf3f22192307218825c8469ea/raw/d16fabac096433b08eb63170274af33c8345603e/fm%25201.5.txt") end)
btn("2 TARGET SPAM 🎯", P.P4, function() loadScript("https://pastebin.com/raw/T71436Kd") end)
btn("ROAST SPAMMER 🔥", P.P4, function() loadScript("https://pastebin.com/raw/crWrmZMT") end)
btn("ROAST SPAMMER 2 💀", P.P4, function() loadScript("https://pastebin.com/raw/BUpdET3L") end)
btn("5 TARGET SPAM 👾", P.P4, function() loadScript("https://pastefy.app/VUD8pvut/raw") end)
-----------------------------------------------------------
-- 💥 TAB 5: BANG
-----------------------------------------------------------
btn("BACK BANG 🕸️", P.P5, function() loadScript("https://pastefy.app/wdF0Iubo/raw") end)
btn("BANG PANEL 💀", P.P5, function() loadScript("https://pastebin.com/raw/vz2KXR3s") end)
btn("FACE BANG 👻", P.P5, function() loadScript("https://pastebin.com/raw/y5S28PKH") end)
btn("MULTI BANG 😫", P.P5, function() loadScript("https://pastebin.com/raw/FrDEuATX") end)
btn("MUTTHI PANEL 💦", P.P5, function() loadScript("https://raw.githubusercontent.com/ahmadaayan400-creator/AAYAN-BANG-/refs/heads/main/deobfuscated.lua%20(17).txt") end)
btn("MULTI BANG 2💥🕷️ (0.1 delay)", P.P5, function() loadScript("https://pastebin.com/raw/BHYtZjgL") end)
btn("TXR BANGER 👀💗", P.P5, function() loadScript("https://raw.githubusercontent.com/yelelode/UNO/refs/heads/main/Source.lua2") end)
btn("0 DELAY BANG 💥🕷️", P.P5, function() loadScript("https://raw.githubusercontent.com/ahmadaayan400-creator/0-DELAY/refs/heads/main/AAYAN_GREEN_THEME.lua") end)
btn("VOICE BANG 🗣️", P.P5, function() loadScript("https://raw.githubusercontent.com/ahmadaayan400-creator/MUSIC-BANG-/refs/heads/main/gistfile1%20(1).txt") end)
btn("BANGER 4 🔥💢", P.P5, function() loadScript("https://pastebin.com/raw/EgVAYt7U") end)
btn("BANG R15 👽👺", P.P5, function() loadScript("https://raw.githubusercontent.com/ririantiskid/troll/refs/heads/main/troll") end)
btn("MINI BANG 😼💎",P.P5,function() loadScript("https://raw.githubusercontent.com/ahmadaayan400-creator/Aa/main/Copy%20of%20AAYAN_GREEN_jekwk3THEME-2.lua") end)
btn("BANGER 1💀",P.P5,function() loadScript("https://pastebin.com/raw/rnZWws3z") end)
btn("BANGER 2💀",P.P5,function() loadScript("https://pastebin.com/raw/X73d41m6") end)
-----------------------------------------------------------
-- ✨ TAB 6: EXTRA
-----------------------------------------------------------
btn("AURA GLOW 🌟", P.P6, function() loadScript("https://pastebin.com/raw/u1ihY5R9") end)
btn("AUTO FAKEOUT", P.P6, function() loadScript("https://pastebin.com/raw/67KEqzjv") end)
btn("TELEPORT V1", P.P6, function() loadScript("https://pastebin.com/raw/EUSuniqAF") end)
btn("SPIDER MAN 🕸️", P.P6, function() loadScript("https://pastebin.com/raw/wXH4B5UN") end)
btn("TELEPORT V2", P.P6, function() loadScript("https://pastebin.com/raw/216FSAFS") end)
btn("SKY DESTROY 🪓", P.P6, function() loadScript("https://rawscripts.net/raw/Universal-Script-sky-destroyer-V2-AXEZZ-110640") end)
btn("INFINITE YIELD ♾️", P.P6, function() loadScript("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source") end)
btn("FLY PANEL 🕊️", P.P6, function() loadScript("https://pastebin.com/raw/Fwq2iUFC") end)
btn("OUTFIT BREAKER", P.P6, function() loadScript("https://pastebin.com/raw/qL5yNPtq") end)
btn("EXECUTOR 😾", P.P6, function() loadScript("https://raw.githubusercontent.com/ahmadaayan400-creator/Zz-EXECUTOR-/refs/heads/main/executor.lua") end)
btn("AAYAN EMOTE (BEST)", P.P6, function() loadScript("https://raw.githubusercontent.com/ahmadaayan400-creator/AAYAN-EMOTE-/refs/heads/main/AAYAN_EMOTE.lua") end)
btn("SPECIAL MODES 😋", P.P6, function() loadScript("https://raw.githubusercontent.com/ahmadaayan400-creator/Modes-/main/ALPHA_MODES_S.lua") end)
btn("FOV VIEW 👁️", P.P6, function() loadScript("https://pastefy.app/wBDTCnNa/raw") end)
btn("DRONE CONTROLLER 🚁", P.P6, function() loadScript("https://pastebin.com/raw/0Uc7CA86") end)
btn("AURA GLITCH 🎭 2", P.P6, function() loadScript("https://pastebin.com/raw/Uq7htgyG") end)
btn("OUTFIT REVELER V3😈", P.P6, function() loadScript("https://raw.githubusercontent.com/ahmadaayan400-creator/Reveal-/main/AAYAN%20OUTFIT%20V4.lua") end)
btn("FAKE CHAT ☠️", P.P6, function() loadScript("https://pastebin.com/raw/96AH9Dcr") end)
btn("TRAIL 🏳️‍🌈", P.P6, function() loadScript("https://pastebin.com/raw/xhXTB61N") end)
btn("AUTO CLICKER ↗️", P.P6, function() loadScript("https://pastebin.com/raw/4b3HeU6Q") end)
-- =========================================================
-- ⛩️ ALPHA EMPIRE V2 (FULL FIXED + ALPHA EMPIRE TAB) - PART 3 OF 3
-- =========================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local VirtualUser = game:GetService("VirtualUser")

local player = Players.LocalPlayer
local P = _G.AlphaPages
local Config = _G.MaxHubConfig
local btn = _G.addHubButton

local function loadScript(url)
    task.spawn(function() pcall(function() loadstring(game:HttpGet(url))() end) end)
end

-----------------------------------------------------------
-- 🤖 TAB 7: SHIELD
-----------------------------------------------------------
btn("ANTI-VOID", P.P7, function(s) Config.AntiVoid = not Config.AntiVoid s.Text = "ANTI-VOID: " .. (Config.AntiVoid and "ON" or "OFF") end)
btn("ANTI-FLING", P.P7, function(s) Config.AntiFling = not Config.AntiFling s.Text = "ANTI-FLING: " .. (Config.AntiFling and "ON" or "OFF") end)
btn("ANTI-SIT", P.P7, function(s) Config.AntiSit = not Config.AntiSit s.Text = "ANTI-SIT: " .. (Config.AntiSit and "ON" or "OFF") end)
btn("ANTI AFK 🛡️", P.P7, function() Players.LocalPlayer.Idled:Connect(function() VirtualUser:ClickButton2(Vector2.new()) end) end)
btn("ANTI BANG 🛡️", P.P7, function() loadScript("https://pastebin.com/raw/d4r8JDXz") end)

-----------------------------------------------------------
-- 🎮 TAB 8: GAME
-----------------------------------------------------------
btn("TIC TAC TOE 🎮", P.P8, function() loadScript("https://pastebin.com/raw/r4DyGkWT") end)

btn("JET DEFENDER ✈️", P.P8, function() loadScript("https://pastebin.com/raw/KEjtCtpP") end)

btn("CANDY BOM 💥", P.P8, function() loadScript("https://pastebin.com/raw/tTCmn7FS") end)

btn("FLAPPY BIRD 🐦", P.P8, function() loadScript("https://raw.githubusercontent.com/ahmadaayan400-creator/FLAPPY-BIRD-/main/AAYAN_V3_FLAPPY_BIRD.lua") end)

btn("CANDY CRUSH 🍭", P.P8, function() loadScript("https://pastebin.com/raw/DU4rLjrK") end)

btn("BALL BOUNCE ⚽", P.P8, function() loadScript("https://raw.githubusercontent.com/ahmadaayan400-creator/Aayann/main/Alpha_Boat_Bounce_V1.lua") end)

btn("MEMORY CARD 🟨", P.P8, function() loadScript("https://raw.githubusercontent.com/ahmadaayan400-creator/MEMORY-GAME-/refs/heads/main/Aayan_Memory.lua") end)

btn("REACTION MASTER 🔴", P.P8, function() loadScript("https://raw.githubusercontent.com/ahmadaayan400-creator/Reaction-/refs/heads/main/Aayan_Reaction_Master.lua") end)

btn("BLOCK BLAST 💠", P.P8, function() loadScript("https://raw.githubusercontent.com/ahmadaayan400-creator/Block-blast/refs/heads/main/Aayan_Block_Blast.lua") end)

btn("FEED THE SNAKE 🐍", P.P8, function() loadScript("https://raw.githubusercontent.com/ahmadaayan400-creator/Snake-master-/refs/heads/main/Aayan_Snake_Master.lua") end)

btn("CIRCUIT MASTER ⚡", P.P8, function() loadScript("https://raw.githubusercontent.com/ahmadaayan400-creator/Circuit-/refs/heads/main/Aayan_Circuit_Connect.lua") end)

-----------------------------------------------------------
-- 🎵 TAB 9: MUSIC PLAYER
-----------------------------------------------------------
btn("🎵 MUSIC PLAYER", P.P9, function() loadScript("https://pastebin.com/raw/Ub8em7fc") end)

-----------------------------------------------------------
-- ☣ TAB 10: OTHER
-----------------------------------------------------------
btn("SPEED 300 🏃‍♂️", P.P10, function() Config.Spd = not Config.Spd local hum = _G.getHum() if hum then hum.WalkSpeed = Config.Spd and 300 or 16 end end)
btn("SPIN 300 𫯯", P.P10, function() Config.Spin = not Config.Spin end)
btn("NO CLIP 👻", P.P10, function() loadScript("https://pastebin.com/raw/5haBtdWX") end)
btn("INF JUMP 🚀", P.P10, function(s) Config.InfJump = not Config.InfJump s.Text = "INF JUMP: " .. (Config.InfJump and "ON" or "OFF") end)
btn("LOOP 🛡️", P.P10, function() loadScript("https://pastebin.com/raw/G2BciKKB") end)
btn("AIR WALK 🤟🏻", P.P10, function() loadScript("https://pastebin.com/raw/SdgA5aZM") end)
btn("REJOIN 🔄", P.P10, function() TeleportService:Teleport(game.PlaceId, Players.LocalPlayer) end)
btn("SERVER HOP 🌐", P.P10, function() pcall(function() local Http = game:GetService("HttpService"); local Api = "https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder=Asc&limit=100"; local _Next = Http:JSONDecode(game:HttpGet(Api)); TeleportService:TeleportToPlaceInstance(game.PlaceId, _Next.data[1].id) end) end)
btn("INVISIBLE 💢", P.P10, function(b) local inv = not b:GetAttribute("Invis") b:SetAttribute("Invis", inv) if player.Character then for _, part in pairs(player.Character:GetDescendants()) do if part:IsA("BasePart") or part:IsA("Decal") then part.LocalTransparencyModifier = inv and 1 or 0 end end end end)

-----------------------------------------------------------
-- 🎶 TAB 11: PHONK
-----------------------------------------------------------
local function setupPhonkTab(tabParent)
    local phonkList = {
        {"PHONK 1", "139435437308948"},
        {"PHONK 2", "137787889626447"},
        {"PHONK 3", "138864288968383"},
        {"PHONK 4", "130973511966646"},
        {"PHONK 5", "135674024616225"},
        {"PHONK 6", "137152491110539"},
        {"PHONK 7", "139606677237480"},
        {"PHONK 8", "139825057894568"}
    }
    for _, item in ipairs(phonkList) do
        btn(item[1], tabParent, function()
            for _, v in pairs(workspace:GetChildren()) do if v:IsA("Sound") and v.Name == "PhonkSound" then v:Destroy() end end
            local s = Instance.new("Sound", workspace)
            s.Name = "PhonkSound"
            s.SoundId = "rbxassetid://" .. item[2]
            s.Volume = 3
            s:Play()
        end)
    end
    btn("STOP PHONK 🛑", tabParent, function()
        for _, v in pairs(workspace:GetChildren()) do if v:IsA("Sound") and v.Name == "PhonkSound" then v:Destroy() end end
    end, Color3.fromRGB(150, 10, 50))
end
setupPhonkTab(P.P11)

-----------------------------------------------------------
-- ⛩️ TAB 12: ALPHA EMPIRE
-----------------------------------------------------------
btn("ALPHA HISTORY 📜", P.P12, function() loadScript("https://pastefy.app/VlheRB4L/raw") end)
btn("JOIN EMPIRE ⛩️", P.P12, function() loadScript("https://pastefy.app/62LGo4kD/raw") end)
btn("ALPHA CASTLE 🏰", P.P12, function() loadScript("https://raw.githubusercontent.com/ahmadaayan400-creator/Castle-v3/main/CASTLE_OF_MAXU-4.lua") end)
btn("AMUSEMENT PARK 🎢", P.P12, function() loadScript("https://raw.githubusercontent.com/ahmadaayan400-creator/AMUSEMENT-PARK-/refs/heads/main/MAXU_AMUSEMENT_PARK-1.lua") end)
btn("POOKIE PARK 🎀🏞️", P.P12, function() loadScript("https://raw.githubusercontent.com/ahmadaayan400-creator/Pookie-park-/refs/heads/main/POOKIE_PARK.lua") end)
-----------------------------------------------------------
-- ENGINE LOOPS
-----------------------------------------------------------
RunService.Stepped:Connect(function()
    if Config.Spin and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        player.Character.HumanoidRootPart.CFrame *= CFrame.Angles(0, math.rad(30), 0)
    end
    if Config.AntiSit and player.Character and player.Character:FindFirstChildOfClass("Humanoid") then
        player.Character:FindFirstChildOfClass("Humanoid").Sit = false
    end
end)

RunService.Heartbeat:Connect(function()
    if Config.AntiVoid then
        local root = _G.getRoot()
        if root and root.Position.Y < -50 then
            root.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            root.CFrame = CFrame.new(root.Position.X, 45, root.Position.Z)
        end
    end
end)

UserInputService.JumpRequest:Connect(function()
    if Config.InfJump then
        local hum = _G.getHum()
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

_G.sendChatIntro()

