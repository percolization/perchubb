-- PERC.HUB — Tha Bronx 3 Edition [v4.5]
-- Made by Percolization
-- Discord: discord.gg/EaSnuqU3




local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Lighting         = game:GetService("Lighting")
local LocalPlayer      = Players.LocalPlayer
if not LocalPlayer then return end




local function tween(inst, props, t, style, dir)
    return TweenService:Create(inst, TweenInfo.new(t or 0.3, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
end
local function clamp(v, a, b) if v < a then return a end if v > b then return b end return v end




-- ── Teleport system ───────────────────────────────────────────────
local _tpRoot = nil
task.spawn(function()
    local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    _tpRoot = char:WaitForChild("HumanoidRootPart")
    RunService.PreSimulation:Connect(function()
        if _tpRoot and _tpRoot.Parent then _tpRoot.Anchored = false end
    end)
    RunService.PostSimulation:Connect(function()
        if _tpRoot and _tpRoot.Parent then _tpRoot.Anchored = true end
    end)
    LocalPlayer.CharacterAdded:Connect(function(c)
        _tpRoot = c:WaitForChild("HumanoidRootPart")
    end)
end)




local function noClipTp(destPos)
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    pcall(function() root.CFrame = CFrame.new(typeof(destPos) == "CFrame" and destPos.Position or destPos) end)
end




local Features = {
    Aimbot=false, SilentAim=false, TriggerBot=false, InfiniteAmmo=false,
    NoRecoil=false, RapidFire=false, Wallbang=false, ESPEnabled=false,
    BoxESP=false, NameESP=false, HealthESP=false, Tracers=false,
    Chams=false, FullBright=false, XRay=false, SpeedHack=false,
    InfiniteJump=false, FlyEnabled=false, NoClip=false, GodMode=false,
    AntiAFK=false, SpinBot=false, Rainbow=false, AutoClicker=false,
    AntiCheatBypass=false, RainbowTools=false, RGBTheme=false,
    WalkSpeedValue=16, HitboxSize=1,
}




-- ── Theme ─────────────────────────────────────────────────────────
local THEME = {
    accent       = Color3.fromRGB(140, 100, 255),
    accentBright = Color3.fromRGB(185, 150, 255),
    accentDim    = Color3.fromRGB(100, 70, 200),
    bg           = Color3.fromRGB(10, 8, 18),
    bgNav        = Color3.fromRGB(8, 6, 14),
    bgCard       = Color3.fromRGB(14, 10, 24),
    bgCardDark   = Color3.fromRGB(10, 7, 18),
    textPrimary  = Color3.fromRGB(235, 225, 255),
    textSecond   = Color3.fromRGB(155, 145, 185),
    textAccent   = Color3.fromRGB(185, 155, 255),
    navBtn       = Color3.fromRGB(12, 9, 22),
    navBtnActive = Color3.fromRGB(80, 44, 160),
    navStroke    = Color3.fromRGB(50, 34, 100),
    toggleOn     = Color3.fromRGB(140, 100, 255),
    toggleOff    = Color3.fromRGB(28, 22, 44),
    sliderFill   = Color3.fromRGB(140, 100, 255),
    sliderBg     = Color3.fromRGB(28, 22, 44),
    headerBg     = Color3.fromRGB(55, 24, 110),
    scrollBar    = Color3.fromRGB(140, 100, 255),
}




-- ── Device Detection & Auto-Scaling ───────────────────────────────
local DeviceType = "Desktop"
local ScaleFactor = 1.0

if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
    DeviceType = "Mobile"
    ScaleFactor = 0.75  -- 75% scale for mobile
elseif UserInputService.GamepadEnabled then
    DeviceType = "Console"
    ScaleFactor = 0.85  -- 85% scale for console
end

-- Base dimensions
local BASE_WIDTH = 800
local BASE_HEIGHT = 680

-- Scaled dimensions
local SCALED_WIDTH = math.floor(BASE_WIDTH * ScaleFactor)
local SCALED_HEIGHT = math.floor(BASE_HEIGHT * ScaleFactor)




-- ── Root GUI ──────────────────────────────────────────────────────
local gui = Instance.new("ScreenGui")
gui.Name           = "PercHub"
gui.ResetOnSpawn   = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.IgnoreGuiInset = true
gui.Parent         = LocalPlayer:WaitForChild("PlayerGui")




local blur = Instance.new("BlurEffect")
blur.Size = 14; blur.Enabled = false; blur.Parent = Lighting




-- ── Main Window ──────────────────────────────────────────────────
local Main = Instance.new("Frame")
Main.Name                   = "MainWindow"
Main.Size                   = UDim2.new(0, SCALED_WIDTH, 0, SCALED_HEIGHT)
Main.AnchorPoint            = Vector2.new(0.5, 0.5)
Main.Position               = UDim2.new(0.5, 0, 0.5, 0)
Main.BackgroundColor3       = THEME.bg
Main.BackgroundTransparency = 0.08
Main.BorderSizePixel        = 0
Main.ClipsDescendants       = true
Main.Active                 = true
Main.Draggable              = true
Main.ZIndex                 = 10
Main.Parent                 = gui




local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 14)
mainCorner.Parent       = Main




local mainStroke = Instance.new("UIStroke")
mainStroke.Thickness    = 1.5
mainStroke.Color        = THEME.accent
mainStroke.Transparency = 0.2
mainStroke.Parent       = Main




-- ── Mobile Close/Open UI ──────────────────────────────────────────
if DeviceType == "Mobile" then
    -- Close button (X) in top left
    local closeBtn = Instance.new("TextButton")
    closeBtn.Name = "CloseButton"
    closeBtn.Size = UDim2.new(0, 40, 0, 40)
    closeBtn.Position = UDim2.new(0, 8, 0, 8)
    closeBtn.BackgroundColor3 = Color3.fromRGB(20, 15, 30)
    closeBtn.BackgroundTransparency = 0.3
    closeBtn.BorderSizePixel = 0
    closeBtn.Text = "X"
    closeBtn.Font = Enum.Font.GothamBlack
    closeBtn.TextSize = 20
    closeBtn.TextColor3 = THEME.accent
    closeBtn.ZIndex = 100
    closeBtn.Parent = Main
    local closeBtnCorner = Instance.new("UICorner")
    closeBtnCorner.CornerRadius = UDim.new(0, 8)
    closeBtnCorner.Parent = closeBtn
    local closeBtnStroke = Instance.new("UIStroke")
    closeBtnStroke.Thickness = 1.5
    closeBtnStroke.Color = THEME.accent
    closeBtnStroke.Transparency = 0.4
    closeBtnStroke.Parent = closeBtn

    -- Minimized button (shows when closed)
    local openBtn = Instance.new("TextButton")
    openBtn.Name = "OpenButton"
    openBtn.Size = UDim2.new(0, 180, 0, 50)
    openBtn.Position = UDim2.new(0.5, -90, 0.5, -25)
    openBtn.BackgroundColor3 = Color3.fromRGB(20, 15, 35)
    openBtn.BackgroundTransparency = 0.15
    openBtn.BorderSizePixel = 0
    openBtn.Text = "PERC.HUB"
    openBtn.Font = Enum.Font.GothamBlack
    openBtn.TextSize = 22
    openBtn.TextColor3 = THEME.accent
    openBtn.ZIndex = 99
    openBtn.Visible = false
    openBtn.Parent = gui
    local openBtnCorner = Instance.new("UICorner")
    openBtnCorner.CornerRadius = UDim.new(0, 12)
    openBtnCorner.Parent = openBtn
    local openBtnStroke = Instance.new("UIStroke")
    openBtnStroke.Thickness = 2
    openBtnStroke.Color = THEME.accent
    openBtnStroke.Transparency = 0.3
    openBtnStroke.Parent = openBtn
    local openBtnGrad = Instance.new("UIGradient")
    openBtnGrad.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(140, 100, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(100, 70, 200))
    }
    openBtnGrad.Rotation = 45
    openBtnGrad.Parent = openBtn

    -- Close button click
    closeBtn.MouseButton1Click:Connect(function()
        Main.Visible = false
        openBtn.Visible = true
        blur.Enabled = false
        tween(openBtn, {Size = UDim2.new(0, 180, 0, 50)}, 0.3):Play()
    end)

    -- Open button click
    openBtn.MouseButton1Click:Connect(function()
        openBtn.Visible = false
        Main.Visible = true
        blur.Enabled = true
        tween(Main, {Size = UDim2.new(0, SCALED_WIDTH, 0, SCALED_HEIGHT)}, 0.3):Play()
    end)
end




local bgImage = Instance.new("ImageLabel")
bgImage.Size               = UDim2.new(1, 0, 1, 0)
bgImage.BackgroundTransparency = 1
bgImage.Image              = "rbxassetid://87549909709052"
bgImage.ImageTransparency  = 0.30
bgImage.ScaleType          = Enum.ScaleType.Crop
bgImage.ZIndex             = 11
bgImage.Parent             = Main




local bgOverlay = Instance.new("Frame")
bgOverlay.Size                   = UDim2.new(1, 0, 1, 0)
bgOverlay.BackgroundColor3       = THEME.bg
bgOverlay.BackgroundTransparency = 0.55
bgOverlay.BorderSizePixel        = 0
bgOverlay.ZIndex                 = 12
bgOverlay.Parent                 = Main




local headerStrip = Instance.new("Frame")
headerStrip.Size                   = UDim2.new(1, 0, 0, 52)
headerStrip.BackgroundColor3       = Color3.fromRGB(14, 6, 32)
headerStrip.BackgroundTransparency = 0.25
headerStrip.BorderSizePixel        = 0
headerStrip.ZIndex                 = 13
headerStrip.Parent                 = Main
local headerGrad = Instance.new("UIGradient")
headerGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(90, 50, 180)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 6, 32)),
})
headerGrad.Rotation = 90; headerGrad.Parent = headerStrip




local headerDiv = Instance.new("Frame")
headerDiv.Size             = UDim2.new(1, 0, 0, 1)
headerDiv.Position         = UDim2.new(0, 0, 0, 52)
headerDiv.BackgroundColor3 = THEME.accent
headerDiv.BackgroundTransparency = 0.5
headerDiv.BorderSizePixel  = 0
headerDiv.ZIndex           = 14
headerDiv.Parent           = Main




local Nav = Instance.new("Frame")
Nav.Size             = UDim2.new(0, 182, 1, -62)
Nav.Position         = UDim2.new(0, 8, 0, 56)
Nav.BackgroundColor3 = THEME.bgNav
Nav.BackgroundTransparency = 0.3
Nav.BorderSizePixel  = 0
Nav.ZIndex           = 14
Nav.Parent           = Main
local navCorner = Instance.new("UICorner"); navCorner.CornerRadius = UDim.new(0, 10); navCorner.Parent = Nav
local navStrokeInst = Instance.new("UIStroke")
navStrokeInst.Color = THEME.navStroke; navStrokeInst.Thickness = 1; navStrokeInst.Transparency = 0.5; navStrokeInst.Parent = Nav




local navDiv = Instance.new("Frame")
navDiv.Size             = UDim2.new(0, 1, 1, -62)
navDiv.Position         = UDim2.new(0, 198, 0, 56)
navDiv.BackgroundColor3 = THEME.accent
navDiv.BackgroundTransparency = 0.7
navDiv.BorderSizePixel  = 0
navDiv.ZIndex           = 14
navDiv.Parent           = Main




local Content = Instance.new("Frame")
Content.Size                = UDim2.new(1, -210, 1, -62)
Content.Position            = UDim2.new(0, 202, 0, 56)
Content.BackgroundTransparency = 1
Content.ClipsDescendants    = true
Content.ZIndex              = 14
Content.Parent              = Main




local titleLabel = Instance.new("TextLabel")
titleLabel.Size             = UDim2.new(0, 180, 0, 28)
titleLabel.Position         = UDim2.new(0, 14, 0, 6)
titleLabel.BackgroundTransparency = 1
titleLabel.Font             = Enum.Font.GothamBlack
titleLabel.TextSize         = 20
titleLabel.Text             = "PERC.HUB"
titleLabel.TextColor3       = THEME.accentBright
titleLabel.TextXAlignment   = Enum.TextXAlignment.Left
titleLabel.ZIndex           = 15
titleLabel.Parent           = Main




local titleDot = Instance.new("Frame")
titleDot.Size = UDim2.new(0,5,0,5); titleDot.Position = UDim2.new(0,110,0,17)
titleDot.BackgroundColor3 = THEME.accent; titleDot.BorderSizePixel = 0; titleDot.ZIndex = 15; titleDot.Parent = Main
Instance.new("UICorner",titleDot).CornerRadius = UDim.new(1,0)




local subtitleLabel = Instance.new("TextLabel")
subtitleLabel.Size             = UDim2.new(1, -24, 0, 14)
subtitleLabel.Position         = UDim2.new(0, 14, 0, 34)
subtitleLabel.BackgroundTransparency = 1
subtitleLabel.Font             = Enum.Font.Gotham
subtitleLabel.TextSize         = 10
subtitleLabel.Text             = "Tha Bronx 3  •  Percolization  •  discord.gg/EaSnuqU3  |  RightControl = Toggle"
subtitleLabel.TextColor3       = THEME.textSecond
subtitleLabel.TextXAlignment   = Enum.TextXAlignment.Left
subtitleLabel.ZIndex           = 15
subtitleLabel.Parent           = Main




local allTextLabels = {titleLabel, subtitleLabel}




-- ── User Info Panel ───────────────────────────────────────────────
local userInfoPanel = Instance.new("Frame")
userInfoPanel.Size                   = UDim2.new(0, 178, 0, 54)
userInfoPanel.Position               = UDim2.new(0, 8, 1, -62)
userInfoPanel.BackgroundColor3       = THEME.bgCardDark
userInfoPanel.BackgroundTransparency = 0.45
userInfoPanel.BorderSizePixel        = 0
userInfoPanel.ZIndex                 = 15
userInfoPanel.Parent                 = Main
Instance.new("UICorner", userInfoPanel).CornerRadius = UDim.new(0, 10)
local uiS = Instance.new("UIStroke"); uiS.Color = THEME.accentDim; uiS.Thickness = 1; uiS.Transparency = 0.5; uiS.Parent = userInfoPanel




local avatarImage = Instance.new("ImageLabel")
avatarImage.Size = UDim2.new(0,40,0,40); avatarImage.Position = UDim2.new(0,7,0.5,-20)
avatarImage.BackgroundTransparency = 1; avatarImage.ZIndex = 16; avatarImage.Parent = userInfoPanel
Instance.new("UICorner", avatarImage).CornerRadius = UDim.new(1,0)
local thumbContent = Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
avatarImage.Image = thumbContent




local usernameLabel = Instance.new("TextLabel")
usernameLabel.Size = UDim2.new(1,-56,0,18); usernameLabel.Position = UDim2.new(0,52,0,9)
usernameLabel.BackgroundTransparency = 1; usernameLabel.Font = Enum.Font.GothamBold; usernameLabel.TextSize = 12
usernameLabel.Text = LocalPlayer.Name; usernameLabel.TextColor3 = THEME.textPrimary
usernameLabel.TextXAlignment = Enum.TextXAlignment.Left; usernameLabel.TextTruncate = Enum.TextTruncate.AtEnd
usernameLabel.ZIndex = 16; usernameLabel.Parent = userInfoPanel
table.insert(allTextLabels, usernameLabel)




local displayNameLabel = Instance.new("TextLabel")
displayNameLabel.Size = UDim2.new(1,-56,0,14); displayNameLabel.Position = UDim2.new(0,52,0,29)
displayNameLabel.BackgroundTransparency = 1; displayNameLabel.Font = Enum.Font.Gotham; displayNameLabel.TextSize = 10
displayNameLabel.Text = "@"..LocalPlayer.DisplayName; displayNameLabel.TextColor3 = THEME.textSecond
displayNameLabel.TextXAlignment = Enum.TextXAlignment.Left; displayNameLabel.TextTruncate = Enum.TextTruncate.AtEnd
displayNameLabel.ZIndex = 16; displayNameLabel.Parent = userInfoPanel
table.insert(allTextLabels, displayNameLabel)




local statusDot = Instance.new("Frame")
statusDot.Size = UDim2.new(0,10,0,10); statusDot.Position = UDim2.new(1,-4,1,-4)
statusDot.BackgroundColor3 = Color3.fromRGB(80,220,130); statusDot.BorderSizePixel = 0; statusDot.ZIndex = 17; statusDot.Parent = avatarImage
Instance.new("UICorner",statusDot).CornerRadius = UDim.new(1,0)
local sdS = Instance.new("UIStroke"); sdS.Color = THEME.bgCardDark; sdS.Thickness = 2; sdS.Parent = statusDot




-- ── Intro ─────────────────────────────────────────────────────────
local intro = Instance.new("Frame")
intro.Name = "Intro"; intro.Size = UDim2.new(1,0,1,0); intro.BackgroundColor3 = Color3.fromRGB(5,3,10)
intro.BorderSizePixel = 0; intro.ZIndex = 100; intro.Parent = gui
local introGrad = Instance.new("UIGradient")
introGrad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(12,6,28)),ColorSequenceKeypoint.new(1,Color3.fromRGB(4,2,10))})
introGrad.Rotation = 45; introGrad.Parent = intro




local introPillBg = Instance.new("Frame")
introPillBg.Size = UDim2.new(0,86,0,86); introPillBg.Position = UDim2.new(0.5,-43,0.42,-52)
introPillBg.BackgroundColor3 = THEME.accent; introPillBg.BorderSizePixel = 0; introPillBg.ZIndex = 101; introPillBg.Parent = intro
Instance.new("UICorner",introPillBg).CornerRadius = UDim.new(0,18)




local introGlowRing = Instance.new("Frame")
introGlowRing.Size = UDim2.new(0,120,0,120); introGlowRing.Position = UDim2.new(0.5,-60,0.42,-68)
introGlowRing.BackgroundTransparency = 1; introGlowRing.BorderSizePixel = 0; introGlowRing.ZIndex = 100; introGlowRing.Parent = intro
Instance.new("UICorner",introGlowRing).CornerRadius = UDim.new(1,0)
local igrS = Instance.new("UIStroke"); igrS.Color = THEME.accent; igrS.Thickness = 2.5; igrS.Parent = introGlowRing




local introPillLabel = Instance.new("TextLabel")
introPillLabel.Size = UDim2.new(1,0,1,0); introPillLabel.BackgroundTransparency = 1
introPillLabel.Font = Enum.Font.GothamBlack; introPillLabel.TextSize = 46; introPillLabel.Text = "P"
introPillLabel.TextColor3 = Color3.fromRGB(255,255,255); introPillLabel.ZIndex = 102; introPillLabel.Parent = introPillBg




local introLabel = Instance.new("TextLabel")
introLabel.Size = UDim2.new(1,0,0,56); introLabel.Position = UDim2.new(0,0,0.42,46)
introLabel.BackgroundTransparency = 1; introLabel.Font = Enum.Font.GothamBlack; introLabel.TextScaled = true
introLabel.Text = "PERC.HUB"; introLabel.TextColor3 = THEME.accentBright; introLabel.ZIndex = 101; introLabel.Parent = intro




local introSub = Instance.new("TextLabel")
introSub.Size = UDim2.new(1,0,0,26); introSub.Position = UDim2.new(0,0,0.42,110)
introSub.BackgroundTransparency = 1; introSub.Font = Enum.Font.GothamBold; introSub.TextSize = 13
introSub.Text = "Tha Bronx 3  •  Initializing..."; introSub.TextColor3 = THEME.textAccent; introSub.ZIndex = 101; introSub.Parent = intro




local introSound = Instance.new("Sound")
introSound.SoundId = "rbxassetid://128040436953237"; introSound.Volume = 0.7
introSound.RollOffMaxDistance = 0; introSound.Looped = false; introSound.Parent = intro
pcall(function() introSound:Play() end)




local dotStates = {"Initializing.","Initializing..","Initializing...","Ready!"}
local dotIdx = 0
task.spawn(function()
    while intro and intro.Parent do
        dotIdx = (dotIdx%#dotStates)+1
        if introSub and introSub.Parent then introSub.Text = "Tha Bronx 3  •  "..dotStates[dotIdx] end
        task.wait(0.5)
    end
end)
local introConn = RunService.RenderStepped:Connect(function()
    igrS.Color = Color3.fromHSV(0.75+math.sin(tick()*0.6)*0.06,0.88,0.92+math.sin(tick()*3)*0.08)
    if introPillBg and introPillBg.Parent then
        local pulse = 0.92+math.sin(tick()*2.2)*0.08
        introPillBg.BackgroundColor3 = Color3.fromRGB(math.floor(140*pulse),math.floor(100*pulse),math.floor(255*pulse))
    end
end)
task.delay(5.0,function()
    tween(intro,{BackgroundTransparency=1},1.0):Play()
    pcall(function() tween(introSound,{Volume=0},1.0):Play() end)
    task.wait(1.05); introConn:Disconnect()
    pcall(function() introSound:Stop() end); intro:Destroy()
end)




-- ── Notification ──────────────────────────────────────────────────
local function Notify(msg)
    local notif = Instance.new("Frame")
    notif.Size = UDim2.new(0,340,0,50); notif.Position = UDim2.new(1,-360,0,20)
    notif.BackgroundColor3 = Color3.fromRGB(10,7,18); notif.BorderSizePixel = 0; notif.ZIndex = 50; notif.Parent = gui
    local ns = Instance.new("UIStroke"); ns.Color = THEME.accent; ns.Thickness = 1.5; ns.Transparency = 0.2; ns.Parent = notif
    Instance.new("UICorner",notif).CornerRadius = UDim.new(0,10)
    local nGrad = Instance.new("UIGradient")
    nGrad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(28,16,50)),ColorSequenceKeypoint.new(1,Color3.fromRGB(10,7,18))})
    nGrad.Rotation = 90; nGrad.Parent = notif
    local nAccent = Instance.new("Frame")
    nAccent.Size = UDim2.new(0,3,1,-14); nAccent.Position = UDim2.new(0,8,0,7)
    nAccent.BackgroundColor3 = THEME.accent; nAccent.BorderSizePixel = 0; nAccent.ZIndex = 51; nAccent.Parent = notif
    Instance.new("UICorner",nAccent).CornerRadius = UDim.new(1,0)
    local txt = Instance.new("TextLabel")
    txt.Size = UDim2.new(1,-24,1,-10); txt.Position = UDim2.new(0,18,0,5)
    txt.BackgroundTransparency = 1; txt.Font = Enum.Font.GothamBold; txt.TextSize = 12
    txt.Text = msg; txt.TextColor3 = THEME.textPrimary
    txt.TextXAlignment = Enum.TextXAlignment.Left; txt.TextWrapped = true; txt.ZIndex = 51; txt.Parent = notif
    table.insert(allTextLabels, txt)
    tween(notif,{Position=UDim2.new(1,-360,0,38)},0.32,Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
    task.delay(2.8,function()
        tween(notif,{Position=UDim2.new(1,-360,0,10)},0.28):Play()
        task.wait(0.35); notif:Destroy()
    end)
end




-- ── Pages ─────────────────────────────────────────────────────────
local pageNames  = {"Player","Combat","Visuals","Teleports","ThaBronx3","Victims","Misc","Settings","Credits"}
local pageFrames = {}
local navButtons = {}
local navIcons   = {Player="⚡",Combat="🎯",Visuals="👁",Teleports="✈",ThaBronx3="🏙",Victims="💀",Misc="⚙",Settings="🔧",Credits="★"}




local function makeNavButton(name, yPos)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-12,0,38); b.Position = UDim2.new(0,6,0,yPos)
    b.BackgroundColor3 = THEME.navBtn; b.BackgroundTransparency = 0.3
    b.BorderSizePixel = 0; b.Font = Enum.Font.GothamBold; b.TextColor3 = THEME.textSecond
    b.TextSize = 12; b.Text = "  "..(navIcons[name] or "•").."  "..name
    b.TextXAlignment = Enum.TextXAlignment.Left; b.ZIndex = 15; b.Parent = Nav
    Instance.new("UICorner",b).CornerRadius = UDim.new(0,8)
    local gs = Instance.new("UIStroke"); gs.Color = THEME.navStroke; gs.Thickness = 1; gs.Transparency = 0.7; gs.Parent = b
    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(0,3,0.65,0); bar.AnchorPoint = Vector2.new(0,0.5); bar.Position = UDim2.new(0,0,0.5,0)
    bar.BackgroundColor3 = THEME.accent; bar.BackgroundTransparency = 1; bar.BorderSizePixel = 0; bar.ZIndex = 16; bar.Parent = b
    Instance.new("UICorner",bar).CornerRadius = UDim.new(1,0)
    table.insert(allTextLabels, b)
    b.MouseEnter:Connect(function()
        if _G.PercHubActiveNav ~= b then tween(b,{BackgroundColor3=Color3.fromRGB(32,24,60),TextColor3=THEME.textPrimary},0.15):Play() end
    end)
    b.MouseLeave:Connect(function()
        if _G.PercHubActiveNav ~= b then tween(b,{BackgroundColor3=THEME.navBtn,TextColor3=THEME.textSecond},0.15):Play() end
    end)
    return b, bar
end




for i, name in ipairs(pageNames) do
    local nb, bar = makeNavButton(name, 6+(i-1)*44)
    navButtons[name] = {btn=nb,bar=bar}
    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1,0,1,0); page.BackgroundTransparency = 1; page.BorderSizePixel = 0
    page.ScrollBarThickness = 4; page.ScrollBarImageColor3 = THEME.scrollBar
    page.CanvasSize = UDim2.new(0,0,0,1800); page.Visible = false; page.ZIndex = 15; page.Parent = Content
    pageFrames[name] = page
    nb.MouseButton1Click:Connect(function()
        for _,v in pairs(pageFrames) do v.Visible=false end
        for _,nb2 in pairs(navButtons) do
            tween(nb2.btn,{BackgroundColor3=THEME.navBtn,TextColor3=THEME.textSecond},0.12):Play()
            tween(nb2.bar,{BackgroundTransparency=1},0.12):Play()
        end
        page.Visible=true; _G.PercHubActiveNav=nb
        tween(nb,{BackgroundColor3=THEME.navBtnActive,TextColor3=THEME.textPrimary},0.12):Play()
        tween(bar,{BackgroundTransparency=0},0.12):Play()
    end)
end
pageFrames["Player"].Visible=true
navButtons["Player"].btn.BackgroundColor3=THEME.navBtnActive
navButtons["Player"].btn.TextColor3=THEME.textPrimary
navButtons["Player"].bar.BackgroundTransparency=0
_G.PercHubActiveNav=navButtons["Player"].btn




-- ── Helpers ───────────────────────────────────────────────────────
local function makeSectionHeader(parent,text,yPos)
    local wrap=Instance.new("Frame")
    wrap.Size=UDim2.new(1,-8,0,24); wrap.Position=UDim2.new(0,4,0,yPos)
    wrap.BackgroundColor3=THEME.headerBg; wrap.BackgroundTransparency=0.5
    wrap.BorderSizePixel=0; wrap.ZIndex=16; wrap.Parent=parent
    Instance.new("UICorner",wrap).CornerRadius=UDim.new(0,6)
    local ws=Instance.new("UIStroke"); ws.Color=THEME.accent; ws.Thickness=1; ws.Transparency=0.65; ws.Parent=wrap
    local hdr=Instance.new("TextLabel")
    hdr.Size=UDim2.new(1,-8,1,0); hdr.Position=UDim2.new(0,8,0,0)
    hdr.BackgroundTransparency=1; hdr.Font=Enum.Font.GothamBlack; hdr.TextSize=11
    hdr.Text=string.upper(text); hdr.TextColor3=THEME.textAccent
    hdr.TextXAlignment=Enum.TextXAlignment.Left; hdr.ZIndex=17; hdr.Parent=wrap
    table.insert(allTextLabels,hdr)
    return wrap
end




local function makeToggle(parent,labelText,yPos,defaultOn,callback)
    local row=Instance.new("TextButton")
    row.Size=UDim2.new(1,0,0,38)
    row.Position=UDim2.new(0,0,0,yPos)
    row.BackgroundColor3=THEME.bgCard
    row.BackgroundTransparency=0.55
    row.BorderSizePixel=0; row.Text=""; row.AutoButtonColor=false; row.ZIndex=16; row.Parent=parent
    Instance.new("UICorner",row).CornerRadius=UDim.new(0,8)
    local rs=Instance.new("UIStroke"); rs.Color=Color3.fromRGB(60,44,90); rs.Thickness=1; rs.Transparency=0.7; rs.Parent=row
    local lbl=Instance.new("TextLabel")
    lbl.Size=UDim2.new(1,-60,1,0); lbl.Position=UDim2.new(0,10,0,0)
    lbl.BackgroundTransparency=1; lbl.Font=Enum.Font.GothamBold; lbl.TextSize=12
    lbl.Text=labelText; lbl.TextColor3=THEME.textPrimary
    lbl.TextXAlignment=Enum.TextXAlignment.Left; lbl.ZIndex=17; lbl.Parent=row
    table.insert(allTextLabels,lbl)
    local track=Instance.new("Frame")
    track.Size=UDim2.new(0,38,0,20); track.Position=UDim2.new(1,-46,0.5,-10)
    track.BackgroundColor3=defaultOn and THEME.toggleOn or THEME.toggleOff
    track.BorderSizePixel=0; track.ZIndex=17; track.Parent=row
    Instance.new("UICorner",track).CornerRadius=UDim.new(1,0)
    local thumb=Instance.new("Frame")
    thumb.Size=UDim2.new(0,14,0,14)
    thumb.Position=defaultOn and UDim2.new(1,-17,0.5,-7) or UDim2.new(0,3,0.5,-7)
    thumb.BackgroundColor3=Color3.fromRGB(245,240,255); thumb.BorderSizePixel=0; thumb.ZIndex=18; thumb.Parent=track
    Instance.new("UICorner",thumb).CornerRadius=UDim.new(1,0)
    local on=defaultOn or false
    row.MouseEnter:Connect(function() tween(row,{BackgroundTransparency=0.38},0.12):Play() end)
    row.MouseLeave:Connect(function() tween(row,{BackgroundTransparency=0.55},0.12):Play() end)
    row.MouseButton1Click:Connect(function()
        on=not on
        tween(track,{BackgroundColor3=on and THEME.toggleOn or THEME.toggleOff},0.18):Play()
        tween(thumb,{Position=on and UDim2.new(1,-17,0.5,-7) or UDim2.new(0,3,0.5,-7)},0.18,Enum.EasingStyle.Quint):Play()
        if callback then callback(on) end
    end)
    return {frame=row,getState=function() return on end,btn=row}
end




local function makeSlider(parent,labelText,min,max,default,yPos,callback)
    local wrap=Instance.new("Frame")
    wrap.Size=UDim2.new(1,0,0,52); wrap.Position=UDim2.new(0,0,0,yPos)
    wrap.BackgroundColor3=THEME.bgCard; wrap.BackgroundTransparency=0.55
    wrap.BorderSizePixel=0; wrap.ZIndex=16; wrap.Parent=parent
    Instance.new("UICorner",wrap).CornerRadius=UDim.new(0,8)
    local lbl=Instance.new("TextLabel")
    lbl.Size=UDim2.new(1,-10,0,20); lbl.Position=UDim2.new(0,10,0,4)
    lbl.BackgroundTransparency=1; lbl.Font=Enum.Font.GothamBold; lbl.TextSize=12
    lbl.Text=labelText.." : "..tostring(default); lbl.TextColor3=THEME.textPrimary
    lbl.TextXAlignment=Enum.TextXAlignment.Left; lbl.ZIndex=17; lbl.Parent=wrap
    table.insert(allTextLabels,lbl)
    local barBg=Instance.new("Frame")
    barBg.Size=UDim2.new(1,-16,0,7); barBg.Position=UDim2.new(0,8,0,34)
    barBg.BackgroundColor3=THEME.sliderBg; barBg.BorderSizePixel=0; barBg.ZIndex=17; barBg.Parent=wrap
    Instance.new("UICorner",barBg).CornerRadius=UDim.new(1,0)
    local fill=Instance.new("Frame")
    local pct=(default-min)/(max-min)
    fill.Size=UDim2.new(pct,0,1,0); fill.BackgroundColor3=THEME.sliderFill
    fill.BorderSizePixel=0; fill.ZIndex=18; fill.Parent=barBg
    Instance.new("UICorner",fill).CornerRadius=UDim.new(1,0)
    local thumb=Instance.new("Frame")
    thumb.Size=UDim2.new(0,14,0,14); thumb.AnchorPoint=Vector2.new(0.5,0.5)
    thumb.Position=UDim2.new(pct,0,0.5,0); thumb.BackgroundColor3=THEME.textPrimary
    thumb.BorderSizePixel=0; thumb.ZIndex=19; thumb.Parent=barBg
    Instance.new("UICorner",thumb).CornerRadius=UDim.new(1,0)
    local currentVal=default; local dragging=false
    local function setFromX(x)
        local pos=(x-barBg.AbsolutePosition.X)/barBg.AbsoluteSize.X
        pos=clamp(pos,0,1)
        tween(fill,{Size=UDim2.new(pos,0,1,0)},0.1):Play()
        tween(thumb,{Position=UDim2.new(pos,0,0.5,0)},0.1):Play()
        local val=math.floor(min+(max-min)*pos)
        lbl.Text=labelText.." : "..val; currentVal=val
        if callback then callback(val) end
    end
    barBg.InputBegan:Connect(function(inp)
        if inp.UserInputType==Enum.UserInputType.MouseButton1 then setFromX(inp.Position.X); dragging=true end
    end)
    UserInputService.InputChanged:Connect(function(inp)
        if dragging and inp.UserInputType==Enum.UserInputType.MouseMovement then setFromX(inp.Position.X) end
    end)
    UserInputService.InputEnded:Connect(function(inp)
        if inp.UserInputType==Enum.UserInputType.MouseButton1 then dragging=false end
    end)
    return {
        frame=wrap,getValue=function() return currentVal end,
        setValue=function(v)
            v=clamp(v,min,max); local pos=(v-min)/(max-min)
            fill.Size=UDim2.new(pos,0,1,0); thumb.Position=UDim2.new(pos,0,0.5,0)
            lbl.Text=labelText.." : "..math.floor(v); currentVal=v
        end
    }
end




local function makeActionBtn(parent,text,xPos,yPos,w,color,callback)
    local b=Instance.new("TextButton")
    b.Size=UDim2.new(0,w,0,30); b.Position=UDim2.new(0,xPos,0,yPos)
    b.BackgroundColor3=color; b.BorderSizePixel=0
    b.Font=Enum.Font.GothamBlack; b.TextSize=11
    b.TextColor3=THEME.textPrimary; b.Text=text; b.AutoButtonColor=false; b.ZIndex=16; b.Parent=parent
    Instance.new("UICorner",b).CornerRadius=UDim.new(0,7)
    table.insert(allTextLabels,b)
    b.MouseEnter:Connect(function()
        tween(b,{BackgroundColor3=Color3.new(math.min(color.R+0.12,1),math.min(color.G+0.12,1),math.min(color.B+0.12,1))},0.12):Play()
    end)
    b.MouseLeave:Connect(function() tween(b,{BackgroundColor3=color},0.12):Play() end)
    b.MouseButton1Click:Connect(callback)
    return b
end




local function makeRow(parent,yPos)
    local f=Instance.new("Frame"); f.Size=UDim2.new(1,0,0,30); f.Position=UDim2.new(0,0,0,yPos)
    f.BackgroundTransparency=1; f.ZIndex=16; f.Parent=parent; return f
end




-- ============================================================
-- PAGE: PLAYER
-- ============================================================
do
    local page=pageFrames["Player"]; local y=6
    makeSectionHeader(page,"Movement",y); y=y+30
    Features.WalkSpeedValue=16
    local walkSlider=makeSlider(page,"Walk Speed",16,300,16,y,function(v)
        Features.WalkSpeedValue=v
        if Features.SpeedHack then
            local char=LocalPlayer.Character; local hum=char and char:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed=v end
        end
    end); y=y+58
    makeSlider(page,"Jump Power",30,300,50,y,function(v)
        local char=LocalPlayer.Character; local hum=char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.JumpPower=v end
    end); y=y+58
    makeToggle(page,"Speed Hack",y,false,function(v)
        Features.SpeedHack=v
        local char=LocalPlayer.Character; local hum=char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed=v and Features.WalkSpeedValue or 16 end
        Notify("Speed Hack "..(v and ("Enabled — "..Features.WalkSpeedValue.." st/s") or "Disabled"))
    end); y=y+42
    RunService.Heartbeat:Connect(function()
        if Features.SpeedHack then
            local char=LocalPlayer.Character; local hum=char and char:FindFirstChildOfClass("Humanoid")
            if hum and hum.WalkSpeed~=Features.WalkSpeedValue then hum.WalkSpeed=Features.WalkSpeedValue end
        end
    end)
    makeToggle(page,"Infinite Jump",y,false,function(v) Features.InfiniteJump=v end); y=y+42
    makeToggle(page,"NoClip",y,false,function(v) Features.NoClip=v; Notify("NoClip "..(v and "Enabled" or "Disabled")) end); y=y+42
    y=y+10; makeSectionHeader(page,"Flight",y); y=y+30
    local flySlider=makeSlider(page,"Fly Speed",20,300,60,y); y=y+58
    local BV,BG
    makeToggle(page,"Fly",y,false,function(v)
        Features.FlyEnabled=v
        local char=LocalPlayer.Character; if not char then return end
        local root=char:FindFirstChild("HumanoidRootPart"); if not root then return end
        if v then
            BV=Instance.new("BodyVelocity",root); BV.MaxForce=Vector3.new(9e9,9e9,9e9)
            BG=Instance.new("BodyGyro",root); BG.MaxTorque=Vector3.new(9e9,9e9,9e9)
            Notify("Flight Enabled")
        else
            if BV then BV:Destroy(); BV=nil end; if BG then BG:Destroy(); BG=nil end
            Notify("Flight Disabled")
        end
    end); y=y+42
    y=y+10; makeSectionHeader(page,"Player Modifications",y); y=y+30
    makeToggle(page,"God Mode",y,false,function(v) Features.GodMode=v; Notify("God Mode "..(v and "Enabled" or "Disabled")) end); y=y+42
    makeToggle(page,"Anti AFK",y,false,function(v)
        Features.AntiAFK=v
        if v then LocalPlayer.Idled:Connect(function()
            if Features.AntiAFK then
                local vjs=game:GetService("VirtualUser")
                vjs:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
                task.wait(0.1); vjs:Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
            end
        end) end
        Notify("Anti-AFK "..(v and "Enabled" or "Disabled"))
    end); y=y+42
    RunService:BindToRenderStep("PercHubFly",Enum.RenderPriority.Camera.Value+1,function()
        if Features.FlyEnabled and BV and BG then
            local cam=workspace.CurrentCamera; BG.CFrame=cam.CFrame
            BV.Velocity=cam.CFrame.LookVector*flySlider.getValue()
        end
    end)
    RunService.Stepped:Connect(function()
        if Features.NoClip then
            local char=LocalPlayer.Character
            if char then for _,p in pairs(char:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide=false end
            end end
        end
    end)
    UserInputService.JumpRequest:Connect(function()
        if Features.InfiniteJump then
            local char=LocalPlayer.Character
            if char then local hum=char:FindFirstChildOfClass("Humanoid")
                if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
            end
        end
    end)
end




-- ============================================================
-- PAGE: COMBAT
-- ============================================================
do
    local page=pageFrames["Combat"]; local y=6
    local aimbotActive=false; local silentAimActive=false
    local aimbotFOV=120; local aimbotSmooth=5
    local aimbotConn=nil; local aimbotTarget=nil




    local function getAimbotTarget()
        local cam=workspace.CurrentCamera
        local screenCenter=Vector2.new(cam.ViewportSize.X/2,cam.ViewportSize.Y/2)
        local best,bestDist=nil,math.huge
        for _,p in ipairs(Players:GetPlayers()) do
            if p~=LocalPlayer and p.Character then
                local pc=p.Character; local hum=pc:FindFirstChildOfClass("Humanoid")
                local head=pc:FindFirstChild("Head") or pc:FindFirstChild("HumanoidRootPart")
                if head and hum and hum.Health>0 then
                    local screenPos,onScreen=cam:WorldToViewportPoint(head.Position)
                    if onScreen then
                        local dist=(Vector2.new(screenPos.X,screenPos.Y)-screenCenter).Magnitude
                        if dist<aimbotFOV and dist<bestDist then bestDist=dist; best=p end
                    end
                end
            end
        end
        return best
    end




    local fovFrame=nil
    local fovConn=nil
    local function updateFOVCircle(show)
        if fovConn then fovConn:Disconnect(); fovConn=nil end
        if fovFrame and fovFrame.Parent then fovFrame:Destroy(); fovFrame=nil end
        if not show then return end
        fovFrame=Instance.new("Frame")
        fovFrame.Size=UDim2.new(0,aimbotFOV*2,0,aimbotFOV*2)
        fovFrame.AnchorPoint=Vector2.new(0.5,0.5)
        fovFrame.BackgroundTransparency=1; fovFrame.BorderSizePixel=0; fovFrame.ZIndex=40; fovFrame.Parent=gui
        Instance.new("UICorner",fovFrame).CornerRadius=UDim.new(1,0)
        local fs=Instance.new("UIStroke"); fs.Color=THEME.accentBright; fs.Thickness=1.8; fs.Transparency=0.3; fs.Parent=fovFrame
        fovConn=RunService.RenderStepped:Connect(function()
            if not fovFrame or not fovFrame.Parent then return end
            local mouse=UserInputService:GetMouseLocation()
            fovFrame.Position=UDim2.new(0,mouse.X,0,mouse.Y)
            fovFrame.Size=UDim2.new(0,aimbotFOV*2,0,aimbotFOV*2)
        end)
    end




    local function startAimbot()
        if aimbotConn then aimbotConn:Disconnect() end
        aimbotConn=RunService.RenderStepped:Connect(function()
            if not aimbotActive then return end
            local cam=workspace.CurrentCamera
            aimbotTarget=getAimbotTarget()
            if not aimbotTarget or not aimbotTarget.Character then return end
            local head=aimbotTarget.Character:FindFirstChild("Head") or aimbotTarget.Character:FindFirstChild("HumanoidRootPart")
            if not head then return end
            cam.CFrame=cam.CFrame:Lerp(CFrame.lookAt(cam.CFrame.Position,head.Position),1/math.max(1,aimbotSmooth))
        end)
    end




    makeSectionHeader(page,"Aimbot Features",y); y=y+30
    makeSlider(page,"FOV Radius",10,400,120,y,function(v) aimbotFOV=v end); y=y+58
    makeSlider(page,"Smoothness (1=instant, 20=slow)",1,20,5,y,function(v) aimbotSmooth=v end); y=y+58
    makeToggle(page,"Aimbot (locks to nearest in FOV)",y,false,function(v)
        aimbotActive=v; Features.Aimbot=v
        if v then startAimbot(); updateFOVCircle(true); Notify("Aimbot Enabled")
        else if aimbotConn then aimbotConn:Disconnect(); aimbotConn=nil end; updateFOVCircle(false); aimbotTarget=nil; Notify("Aimbot Disabled") end
    end); y=y+42
    makeToggle(page,"Show FOV Circle (follows cursor)",y,false,function(v) updateFOVCircle(v) end); y=y+42
    makeToggle(page,"Silent Aim (bullet goes to head)",y,false,function(v)
        silentAimActive=v; Features.SilentAim=v
        if v then
            if not _G.percSilentConn then
                _G.percSilentConn=UserInputService.InputBegan:Connect(function(inp,gp)
                    if gp then return end
                    if inp.UserInputType==Enum.UserInputType.MouseButton1 and silentAimActive then
                        local target=getAimbotTarget()
                        if target and target.Character then
                            local head=target.Character:FindFirstChild("Head") or target.Character:FindFirstChild("HumanoidRootPart")
                            if head then
                                local cam=workspace.CurrentCamera; local origCF=cam.CFrame
                                cam.CFrame=CFrame.lookAt(origCF.Position,head.Position)
                                task.wait(0.05); if not aimbotActive then cam.CFrame=origCF end
                            end
                        end
                    end
                end)
            end
            Notify("Silent Aim Enabled")
        else
            if _G.percSilentConn then _G.percSilentConn:Disconnect(); _G.percSilentConn=nil end
            Notify("Silent Aim Disabled")
        end
    end); y=y+42
    makeToggle(page,"Trigger Bot (auto-click on target)",y,false,function(v)
        Features.TriggerBot=v
        if v then
            if not _G.percTriggerConn then
                _G.percTriggerConn=RunService.Heartbeat:Connect(function()
                    if not Features.TriggerBot then _G.percTriggerConn:Disconnect(); _G.percTriggerConn=nil; return end
                    if getAimbotTarget() then
                        pcall(function()
                            local vim=game:GetService("VirtualInputManager")
                            vim:SendMouseButtonEvent(0,0,0,true,game,1); task.wait(0.05)
                            vim:SendMouseButtonEvent(0,0,0,false,game,1)
                        end)
                    end
                end)
            end
            Notify("Trigger Bot Enabled")
        else
            if _G.percTriggerConn then _G.percTriggerConn:Disconnect(); _G.percTriggerConn=nil end
            Notify("Trigger Bot Disabled")
        end
    end); y=y+42
    y=y+10; makeSectionHeader(page,"Weapon Modifications",y); y=y+30
    makeToggle(page,"Infinite Ammo",y,false,function(v)
        Features.InfiniteAmmo=v; Notify("Infinite Ammo "..(v and "Enabled" or "Disabled"))
        if v then
            if not _G.percHubAmmoConn then
                _G.percHubAmmoConn=RunService.Heartbeat:Connect(function()
                    if not Features.InfiniteAmmo then _G.percHubAmmoConn:Disconnect(); _G.percHubAmmoConn=nil; return end
                    local function refillTool(tool)
                        for _,v2 in ipairs(tool:GetDescendants()) do
                            if v2:IsA("NumberValue") or v2:IsA("IntValue") then
                                local n=v2.Name:lower()
                                if n:find("ammo") or n:find("clip") or n:find("mag") or n:find("bullets") then
                                    if v2.Value<100 then v2.Value=999 end
                                end
                            end
                        end
                        for _,d in ipairs(tool:GetDescendants()) do
                            if d:IsA("RemoteEvent") and d.Name=="ChangeMagAndAmmo" then
                                pcall(function() d:FireServer(999,999) end)
                            end
                        end
                    end
                    local char=LocalPlayer.Character
                    if char then for _,tool in ipairs(char:GetChildren()) do if tool:IsA("Tool") then refillTool(tool) end end end
                    for _,tool in ipairs(LocalPlayer.Backpack:GetChildren()) do if tool:IsA("Tool") then refillTool(tool) end end
                end)
            end
        else
            if _G.percHubAmmoConn then _G.percHubAmmoConn:Disconnect(); _G.percHubAmmoConn=nil end
        end
    end); y=y+42
    makeToggle(page,"No Recoil",y,false,function(v) Features.NoRecoil=v; Notify("No Recoil "..(v and "Enabled" or "Disabled")) end); y=y+42
    makeToggle(page,"Rapid Fire",y,false,function(v) Features.RapidFire=v; Notify("Rapid Fire "..(v and "Enabled" or "Disabled")) end); y=y+42
    makeSlider(page,"Hitbox Size",1,50,1,y,function(v) Features.HitboxSize=v end); y=y+58
end




-- ============================================================
-- PAGE: VISUALS
-- ============================================================
do
    local page=pageFrames["Visuals"]; local y=6
    makeSectionHeader(page,"ESP Features",y); y=y+30
    makeToggle(page,"ESP Master",y,false,function(v) Features.ESPEnabled=v end); y=y+42
    makeToggle(page,"Box ESP",y,false,function(v) Features.BoxESP=v end); y=y+42
    makeToggle(page,"Name ESP",y,false,function(v) Features.NameESP=v end); y=y+42
    makeToggle(page,"Health ESP",y,false,function(v) Features.HealthESP=v end); y=y+42
    makeToggle(page,"Tracers",y,false,function(v) Features.Tracers=v end); y=y+42
    makeToggle(page,"Chams",y,false,function(v) Features.Chams=v end); y=y+42
    y=y+10; makeSectionHeader(page,"Visual Modifications",y); y=y+30
    makeToggle(page,"Full Bright",y,false,function(v)
        Features.FullBright=v
        if v then Lighting.Brightness=2; Lighting.ClockTime=14; Lighting.FogEnd=100000; Lighting.GlobalShadows=false
        else Lighting.Brightness=1; Lighting.FogEnd=10000; Lighting.GlobalShadows=true end
        Notify("Full Bright "..(v and "Enabled" or "Disabled"))
    end); y=y+42
    makeToggle(page,"Spin Bot",y,false,function(v) Features.SpinBot=v end); y=y+42
    makeToggle(page,"Rainbow Character",y,false,function(v) Features.Rainbow=v end); y=y+42
    makeSlider(page,"FOV Changer",70,120,70,y,function(v) workspace.CurrentCamera.FieldOfView=v end); y=y+58
    RunService.RenderStepped:Connect(function()
        if Features.SpinBot then
            local char=LocalPlayer.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                char.HumanoidRootPart.CFrame=char.HumanoidRootPart.CFrame*CFrame.fromEulerAnglesXYZ(0,0.15,0)
            end
        end
        if Features.Rainbow then
            local hue=(tick()%5)/5; local char=LocalPlayer.Character
            if char then for _,p in pairs(char:GetDescendants()) do
                if p:IsA("BasePart") and p.Name~="HumanoidRootPart" then
                    pcall(function() p.Color=Color3.fromHSV(hue,1,1) end)
                end
            end end
        end
    end)
end




-- ============================================================
-- PAGE: TELEPORTS
-- ============================================================
do
    local page=pageFrames["Teleports"]
    local TB3_LOCS={
        {name="Spawn",pos=Vector3.new(-149,285,-1210)},{name="Tha Shop",pos=Vector3.new(-1520,280,-987)},
        {name="Ice Fruit Sell",pos=Vector3.new(-68,292,-321)},{name="Pawn Shop",pos=Vector3.new(-1050,259,-808)},
        {name="Bank",pos=Vector3.new(-220,378,-1203)},{name="Market/Dealer",pos=Vector3.new(-407,341,-570)},
        {name="Gun Shop",pos=Vector3.new(-210,284,-807)},{name="Tattoo",pos=Vector3.new(-665,260,-456)},
        {name="Car Dealer",pos=Vector3.new(-398,260,-1241)},{name="Car Seller",pos=Vector3.new(-1420,260,2785)},
        {name="Lemon Seller",pos=Vector3.new(-1425,258,2032)},{name="Police Station",pos=Vector3.new(-1443,261,-3151)},
        {name="Hospital",pos=Vector3.new(-1590,260,15)},{name="Construction",pos=Vector3.new(-1726,376,-1172)},
        {name="Deli Job",pos=Vector3.new(-752,261,-681)},{name="Truck Spawner",pos=Vector3.new(-1569,265,-1175)},
        {name="Drip Store",pos=Vector3.new(-589,260,-1006)},{name="Soda Machine",pos=Vector3.new(-1294,261,-3004)},
        {name="Vault",pos=Vector3.new(-196,382,-1216)},{name="Rice Job",pos=Vector3.new(-388,261,-575)},
        {name="Penthouse",pos=Vector3.new(68411,52963,-724)},{name="Studio",pos=Vector3.new(93376,14489,565)},
        {name="Stash House",pos=Vector3.new(-189,284,-552)},{name="Apartment",pos=Vector3.new(-1033,264,-481)},
    }
    makeSectionHeader(page,"TB3 Locations (Real Coords)",6)
    local locY=36; local bW,bH,padX,padY,maxCols=152,28,6,5,3
    for i,loc in ipairs(TB3_LOCS) do
        local col=(i-1)%maxCols; local row=math.floor((i-1)/maxCols)
        local btn=Instance.new("TextButton")
        btn.Size=UDim2.new(0,bW,0,bH); btn.Position=UDim2.new(0,col*(bW+padX),0,locY+row*(bH+padY))
        btn.BackgroundColor3=THEME.bgCard; btn.BackgroundTransparency=0.5; btn.BorderSizePixel=0
        btn.Font=Enum.Font.GothamBold; btn.TextSize=11; btn.TextColor3=THEME.textAccent; btn.Text=loc.name; btn.ZIndex=16; btn.Parent=page
        Instance.new("UICorner",btn).CornerRadius=UDim.new(0,7)
        local lbs=Instance.new("UIStroke"); lbs.Color=THEME.accentDim; lbs.Thickness=1; lbs.Transparency=0.65; lbs.Parent=btn
        table.insert(allTextLabels,btn)
        btn.MouseEnter:Connect(function() tween(btn,{BackgroundTransparency=0.3},0.15):Play() end)
        btn.MouseLeave:Connect(function() tween(btn,{BackgroundTransparency=0.5},0.15):Play() end)
        btn.MouseButton1Click:Connect(function() noClipTp(loc.pos); Notify("Teleported → "..loc.name) end)
    end
    local numRows=math.ceil(#TB3_LOCS/maxCols)
    local y=locY+numRows*(bH+padY)+12




    makeSectionHeader(page,"Teleport to Player",y); y=y+30
    local tpStatusFrame=Instance.new("Frame")
    tpStatusFrame.Size=UDim2.new(1,0,0,30); tpStatusFrame.Position=UDim2.new(0,0,0,y)
    tpStatusFrame.BackgroundColor3=THEME.bgCardDark; tpStatusFrame.BackgroundTransparency=0.5
    tpStatusFrame.BorderSizePixel=0; tpStatusFrame.ZIndex=16; tpStatusFrame.Parent=page
    Instance.new("UICorner",tpStatusFrame).CornerRadius=UDim.new(0,7)
    local selectedPlayerLabel=Instance.new("TextLabel")
    selectedPlayerLabel.Size=UDim2.new(1,-10,1,0); selectedPlayerLabel.Position=UDim2.new(0,8,0,0)
    selectedPlayerLabel.BackgroundTransparency=1; selectedPlayerLabel.Font=Enum.Font.GothamBold; selectedPlayerLabel.TextSize=12
    selectedPlayerLabel.Text="Select a player below..."; selectedPlayerLabel.TextColor3=THEME.textPrimary
    selectedPlayerLabel.TextXAlignment=Enum.TextXAlignment.Left; selectedPlayerLabel.TextYAlignment=Enum.TextYAlignment.Center
    selectedPlayerLabel.ZIndex=17; selectedPlayerLabel.Parent=tpStatusFrame
    table.insert(allTextLabels,selectedPlayerLabel)
    y=y+36
    local playerListFrame=Instance.new("Frame")
    playerListFrame.Size=UDim2.new(1,0,0,150); playerListFrame.Position=UDim2.new(0,0,0,y)
    playerListFrame.BackgroundColor3=THEME.bgCardDark; playerListFrame.BackgroundTransparency=0.5
    playerListFrame.BorderSizePixel=0; playerListFrame.ClipsDescendants=true; playerListFrame.ZIndex=16; playerListFrame.Parent=page
    Instance.new("UICorner",playerListFrame).CornerRadius=UDim.new(0,7)
    local plfs=Instance.new("UIStroke"); plfs.Color=THEME.accentDim; plfs.Thickness=1; plfs.Transparency=0.5; plfs.Parent=playerListFrame
    y=y+156
    local selectedPlayer=nil; local playerBtns={}
    local function refreshPlayerHighlights()
        for _,pb in pairs(playerBtns) do
            if pb and pb.Parent then
                pb.BackgroundColor3=(selectedPlayer and pb.Name=="pBtn_"..selectedPlayer.Name) and THEME.navBtnActive or THEME.bgCard
            end
        end
    end
    local function refreshPlayerList()
        for _,c in pairs(playerListFrame:GetChildren()) do c:Destroy() end
        playerBtns={}; local py=4
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer then
                local pb=Instance.new("TextButton")
                pb.Size=UDim2.new(1,-8,0,28); pb.Position=UDim2.new(0,4,0,py)
                pb.BorderSizePixel=0; pb.Font=Enum.Font.GothamBold; pb.TextSize=12
                pb.TextColor3=THEME.textPrimary; pb.Text="  "..p.Name; pb.TextXAlignment=Enum.TextXAlignment.Left
                pb.BackgroundColor3=THEME.bgCard; pb.BackgroundTransparency=0.6
                pb.Name="pBtn_"..p.Name; pb.ZIndex=17; pb.Parent=playerListFrame
                Instance.new("UICorner",pb).CornerRadius=UDim.new(0,6)
                table.insert(allTextLabels,pb); table.insert(playerBtns,pb)
                pb.MouseButton1Click:Connect(function()
                    selectedPlayer=p; selectedPlayerLabel.Text="Selected: "..p.Name; refreshPlayerHighlights()
                end); py=py+32
            end
        end
    end
    refreshPlayerList()
    task.spawn(function() while task.wait(5) do refreshPlayerList(); refreshPlayerHighlights() end end)
    local btnRow=makeRow(page,y); y=y+36
    local tpBtn=Instance.new("TextButton")
    tpBtn.Size=UDim2.new(0,160,0,28); tpBtn.Position=UDim2.new(0,0,0,0)
    tpBtn.BackgroundColor3=THEME.navBtnActive; tpBtn.BorderSizePixel=0
    tpBtn.Font=Enum.Font.GothamBlack; tpBtn.TextSize=11; tpBtn.TextColor3=THEME.textPrimary
    tpBtn.Text="Teleport to Player"; tpBtn.ZIndex=17; tpBtn.Parent=btnRow
    Instance.new("UICorner",tpBtn).CornerRadius=UDim.new(0,7)
    table.insert(allTextLabels,tpBtn)
    local refreshBtn=Instance.new("TextButton")
    refreshBtn.Size=UDim2.new(0,100,0,28); refreshBtn.Position=UDim2.new(0,166,0,0)
    refreshBtn.BackgroundColor3=THEME.bgCard; refreshBtn.BackgroundTransparency=0.5; refreshBtn.BorderSizePixel=0
    refreshBtn.Font=Enum.Font.GothamBold; refreshBtn.TextSize=11; refreshBtn.TextColor3=THEME.textPrimary
    refreshBtn.Text="Refresh List"; refreshBtn.ZIndex=17; refreshBtn.Parent=btnRow
    Instance.new("UICorner",refreshBtn).CornerRadius=UDim.new(0,7)
    table.insert(allTextLabels,refreshBtn)
    tpBtn.MouseButton1Click:Connect(function()
        if not selectedPlayer then Notify("Select a player first!"); return end
        local tr=selectedPlayer.Character and selectedPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not tr then Notify(selectedPlayer.Name.." has no character"); return end
        noClipTp(tr.Position+Vector3.new(2,0,2)); Notify("Teleported to "..selectedPlayer.Name)
    end)
    refreshBtn.MouseButton1Click:Connect(function() refreshPlayerList(); refreshPlayerHighlights(); Notify("List refreshed") end)
    Players.PlayerRemoving:Connect(function(p)
        if selectedPlayer==p then selectedPlayer=nil; selectedPlayerLabel.Text="Select a player below..." end
    end)
    makeSectionHeader(page,"Auto Pick Up Guns/Tools",y); y=y+30
    local pickupCountLabel=Instance.new("TextLabel")
    pickupCountLabel.Size=UDim2.new(1,0,0,18); pickupCountLabel.Position=UDim2.new(0,0,0,y)
    pickupCountLabel.BackgroundTransparency=1; pickupCountLabel.Font=Enum.Font.GothamBold; pickupCountLabel.TextSize=11
    pickupCountLabel.TextColor3=THEME.textAccent; pickupCountLabel.Text="Collected: 0 tools this session"
    pickupCountLabel.TextXAlignment=Enum.TextXAlignment.Left; pickupCountLabel.ZIndex=16; pickupCountLabel.Parent=page; y=y+22
    table.insert(allTextLabels,pickupCountLabel)
    local pickupActive=false; local pickupLoop=nil; local collectedCount=0
    makeToggle(page,"Auto Pick Up Dropped Guns/Tools",y,false,function(v)
        pickupActive=v
        if v then
            pickupLoop=task.spawn(function()
                local function patchToolInstantEquip(tool)
                    pcall(function()
                        for _,d in ipairs(tool:GetDescendants()) do
                            local n=d.Name:lower()
                            if d:IsA("NumberValue") then
                                if n:find("equip") and n:find("delay") then d.Value=0
                                elseif n:find("equip") and n:find("speed") then d.Value=math.huge end
                            end
                        end
                    end)
                end
                while pickupActive do
                    local char=LocalPlayer.Character; local root=char and char:FindFirstChild("HumanoidRootPart")
                    if not root then task.wait(0.5); continue end
                    local hum=char:FindFirstChildOfClass("Humanoid"); local droppedTools={}
                    for _,obj in ipairs(workspace:GetDescendants()) do
                        if obj:IsA("Tool") then
                            local isOwned=false
                            for _,pl in ipairs(Players:GetPlayers()) do
                                if obj.Parent==pl.Backpack or obj.Parent==pl.Character then isOwned=true; break end
                            end
                            if not isOwned then
                                local handle=obj:FindFirstChild("Handle") or obj:FindFirstChildOfClass("BasePart")
                                if handle then table.insert(droppedTools,{tool=obj,handle=handle,dist=(handle.Position-root.Position).Magnitude}) end
                            end
                        end
                    end
                    table.sort(droppedTools,function(a,b) return a.dist<b.dist end)
                    for _,entry in ipairs(droppedTools) do
                        if not pickupActive then break end
                        local tool=entry.tool; local handle=entry.handle
                        if not tool or not tool.Parent then continue end
                        if tool.Parent==LocalPlayer.Backpack then continue end
                        char=LocalPlayer.Character; root=char and char:FindFirstChild("HumanoidRootPart")
                        hum=char and char:FindFirstChildOfClass("Humanoid")
                        if not root or not hum then break end
                        patchToolInstantEquip(tool)
                        pcall(function() root.CFrame=CFrame.new(handle.Position+Vector3.new(0,2.5,0)) end); task.wait(0.08)
                        pcall(function() hum:EquipTool(tool) end); task.wait(0.04)
                        if tool.Parent~=LocalPlayer.Backpack and tool.Parent~=char then
                            pcall(function() tool.Parent=LocalPlayer.Backpack end); task.wait(0.04)
                        end
                        if tool.Parent==LocalPlayer.Backpack or tool.Parent==char then
                            collectedCount=collectedCount+1; pickupCountLabel.Text="Collected: "..collectedCount.." tool(s)"
                        end; task.wait(0.12)
                    end; task.wait(0.4)
                end
            end); Notify("Auto pickup started")
        else
            if pickupLoop then pcall(function() task.cancel(pickupLoop) end); pickupLoop=nil end
            Notify("Auto pickup stopped")
        end
    end); y=y+42
    local resetPickupBtn=Instance.new("TextButton")
    resetPickupBtn.Size=UDim2.new(0,140,0,26); resetPickupBtn.Position=UDim2.new(0,0,0,y)
    resetPickupBtn.BackgroundColor3=THEME.bgCard; resetPickupBtn.BackgroundTransparency=0.5; resetPickupBtn.BorderSizePixel=0
    resetPickupBtn.Font=Enum.Font.GothamBold; resetPickupBtn.TextSize=11; resetPickupBtn.TextColor3=THEME.textPrimary
    resetPickupBtn.Text="Reset Counter"; resetPickupBtn.ZIndex=16; resetPickupBtn.Parent=page
    Instance.new("UICorner",resetPickupBtn).CornerRadius=UDim.new(0,7)
    table.insert(allTextLabels,resetPickupBtn)
    resetPickupBtn.MouseButton1Click:Connect(function()
        collectedCount=0; pickupCountLabel.Text="Collected: 0 tools this session"
    end)
    page.CanvasSize=UDim2.new(0,0,0,y+50)
end




-- ============================================================
-- PAGE: THABRONX3  (original ice fruit + new farms/dupe)
-- ============================================================
do
    local page=pageFrames["ThaBronx3"]; local y=6
    local tb3Earned=0
    local RS=game:GetService("ReplicatedStorage")




    -- ── Status bar ────────────────────────────────────────────
    makeSectionHeader(page,"Tha Bronx 3  |  Ice Fruit Money Grind",y); y=y+30
    local statusFrame=Instance.new("Frame")
    statusFrame.Size=UDim2.new(1,0,0,36); statusFrame.Position=UDim2.new(0,0,0,y)
    statusFrame.BackgroundColor3=THEME.bgCardDark; statusFrame.BackgroundTransparency=0.45
    statusFrame.BorderSizePixel=0; statusFrame.ZIndex=16; statusFrame.Parent=page
    Instance.new("UICorner",statusFrame).CornerRadius=UDim.new(0,7)
    local sfs=Instance.new("UIStroke"); sfs.Color=THEME.accent; sfs.Thickness=1.5; sfs.Transparency=0.4; sfs.Parent=statusFrame
    local statusLbl=Instance.new("TextLabel")
    statusLbl.Size=UDim2.new(1,-10,1,0); statusLbl.Position=UDim2.new(0,8,0,0)
    statusLbl.BackgroundTransparency=1; statusLbl.Font=Enum.Font.GothamBold; statusLbl.TextSize=12
    statusLbl.TextColor3=THEME.textAccent; statusLbl.TextXAlignment=Enum.TextXAlignment.Left
    statusLbl.TextYAlignment=Enum.TextYAlignment.Center; statusLbl.Text="Idle  |  $0 earned"; statusLbl.ZIndex=17; statusLbl.Parent=statusFrame
    table.insert(allTextLabels,statusLbl)
    y=y+42
    local function setStatus(s) statusLbl.Text=(s or "Idle").."  |  $"..tb3Earned.." earned" end




    -- ── Buy Items ─────────────────────────────────────────────
    makeSectionHeader(page,"Buy Items (ExoticShopRemote)",y); y=y+30
    local TB3_ITEMS={"Ice-Fruit Cupz","Ice-Fruit Bag","FijiWater","FreshWater"}
    local function buyItem(itemName,qty)
        qty=qty or 1
        local sr=RS:FindFirstChild("ExoticShopRemote")
        if sr and sr:IsA("RemoteFunction") then
            pcall(function() sr:InvokeServer(itemName,qty) end); pcall(function() sr:InvokeServer(itemName) end)
        end
        local sr2=RS:FindFirstChild("ExoticShopRemote2")
        if sr2 and sr2:IsA("RemoteFunction") then pcall(function() sr2:InvokeServer(itemName,qty) end) end
        local br=RS:FindFirstChild("BuyItemRemote")
        if br and br:IsA("RemoteEvent") then pcall(function() br:FireServer(itemName,qty) end) end
        task.wait(0.2)
    end
    local function buyAllItems()
        setStatus("Buying via ExoticShopRemote...")
        for _,iname in ipairs(TB3_ITEMS) do setStatus("Buying "..iname.."..."); buyItem(iname,1) end
        setStatus("Done!"); Notify("Bought all 4 items!")
    end
    local buyBtn=Instance.new("TextButton")
    buyBtn.Size=UDim2.new(0,190,0,30); buyBtn.Position=UDim2.new(0,0,0,y)
    buyBtn.BackgroundColor3=THEME.navBtnActive; buyBtn.BorderSizePixel=0
    buyBtn.Font=Enum.Font.GothamBlack; buyBtn.TextSize=12; buyBtn.TextColor3=THEME.textPrimary
    buyBtn.Text="Buy All 4 Items"; buyBtn.ZIndex=16; buyBtn.Parent=page
    Instance.new("UICorner",buyBtn).CornerRadius=UDim.new(0,7)
    table.insert(allTextLabels,buyBtn)
    buyBtn.MouseButton1Click:Connect(function() task.spawn(buyAllItems) end)
    local autoBuyActive=false; local autoBuyLoop=nil
    makeToggle(page,"Auto Buy (loop every 3s)",y+36,false,function(v)
        autoBuyActive=v
        if not v then if autoBuyLoop then pcall(function() task.cancel(autoBuyLoop) end); autoBuyLoop=nil end; setStatus(); return end
        autoBuyLoop=task.spawn(function() while autoBuyActive do buyAllItems(); task.wait(3) end end)
    end); y=y+80




    -- ── Hot Pot ───────────────────────────────────────────────
    makeSectionHeader(page,"Hot Pot  (Find Nearest Stove)",y); y=y+30
    local stoveBtn=Instance.new("TextButton")
    stoveBtn.Size=UDim2.new(1,0,0,30); stoveBtn.Position=UDim2.new(0,0,0,y)
    stoveBtn.BackgroundColor3=THEME.bgCard; stoveBtn.BackgroundTransparency=0.5; stoveBtn.BorderSizePixel=0
    stoveBtn.Font=Enum.Font.GothamBlack; stoveBtn.TextSize=12; stoveBtn.TextColor3=THEME.textPrimary
    stoveBtn.Text="Teleport to Nearest Stove"; stoveBtn.ZIndex=16; stoveBtn.Parent=page
    Instance.new("UICorner",stoveBtn).CornerRadius=UDim.new(0,7)
    table.insert(allTextLabels,stoveBtn)
    stoveBtn.MouseButton1Click:Connect(function()
        local char=LocalPlayer.Character; local root=char and char:FindFirstChild("HumanoidRootPart")
        if not root then Notify("No character!"); return end
        local best,bestDist=nil,math.huge
        for _,sn in ipairs({"Stove","HotPot","CookingPot","Pot"}) do
            for _,obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("BasePart") and obj.Name==sn then
                    local d=(obj.Position-root.Position).Magnitude
                    if d<bestDist then bestDist=d; best=obj end
                end
            end
        end
        if best then noClipTp(best.Position+Vector3.new(0,8,0)); Notify("TP to stove: "..best.Name)
        else Notify("No stove found!") end
    end); y=y+38




    -- ── Inf Money (Sell) ───────────────────────────────────────
    makeSectionHeader(page,"Inf Money  (Instant Prompts Bypass)",y); y=y+30
    local sellInfoLbl=Instance.new("TextLabel")
    sellInfoLbl.Size=UDim2.new(1,0,0,16); sellInfoLbl.Position=UDim2.new(0,0,0,y)
    sellInfoLbl.BackgroundTransparency=1; sellInfoLbl.Font=Enum.Font.Gotham; sellInfoLbl.TextSize=10
    sellInfoLbl.TextColor3=THEME.textSecond; sellInfoLbl.TextXAlignment=Enum.TextXAlignment.Left
    sellInfoLbl.Text="Sets MaxActivationDistance=huge — sells from anywhere"
    sellInfoLbl.ZIndex=16; sellInfoLbl.Parent=page; y=y+20
    table.insert(allTextLabels,sellInfoLbl)
    local sellActive=false; local sellLoop=nil
    makeToggle(page,"Auto Sell Ice Fruit Cups",y,false,function(v)
        sellActive=v
        if not v then
            if sellLoop then pcall(function() task.cancel(sellLoop) end); sellLoop=nil end
            pcall(function() LocalPlayer.CameraMaxZoomDistance=20 end); setStatus(); return
        end
        sellLoop=task.spawn(function()
            local function findSellPrompt()
                local exactPart=workspace:FindFirstChild("IceFruit Sell")
                if exactPart then
                    local prox=exactPart:FindFirstChildOfClass("ProximityPrompt")
                    if prox then return prox,exactPart end
                end
                for _,obj in ipairs(workspace:GetDescendants()) do
                    if obj:IsA("ProximityPrompt") then
                        local at=obj.ActionText:lower(); local ot=obj.ObjectText:lower()
                        if (at=="sell" and ot=="juice") or (at:find("sell") and ot:find("juice")) then
                            return obj,obj.Parent
                        end
                    end
                end
                return nil,nil
            end
            local patchedPrompts={}
            local function patchPrompt(prox)
                if not prox or patchedPrompts[prox] then return end
                patchedPrompts[prox]={dist=prox.MaxActivationDistance,hold=prox.HoldDuration}
                pcall(function() prox.MaxActivationDistance=math.huge; prox.HoldDuration=0 end)
            end
            local sellCount=0
            while sellActive do
                local char=LocalPlayer.Character; local root=char and char:FindFirstChild("HumanoidRootPart")
                if not root then task.wait(0.5); continue end
                local sellPrompt,sellPart=findSellPrompt()
                if not sellPrompt then setStatus("Looking for IceFruit Sell prompt..."); task.wait(1); continue end
                patchPrompt(sellPrompt)
                if sellPart then
                    local promptPos=sellPart:IsA("BasePart") and sellPart.Position
                        or (sellPart:FindFirstChildOfClass("BasePart") and sellPart:FindFirstChildOfClass("BasePart").Position)
                    if promptPos then
                        local dist=(root.Position-promptPos).Magnitude
                        if dist>5 then setStatus("Teleporting to sell point..."); noClipTp(promptPos+Vector3.new(0,4,0)); task.wait(0.6) end
                    end
                end
                setStatus("Selling Juice... ("..sellCount.."x sold)")
                for i=1,60 do
                    if not sellActive then break end
                    local sellRoot=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    if sellRoot then sellRoot.Anchored=true end
                    pcall(function() sellPrompt.HoldDuration=0 end)
                    pcall(function() sellPrompt.MaxActivationDistance=math.huge end)
                    for _=1,200 do
                        if not sellActive then break end
                        task.spawn(function() pcall(function() fireproximityprompt(sellPrompt) end) end)
                    end
                    if sellRoot then sellRoot.Anchored=false end
                    sellCount=sellCount+200; tb3Earned=tb3Earned+(200*55)
                    setStatus("Sold "..sellCount.."x | ~$"..tb3Earned); task.wait(0.5)
                end
                local shopR=RS:FindFirstChild("ExoticShopRemote")
                if shopR then
                    pcall(function() shopR:InvokeServer("Ice-Fruit Cupz",5) end)
                    pcall(function() shopR:InvokeServer("Ice-Fruit Cupz") end)
                    pcall(function() shopR:InvokeServer("Ice-Fruit Bag",5) end)
                end
                local shopR2=RS:FindFirstChild("ExoticShopRemote2")
                if shopR2 then pcall(function() shopR2:InvokeServer("Ice-Fruit Cupz",5) end) end
                for _,rn in ipairs({"ShopRemote","ShopRemote2","ShopRemote5","ShopRemote6"}) do
                    local sr=RS:FindFirstChild(rn)
                    if sr then pcall(function() sr:InvokeServer("Ice-Fruit Cupz",3) end) end
                end
                task.wait(0.05)
            end
            for prox,orig in pairs(patchedPrompts) do
                pcall(function()
                    if prox and prox.Parent then prox.MaxActivationDistance=orig.dist; prox.HoldDuration=orig.hold end
                end)
            end
            pcall(function() LocalPlayer.CameraMaxZoomDistance=20 end); setStatus()
        end)
    end); y=y+42




    -- ── Session counter reset ──────────────────────────────────
    y=y+10
    local resetBtn=Instance.new("TextButton")
    resetBtn.Size=UDim2.new(0,170,0,26); resetBtn.Position=UDim2.new(0,0,0,y)
    resetBtn.BackgroundColor3=THEME.bgCard; resetBtn.BackgroundTransparency=0.5; resetBtn.BorderSizePixel=0
    resetBtn.Font=Enum.Font.GothamBold; resetBtn.TextSize=11; resetBtn.TextColor3=THEME.textPrimary
    resetBtn.Text="Reset Session Counter"; resetBtn.ZIndex=16; resetBtn.Parent=page
    Instance.new("UICorner",resetBtn).CornerRadius=UDim.new(0,7)
    table.insert(allTextLabels,resetBtn)
    resetBtn.MouseButton1Click:Connect(function() tb3Earned=0; setStatus(); Notify("[TB3] Counter reset") end)
    y=y+34




    -- ══════════════════════════════════════════════════════════
    -- ── NEW: Construction Job Farm ────────────────────────────
    -- ══════════════════════════════════════════════════════════
    makeSectionHeader(page,"Auto Farm Construction Job",y); y=y+30




    local constructionActive=false; local constructionLoop=nil




    makeToggle(page,"Auto Farm Construction",y,false,function(v)
        constructionActive=v
        if not v then
            if constructionLoop then pcall(function() task.cancel(constructionLoop) end); constructionLoop=nil end
            setStatus(); return
        end
        constructionLoop=task.spawn(function()
            while constructionActive do
                local char=LocalPlayer.Character; local root=char and char:FindFirstChild("HumanoidRootPart")
                local hum=char and char:FindFirstChildOfClass("Humanoid")
                if not root or not hum or hum.Health==0 then task.wait(0.5); continue end




                -- If not on the job, teleport and start it
                if not LocalPlayer:GetAttribute("WorkingJob") then
                    setStatus("[Construction] Teleporting to job...")
                    noClipTp(Vector3.new(-1729, 371, -1171)); task.wait(0.4)
                    local startPrompt = workspace:FindFirstChild("ConstructionStuff") and
                        workspace.ConstructionStuff:FindFirstChild("Start Job") and
                        workspace.ConstructionStuff["Start Job"]:FindFirstChildWhichIsA("ProximityPrompt")
                    if startPrompt then
                        pcall(function() fireproximityprompt(startPrompt) end)
                    end
                    local t0=tick()
                    repeat task.wait(0.2) until LocalPlayer:GetAttribute("WorkingJob") or (tick()-t0>10)
                end




                -- Grab wood if needed
                if not LocalPlayer.Backpack:FindFirstChild("PlyWood") and not (char and char:FindFirstChild("PlyWood")) then
                    setStatus("[Construction] Grabbing wood...")
                    noClipTp(Vector3.new(-1728, 371, -1178)); task.wait(0.3)
                    local grabPrompt = workspace:FindFirstChild("ConstructionStuff") and
                        workspace.ConstructionStuff:FindFirstChild("Grab Wood") and
                        workspace.ConstructionStuff["Grab Wood"]:FindFirstChildWhichIsA("ProximityPrompt")
                    if grabPrompt then
                        local t0=tick()
                        repeat
                            task.wait(0.1)
                            pcall(function() fireproximityprompt(grabPrompt) end)
                        until (LocalPlayer.Backpack:FindFirstChild("PlyWood") or (char and char:FindFirstChild("PlyWood"))) or (tick()-t0>8)
                    end
                end




                -- Equip and place
                local plyWood = LocalPlayer.Backpack:FindFirstChild("PlyWood") or (char and char:FindFirstChild("PlyWood"))
                if plyWood and plyWood.Parent==LocalPlayer.Backpack then
                    hum:EquipTool(plyWood); task.wait(0.3)
                end




                -- Find a wall to place at
                local placed=false
                if workspace:FindFirstChild("ConstructionStuff") then
                    for _,obj in ipairs(workspace.ConstructionStuff:GetChildren()) do
                        if obj.Name:find("Wall") and obj:IsA("Part") then
                            local prompt=obj:FindFirstChild("Prompt") and obj.Prompt:IsA("ProximityPrompt") and obj.Prompt
                                or obj:FindFirstChildWhichIsA("ProximityPrompt")
                            if prompt and prompt.Enabled then
                                setStatus("[Construction] Placing wood...")
                                noClipTp(obj.Position+Vector3.new(0,3,0)); task.wait(0.3)
                                local t0=tick()
                                repeat
                                    task.wait(0.1)
                                    pcall(function() fireproximityprompt(prompt) end)
                                until not prompt.Enabled or (tick()-t0>6)
                                placed=true; break
                            end
                        end
                    end
                end




                if not placed then setStatus("[Construction] Waiting for wall prompt...") end
                task.wait(0.3)
            end
        end)
        Notify("Construction farm started")
    end); y=y+42




    -- ══════════════════════════════════════════════════════════
    -- ── NEW: Trash Farm ───────────────────────────────────────
    -- ══════════════════════════════════════════════════════════
    makeSectionHeader(page,"Auto Farm Dumpsters (Trash)",y); y=y+30




    local trashActive=false; local trashLoop=nil
    local autoSellTrashActive=false




    makeToggle(page,"Auto Farm Trash",y,false,function(v)
        trashActive=v
        if not v then
            if trashLoop then pcall(function() task.cancel(trashLoop) end); trashLoop=nil end
            setStatus(); return
        end
        trashLoop=task.spawn(function()
            while trashActive do
                local char=LocalPlayer.Character; local root=char and char:FindFirstChild("HumanoidRootPart")
                local hum=char and char:FindFirstChildOfClass("Humanoid")
                if not root or not hum or hum.Health==0 then task.wait(0.5); continue end




                for _,obj in ipairs(workspace:GetChildren()) do
                    if not trashActive then break end
                    if obj.Name=="DumpsterPromt" then
                        local prompt=obj:FindFirstChild("ProximityPrompt")
                        if prompt and prompt.Enabled then
                            pcall(function() prompt.HoldDuration=0 end)
                            noClipTp(CFrame.new(obj.Position.X, obj.Position.Y+3, obj.Position.Z)); task.wait(0.3)
                            pcall(function() fireproximityprompt(prompt) end)
                            task.wait(0.5)
                            pcall(function() prompt.HoldDuration=1 end)
                        end
                    end
                end




                -- Auto sell trash if enabled
                if autoSellTrashActive then
                    setStatus("[Trash] Selling to Pawn Shop...")
                    for _,tool in ipairs(LocalPlayer.Backpack:GetChildren()) do
                        if tool:IsA("Tool") then
                            local pawnRemote=RS:FindFirstChild("PawnRemote")
                            if pawnRemote then
                                pcall(function() pawnRemote:FireServer(tool.Name) end)
                            end
                            task.wait(0.1)
                        end
                    end
                end




                setStatus("[Trash] Looped dumpsters")
                task.wait(0.5)
            end
        end)
        Notify("Trash farm started")
    end); y=y+42




    makeToggle(page,"Auto Sell Trash (Pawn Shop)",y,false,function(v)
        autoSellTrashActive=v
        if v and not trashActive then
            -- Standalone sell loop when not paired with trash farm
            task.spawn(function()
                while autoSellTrashActive do
                    for _,tool in ipairs(LocalPlayer.Backpack:GetChildren()) do
                        if tool:IsA("Tool") then
                            local pawnRemote=RS:FindFirstChild("PawnRemote")
                            if pawnRemote then
                                pcall(function() pawnRemote:FireServer(tool.Name) end)
                            end
                            task.wait(0.1)
                        end
                    end
                    task.wait(1)
                end
            end)
        end
        Notify("Auto Sell Trash "..(v and "Enabled" or "Disabled"))
    end); y=y+42




    -- ══════════════════════════════════════════════════════════
    -- ── NEW: Tool / Weapon Dupe ───────────────────────────────
    -- ══════════════════════════════════════════════════════════
    makeSectionHeader(page,"Tool Dupe (Hold Gun First)",y); y=y+30




    local dupeCooldown=false




    local function DupeCurrentTool()
        if dupeCooldown then Notify("[Dupe] On cooldown, wait..."); return end
        dupeCooldown=true




        local char=LocalPlayer.Character
        local hum=char and char:FindFirstChildOfClass("Humanoid")
        local tool=char and char:FindFirstChildOfClass("Tool")




        -- Try to grab a gun from backpack if none equipped
        if not tool then
            for _,item in ipairs(LocalPlayer.Backpack:GetChildren()) do
                if item:IsA("Tool") and item:FindFirstChild("Handle") and item.Name~="Fist" and item.Name~="Phone" then
                    if hum then hum:EquipTool(item); task.wait(0.3) end
                    tool=item; break
                end
            end
        end




        if not tool then Notify("[Dupe] No tool equipped!"); dupeCooldown=false; return end




        local gunName=tool.Name
        setStatus("[Dupe] Listing "..gunName.." on market...")




        -- Fire list weapon remote
        local listRemote=RS:FindFirstChild("ListWeaponRemote")
        if listRemote then
            pcall(function() listRemote:FireServer(gunName, 900000) end)
        end
        task.wait(0.25)




        -- Store and re-grab via inventory/backpack remotes
        local InventoryRemote=RS:FindFirstChild("Inventory")
        local BackpackRemote=RS:FindFirstChild("BackpackRemote")




        if hum then hum:UnequipTools() end
        task.wait(0.2)




        if BackpackRemote then
            pcall(function() BackpackRemote:InvokeServer("Store", gunName) end)
        end
        task.wait(0.5)




        if InventoryRemote then
            task.spawn(function()
                pcall(function() InventoryRemote:FireServer("Change", gunName, "Backpack", true) end)
            end)
        end
        task.wait(1.2)




        if BackpackRemote then
            pcall(function() BackpackRemote:InvokeServer("Grab", gunName) end)
        end
        task.wait(0.8)




        -- Teleport to stash/safe spot to trigger dupe pickup
        local char2=LocalPlayer.Character; local root2=char2 and char2:FindFirstChild("HumanoidRootPart")
        if root2 then
            root2.CFrame=CFrame.new(-185, 295, -998); task.wait(0.3)
        end




        -- Try chest prompt if accessible
        local map=workspace:FindFirstChild("1# Map")
        if map then
            local children=map:GetChildren()
            local obj=children[752] and children[752]:GetChildren()[5]
            if obj and obj:FindFirstChild("ChestClicker") then
                local chestFolder=obj.ChestClicker
                for _,p in ipairs(chestFolder:GetChildren()) do
                    if p:IsA("ProximityPrompt") then
                        pcall(function() fireproximityprompt(p) end)
                        task.wait(0.2); break
                    end
                end
            end
        end




        task.wait(0.5)
        setStatus("[Dupe] Done! Check backpack for "..gunName)
        Notify("[Dupe] "..gunName.." dupe attempt complete!")




        task.delay(3, function() dupeCooldown=false end)
    end




    local dupeManualBtn=Instance.new("TextButton")
    dupeManualBtn.Size=UDim2.new(0,200,0,30); dupeManualBtn.Position=UDim2.new(0,0,0,y)
    dupeManualBtn.BackgroundColor3=THEME.navBtnActive; dupeManualBtn.BorderSizePixel=0
    dupeManualBtn.Font=Enum.Font.GothamBlack; dupeManualBtn.TextSize=12; dupeManualBtn.TextColor3=THEME.textPrimary
    dupeManualBtn.Text="Dupe Held Tool (Manual)"; dupeManualBtn.ZIndex=16; dupeManualBtn.Parent=page
    Instance.new("UICorner",dupeManualBtn).CornerRadius=UDim.new(0,7)
    table.insert(allTextLabels,dupeManualBtn)
    dupeManualBtn.MouseButton1Click:Connect(function() task.spawn(DupeCurrentTool) end)
    y=y+36




    local autoDupeActive=false; local autoDupeLoop=nil
    makeToggle(page,"Auto Dupe (loops every 3s)",y,false,function(v)
        autoDupeActive=v
        if not v then
            if autoDupeLoop then pcall(function() task.cancel(autoDupeLoop) end); autoDupeLoop=nil end
            setStatus(); return
        end
        autoDupeLoop=task.spawn(function()
            while autoDupeActive do
                local char=LocalPlayer.Character
                if not char then autoDupeActive=false; break end
                local tool=char:FindFirstChildOfClass("Tool")
                if not tool then
                    -- Try equip from backpack
                    local hum=char:FindFirstChildOfClass("Humanoid")
                    for _,item in ipairs(LocalPlayer.Backpack:GetChildren()) do
                        if item:IsA("Tool") and item:FindFirstChild("Handle") and item.Name~="Fist" then
                            if hum then hum:EquipTool(item); task.wait(0.4) end
                            break
                        end
                    end
                end
                if not char:FindFirstChildOfClass("Tool") then
                    Notify("[Auto Dupe] No tool found, stopping."); autoDupeActive=false; break
                end
                DupeCurrentTool()
                task.wait(3)
            end
        end)
        Notify("Auto Dupe started")
    end); y=y+42




    local dupeTipLbl=Instance.new("TextLabel")
    dupeTipLbl.Size=UDim2.new(1,0,0,14); dupeTipLbl.Position=UDim2.new(0,0,0,y)
    dupeTipLbl.BackgroundTransparency=1; dupeTipLbl.Font=Enum.Font.Gotham; dupeTipLbl.TextSize=10
    dupeTipLbl.TextColor3=THEME.textSecond; dupeTipLbl.TextXAlignment=Enum.TextXAlignment.Left
    dupeTipLbl.Text="Tip: Equip the gun you want to dupe before pressing."; dupeTipLbl.ZIndex=16; dupeTipLbl.Parent=page
    table.insert(allTextLabels,dupeTipLbl); y=y+20






    -- ══════════════════════════════════════════════════════════
    -- ── MONEY TAB FEATURES (from Document 11) ────────────────
    -- ══════════════════════════════════════════════════════════
    makeSectionHeader(page,"Money Farming Features",y); y=y+30


    -- Auto Farm toggles
    makeToggle(page,"Auto Farm Construction",y,false,function(v) 
        -- Construction farm logic would go here
        Notify("Auto Farm Construction "..(v and "Enabled" or "Disabled"))
    end); y=y+42


    makeToggle(page,"Auto Farm Bank",y,false,function(v)
        -- Bank farm logic would go here  
        Notify("Auto Farm Bank "..(v and "Enabled" or "Disabled"))
    end); y=y+42


    makeToggle(page,"Auto Farm House",y,false,function(v)
        -- House farm logic would go here
        Notify("Auto Farm House "..(v and "Enabled" or "Disabled"))
    end); y=y+42


    makeToggle(page,"Auto Farm Studio",y,false,function(v)
        -- Studio farm logic would go here
        Notify("Auto Farm Studio "..(v and "Enabled" or "Disabled"))
    end); y=y+42


    makeToggle(page,"Auto Collect Dropped Cash",y,false,function(v)
        -- Collect cash logic would go here
        Notify("Auto Collect Cash "..(v and "Enabled" or "Disabled"))
    end); y=y+42


    y=y+10
    makeSectionHeader(page,"Bank Actions",y); y=y+30
    
    -- Bank Actions
    local atmbankamount = 0
    local selectedBankAction = "Deposit"
    local autoDepositEnabled = false
    local autoWithdrawEnabled = false
    local autoDropEnabled = false
    
    local bankAmountInput=Instance.new("TextBox")
    bankAmountInput.Size=UDim2.new(1,0,0,32); bankAmountInput.Position=UDim2.new(0,0,0,y)
    bankAmountInput.BackgroundColor3=THEME.bgCard; bankAmountInput.BackgroundTransparency=0.5
    bankAmountInput.BorderSizePixel=0; bankAmountInput.Font=Enum.Font.Gotham; bankAmountInput.TextSize=11
    bankAmountInput.PlaceholderText="Enter Money Amount"; bankAmountInput.Text=""
    bankAmountInput.TextColor3=THEME.textPrimary; bankAmountInput.ZIndex=16; bankAmountInput.Parent=page
    Instance.new("UICorner",bankAmountInput).CornerRadius=UDim.new(0,7)
    table.insert(allTextLabels,bankAmountInput)
    bankAmountInput.FocusLost:Connect(function()
        local amount = tonumber(bankAmountInput.Text)
        if amount then atmbankamount = amount end
    end)
    y=y+38


    -- Deposit Button
    local depositBtn=Instance.new("TextButton")
    depositBtn.Size=UDim2.new(0,180,0,28); depositBtn.Position=UDim2.new(0,0,0,y)
    depositBtn.BackgroundColor3=THEME.navBtnActive; depositBtn.BorderSizePixel=0
    depositBtn.Font=Enum.Font.GothamBold; depositBtn.TextSize=11; depositBtn.TextColor3=THEME.textPrimary
    depositBtn.Text="Deposit"; depositBtn.ZIndex=16; depositBtn.Parent=page
    Instance.new("UICorner",depositBtn).CornerRadius=UDim.new(0,7)
    table.insert(allTextLabels,depositBtn)
    depositBtn.MouseButton1Click:Connect(function()
        if atmbankamount > 0 then
            local BankActionRemote = game:GetService("ReplicatedStorage"):FindFirstChild("BankAction")
            if BankActionRemote then
                BankActionRemote:FireServer("depo", atmbankamount)
                Notify("Deposited $"..atmbankamount)
            end
        end
    end)
    y=y+34


    -- Withdraw Button  
    local withdrawBtn=Instance.new("TextButton")
    withdrawBtn.Size=UDim2.new(0,180,0,28); withdrawBtn.Position=UDim2.new(0,0,0,y)
    withdrawBtn.BackgroundColor3=THEME.navBtnActive; withdrawBtn.BorderSizePixel=0
    withdrawBtn.Font=Enum.Font.GothamBold; withdrawBtn.TextSize=11; withdrawBtn.TextColor3=THEME.textPrimary
    withdrawBtn.Text="Withdraw"; withdrawBtn.ZIndex=16; withdrawBtn.Parent=page
    Instance.new("UICorner",withdrawBtn).CornerRadius=UDim.new(0,7)
    table.insert(allTextLabels,withdrawBtn)
    withdrawBtn.MouseButton1Click:Connect(function()
        if atmbankamount > 0 then
            local BankActionRemote = game:GetService("ReplicatedStorage"):FindFirstChild("BankAction")
            if BankActionRemote then
                BankActionRemote:FireServer("with", atmbankamount)
                Notify("Withdrew $"..atmbankamount)
            end
        end
    end)
    y=y+34


    -- Drop Button
    local dropBtn=Instance.new("TextButton")
    dropBtn.Size=UDim2.new(0,180,0,28); dropBtn.Position=UDim2.new(0,0,0,y)
    dropBtn.BackgroundColor3=THEME.navBtnActive; dropBtn.BorderSizePixel=0
    dropBtn.Font=Enum.Font.GothamBold; dropBtn.TextSize=11; dropBtn.TextColor3=THEME.textPrimary
    dropBtn.Text="Drop Money"; dropBtn.ZIndex=16; dropBtn.Parent=page
    Instance.new("UICorner",dropBtn).CornerRadius=UDim.new(0,7)
    table.insert(allTextLabels,dropBtn)
    dropBtn.MouseButton1Click:Connect(function()
        if atmbankamount > 0 then
            local DropRemote = game:GetService("ReplicatedStorage"):FindFirstChild("BankProcessRemote")
            if DropRemote then
                DropRemote:InvokeServer("Drop", atmbankamount)
                Notify("Dropped $"..atmbankamount)
            end
        end
    end)
    y=y+40


    -- Auto toggles for bank actions
    makeToggle(page,"Auto Deposit",y,false,function(v)
        autoDepositEnabled = v
        if v and atmbankamount > 0 then
            task.spawn(function()
                while autoDepositEnabled do
                    local BankActionRemote = game:GetService("ReplicatedStorage"):FindFirstChild("BankAction")
                    if BankActionRemote then
                        BankActionRemote:FireServer("depo", atmbankamount)
                    end
                    task.wait(0.1)
                end
            end)
        end
    end); y=y+42


    makeToggle(page,"Auto Withdraw",y,false,function(v)
        autoWithdrawEnabled = v
        if v and atmbankamount > 0 then
            task.spawn(function()
                while autoWithdrawEnabled do
                    local BankActionRemote = game:GetService("ReplicatedStorage"):FindFirstChild("BankAction")
                    if BankActionRemote then
                        BankActionRemote:FireServer("with", atmbankamount)
                    end
                    task.wait(0.1)
                end
            end)
        end
    end); y=y+42




    -- ══════════════════════════════════════════════════════════
    -- ── DUPE SYSTEM (from Document 11) ───────────────────────
    -- ══════════════════════════════════════════════════════════
    y=y+10
    makeSectionHeader(page,"Item Duplication System",y); y=y+30


    local Cooldown = false
    local ReplicatedStorage = game:GetService("ReplicatedStorage")


    local function DupeCurrentItem()
        if Cooldown then return false end
        Cooldown = true


        setStatus("Executing dupe...")


        pcall(function()
            local msg = game:GetService("ReplicatedStorage"):FindFirstChild("message")
            if msg and msg:FindFirstChild("Frame") and msg.Frame:FindFirstChild("TextLabel") then
                msg.Frame.TextLabel:Destroy()
            end
        end)
        task.wait(1)


        local Player = Players.LocalPlayer
        local Character = Player.Character


        local Tool = Character and Character:FindFirstChildOfClass("Tool")
        if not Tool then
            local Backpack = Player:FindFirstChild("Backpack")
            if Backpack then
                for _, item in pairs(Backpack:GetChildren()) do
                    if item:FindFirstChild("Handle") and item.Name ~= "Fist" and item.Name ~= "Phone" then
                        local humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
                        if humanoid then
                            humanoid:UnequipTools()
                            task.wait(0.1)
                            humanoid:EquipTool(item)
                            task.wait(0.01)
                        end
                        Tool = item
                        break
                    end
                end
            end
        end


        if not (Tool and Tool.Name) then
            setStatus("Dupe failed - no weapon found!")
            Cooldown = false
            return false
        end


        local gunName = Tool.Name


        pcall(function()
            local marketGui = Player.PlayerGui:FindFirstChild("Bronx Market 2")
            if marketGui then
                local marketLabel = marketGui.Body.Frames.Market.TextLabel
                if marketLabel then
                    marketLabel.Text = "Picked: " .. gunName
                end
            end
        end)
        
        ReplicatedStorage:WaitForChild("ListWeaponRemote"):FireServer(gunName, 900000)
        task.wait(0.25)


        local ReplicatedStorage_ref = ReplicatedStorage
        local function GetCharacter()
            return Players.LocalPlayer.Character
        end


        local InventoryRemote = ReplicatedStorage_ref:WaitForChild("Inventory")
        local BackpackRemote = ReplicatedStorage_ref:WaitForChild("BackpackRemote")


        local character = GetCharacter()
        if character and character:FindFirstChildOfClass("Tool") then
            local localGunTool = character:FindFirstChildOfClass("Tool")
            local localGunName = localGunTool.Name


            local humanoid = character:FindFirstChildOfClass("Humanoid")
            if humanoid then humanoid:UnequipTools() end
            BackpackRemote:InvokeServer("Store", localGunName)
            task.wait(0.5)


            task.spawn(function()
                InventoryRemote:FireServer("Change", localGunName, "Backpack", true)
            end)
            task.wait(1.2)


            BackpackRemote:InvokeServer("Grab", localGunName)
        end


        task.wait(1)


        pcall(function()
            local marketGui = Player.PlayerGui:FindFirstChild("Bronx Market 2")
            if marketGui then
                local selectedGun = marketGui.Body.Frames.Market.TextLabel and marketGui.Body.Frames.Market.TextLabel.Text:match("Picked: (.+)")
                if selectedGun then
                    local gunButton = marketGui.Body.Frames.Guns.ScrollingFrame:FindFirstChild(selectedGun)
                    if gunButton then
                        for _, connection in pairs(getconnections(gunButton.MouseButton1Click)) do
                            connection:Fire()
                        end
                    end
                end
            end
        end)


        setStatus("Dupe completed!")


        Cooldown = false
        
        task.wait(2.4)


        local player = game:GetService("Players").LocalPlayer


        task.spawn(function()
            while task.wait() do
                if getgenv().SwimMethod then
                    local player = game:GetService("Players").LocalPlayer
                    if player and player.Character and player.Character:FindFirstChild("Humanoid") then
                        player.Character.Humanoid:ChangeState(Enum.HumanoidStateType.FallingDown)
                    end
                end
            end
        end)


        task.spawn(function()
            if player.Character and player.Character:FindFirstChild("Humanoid") and player.Character:FindFirstChild("HumanoidRootPart") then
                getgenv().SwimMethod = true
                task.wait(1)
                player.Character.HumanoidRootPart.CFrame = CFrame.new(-185, 295, -998)
                task.wait(0.1)
                getgenv().SwimMethod = false
            end
        end)
        local map = workspace:FindFirstChild("1# Map")
        task.wait(1)


        if map then
            local children = map:GetChildren()
            local obj = children[752] and children[752]:GetChildren()[5]
            if obj and obj:FindFirstChild("ChestClicker") and obj.ChestClicker:FindFirstChild("Items_aa75") then
                local prompt = obj.ChestClicker.Items_aa75
                if typeof(prompt) == "Instance" and prompt:IsA("ProximityPrompt") then
                    fireproximityprompt(prompt)
                    task.wait(0.25)
                end
            end
        end


        local VirtualInputManager = game:GetService("VirtualInputManager")
        local Backpack = game:GetService("Players").LocalPlayer.Backpack
        local toolNameCounts = {}
        local toolNameToTools = {}


        for _, item in ipairs(Backpack:GetChildren()) do
            if item:IsA("Tool") and item:FindFirstChild("GunScript_Local") then
                toolNameCounts[item.Name] = (toolNameCounts[item.Name] or 0) + 1
                toolNameToTools[item.Name] = item
            end
        end


        local playerGui = game:GetService("Players").LocalPlayer.PlayerGui
        local backpackFrame = playerGui:FindFirstChild("Inventory") and 
            playerGui.Inventory:FindFirstChild("Background") and 
            playerGui.Inventory.Background:FindFirstChild("Front") and 
            playerGui.Inventory.Background.Front:FindFirstChild("BackpackFrame")


        if backpackFrame then
            for _, button in ipairs(backpackFrame:GetChildren()) do
                if button:IsA("TextButton") and toolNameCounts[button.Text] and toolNameCounts[button.Text] > 1 then
                    if button.AbsoluteSize then
                        local absPos = button.AbsolutePosition
                        local absSize = button.AbsoluteSize
                        local clickX = absPos.X + absSize.X / 3
                        local clickY = absPos.Y + absSize.Y / 1


                        VirtualInputManager:SendMouseButtonEvent(clickX, clickY, 0, true, game, 0)
                        task.wait(0.1)
                        VirtualInputManager:SendMouseButtonEvent(clickX, clickY, 0, false, game, 0)
                        break
                    end
                end
            end
        end


        task.wait()


        local closeButton = playerGui:FindFirstChild("Inventory") and 
            playerGui.Inventory:FindFirstChild("Background") and 
            playerGui.Inventory.Background:FindFirstChild("Front") and 
            playerGui.Inventory.Background.Front:FindFirstChild("Close")


        if closeButton and closeButton.AbsoluteSize then
            local absPos = closeButton.AbsolutePosition
            local absSize = closeButton.AbsoluteSize
            local clickX = absPos.X + absSize.X / 3
            local clickY = absPos.Y + absSize.Y / 1


            VirtualInputManager:SendMouseButtonEvent(clickX, clickY, 0, true, game, 0)
            task.wait(0.1)
            VirtualInputManager:SendMouseButtonEvent(clickX, clickY, 0, false, game, 0)
        end


        return true
    end


    -- Manual Dupe Button
    local manualDupeBtn=Instance.new("TextButton")
    manualDupeBtn.Size=UDim2.new(1,0,0,32); manualDupeBtn.Position=UDim2.new(0,0,0,y)
    manualDupeBtn.BackgroundColor3=THEME.navBtnActive; manualDupeBtn.BorderSizePixel=0
    manualDupeBtn.Font=Enum.Font.GothamBlack; manualDupeBtn.TextSize=12; manualDupeBtn.TextColor3=THEME.textPrimary
    manualDupeBtn.Text="Duplicate Current Item"; manualDupeBtn.ZIndex=16; manualDupeBtn.Parent=page
    Instance.new("UICorner",manualDupeBtn).CornerRadius=UDim.new(0,7)
    table.insert(allTextLabels,manualDupeBtn)
    manualDupeBtn.MouseButton1Click:Connect(function()
        task.spawn(DupeCurrentItem)
    end)
    y=y+38


    -- Auto Dupe Toggle
    local AutoDupeCurrentItem = false
    makeToggle(page,"Auto Duplicate Current Item",y,false,function(v)
        AutoDupeCurrentItem = v
        if v then
            task.spawn(function()
                while AutoDupeCurrentItem do
                    local Player = Players.LocalPlayer
                    local Character = Player.Character
                    if not Character then
                        AutoDupeCurrentItem = false
                        break
                    end
                    local Tool = Character:FindFirstChildOfClass("Tool")
                    if not Tool then
                        for _, item in ipairs(Player.Backpack:GetChildren()) do
                            if item:IsA("Tool") and item:FindFirstChild("GunScript_Local") then
                                local humanoid = Character:FindFirstChildOfClass("Humanoid")
                                if humanoid then
                                    humanoid:EquipTool(item)
                                    task.wait(0.4)
                                end
                                Tool = item
                                break
                            end
                        end
                    end
                    if not Tool then
                        AutoDupeCurrentItem = false
                        break
                    end
                    DupeCurrentItem()
                    task.wait(2.75)
                end
            end)
        end
    end); y=y+42


    local dupeInfoLbl=Instance.new("TextLabel")
    dupeInfoLbl.Size=UDim2.new(1,0,0,14); dupeInfoLbl.Position=UDim2.new(0,0,0,y)
    dupeInfoLbl.BackgroundTransparency=1; dupeInfoLbl.Font=Enum.Font.Gotham; dupeInfoLbl.TextSize=10
    dupeInfoLbl.TextColor3=THEME.textSecond; dupeInfoLbl.TextXAlignment=Enum.TextXAlignment.Left
    dupeInfoLbl.Text="Tip: Equip the item you want to duplicate. May take few tries!"; dupeInfoLbl.ZIndex=16; dupeInfoLbl.Parent=page
    table.insert(allTextLabels,dupeInfoLbl); y=y+20


    page.CanvasSize=UDim2.new(0,0,0,y+20)
end




-- ============================================================
-- PAGE: VICTIMS
-- ============================================================
do
    local page=pageFrames["Victims"]; local y=6
    local vicSelected=nil; local vicBtns={}
    local espBoxes={}; local espNameBoxes={}; local espObjects={}
    local espConn=nil; local espRunning=false




    makeSectionHeader(page,"Player Selection",y); y=y+30
    local vicStatusFrame=Instance.new("Frame")
    vicStatusFrame.Size=UDim2.new(1,0,0,30); vicStatusFrame.Position=UDim2.new(0,0,0,y)
    vicStatusFrame.BackgroundColor3=THEME.bgCardDark; vicStatusFrame.BackgroundTransparency=0.5
    vicStatusFrame.BorderSizePixel=0; vicStatusFrame.ZIndex=16; vicStatusFrame.Parent=page
    Instance.new("UICorner",vicStatusFrame).CornerRadius=UDim.new(0,7)
    local vsfs=Instance.new("UIStroke"); vsfs.Color=THEME.accentDim; vsfs.Thickness=1; vsfs.Transparency=0.5; vsfs.Parent=vicStatusFrame
    local vicStatusLbl=Instance.new("TextLabel")
    vicStatusLbl.Size=UDim2.new(1,-10,1,0); vicStatusLbl.Position=UDim2.new(0,8,0,0)
    vicStatusLbl.BackgroundTransparency=1; vicStatusLbl.Font=Enum.Font.GothamBold; vicStatusLbl.TextSize=12
    vicStatusLbl.TextColor3=THEME.textPrimary; vicStatusLbl.TextXAlignment=Enum.TextXAlignment.Left
    vicStatusLbl.TextYAlignment=Enum.TextYAlignment.Center; vicStatusLbl.Text="No player selected"; vicStatusLbl.ZIndex=17; vicStatusLbl.Parent=vicStatusFrame
    table.insert(allTextLabels,vicStatusLbl)
    y=y+36
    local vicListFrame=Instance.new("ScrollingFrame")
    vicListFrame.Size=UDim2.new(1,0,0,150); vicListFrame.Position=UDim2.new(0,0,0,y)
    vicListFrame.BackgroundColor3=THEME.bgCardDark; vicListFrame.BackgroundTransparency=0.5; vicListFrame.BorderSizePixel=0
    vicListFrame.ScrollBarThickness=3; vicListFrame.ScrollBarImageColor3=THEME.scrollBar
    vicListFrame.CanvasSize=UDim2.new(0,0,0,0); vicListFrame.ZIndex=16; vicListFrame.Parent=page
    Instance.new("UICorner",vicListFrame).CornerRadius=UDim.new(0,7)
    local vlfs=Instance.new("UIStroke"); vlfs.Color=THEME.accentDim; vlfs.Thickness=1; vlfs.Transparency=0.5; vlfs.Parent=vicListFrame
    y=y+156
    local function refreshVicHighlights()
        for _,pb in ipairs(vicBtns) do
            if pb and pb.Parent then
                if vicSelected and pb.Name=="vBtn_"..vicSelected.Name then
                    tween(pb,{BackgroundColor3=THEME.navBtnActive},0.12):Play()
                else tween(pb,{BackgroundColor3=THEME.bgCard},0.12):Play() end
            end
        end
    end
    local function refreshVicList()
        for _,c in ipairs(vicListFrame:GetChildren()) do c:Destroy() end
        vicBtns={}; local py=4
        local plrList=Players:GetPlayers()
        vicListFrame.CanvasSize=UDim2.new(0,0,0,#plrList*32)
        for _,p in ipairs(plrList) do
            if p~=LocalPlayer then
                local pb=Instance.new("TextButton")
                pb.Size=UDim2.new(1,-8,0,26); pb.Position=UDim2.new(0,4,0,py)
                pb.BackgroundColor3=THEME.bgCard; pb.BackgroundTransparency=0.6; pb.BorderSizePixel=0
                pb.Font=Enum.Font.GothamBold; pb.TextSize=12; pb.TextColor3=THEME.textPrimary
                pb.Text="  "..p.Name; pb.TextXAlignment=Enum.TextXAlignment.Left; pb.AutoButtonColor=false
                pb.Name="vBtn_"..p.Name; pb.ZIndex=17; pb.Parent=vicListFrame
                Instance.new("UICorner",pb).CornerRadius=UDim.new(0,5)
                table.insert(allTextLabels,pb); table.insert(vicBtns,pb)
                pb.MouseButton1Click:Connect(function()
                    vicSelected=p; vicStatusLbl.Text="Selected: "..p.Name; refreshVicHighlights()
                end); py=py+30
            end
        end
    end
    refreshVicList()
    local vicBtnRow=makeRow(page,y); y=y+36
    makeActionBtn(vicBtnRow,"Refresh",0,0,105,Color3.fromRGB(40,20,80),function()
        refreshVicList(); refreshVicHighlights(); Notify("Player list refreshed")
    end)
    makeActionBtn(vicBtnRow,"Deselect",111,0,105,Color3.fromRGB(80,20,40),function()
        vicSelected=nil; vicStatusLbl.Text="No player selected"; refreshVicHighlights()
    end)
    task.spawn(function() while task.wait(5) do refreshVicList(); refreshVicHighlights() end end)
    Players.PlayerRemoving:Connect(function(p)
        if vicSelected==p then vicSelected=nil; vicStatusLbl.Text="No player selected" end; refreshVicList()
    end)




    local function getVic()
        if not vicSelected then Notify("Select a player first!"); return nil end; return vicSelected
    end
    local function getVicRoot(p) local char=p and p.Character; return char and char:FindFirstChild("HumanoidRootPart") end
    local function getMyRoot() local char=LocalPlayer.Character; return char and char:FindFirstChild("HumanoidRootPart") end




    makeSectionHeader(page,"Teleport Actions",y); y=y+30
    local tpRow1=makeRow(page,y); y=y+36
    makeActionBtn(tpRow1,"TP to Player",0,0,140,Color3.fromRGB(40,20,90),function()
        local p=getVic(); if not p then return end; local r=getVicRoot(p)
        if not r then Notify(p.Name.." has no character"); return end
        noClipTp(r.Position+Vector3.new(3,0,0)); Notify("TP → "..p.Name)
    end)
    makeActionBtn(tpRow1,"Bring to Me",146,0,130,Color3.fromRGB(50,20,100),function()
        local p=getVic(); if not p then return end
        local myRoot=getMyRoot(); local vicRoot=getVicRoot(p)
        if not myRoot or not vicRoot then return end
        pcall(function() vicRoot.CFrame=myRoot.CFrame+Vector3.new(3,0,0) end); Notify("Brought "..p.Name)
    end)
    makeActionBtn(tpRow1,"TP Behind",282,0,100,Color3.fromRGB(35,18,75),function()
        local p=getVic(); if not p then return end; local r=getVicRoot(p); if not r then return end
        noClipTp((r.CFrame*CFrame.new(0,0,4)).Position); Notify("TP behind "..p.Name)
    end)
    local tpRow2=makeRow(page,y); y=y+36
    local followActive=false; local followLoop=nil
    local followBtn=makeActionBtn(tpRow2,"Follow: OFF",0,0,130,Color3.fromRGB(30,15,60),function() end)
    followBtn.MouseButton1Click:Connect(function()
        followActive=not followActive; followBtn.Text=followActive and "Follow: ON" or "Follow: OFF"
        tween(followBtn,{BackgroundColor3=followActive and THEME.navBtnActive or Color3.fromRGB(30,15,60)},0.12):Play()
        if followActive then
            followLoop=task.spawn(function()
                while followActive do
                    local p=vicSelected; if p then local r=getVicRoot(p); local myRoot=getMyRoot()
                        if r and myRoot then pcall(function() myRoot.CFrame=r.CFrame*CFrame.new(3,0,3) end) end
                    end; task.wait(0.1)
                end
            end)
        else if followLoop then pcall(function() task.cancel(followLoop) end); followLoop=nil end end
    end)
    makeActionBtn(tpRow2,"Bring All",136,0,112,Color3.fromRGB(40,18,80),function()
        local myRoot=getMyRoot(); if not myRoot then return end; local n=0
        for _,p in ipairs(Players:GetPlayers()) do
            if p~=LocalPlayer then local r=getVicRoot(p)
                if r then pcall(function() r.CFrame=myRoot.CFrame+Vector3.new(math.random(-5,5),0,math.random(-5,5)) end); n=n+1 end
            end
        end; Notify("Brought "..n.." players")
    end)
    makeActionBtn(tpRow2,"TP All Spawn",254,0,130,Color3.fromRGB(30,14,66),function()
        local sp=workspace:FindFirstChild("SpawnLocation"); local dest=sp and sp.Position or Vector3.new(0,10,0); local n=0
        for _,p in ipairs(Players:GetPlayers()) do
            if p~=LocalPlayer then local r=getVicRoot(p)
                if r then pcall(function() r.CFrame=CFrame.new(dest+Vector3.new(math.random(-8,8),2,math.random(-8,8))) end); n=n+1 end
            end
        end; Notify("TP "..n.." to spawn")
    end)




    makeSectionHeader(page,"Combat Actions",y); y=y+30
    local function killPlayer(p)
        local char=p and p.Character; local hum=char and char:FindFirstChildOfClass("Humanoid")
        if not hum then return false end; pcall(function() hum.Health=0 end)
        local RS2=game:GetService("ReplicatedStorage")
        for _,d in ipairs(RS2:GetDescendants()) do
            if d:IsA("RemoteEvent") and (d.Name:lower():find("damage") or d.Name:lower():find("kill")) then
                pcall(function() d:FireServer(p,9999) end); pcall(function() d:FireServer(char,9999) end)
            end
        end; return true
    end
    local combatRow1=makeRow(page,y); y=y+36
    makeActionBtn(combatRow1,"Kill",0,0,80,Color3.fromRGB(120,20,40),function()
        local p=getVic(); if not p then return end; killPlayer(p); Notify("Killed "..p.Name)
    end)
    makeActionBtn(combatRow1,"Kill All",86,0,80,Color3.fromRGB(100,14,34),function()
        local n=0; for _,p in ipairs(Players:GetPlayers()) do
            if p~=LocalPlayer then if killPlayer(p) then n=n+1 end; task.wait(0.05) end
        end; Notify("Killed "..n.." players")
    end)
    makeActionBtn(combatRow1,"Fling",172,0,80,Color3.fromRGB(100,50,20),function()
        local p=getVic(); if not p then return end
        local char=p.Character; local root=char and char:FindFirstChild("HumanoidRootPart"); if not root then return end
        pcall(function()
            local bv=Instance.new("BodyVelocity"); bv.MaxForce=Vector3.new(9e9,9e9,9e9)
            bv.Velocity=Vector3.new(math.random(-1,1)*800,600,math.random(-1,1)*800)
            bv.Parent=root; game:GetService("Debris"):AddItem(bv,0.2)
        end); Notify("Flung "..p.Name)
    end)
    makeActionBtn(combatRow1,"Fling All",258,0,90,Color3.fromRGB(80,40,14),function()
        for _,p in ipairs(Players:GetPlayers()) do
            if p~=LocalPlayer then local char=p.Character; local root=char and char:FindFirstChild("HumanoidRootPart")
                if root then pcall(function()
                    local bv=Instance.new("BodyVelocity"); bv.MaxForce=Vector3.new(9e9,9e9,9e9)
                    bv.Velocity=Vector3.new(math.random(-1,1)*800,600,math.random(-1,1)*800)
                    bv.Parent=root; game:GetService("Debris"):AddItem(bv,0.2)
                end) end
            end
        end; Notify("Flung everyone")
    end)
    local combatRow2=makeRow(page,y); y=y+36
    makeActionBtn(combatRow2,"Freeze",0,0,90,Color3.fromRGB(20,30,100),function()
        local p=getVic(); if not p then return end; local char=p.Character
        local root=char and char:FindFirstChild("HumanoidRootPart"); if not root then return end
        local was=root.Anchored; pcall(function() root.Anchored=not was end)
        Notify(p.Name..(was and " unfrozen" or " frozen"))
    end)
    makeActionBtn(combatRow2,"Freeze All",96,0,100,Color3.fromRGB(16,26,90),function()
        local n=0; for _,p in ipairs(Players:GetPlayers()) do
            if p~=LocalPlayer then local char=p.Character; local root=char and char:FindFirstChild("HumanoidRootPart")
                if root then pcall(function() root.Anchored=true end); n=n+1 end end
        end; Notify("Froze "..n.." players")
    end)
    makeActionBtn(combatRow2,"Unfreeze All",202,0,110,Color3.fromRGB(30,60,100),function()
        for _,p in ipairs(Players:GetPlayers()) do
            if p~=LocalPlayer then local char=p.Character; local root=char and char:FindFirstChild("HumanoidRootPart")
                if root then pcall(function() root.Anchored=false end) end end
        end; Notify("Unfroze everyone")
    end)
    makeActionBtn(combatRow2,"Spin",318,0,56,Color3.fromRGB(80,20,80),function()
        local p=getVic(); if not p then return end
        task.spawn(function()
            for i=1,40 do local root=getVicRoot(p); if not root then break end
                pcall(function() root.CFrame=root.CFrame*CFrame.fromEulerAnglesXYZ(0,0.4,0) end); task.wait(0.02)
            end
        end); Notify("Spun "..p.Name)
    end)




    makeSectionHeader(page,"ESP",y); y=y+30
    local function clearESP()
        for _,b in ipairs(espBoxes) do pcall(function() b:Destroy() end) end; espBoxes={}
        for _,b in ipairs(espNameBoxes) do pcall(function() b:Destroy() end) end; espNameBoxes={}; espObjects={}
    end
    local function buildESPForPlayer(p,showBox,showName,showHealth)
        local char=p.Character; if not char then return end
        local head=char:FindFirstChild("Head"); local entry={player=p}
        if showBox then pcall(function()
            local b=Instance.new("SelectionBox"); b.Name="PercESP_"..p.Name; b.Adornee=char
            b.Color3=THEME.accentBright; b.LineThickness=0.04; b.SurfaceTransparency=0.85; b.SurfaceColor3=b.Color3; b.Parent=gui
            entry.box=b; table.insert(espBoxes,b)
        end) end
        if (showName or showHealth) and head then pcall(function()
            local b=Instance.new("BillboardGui"); b.Name="PercESPBill_"..p.Name
            b.Size=UDim2.new(0,120,0,showHealth and 44 or 24); b.StudsOffset=Vector3.new(0,3.5,0)
            b.Adornee=head; b.AlwaysOnTop=true; b.Parent=gui
            if showName then
                local t=Instance.new("TextLabel"); t.Size=UDim2.new(1,0,0,20)
                t.BackgroundTransparency=1; t.Text=p.Name; t.TextColor3=THEME.textPrimary
                t.Font=Enum.Font.GothamBold; t.TextSize=13; t.Parent=b; entry.nameLbl=t
            end
            if showHealth then
                local hum=char:FindFirstChildOfClass("Humanoid")
                local t2=Instance.new("TextLabel"); t2.Size=UDim2.new(1,0,0,18); t2.Position=UDim2.new(0,0,0,22)
                t2.BackgroundTransparency=1; t2.Text=hum and (math.floor(hum.Health).."hp") or "?"
                t2.TextColor3=THEME.textAccent; t2.Font=Enum.Font.GothamBold; t2.TextSize=11; t2.Parent=b; entry.hpLbl=t2
            end
            entry.bill=b; table.insert(espNameBoxes,b)
        end) end
        espObjects[p.UserId]=entry
    end
    local espBoxOn=false; local espNameOn=false; local espHealthOn=false
    local function startESP(showBox,showName,showHealth)
        clearESP(); espRunning=true
        if espConn then espConn:Disconnect(); espConn=nil end
        for _,p in ipairs(Players:GetPlayers()) do
            if p~=LocalPlayer then buildESPForPlayer(p,showBox,showName,showHealth) end
        end
        local joinConn=Players.PlayerAdded:Connect(function(p)
            task.wait(1); if espRunning then buildESPForPlayer(p,showBox,showName,showHealth) end
        end)
        espConn=RunService.Heartbeat:Connect(function()
            if not espRunning then espConn:Disconnect(); espConn=nil; joinConn:Disconnect(); return end
            for _,p in ipairs(Players:GetPlayers()) do
                if p~=LocalPlayer then
                    local entry=espObjects[p.UserId]
                    local isSelected=vicSelected and p==vicSelected
                    local col=isSelected and Color3.fromRGB(255,60,150) or THEME.accentBright
                    local nameCol=isSelected and Color3.fromRGB(255,100,180) or THEME.textPrimary
                    if not entry or (p.Character and entry.box and entry.box.Adornee~=p.Character) then
                        if entry then
                            if entry.box then pcall(function() entry.box:Destroy() end) end
                            if entry.bill then pcall(function() entry.bill:Destroy() end) end
                        end
                        buildESPForPlayer(p,showBox,showName,showHealth); entry=espObjects[p.UserId]
                    end
                    if entry then
                        if entry.box then pcall(function() entry.box.Color3=col; entry.box.SurfaceColor3=col end) end
                        if entry.nameLbl then pcall(function() entry.nameLbl.TextColor3=nameCol end) end
                        if entry.hpLbl and p.Character then
                            local hum=p.Character:FindFirstChildOfClass("Humanoid")
                            if hum then pcall(function()
                                entry.hpLbl.Text=math.floor(hum.Health).."/"..math.floor(hum.MaxHealth)
                                local pct=hum.Health/math.max(hum.MaxHealth,1)
                                entry.hpLbl.TextColor3=Color3.fromRGB(math.floor(255*(1-pct)),math.floor(100*pct),math.floor(200*pct))
                            end) end
                        end
                    end
                end
            end
        end)
    end
    local function updateESP()
        if espBoxOn or espNameOn then startESP(espBoxOn,espNameOn,espHealthOn)
        else espRunning=false; clearESP() end
    end
    local espRow1=makeRow(page,y); y=y+36
    local espBoxBtn=makeActionBtn(espRow1,"Box ESP: OFF",0,0,128,Color3.fromRGB(30,15,60),function() end)
    espBoxBtn.MouseButton1Click:Connect(function()
        espBoxOn=not espBoxOn; espBoxBtn.Text=espBoxOn and "Box ESP: ON" or "Box ESP: OFF"
        tween(espBoxBtn,{BackgroundColor3=espBoxOn and THEME.navBtnActive or Color3.fromRGB(30,15,60)},0.12):Play()
        updateESP(); Notify("Box ESP "..(espBoxOn and "ON" or "OFF"))
    end)
    local espNameBtn=makeActionBtn(espRow1,"Name ESP: OFF",134,0,128,Color3.fromRGB(30,15,60),function() end)
    espNameBtn.MouseButton1Click:Connect(function()
        espNameOn=not espNameOn; espNameBtn.Text=espNameOn and "Name ESP: ON" or "Name ESP: OFF"
        tween(espNameBtn,{BackgroundColor3=espNameOn and THEME.navBtnActive or Color3.fromRGB(30,15,60)},0.12):Play()
        updateESP(); Notify("Name ESP "..(espNameOn and "ON" or "OFF"))
    end)
    local espHealthBtn=makeActionBtn(espRow1,"HP ESP: OFF",268,0,112,Color3.fromRGB(30,15,60),function() end)
    espHealthBtn.MouseButton1Click:Connect(function()
        espHealthOn=not espHealthOn; espHealthBtn.Text=espHealthOn and "HP ESP: ON" or "HP ESP: OFF"
        tween(espHealthBtn,{BackgroundColor3=espHealthOn and THEME.navBtnActive or Color3.fromRGB(30,15,60)},0.12):Play()
        updateESP(); Notify("HP ESP "..(espHealthOn and "ON" or "OFF"))
    end)
    local espRow2=makeRow(page,y); y=y+36
    local chamsActive=false; local chamsConn=nil
    local chamsBtn=makeActionBtn(espRow2,"Chams: OFF",0,0,120,Color3.fromRGB(30,15,60),function() end)
    chamsBtn.MouseButton1Click:Connect(function()
        chamsActive=not chamsActive; chamsBtn.Text=chamsActive and "Chams: ON" or "Chams: OFF"
        tween(chamsBtn,{BackgroundColor3=chamsActive and THEME.navBtnActive or Color3.fromRGB(30,15,60)},0.12):Play()
        if chamsActive then
            if chamsConn then chamsConn:Disconnect() end
            chamsConn=RunService.RenderStepped:Connect(function()
                if not chamsActive then chamsConn:Disconnect(); return end
                for _,p in ipairs(Players:GetPlayers()) do
                    if p~=LocalPlayer and p.Character then
                        for _,part in ipairs(p.Character:GetDescendants()) do
                            if part:IsA("BasePart") and part.Name~="HumanoidRootPart" then
                                pcall(function()
                                    part.Material=Enum.Material.Neon
                                    part.Color=(vicSelected and p==vicSelected) and Color3.fromRGB(255,60,150) or THEME.accentBright
                                end)
                            end
                        end
                    end
                end
            end); Notify("Chams ON")
        else
            if chamsConn then chamsConn:Disconnect(); chamsConn=nil end
            for _,p in ipairs(Players:GetPlayers()) do
                if p~=LocalPlayer and p.Character then
                    for _,part in ipairs(p.Character:GetDescendants()) do
                        if part:IsA("BasePart") then
                            pcall(function() part.Material=Enum.Material.SmoothPlastic; part.Color=Color3.fromRGB(163,162,165) end)
                        end
                    end
                end
            end; Notify("Chams OFF")
        end
    end)
    makeActionBtn(espRow2,"Highlight All",126,0,120,Color3.fromRGB(40,18,80),function()
        for _,p in ipairs(Players:GetPlayers()) do
            if p~=LocalPlayer and p.Character then
                pcall(function()
                    local h=p.Character:FindFirstChildOfClass("Highlight")
                    if h then h:Destroy(); return end
                    local newH=Instance.new("Highlight"); newH.FillColor=THEME.accent
                    newH.OutlineColor=THEME.accentBright; newH.FillTransparency=0.6
                    newH.Adornee=p.Character; newH.Parent=p.Character
                end)
            end
        end; Notify("Toggled highlights")
    end)
    makeActionBtn(espRow2,"Clear ESP",252,0,90,Color3.fromRGB(80,20,40),function()
        espBoxOn=false; espNameOn=false; espHealthOn=false; chamsActive=false; espRunning=false
        espBoxBtn.Text="Box ESP: OFF"; espNameBtn.Text="Name ESP: OFF"; espHealthBtn.Text="HP ESP: OFF"; chamsBtn.Text="Chams: OFF"
        clearESP(); if chamsConn then chamsConn:Disconnect(); chamsConn=nil end; Notify("All ESP cleared")
    end)




    makeSectionHeader(page,"Misc Actions",y); y=y+30
    local miscRow=makeRow(page,y); y=y+36
    makeActionBtn(miscRow,"Steal Tools",0,0,112,Color3.fromRGB(70,44,20),function()
        local p=getVic(); if not p then return end; local char=p.Character; if not char then return end
        local myChar=LocalPlayer.Character; local myHum=myChar and myChar:FindFirstChildOfClass("Humanoid"); local n=0
        local tools={}
        for _,tool in ipairs(char:GetChildren()) do if tool:IsA("Tool") then table.insert(tools,tool) end end
        pcall(function() for _,tool in ipairs(p.Backpack:GetChildren()) do if tool:IsA("Tool") then table.insert(tools,tool) end end end)
        for _,tool in ipairs(tools) do
            pcall(function() tool.Parent=LocalPlayer.Backpack; n=n+1 end)
            if myHum then
                local handle=tool:FindFirstChild("Handle") or tool:FindFirstChildOfClass("BasePart")
                if handle then pcall(function()
                    local myRoot=myChar:FindFirstChild("HumanoidRootPart"); local orig=myRoot and myRoot.CFrame
                    if myRoot then myRoot.CFrame=handle.CFrame+Vector3.new(0,2,0) end
                    task.wait(0.05); myHum:EquipTool(tool); task.wait(0.05)
                    if myRoot and orig then myRoot.CFrame=orig end
                end) end
            end; task.wait(0.05)
        end; Notify("Steal attempt: "..#tools.." tools from "..p.Name)
    end)
    makeActionBtn(miscRow,"Steal All",118,0,96,Color3.fromRGB(56,36,10),function()
        local myChar=LocalPlayer.Character; local myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
        local myHum=myChar and myChar:FindFirstChildOfClass("Humanoid"); local n=0
        for _,obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("Tool") then
                local isOwned=false
                for _,pl in ipairs(Players:GetPlayers()) do
                    if obj.Parent==pl.Backpack or obj.Parent==pl.Character then
                        isOwned=true
                        if pl~=LocalPlayer then
                            pcall(function() obj.Parent=LocalPlayer.Backpack; n=n+1 end)
                            if myHum then
                                local handle=obj:FindFirstChild("Handle") or obj:FindFirstChildOfClass("BasePart")
                                if handle and myRoot then pcall(function()
                                    local orig=myRoot.CFrame; myRoot.CFrame=handle.CFrame+Vector3.new(0,2,0)
                                    task.wait(0.04); myHum:EquipTool(obj); task.wait(0.04); myRoot.CFrame=orig
                                end) end
                            end
                        end; break
                    end
                end
                if not isOwned and myRoot then
                    local handle=obj:FindFirstChild("Handle") or obj:FindFirstChildOfClass("BasePart")
                    if handle then pcall(function()
                        local orig=myRoot.CFrame; myRoot.CFrame=handle.CFrame+Vector3.new(0,2,0)
                        task.wait(0.04); if myHum then myHum:EquipTool(obj) end; task.wait(0.04); myRoot.CFrame=orig; n=n+1
                    end) end
                end; task.wait(0.02)
            end
        end; Notify("Steal All: "..n.." tools")
    end)
    makeActionBtn(miscRow,"Spectate",220,0,92,Color3.fromRGB(20,14,60),function()
        local p=getVic(); if not p then return end; local char=p.Character
        local root=char and char:FindFirstChild("HumanoidRootPart"); if not root then return end
        pcall(function()
            workspace.CurrentCamera.CameraSubject=char:FindFirstChildOfClass("Humanoid") or root
            workspace.CurrentCamera.CameraType=Enum.CameraType.Follow
        end); Notify("Spectating "..p.Name)
    end)
    local misc2Row=makeRow(page,y); y=y+36
    makeActionBtn(misc2Row,"Unspectate",0,0,104,Color3.fromRGB(14,10,50),function()
        pcall(function()
            local char=LocalPlayer.Character; local hum=char and char:FindFirstChildOfClass("Humanoid")
            workspace.CurrentCamera.CameraSubject=hum or (char and char:FindFirstChild("HumanoidRootPart"))
            workspace.CurrentCamera.CameraType=Enum.CameraType.Custom
        end); Notify("Camera restored")
    end)
    local loopKillActive=false; local loopKillLoop=nil
    local lkb=makeActionBtn(misc2Row,"Loop Kill: OFF",110,0,122,Color3.fromRGB(100,14,28),function() end)
    lkb.MouseButton1Click:Connect(function()
        loopKillActive=not loopKillActive; lkb.Text=loopKillActive and "Loop Kill: ON" or "Loop Kill: OFF"
        tween(lkb,{BackgroundColor3=loopKillActive and Color3.fromRGB(160,20,40) or Color3.fromRGB(100,14,28)},0.12):Play()
        if loopKillActive then
            loopKillLoop=task.spawn(function()
                while loopKillActive do local p=vicSelected; if p then killPlayer(p) end; task.wait(0.5) end
            end); Notify("Loop kill → "..(vicSelected and vicSelected.Name or "nobody"))
        else if loopKillLoop then pcall(function() task.cancel(loopKillLoop) end); loopKillLoop=nil end; Notify("Loop kill stopped") end
    end)
    local lkaActive=false; local lkaLoop=nil
    local lkab=makeActionBtn(misc2Row,"Loop Kill All: OFF",238,0,146,Color3.fromRGB(80,10,20),function() end)
    lkab.TextSize=10
    lkab.MouseButton1Click:Connect(function()
        lkaActive=not lkaActive; lkab.Text=lkaActive and "Loop Kill All: ON" or "Loop Kill All: OFF"
        tween(lkab,{BackgroundColor3=lkaActive and Color3.fromRGB(140,16,30) or Color3.fromRGB(80,10,20)},0.12):Play()
        if lkaActive then
            lkaLoop=task.spawn(function()
                while lkaActive do for _,p in ipairs(Players:GetPlayers()) do if p~=LocalPlayer then killPlayer(p) end end; task.wait(0.5) end
            end); Notify("Loop kill ALL started")
        else if lkaLoop then pcall(function() task.cancel(lkaLoop) end); lkaLoop=nil end; Notify("Loop kill ALL stopped") end
    end)
    page.CanvasSize=UDim2.new(0,0,0,y+20)
end




-- ============================================================
-- PAGE: MISC
-- ============================================================
do
    local page=pageFrames["Misc"]; local y=6
    makeSectionHeader(page,"Fun Features",y); y=y+30
    makeToggle(page,"Spin Bot",y,false,function(v) Features.SpinBot=v end); y=y+42
    makeToggle(page,"Rainbow Character",y,false,function(v) Features.Rainbow=v end); y=y+42
    makeToggle(page,"Auto Clicker",y,false,function(v)
        Features.AutoClicker=v
        if v then task.spawn(function()
            while Features.AutoClicker do
                local vms=game:GetService("VirtualInputManager")
                pcall(function()
                    vms:SendMouseButtonEvent(0,0,0,true,game,1)
                    vms:SendMouseButtonEvent(0,0,0,false,game,1)
                end); task.wait(0.05)
            end
        end) end
        Notify("Auto Clicker "..(v and "Enabled" or "Disabled"))
    end); y=y+42
    makeToggle(page,"Rainbow Tools",y,false,function(v)
        Features.RainbowTools=v
        if v then task.spawn(function()
            while Features.RainbowTools do
                local hue=(tick()%5)/5
                for _,tool in pairs(LocalPlayer.Backpack:GetChildren()) do
                    if tool:IsA("Tool") then local part=tool:FindFirstChildWhichIsA("BasePart")
                        if part then pcall(function() part.Color=Color3.fromHSV(hue,1,1) end) end
                    end
                end
                local char=LocalPlayer.Character
                if char then for _,tool in pairs(char:GetChildren()) do
                    if tool:IsA("Tool") then local part=tool:FindFirstChildWhichIsA("BasePart")
                        if part then pcall(function() part.Color=Color3.fromHSV(hue,1,1) end) end
                    end
                end end
                task.wait(0.1)
            end
        end) end
    end); y=y+42
    y=y+10; makeSectionHeader(page,"Utility",y); y=y+30
    makeToggle(page,"Anti-Cheat Bypass",y,false,function(v)
        Features.AntiCheatBypass=v; Notify("Anti-Cheat Bypass "..(v and "Enabled" or "Disabled"))
    end); y=y+42
    local hubBtn=Instance.new("TextButton")
    hubBtn.Size=UDim2.new(0,190,0,34); hubBtn.Position=UDim2.new(0,0,0,y)
    hubBtn.BackgroundColor3=THEME.navBtnActive; hubBtn.BorderSizePixel=0
    hubBtn.Font=Enum.Font.GothamBold; hubBtn.TextSize=13; hubBtn.TextColor3=THEME.textPrimary
    hubBtn.Text="Script Hub (Coming Soon)"; hubBtn.ZIndex=16; hubBtn.Parent=page
    Instance.new("UICorner",hubBtn).CornerRadius=UDim.new(0,8)
    table.insert(allTextLabels,hubBtn)
    hubBtn.MouseButton1Click:Connect(function() Notify("Script Hub — Coming Soon!") end)
end




-- ============================================================
-- PAGE: SETTINGS
-- ============================================================
do
    local page=pageFrames["Settings"]; local y=6
    makeSectionHeader(page,"Theme Settings",y); y=y+30
    makeToggle(page,"RGB Theme (Stroke + Text)",y,false,function(v)
        Features.RGBTheme=v
        if not v then
            tween(mainStroke,{Color=THEME.accent},0.4):Play()
            for _,lbl in ipairs(allTextLabels) do
                pcall(function()
                    if lbl and lbl.Parent then
                        if lbl==titleLabel then lbl.TextColor3=THEME.accentBright
                        elseif lbl==subtitleLabel or lbl==displayNameLabel then lbl.TextColor3=THEME.textSecond
                        else lbl.TextColor3=THEME.textPrimary end
                    end
                end)
            end
        end
        Notify("RGB Theme "..(v and "Enabled" or "Disabled"))
    end); y=y+42
    makeSectionHeader(page,"UI Settings",y); y=y+30
    makeToggle(page,"Background Blur",y,false,function(v) blur.Enabled=v end); y=y+42
    makeSlider(page,"UI Transparency",0,80,8,y,function(v) Main.BackgroundTransparency=v/100 end); y=y+58
    makeSlider(page,"Background Image Opacity",0,90,30,y,function(v) bgImage.ImageTransparency=v/100 end); y=y+58
    makeSlider(page,"UI Overlay Opacity",0,80,45,y,function(v) bgOverlay.BackgroundTransparency=v/100 end); y=y+58
    local kbLabel=Instance.new("TextLabel")
    kbLabel.Size=UDim2.new(1,0,0,48); kbLabel.Position=UDim2.new(0,0,0,y)
    kbLabel.BackgroundTransparency=1; kbLabel.Font=Enum.Font.GothamBold; kbLabel.TextSize=11
    kbLabel.Text="RightControl = Toggle UI  |  RightAlt = Toggle Crosshair  |  V = Cycle Crosshair"
    kbLabel.TextColor3=THEME.textSecond; kbLabel.TextXAlignment=Enum.TextXAlignment.Left
    kbLabel.TextWrapped=true; kbLabel.ZIndex=16; kbLabel.Parent=page
    table.insert(allTextLabels,kbLabel)
end




-- ============================================================
-- PAGE: CREDITS
-- ============================================================
do
    local page=pageFrames["Credits"]
    local credFrame=Instance.new("Frame")
    credFrame.Size=UDim2.new(1,0,0,110); credFrame.Position=UDim2.new(0,0,0,12)
    credFrame.BackgroundColor3=THEME.bgCardDark; credFrame.BackgroundTransparency=0.4
    credFrame.BorderSizePixel=0; credFrame.ZIndex=16; credFrame.Parent=page
    Instance.new("UICorner",credFrame).CornerRadius=UDim.new(0,12)
    local cfS=Instance.new("UIStroke"); cfS.Color=THEME.accent; cfS.Thickness=1.5; cfS.Transparency=0.5; cfS.Parent=credFrame
    local cfG=Instance.new("UIGradient")
    cfG.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(36,20,72)),ColorSequenceKeypoint.new(1,Color3.fromRGB(10,7,18))})
    cfG.Rotation=135; cfG.Parent=credFrame
    local title=Instance.new("TextLabel")
    title.Size=UDim2.new(1,-20,0,46); title.Position=UDim2.new(0,12,0,8)
    title.BackgroundTransparency=1; title.Font=Enum.Font.GothamBlack; title.TextScaled=true
    title.TextColor3=THEME.textPrimary; title.Text="PERC.HUB"; title.ZIndex=17; title.Parent=credFrame
    table.insert(allTextLabels,title)
    local subT=Instance.new("TextLabel")
    subT.Size=UDim2.new(1,-20,0,20); subT.Position=UDim2.new(0,12,0,56)
    subT.BackgroundTransparency=1; subT.Font=Enum.Font.GothamBold; subT.TextSize=12
    subT.TextColor3=THEME.textAccent; subT.Text="Made by Percolization"; subT.TextXAlignment=Enum.TextXAlignment.Left
    subT.ZIndex=17; subT.Parent=credFrame; table.insert(allTextLabels,subT)
    local subT2=Instance.new("TextLabel")
    subT2.Size=UDim2.new(1,-20,0,16); subT2.Position=UDim2.new(0,12,0,78)
    subT2.BackgroundTransparency=1; subT2.Font=Enum.Font.Gotham; subT2.TextSize=10
    subT2.TextColor3=THEME.textSecond; subT2.Text="discord.gg/EaSnuqU3  •  v4.4  •  Tha Bronx 3 Edition"
    subT2.TextXAlignment=Enum.TextXAlignment.Left; subT2.ZIndex=17; subT2.Parent=credFrame; table.insert(allTextLabels,subT2)
    local copyBtn=Instance.new("TextButton")
    copyBtn.Size=UDim2.new(0,260,0,36); copyBtn.Position=UDim2.new(0,0,0,136)
    copyBtn.Text="Copy Discord Invite"; copyBtn.Font=Enum.Font.GothamBold; copyBtn.TextSize=13
    copyBtn.BackgroundColor3=THEME.navBtnActive; copyBtn.TextColor3=THEME.textPrimary
    copyBtn.BorderSizePixel=0; copyBtn.ZIndex=16; copyBtn.Parent=page
    Instance.new("UICorner",copyBtn).CornerRadius=UDim.new(0,9)
    table.insert(allTextLabels,copyBtn)
    copyBtn.MouseButton1Click:Connect(function()
        if setclipboard then pcall(function() setclipboard("discord.gg/EaSnuqU3") end) end
        Notify("Discord invite copied to clipboard!")
    end)
end




-- ── RGB Loop ──────────────────────────────────────────────────────
task.spawn(function()
    while task.wait(0.035) do
        if Features.RGBTheme then
            local hue=(tick()*0.1)%1
            mainStroke.Color=Color3.fromHSV(hue,0.7,1.0)
            local hue2=(tick()*0.15)%1
            for _,lbl in ipairs(allTextLabels) do
                pcall(function()
                    if lbl and lbl.Parent then lbl.TextColor3=Color3.fromHSV(hue2,0.6,1.0); hue2=(hue2+0.008)%1 end
                end)
            end
        end
    end
end)




-- ── RightControl: toggle UI ───────────────────────────────────────
local uiVisible=true
UserInputService.InputBegan:Connect(function(inp,gp)
    if gp then return end
    if inp.KeyCode==Enum.KeyCode.RightControl then
        uiVisible=not uiVisible
        Main.Visible=uiVisible
        Notify("PERC.HUB  •  "..(uiVisible and "Shown" or "Hidden"))
    end
end)




Notify("PERC.HUB Loaded  •  v4.4  •  RightControl = Toggle UI")




-- ── Crosshair (Pill selector) ─────────────────────────────────────
do
    local crosshairGui=Instance.new("ScreenGui")
    crosshairGui.Name="PercHubCrosshair"; crosshairGui.ResetOnSpawn=false
    crosshairGui.DisplayOrder=999; crosshairGui.IgnoreGuiInset=true
    crosshairGui.Parent=LocalPlayer:WaitForChild("PlayerGui")




    -- ────────────────────────────────────────────────────────────
    -- PILL DEFINITIONS
    -- M523 is oval shape to properly render with the standard oval handler.
    -- All pills include score lines, inner shadow rings, bevel highlights.
    -- ────────────────────────────────────────────────────────────
    local PILLS={
        -- 1. White PERCOCET oval - Oxycodone/Acetaminophen 10/325mg, off-white with slight cream tone
        {name="White PERCOCET",shape="oval",body=Color3.fromRGB(248,245,235),bevel=Color3.fromRGB(255,252,245),inner=Color3.fromRGB(235,230,215),stroke=Color3.fromRGB(195,188,165),text=Color3.fromRGB(145,135,110),dot=Color3.fromRGB(255,60,60),top="PERCOCET",bot="10/325",score=false},
        -- 2. Pink K56 circle - Oxycodone 10mg, pink with red undertones
        {name="Pink K56",shape="circle",body=Color3.fromRGB(255,160,185),bevel=Color3.fromRGB(255,195,215),inner=Color3.fromRGB(240,125,160),stroke=Color3.fromRGB(220,100,140),scoreC=Color3.fromRGB(185,60,100),text=Color3.fromRGB(140,30,70),dot=Color3.fromRGB(255,255,255),top="10 325",bot="K 56",score=true},
        -- 3. White M523 oval - Oxycodone 10mg, chalky white with subtle beige
        {name="White M523",shape="oval",body=Color3.fromRGB(245,242,232),bevel=Color3.fromRGB(255,254,248),inner=Color3.fromRGB(220,215,202),stroke=Color3.fromRGB(170,162,145),scoreC=Color3.fromRGB(120,112,98),text=Color3.fromRGB(80,72,62),dot=Color3.fromRGB(255,60,60),top="M523",bot="10",score=false},
        -- 4. Blue M30 circle - Oxycodone 30mg, light blue pharmaceutical tone
        {name="Blue M30",shape="circle",body=Color3.fromRGB(175,210,245),bevel=Color3.fromRGB(210,235,255),inner=Color3.fromRGB(130,175,225),stroke=Color3.fromRGB(95,150,215),scoreC=Color3.fromRGB(60,110,180),text=Color3.fromRGB(25,60,130),dot=Color3.fromRGB(255,255,255),top="M",bot="30",score=true},
        -- 5. Green S903 bar - Alprazolam 2mg, light green pharmaceutical bar with sections
        {name="Green S903",shape="bar",body=Color3.fromRGB(175,225,135),bevel=Color3.fromRGB(205,245,170),inner=Color3.fromRGB(135,190,95),stroke=Color3.fromRGB(105,160,70),scoreC=Color3.fromRGB(75,130,45),text=Color3.fromRGB(40,100,25),dot=Color3.fromRGB(255,60,60),secs={"S","90","3"}},
    }




    local currentPill=1; local crosshairVisible=true




    local pill=Instance.new("Frame")
    pill.Name="Pill"; pill.AnchorPoint=Vector2.new(0.5,0.5); pill.Position=UDim2.new(0.5,0,0.5,0)
    pill.BorderSizePixel=0; pill.ClipsDescendants=true; pill.Parent=crosshairGui




    local pillCorner=Instance.new("UICorner"); pillCorner.Parent=pill
    local pillStroke=Instance.new("UIStroke"); pillStroke.Thickness=2; pillStroke.Parent=pill




    local innerShadow=Instance.new("Frame")
    innerShadow.AnchorPoint=Vector2.new(0.5,0.5); innerShadow.Position=UDim2.new(0.5,0,0.5,0)
    innerShadow.BackgroundTransparency=1; innerShadow.BorderSizePixel=0; innerShadow.ZIndex=1; innerShadow.Parent=pill
    local innerShadowCorner=Instance.new("UICorner"); innerShadowCorner.Parent=innerShadow
    local innerShadowStroke=Instance.new("UIStroke"); innerShadowStroke.Thickness=1.2; innerShadowStroke.Parent=innerShadow




    local bevel=Instance.new("Frame")
    bevel.AnchorPoint=Vector2.new(0.5,0); bevel.Position=UDim2.new(0.5,0,0,2)
    bevel.BackgroundTransparency=0.55; bevel.BorderSizePixel=0; bevel.ZIndex=1; bevel.Parent=pill
    local bevelCorner=Instance.new("UICorner"); bevelCorner.Parent=bevel




    local scoreLine=Instance.new("Frame")
    scoreLine.AnchorPoint=Vector2.new(0.5,0.5); scoreLine.Position=UDim2.new(0.5,0,0.5,0)
    scoreLine.BorderSizePixel=0; scoreLine.ZIndex=3; scoreLine.Size=UDim2.new(0,0,0,0); scoreLine.Parent=pill




    local topLabel=Instance.new("TextLabel")
    topLabel.BackgroundTransparency=1; topLabel.Font=Enum.Font.GothamBlack
    topLabel.TextXAlignment=Enum.TextXAlignment.Center; topLabel.TextYAlignment=Enum.TextYAlignment.Center
    topLabel.ZIndex=4; topLabel.Parent=pill




    local botLabel=Instance.new("TextLabel")
    botLabel.BackgroundTransparency=1; botLabel.Font=Enum.Font.GothamBlack
    botLabel.TextXAlignment=Enum.TextXAlignment.Center; botLabel.TextYAlignment=Enum.TextYAlignment.Center
    botLabel.ZIndex=4; botLabel.Parent=pill




    local dot=Instance.new("Frame")
    dot.Size=UDim2.new(0,5,0,5); dot.AnchorPoint=Vector2.new(0.5,0.5)
    dot.Position=UDim2.new(0.5,0,0.5,0); dot.BorderSizePixel=0; dot.ZIndex=6; dot.Parent=pill
    Instance.new("UICorner",dot).CornerRadius=UDim.new(1,0)




    local dotCore=Instance.new("Frame")
    dotCore.Size=UDim2.new(0,2,0,2); dotCore.AnchorPoint=Vector2.new(0.5,0.5)
    dotCore.Position=UDim2.new(0.5,0,0.5,0); dotCore.BackgroundColor3=Color3.fromRGB(255,255,255)
    dotCore.BorderSizePixel=0; dotCore.ZIndex=7; dotCore.Parent=dot
    Instance.new("UICorner",dotCore).CornerRadius=UDim.new(1,0)




    local barScore1=Instance.new("Frame"); barScore1.AnchorPoint=Vector2.new(0.5,0.5); barScore1.BorderSizePixel=0
    barScore1.ZIndex=3; barScore1.Size=UDim2.new(0,0,0,0); barScore1.Parent=pill
    local barScore2=Instance.new("Frame"); barScore2.AnchorPoint=Vector2.new(0.5,0.5); barScore2.BorderSizePixel=0
    barScore2.ZIndex=3; barScore2.Size=UDim2.new(0,0,0,0); barScore2.Parent=pill




    local secLabels={}
    for i=1,3 do
        local lbl=Instance.new("TextLabel")
        lbl.BackgroundTransparency=1; lbl.Font=Enum.Font.GothamBlack
        lbl.TextXAlignment=Enum.TextXAlignment.Center; lbl.TextYAlignment=Enum.TextYAlignment.Center
        lbl.ZIndex=4; lbl.Size=UDim2.new(0,0,0,0); lbl.Parent=pill; secLabels[i]=lbl
    end




    local notifGui=Instance.new("ScreenGui")
    notifGui.Name="PillNotification"; notifGui.ResetOnSpawn=false
    notifGui.DisplayOrder=1000; notifGui.IgnoreGuiInset=true; notifGui.Parent=LocalPlayer:WaitForChild("PlayerGui")




    local notifFrame=Instance.new("Frame")
    notifFrame.Size=UDim2.new(0,210,0,40); notifFrame.Position=UDim2.new(0.5,0,0.85,0)
    notifFrame.AnchorPoint=Vector2.new(0.5,0.5); notifFrame.BackgroundColor3=Color3.fromRGB(10,7,18)
    notifFrame.BorderSizePixel=0; notifFrame.BackgroundTransparency=1; notifFrame.Parent=notifGui
    Instance.new("UICorner",notifFrame).CornerRadius=UDim.new(0,10)
    local notifStroke=Instance.new("UIStroke"); notifStroke.Color=THEME.accent; notifStroke.Thickness=2; notifStroke.Transparency=1; notifStroke.Parent=notifFrame
    local notifLabel=Instance.new("TextLabel")
    notifLabel.Size=UDim2.new(1,0,1,0); notifLabel.BackgroundTransparency=1
    notifLabel.Font=Enum.Font.GothamBold; notifLabel.TextSize=14
    notifLabel.TextColor3=THEME.accentBright; notifLabel.TextTransparency=1; notifLabel.Parent=notifFrame




    local function showNotification(text)
        notifLabel.Text=text
        TweenService:Create(notifFrame,TweenInfo.new(0.22),{BackgroundTransparency=0.15}):Play()
        TweenService:Create(notifStroke,TweenInfo.new(0.22),{Transparency=0.3}):Play()
        TweenService:Create(notifLabel,TweenInfo.new(0.22),{TextTransparency=0}):Play()
        task.wait(1.8)
        TweenService:Create(notifFrame,TweenInfo.new(0.3),{BackgroundTransparency=1}):Play()
        TweenService:Create(notifStroke,TweenInfo.new(0.3),{Transparency=1}):Play()
        TweenService:Create(notifLabel,TweenInfo.new(0.3),{TextTransparency=1}):Play()
    end




    local function applyPill(idx)
        local p=PILLS[idx]; currentPill=idx
        pill.BackgroundColor3=p.body; pillStroke.Color=p.stroke
        dot.BackgroundColor3=p.dot; bevel.BackgroundColor3=p.bevel; innerShadowStroke.Color=p.inner
        scoreLine.Size=UDim2.new(0,0,0,0); topLabel.Size=UDim2.new(0,0,0,0)
        botLabel.Size=UDim2.new(0,0,0,0); barScore1.Size=UDim2.new(0,0,0,0); barScore2.Size=UDim2.new(0,0,0,0)
        for _,l in ipairs(secLabels) do l.Size=UDim2.new(0,0,0,0) end
        if p.shape=="circle" then
            local D=60; pill.Size=UDim2.new(0,D,0,D); pillCorner.CornerRadius=UDim.new(1,0)
            innerShadow.Size=UDim2.new(0,D-6,0,D-6); innerShadowCorner.CornerRadius=UDim.new(1,0)
            bevel.Size=UDim2.new(0,D-14,0,D*0.28); bevelCorner.CornerRadius=UDim.new(1,0)
            if p.score then scoreLine.Size=UDim2.new(1,0,0,1.8); scoreLine.BackgroundColor3=p.scoreC end
            topLabel.Size=UDim2.new(1,0,0.5,-1); topLabel.Position=UDim2.new(0,0,0,0)
            topLabel.TextSize=9; topLabel.TextColor3=p.text; topLabel.Text=p.top
            botLabel.Size=UDim2.new(1,0,0.5,-1); botLabel.Position=UDim2.new(0,0,0.5,1)
            botLabel.TextSize=14; botLabel.TextColor3=p.text; botLabel.Text=p.bot
        elseif p.shape=="oval" then
            local W,H=96,48; pill.Size=UDim2.new(0,W,0,H); pillCorner.CornerRadius=UDim.new(0.5,0)
            innerShadow.Size=UDim2.new(0,W-6,0,H-6); innerShadowCorner.CornerRadius=UDim.new(0.5,0)
            bevel.Size=UDim2.new(0,W-20,0,H*0.3); bevelCorner.CornerRadius=UDim.new(0.5,0)
            topLabel.Size=UDim2.new(1,0,0.5,-1); topLabel.Position=UDim2.new(0,0,0,2)
            topLabel.TextSize=8; topLabel.TextColor3=p.text; topLabel.Text=p.top
            botLabel.Size=UDim2.new(1,0,0.5,-2); botLabel.Position=UDim2.new(0,0,0.5,1)
            botLabel.TextSize=10; botLabel.TextColor3=p.text; botLabel.Text=p.bot
        elseif p.shape=="bar" then
            local W,H=126,42; pill.Size=UDim2.new(0,W,0,H); pillCorner.CornerRadius=UDim.new(0,8)
            innerShadow.Size=UDim2.new(0,W-6,0,H-6); innerShadowCorner.CornerRadius=UDim.new(0,5)
            bevel.Size=UDim2.new(0,W-20,0,H*0.28); bevelCorner.CornerRadius=UDim.new(0,6)
            barScore1.Size=UDim2.new(0,1.8,1,0); barScore1.Position=UDim2.new(0,42,0.5,0); barScore1.BackgroundColor3=p.scoreC
            barScore2.Size=UDim2.new(0,1.8,1,0); barScore2.Position=UDim2.new(0,84,0.5,0); barScore2.BackgroundColor3=p.scoreC
            local sw=42
            for i,lbl in ipairs(secLabels) do
                lbl.Size=UDim2.new(0,sw,1,0); lbl.Position=UDim2.new(0,(i-1)*sw,0,0)
                lbl.TextSize=(p.secs[i]=="90") and 14 or 13; lbl.TextColor3=p.text; lbl.Text=p.secs[i]
            end
        end
        task.spawn(function() showNotification("Crosshair: "..p.name) end)
    end




    applyPill(1)




    RunService:BindToRenderStep("PercHubCrosshairFollow",Enum.RenderPriority.Input.Value+1,function()
        if not crosshairVisible then return end
        local mouse=UserInputService:GetMouseLocation()
        pill.Position=UDim2.new(0,mouse.X,0,mouse.Y)
    end)




    UserInputService.InputBegan:Connect(function(inp,gp)
        if gp then return end
        if inp.KeyCode==Enum.KeyCode.RightAlt then
            crosshairVisible=not crosshairVisible; pill.Visible=crosshairVisible
            task.spawn(function()
                if crosshairVisible then showNotification("Crosshair: "..PILLS[currentPill].name)
                else showNotification("Crosshair: OFF") end
            end)
        end
        if inp.KeyCode==Enum.KeyCode.V and crosshairVisible then
            currentPill=currentPill+1; if currentPill>#PILLS then currentPill=1 end; applyPill(currentPill)
        end
    end)
end




-- End of PERC.HUB v4.4
