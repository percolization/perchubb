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




-- ── Device Detection ──────────────────────────────────────────
local DeviceType = "Desktop"
local function detectDevice()
    local UserInputService = game:GetService("UserInputService")
    if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
        if UserInputService.AccelerometerEnabled then
            DeviceType = "Mobile"
        else
            DeviceType = "Tablet"
        end
    else
        DeviceType = "Desktop"
    end
    return DeviceType
end
detectDevice()




-- ── Teleport system ───────────────────────────────────────────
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
    WalkSpeedValue=16, HitboxSize=1, ESPColor=Color3.fromRGB(255, 255, 255),
}




-- ── Theme ─────────────────────────────────────────────────────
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




-- ── Root GUI ──────────────────────────────────────────────────
local gui = Instance.new("ScreenGui")
gui.Name           = "PercHub"
gui.ResetOnSpawn   = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.IgnoreGuiInset = true
gui.Parent         = LocalPlayer:WaitForChild("PlayerGui")




local blur = Instance.new("BlurEffect")
blur.Size = 14; blur.Enabled = false; blur.Parent = Lighting




-- ── Main Window (SMALLER SIZE) ────────────────────────────────
local Main = Instance.new("Frame")
Main.Name                   = "MainWindow"
Main.Size                   = UDim2.new(0, 600, 0, 500)  -- Reduced from 800x680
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
mainCorner.CornerRadius = UDim.new(0, 12)  -- Slightly smaller corner
mainCorner.Parent       = Main




local mainStroke = Instance.new("UIStroke")
mainStroke.Thickness    = 1.5
mainStroke.Color        = THEME.accent
mainStroke.Transparency = 0.2
mainStroke.Parent       = Main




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
headerStrip.Size                   = UDim2.new(1, 0, 0, 46)  -- Smaller header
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
headerDiv.Position         = UDim2.new(0, 0, 0, 46)
headerDiv.BackgroundColor3 = THEME.accent
headerDiv.BackgroundTransparency = 0.5
headerDiv.BorderSizePixel  = 0
headerDiv.ZIndex           = 14
headerDiv.Parent           = Main




local Nav = Instance.new("Frame")
Nav.Size             = UDim2.new(0, 140, 1, -52)  -- Smaller nav width
Nav.Position         = UDim2.new(0, 6, 0, 48)
Nav.BackgroundColor3 = THEME.bgNav
Nav.BackgroundTransparency = 0.3
Nav.BorderSizePixel  = 0
Nav.ZIndex           = 14
Nav.Parent           = Main
local navCorner = Instance.new("UICorner"); navCorner.CornerRadius = UDim.new(0, 8); navCorner.Parent = Nav
local navStrokeInst = Instance.new("UIStroke")
navStrokeInst.Color = THEME.navStroke; navStrokeInst.Thickness = 1; navStrokeInst.Transparency = 0.5; navStrokeInst.Parent = Nav

local navList = Instance.new("UIListLayout")
navList.SortOrder = Enum.SortOrder.LayoutOrder; navList.Padding = UDim.new(0, 3); navList.Parent = Nav




local ContentArea = Instance.new("Frame")
ContentArea.Name             = "Content"
ContentArea.Size             = UDim2.new(1, -152, 1, -52)  -- Adjusted for smaller nav
ContentArea.Position         = UDim2.new(0, 148, 0, 48)
ContentArea.BackgroundTransparency = 1
ContentArea.BorderSizePixel  = 0
ContentArea.ZIndex           = 14
ContentArea.Parent           = Main




local allTextLabels={}
local pageFrames={}; local navButtons={}
local RS=game:GetService("ReplicatedStorage")




local titleLabel=Instance.new("TextLabel")
titleLabel.Size=UDim2.new(0,180,0,22); titleLabel.Position=UDim2.new(0,10,0,6)
titleLabel.BackgroundTransparency=1; titleLabel.Font=Enum.Font.GothamBlack; titleLabel.TextSize=16  -- Smaller text
titleLabel.Text="PERC.HUB"; titleLabel.TextColor3=THEME.accentBright
titleLabel.TextXAlignment=Enum.TextXAlignment.Left; titleLabel.ZIndex=15; titleLabel.Parent=Main
table.insert(allTextLabels,titleLabel)

local subtitleLabel=Instance.new("TextLabel")
subtitleLabel.Size=UDim2.new(0,180,0,14); subtitleLabel.Position=UDim2.new(0,10,0,26)
subtitleLabel.BackgroundTransparency=1; subtitleLabel.Font=Enum.Font.Gotham; subtitleLabel.TextSize=9  -- Smaller text
subtitleLabel.Text="Tha Bronx 3 • v4.5 • "..DeviceType; subtitleLabel.TextColor3=THEME.textSecond
subtitleLabel.TextXAlignment=Enum.TextXAlignment.Left; subtitleLabel.ZIndex=15; subtitleLabel.Parent=Main
table.insert(allTextLabels,subtitleLabel)

local displayNameLabel=Instance.new("TextLabel")
displayNameLabel.Size=UDim2.new(0,200,0,18); displayNameLabel.Position=UDim2.new(1,-210,0,12)
displayNameLabel.BackgroundTransparency=1; displayNameLabel.Font=Enum.Font.GothamBold; displayNameLabel.TextSize=11  -- Smaller text
displayNameLabel.Text="@"..LocalPlayer.DisplayName; displayNameLabel.TextColor3=THEME.textSecond
displayNameLabel.TextXAlignment=Enum.TextXAlignment.Right; displayNameLabel.ZIndex=15; displayNameLabel.Parent=Main
table.insert(allTextLabels,displayNameLabel)




local notifGui=Instance.new("ScreenGui")
notifGui.Name="PercHubNotif"; notifGui.ResetOnSpawn=false; notifGui.DisplayOrder=998; notifGui.Parent=LocalPlayer:WaitForChild("PlayerGui")
local notifFrame=Instance.new("Frame")
notifFrame.Size=UDim2.new(0,250,0,38); notifFrame.Position=UDim2.new(0.5,0,0.1,0)  -- Smaller notif
notifFrame.AnchorPoint=Vector2.new(0.5,0.5); notifFrame.BackgroundColor3=THEME.bgCard
notifFrame.BorderSizePixel=0; notifFrame.BackgroundTransparency=1; notifFrame.Parent=notifGui
Instance.new("UICorner",notifFrame).CornerRadius=UDim.new(0,8)
local nfStroke=Instance.new("UIStroke"); nfStroke.Color=THEME.accent; nfStroke.Thickness=2; nfStroke.Transparency=1; nfStroke.Parent=notifFrame
local notifText=Instance.new("TextLabel")
notifText.Size=UDim2.new(1,0,1,0); notifText.BackgroundTransparency=1
notifText.Font=Enum.Font.GothamBold; notifText.TextSize=11  -- Smaller text
notifText.TextColor3=THEME.accentBright; notifText.TextTransparency=1; notifText.Parent=notifFrame
table.insert(allTextLabels,notifText)
local function Notify(msg)
    notifText.Text=msg
    TweenService:Create(notifFrame,TweenInfo.new(0.18),{BackgroundTransparency=0.12}):Play()
    TweenService:Create(nfStroke,TweenInfo.new(0.18),{Transparency=0.25}):Play()
    TweenService:Create(notifText,TweenInfo.new(0.18),{TextTransparency=0}):Play()
    task.wait(1.5)
    TweenService:Create(notifFrame,TweenInfo.new(0.25),{BackgroundTransparency=1}):Play()
    TweenService:Create(nfStroke,TweenInfo.new(0.25),{Transparency=1}):Play()
    TweenService:Create(notifText,TweenInfo.new(0.25),{TextTransparency=1}):Play()
end




local tabs={"Player","Combat","Visuals","Teleports","Bronx 3","Victims","Settings","Credits"}
for _,n in ipairs(tabs) do
    local page=Instance.new("ScrollingFrame")
    page.Name=n; page.Size=UDim2.new(1,0,1,0); page.BackgroundTransparency=1; page.BorderSizePixel=0
    page.ScrollBarThickness=4; page.ScrollBarImageColor3=THEME.scrollBar
    page.CanvasSize=UDim2.new(0,0,0,0); page.Visible=false; page.ZIndex=15; page.Parent=ContentArea
    pageFrames[n]=page
end




local function makeRow(parent,y)
    local r=Instance.new("Frame"); r.Size=UDim2.new(1,0,0,30); r.Position=UDim2.new(0,0,0,y)
    r.BackgroundTransparency=1; r.BorderSizePixel=0; r.ZIndex=16; r.Parent=parent; return r
end




for _,tabName in ipairs(tabs) do
    local nb=Instance.new("TextButton")
    nb.Name="NavBtn_"..tabName; nb.Size=UDim2.new(1,-6,0,30)  -- Smaller buttons
    nb.BackgroundColor3=THEME.navBtn; nb.BackgroundTransparency=0.4; nb.BorderSizePixel=0
    nb.Font=Enum.Font.GothamBold; nb.TextSize=10  -- Smaller text
    nb.Text=tabName; nb.TextColor3=THEME.textSecond; nb.AutoButtonColor=false; nb.ZIndex=16; nb.Parent=Nav
    Instance.new("UICorner",nb).CornerRadius=UDim.new(0,6)
    table.insert(allTextLabels,nb)
    local bar=Instance.new("Frame")
    bar.Size=UDim2.new(0,3,1,-6); bar.Position=UDim2.new(0,3,0,3)
    bar.BackgroundColor3=THEME.accent; bar.BackgroundTransparency=1; bar.BorderSizePixel=0; bar.ZIndex=17; bar.Parent=nb
    Instance.new("UICorner",bar).CornerRadius=UDim.new(1,0)
    navButtons[tabName]={btn=nb,bar=bar}
    nb.MouseEnter:Connect(function() if _G.PercHubActiveNav~=nb then tween(nb,{BackgroundTransparency=0.25},0.12):Play() end end)
    nb.MouseLeave:Connect(function() if _G.PercHubActiveNav~=nb then tween(nb,{BackgroundTransparency=0.4},0.12):Play() end end)
    nb.MouseButton1Click:Connect(function()
        local page=pageFrames[tabName]
        if _G.PercHubActiveNav then
            tween(_G.PercHubActiveNav,{BackgroundColor3=THEME.navBtn,TextColor3=THEME.textSecond},0.12):Play()
            local prevName=_G.PercHubActiveNav.Name:match("NavBtn_(.+)")
            if prevName and navButtons[prevName] then tween(navButtons[prevName].bar,{BackgroundTransparency=1},0.12):Play() end
        end
        for n,p in pairs(pageFrames) do
            if n~=tabName then p.Visible=false end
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




-- ── Helpers ───────────────────────────────────────────────────
local function makeSectionHeader(parent,text,yPos)
    local wrap=Instance.new("Frame")
    wrap.Size=UDim2.new(1,-8,0,20); wrap.Position=UDim2.new(0,4,0,yPos)  -- Smaller header
    wrap.BackgroundColor3=THEME.headerBg; wrap.BackgroundTransparency=0.5
    wrap.BorderSizePixel=0; wrap.ZIndex=16; wrap.Parent=parent
    Instance.new("UICorner",wrap).CornerRadius=UDim.new(0,5)
    local ws=Instance.new("UIStroke"); ws.Color=THEME.accent; ws.Thickness=1; ws.Transparency=0.65; ws.Parent=wrap
    local hdr=Instance.new("TextLabel")
    hdr.Size=UDim2.new(1,-8,1,0); hdr.Position=UDim2.new(0,6,0,0)
    hdr.BackgroundTransparency=1; hdr.Font=Enum.Font.GothamBlack; hdr.TextSize=9  -- Smaller text
    hdr.Text=string.upper(text); hdr.TextColor3=THEME.textAccent
    hdr.TextXAlignment=Enum.TextXAlignment.Left; hdr.ZIndex=17; hdr.Parent=wrap
    table.insert(allTextLabels,hdr)
    return wrap
end




local function makeToggle(parent,labelText,yPos,defaultOn,callback)
    local row=Instance.new("TextButton")
    row.Size=UDim2.new(1,0,0,32)  -- Smaller toggle
    row.Position=UDim2.new(0,0,0,yPos)
    row.BackgroundColor3=THEME.bgCard
    row.BackgroundTransparency=0.55
    row.BorderSizePixel=0; row.Text=""; row.AutoButtonColor=false; row.ZIndex=16; row.Parent=parent
    Instance.new("UICorner",row).CornerRadius=UDim.new(0,7)
    local rs=Instance.new("UIStroke"); rs.Color=Color3.fromRGB(60,44,90); rs.Thickness=1; rs.Transparency=0.7; rs.Parent=row
    local lbl=Instance.new("TextLabel")
    lbl.Size=UDim2.new(1,-50,1,0); lbl.Position=UDim2.new(0,8,0,0)
    lbl.BackgroundTransparency=1; lbl.Font=Enum.Font.GothamBold; lbl.TextSize=10  -- Smaller text
    lbl.Text=labelText; lbl.TextColor3=THEME.textPrimary
    lbl.TextXAlignment=Enum.TextXAlignment.Left; lbl.ZIndex=17; lbl.Parent=row
    table.insert(allTextLabels,lbl)
    local track=Instance.new("Frame")
    track.Size=UDim2.new(0,34,0,18); track.Position=UDim2.new(1,-40,0.5,-9)  -- Smaller track
    track.BackgroundColor3=defaultOn and THEME.toggleOn or THEME.toggleOff
    track.BorderSizePixel=0; track.ZIndex=17; track.Parent=row
    Instance.new("UICorner",track).CornerRadius=UDim.new(1,0)
    local thumb=Instance.new("Frame")
    thumb.Size=UDim2.new(0,12,0,12)  -- Smaller thumb
    thumb.Position=defaultOn and UDim2.new(1,-15,0.5,-6) or UDim2.new(0,3,0.5,-6)
    thumb.BackgroundColor3=Color3.fromRGB(245,240,255); thumb.BorderSizePixel=0; thumb.ZIndex=18; thumb.Parent=track
    Instance.new("UICorner",thumb).CornerRadius=UDim.new(1,0)
    local on=defaultOn or false
    row.MouseEnter:Connect(function() tween(row,{BackgroundTransparency=0.38},0.12):Play() end)
    row.MouseLeave:Connect(function() tween(row,{BackgroundTransparency=0.55},0.12):Play() end)
    row.MouseButton1Click:Connect(function()
        on=not on
        tween(track,{BackgroundColor3=on and THEME.toggleOn or THEME.toggleOff},0.18):Play()
        tween(thumb,{Position=on and UDim2.new(1,-15,0.5,-6) or UDim2.new(0,3,0.5,-6)},0.18,Enum.EasingStyle.Quint):Play()
        if callback then callback(on) end
    end)
    return {frame=row,getState=function() return on end,btn=row}
end




local function makeSlider(parent,labelText,min,max,default,yPos,callback)
    local wrap=Instance.new("Frame")
    wrap.Size=UDim2.new(1,0,0,44); wrap.Position=UDim2.new(0,0,0,yPos)  -- Smaller slider
    wrap.BackgroundColor3=THEME.bgCard; wrap.BackgroundTransparency=0.55
    wrap.BorderSizePixel=0; wrap.ZIndex=16; wrap.Parent=parent
    Instance.new("UICorner",wrap).CornerRadius=UDim.new(0,7)
    local lbl=Instance.new("TextLabel")
    lbl.Size=UDim2.new(1,-8,0,16); lbl.Position=UDim2.new(0,8,0,3)
    lbl.BackgroundTransparency=1; lbl.Font=Enum.Font.GothamBold; lbl.TextSize=10  -- Smaller text
    lbl.Text=labelText.." : "..tostring(default); lbl.TextColor3=THEME.textPrimary
    lbl.TextXAlignment=Enum.TextXAlignment.Left; lbl.ZIndex=17; lbl.Parent=wrap
    table.insert(allTextLabels,lbl)
    local barBg=Instance.new("Frame")
    barBg.Size=UDim2.new(1,-14,0,6); barBg.Position=UDim2.new(0,7,0,28)  -- Smaller bar
    barBg.BackgroundColor3=THEME.sliderBg; barBg.BorderSizePixel=0; barBg.ZIndex=17; barBg.Parent=wrap
    Instance.new("UICorner",barBg).CornerRadius=UDim.new(1,0)
    local fill=Instance.new("Frame")
    local pct=(default-min)/(max-min)
    fill.Size=UDim2.new(pct,0,1,0); fill.BackgroundColor3=THEME.sliderFill
    fill.BorderSizePixel=0; fill.ZIndex=18; fill.Parent=barBg
    Instance.new("UICorner",fill).CornerRadius=UDim.new(1,0)
    local thumb=Instance.new("Frame")
    thumb.Size=UDim2.new(0,12,0,12); thumb.AnchorPoint=Vector2.new(0.5,0.5)  -- Smaller thumb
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
    b.Size=UDim2.new(0,w,0,26); b.Position=UDim2.new(0,xPos,0,yPos)  -- Smaller button
    b.BackgroundColor3=color; b.BorderSizePixel=0
    b.Font=Enum.Font.GothamBlack; b.TextSize=9  -- Smaller text
    b.TextColor3=THEME.textPrimary; b.Text=text; b.AutoButtonColor=false; b.ZIndex=16; b.Parent=parent
    Instance.new("UICorner",b).CornerRadius=UDim.new(0,6)
    table.insert(allTextLabels,b)
    b.MouseEnter:Connect(function()
        tween(b,{BackgroundColor3=Color3.new(math.min(color.R+0.12,1),math.min(color.G+0.12,1),math.min(color.B+0.12,1))},0.12):Play()
    end)
    b.MouseLeave:Connect(function() tween(b,{BackgroundColor3=color},0.12):Play() end)
    b.MouseButton1Click:Connect(callback)
    return b
end


-- ── Color Picker Helper ───────────────────────────────────────
local function makeColorPicker(parent, labelText, defaultColor, yPos, callback)
    local wrap = Instance.new("Frame")
    wrap.Size = UDim2.new(1, 0, 0, 32)
    wrap.Position = UDim2.new(0, 0, 0, yPos)
    wrap.BackgroundColor3 = THEME.bgCard
    wrap.BackgroundTransparency = 0.55
    wrap.BorderSizePixel = 0
    wrap.ZIndex = 16
    wrap.Parent = parent
    Instance.new("UICorner", wrap).CornerRadius = UDim.new(0, 7)
    
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -80, 1, 0)
    lbl.Position = UDim2.new(0, 8, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 10
    lbl.Text = labelText
    lbl.TextColor3 = THEME.textPrimary
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 17
    lbl.Parent = wrap
    table.insert(allTextLabels, lbl)
    
    -- Color display box
    local colorBox = Instance.new("Frame")
    colorBox.Size = UDim2.new(0, 60, 0, 20)
    colorBox.Position = UDim2.new(1, -68, 0.5, -10)
    colorBox.BackgroundColor3 = defaultColor
    colorBox.BorderSizePixel = 0
    colorBox.ZIndex = 17
    colorBox.Parent = wrap
    Instance.new("UICorner", colorBox).CornerRadius = UDim.new(0, 4)
    local boxStroke = Instance.new("UIStroke")
    boxStroke.Color = THEME.accent
    boxStroke.Thickness = 1
    boxStroke.Transparency = 0.5
    boxStroke.Parent = colorBox
    
    -- Create color picker dialog
    local pickerFrame = Instance.new("Frame")
    pickerFrame.Size = UDim2.new(0, 220, 0, 180)
    pickerFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
    pickerFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    pickerFrame.BackgroundColor3 = THEME.bgCard
    pickerFrame.BorderSizePixel = 0
    pickerFrame.ZIndex = 50
    pickerFrame.Visible = false
    pickerFrame.Parent = gui
    Instance.new("UICorner", pickerFrame).CornerRadius = UDim.new(0, 10)
    local pickerStroke = Instance.new("UIStroke")
    pickerStroke.Color = THEME.accent
    pickerStroke.Thickness = 2
    pickerStroke.Parent = pickerFrame
    
    local pickerTitle = Instance.new("TextLabel")
    pickerTitle.Size = UDim2.new(1, -40, 0, 30)
    pickerTitle.Position = UDim2.new(0, 10, 0, 5)
    pickerTitle.BackgroundTransparency = 1
    pickerTitle.Font = Enum.Font.GothamBold
    pickerTitle.TextSize = 12
    pickerTitle.Text = "Pick Color"
    pickerTitle.TextColor3 = THEME.textAccent
    pickerTitle.TextXAlignment = Enum.TextXAlignment.Left
    pickerTitle.ZIndex = 51
    pickerTitle.Parent = pickerFrame
    
    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 24, 0, 24)
    closeBtn.Position = UDim2.new(1, -30, 0, 8)
    closeBtn.BackgroundColor3 = Color3.fromRGB(120, 40, 60)
    closeBtn.Text = "X"
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 12
    closeBtn.TextColor3 = THEME.textPrimary
    closeBtn.BorderSizePixel = 0
    closeBtn.ZIndex = 51
    closeBtn.Parent = pickerFrame
    Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 5)
    closeBtn.MouseButton1Click:Connect(function()
        pickerFrame.Visible = false
    end)
    
    -- RGB Sliders
    local currentColor = defaultColor
    local rVal, gVal, bVal = math.floor(currentColor.R * 255), math.floor(currentColor.G * 255), math.floor(currentColor.B * 255)
    
    local function createColorSlider(label, startY, colorChannel)
        local sliderLabel = Instance.new("TextLabel")
        sliderLabel.Size = UDim2.new(0, 20, 0, 20)
        sliderLabel.Position = UDim2.new(0, 10, 0, startY)
        sliderLabel.BackgroundTransparency = 1
        sliderLabel.Font = Enum.Font.GothamBold
        sliderLabel.TextSize = 11
        sliderLabel.Text = label
        sliderLabel.TextColor3 = THEME.textPrimary
        sliderLabel.ZIndex = 51
        sliderLabel.Parent = pickerFrame
        
        local sliderBg = Instance.new("Frame")
        sliderBg.Size = UDim2.new(0, 150, 0, 6)
        sliderBg.Position = UDim2.new(0, 35, 0, startY + 7)
        sliderBg.BackgroundColor3 = THEME.sliderBg
        sliderBg.BorderSizePixel = 0
        sliderBg.ZIndex = 51
        sliderBg.Parent = pickerFrame
        Instance.new("UICorner", sliderBg).CornerRadius = UDim.new(1, 0)
        
        local sliderFill = Instance.new("Frame")
        sliderFill.Size = UDim2.new(0, 0, 1, 0)
        sliderFill.BackgroundColor3 = colorChannel == "R" and Color3.fromRGB(255, 0, 0) or 
                                      colorChannel == "G" and Color3.fromRGB(0, 255, 0) or 
                                      Color3.fromRGB(0, 0, 255)
        sliderFill.BorderSizePixel = 0
        sliderFill.ZIndex = 52
        sliderFill.Parent = sliderBg
        Instance.new("UICorner", sliderFill).CornerRadius = UDim.new(1, 0)
        
        local valueLabel = Instance.new("TextLabel")
        valueLabel.Size = UDim2.new(0, 30, 0, 20)
        valueLabel.Position = UDim2.new(0, 190, 0, startY)
        valueLabel.BackgroundTransparency = 1
        valueLabel.Font = Enum.Font.Gotham
        valueLabel.TextSize = 10
        valueLabel.Text = "0"
        valueLabel.TextColor3 = THEME.textSecond
        valueLabel.ZIndex = 51
        valueLabel.Parent = pickerFrame
        
        local dragging = false
        local function updateSlider(x)
            local pos = clamp((x - sliderBg.AbsolutePosition.X) / sliderBg.AbsoluteSize.X, 0, 1)
            sliderFill.Size = UDim2.new(pos, 0, 1, 0)
            local value = math.floor(pos * 255)
            valueLabel.Text = tostring(value)
            
            if colorChannel == "R" then rVal = value
            elseif colorChannel == "G" then gVal = value
            else bVal = value end
            
            currentColor = Color3.fromRGB(rVal, gVal, bVal)
            colorBox.BackgroundColor3 = currentColor
            if callback then callback(currentColor) end
        end
        
        sliderBg.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                dragging = true
                updateSlider(input.Position.X)
            end
        end)
        
        UserInputService.InputChanged:Connect(function(input)
            if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
                updateSlider(input.Position.X)
            end
        end)
        
        UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                dragging = false
            end
        end)
        
        -- Set initial value
        local initialVal = colorChannel == "R" and rVal or colorChannel == "G" and gVal or bVal
        sliderFill.Size = UDim2.new(initialVal / 255, 0, 1, 0)
        valueLabel.Text = tostring(initialVal)
    end
    
    createColorSlider("R", 45, "R")
    createColorSlider("G", 75, "G")
    createColorSlider("B", 105, "B")
    
    -- Apply button
    local applyBtn = Instance.new("TextButton")
    applyBtn.Size = UDim2.new(0, 180, 0, 32)
    applyBtn.Position = UDim2.new(0.5, -90, 1, -42)
    applyBtn.BackgroundColor3 = THEME.navBtnActive
    applyBtn.Text = "Apply"
    applyBtn.Font = Enum.Font.GothamBold
    applyBtn.TextSize = 11
    applyBtn.TextColor3 = THEME.textPrimary
    applyBtn.BorderSizePixel = 0
    applyBtn.ZIndex = 51
    applyBtn.Parent = pickerFrame
    Instance.new("UICorner", applyBtn).CornerRadius = UDim.new(0, 7)
    applyBtn.MouseButton1Click:Connect(function()
        Features.ESPColor = currentColor
        pickerFrame.Visible = false
        Notify("ESP Color updated!")
    end)
    
    -- Click color box to open picker
    local clickBtn = Instance.new("TextButton")
    clickBtn.Size = UDim2.new(1, 0, 1, 0)
    clickBtn.BackgroundTransparency = 1
    clickBtn.Text = ""
    clickBtn.ZIndex = 18
    clickBtn.Parent = wrap
    clickBtn.MouseButton1Click:Connect(function()
        pickerFrame.Visible = not pickerFrame.Visible
    end)
    
    return wrap
end




-- ============================================================
-- PAGE: PLAYER
-- ============================================================
do
    local page=pageFrames["Player"]; local y=6
    makeSectionHeader(page,"Movement",y); y=y+26
    makeSlider(page,"Walk Speed",16,300,16,y,function(v) Features.WalkSpeedValue=v; local char=LocalPlayer.Character; if char then local hum=char:FindFirstChildOfClass("Humanoid"); if hum then hum.WalkSpeed=v end end end); y=y+50
    makeToggle(page,"Speed Hack",y,false,function(v) Features.SpeedHack=v; if v then RunService.Heartbeat:Connect(function() if Features.SpeedHack then local char=LocalPlayer.Character; if char then local hum=char:FindFirstChildOfClass("Humanoid"); if hum then hum.WalkSpeed=Features.WalkSpeedValue end end end end) end end); y=y+36
    makeToggle(page,"Infinite Jump",y,false,function(v) Features.InfiniteJump=v; if v then _G.percInfJumpConn=UserInputService.JumpRequest:Connect(function() if Features.InfiniteJump then local char=LocalPlayer.Character; if char then local hum=char:FindFirstChildOfClass("Humanoid"); if hum and hum:GetState()~=Enum.HumanoidStateType.None then hum:ChangeState(Enum.HumanoidStateType.Jumping) end end end end) else if _G.percInfJumpConn then _G.percInfJumpConn:Disconnect(); _G.percInfJumpConn=nil end end; Notify("Infinite Jump "..(v and "Enabled" or "Disabled")) end); y=y+36
    makeToggle(page,"No Clip",y,false,function(v) Features.NoClip=v; Notify("No Clip "..(v and "Enabled" or "Disabled")); if v then _G.percNoClipConn=RunService.Stepped:Connect(function() if Features.NoClip then local char=LocalPlayer.Character; if char then for _,p in pairs(char:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide=false end end end end end) else if _G.percNoClipConn then _G.percNoClipConn:Disconnect(); _G.percNoClipConn=nil end end end); y=y+36
    makeToggle(page,"Fly",y,false,function(v) Features.FlyEnabled=v; Notify("Fly "..(v and "Enabled" or "Disabled")) end); y=y+36
    y=y+8; makeSectionHeader(page,"Player Mods",y); y=y+26
    makeToggle(page,"God Mode (remove hum)",y,false,function(v) Features.GodMode=v; if v then local char=LocalPlayer.Character; if char then local hum=char:FindFirstChildOfClass("Humanoid"); if hum then hum:Destroy() end end end; Notify("God Mode "..(v and "Enabled" or "Disabled")) end); y=y+36
    makeToggle(page,"Anti-AFK",y,false,function(v) Features.AntiAFK=v; if v then _G.percAntiAFK=game:GetService("VirtualUser"); _G.percAFKConn=LocalPlayer.Idled:Connect(function() if Features.AntiAFK then _G.percAntiAFK:CaptureController(); _G.percAntiAFK:ClickButton2(Vector2.new()) end end) else if _G.percAFKConn then _G.percAFKConn:Disconnect(); _G.percAFKConn=nil end end; Notify("Anti-AFK "..(v and "Enabled" or "Disabled")) end); y=y+36
    page.CanvasSize=UDim2.new(0,0,0,y+20)
end




-- ============================================================
-- PAGE: COMBAT
-- ============================================================
do
    local page=pageFrames["Combat"]; local y=6
    makeSectionHeader(page,"Aim Assist",y); y=y+26
    local function getAimbotTarget()
        local cam=workspace.CurrentCamera; local mouse=LocalPlayer:GetMouse()
        local closest,closestDist=nil,math.huge
        for _,p in ipairs(Players:GetPlayers()) do
            if p~=LocalPlayer and p.Character and p.Character:FindFirstChild("Head") then
                local head=p.Character.Head; local screenPt,onScreen=cam:WorldToScreenPoint(head.Position)
                if onScreen then
                    local dist=(Vector2.new(mouse.X,mouse.Y)-Vector2.new(screenPt.X,screenPt.Y)).Magnitude
                    if dist<closestDist then closest=p; closestDist=dist end
                end
            end
        end; return closest
    end
    makeToggle(page,"Aimbot (camera lock)",y,false,function(v)
        Features.Aimbot=v
        if v then
            if not _G.percAimbotConn then
                _G.percAimbotConn=RunService.RenderStepped:Connect(function()
                    if not Features.Aimbot then _G.percAimbotConn:Disconnect(); _G.percAimbotConn=nil; return end
                    local target=getAimbotTarget()
                    if target and target.Character and target.Character:FindFirstChild("Head") then
                        workspace.CurrentCamera.CFrame=CFrame.new(workspace.CurrentCamera.CFrame.Position,target.Character.Head.Position)
                    end
                end)
            end; Notify("Aimbot Enabled")
        else
            if _G.percAimbotConn then _G.percAimbotConn:Disconnect(); _G.percAimbotConn=nil end; Notify("Aimbot Disabled")
        end
    end); y=y+36
    makeToggle(page,"Silent Aim (auto-target)",y,false,function(v)
        Features.SilentAim=v
        if v then Notify("Silent Aim Enabled")
        else Notify("Silent Aim Disabled") end
    end); y=y+36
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
            end; Notify("Trigger Bot Enabled")
        else
            if _G.percTriggerConn then _G.percTriggerConn:Disconnect(); _G.percTriggerConn=nil end; Notify("Trigger Bot Disabled")
        end
    end); y=y+36
    y=y+8; makeSectionHeader(page,"Weapon Modifications",y); y=y+26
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
    end); y=y+36
    makeToggle(page,"No Recoil",y,false,function(v) Features.NoRecoil=v; Notify("No Recoil "..(v and "Enabled" or "Disabled")) end); y=y+36
    makeToggle(page,"Rapid Fire",y,false,function(v) Features.RapidFire=v; Notify("Rapid Fire "..(v and "Enabled" or "Disabled")) end); y=y+36
    makeSlider(page,"Hitbox Size",1,50,1,y,function(v) Features.HitboxSize=v end); y=y+50
    page.CanvasSize=UDim2.new(0,0,0,y+20)
end




-- ============================================================
-- PAGE: VISUALS
-- ============================================================
do
    local page=pageFrames["Visuals"]; local y=6
    makeSectionHeader(page,"ESP Features",y); y=y+26
    makeToggle(page,"ESP Master",y,false,function(v) Features.ESPEnabled=v end); y=y+36
    makeToggle(page,"Box ESP",y,false,function(v) Features.BoxESP=v end); y=y+36
    makeToggle(page,"Name ESP",y,false,function(v) Features.NameESP=v end); y=y+36
    makeToggle(page,"Health ESP",y,false,function(v) Features.HealthESP=v end); y=y+36
    makeToggle(page,"Tracers",y,false,function(v) Features.Tracers=v end); y=y+36
    makeToggle(page,"Chams",y,false,function(v) Features.Chams=v end); y=y+36
    makeColorPicker(page, "ESP Color", Color3.fromRGB(255, 255, 255), y, function(color)
        Features.ESPColor = color
    end); y=y+36
    y=y+8; makeSectionHeader(page,"Visual Modifications",y); y=y+26
    makeToggle(page,"Full Bright",y,false,function(v)
        Features.FullBright=v
        if v then Lighting.Brightness=2; Lighting.ClockTime=14; Lighting.FogEnd=100000; Lighting.GlobalShadows=false
        else Lighting.Brightness=1; Lighting.FogEnd=10000; Lighting.GlobalShadows=true end
        Notify("Full Bright "..(v and "Enabled" or "Disabled"))
    end); y=y+36
    makeToggle(page,"Spin Bot",y,false,function(v) Features.SpinBot=v end); y=y+36
    makeToggle(page,"Rainbow Character",y,false,function(v) Features.Rainbow=v end); y=y+36
    makeSlider(page,"FOV Changer",70,120,70,y,function(v) workspace.CurrentCamera.FieldOfView=v end); y=y+50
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
    page.CanvasSize=UDim2.new(0,0,0,y+20)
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
        {name="Gun Shop",pos=Vector3.new(-210,290,-807)},{name="Tattoo",pos=Vector3.new(-665,260,-456)},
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
    local locY=28; local bW,bH,padX,padY,maxCols=110,24,5,4,4  -- Smaller buttons
    for i,loc in ipairs(TB3_LOCS) do
        local col=(i-1)%maxCols; local row=math.floor((i-1)/maxCols)
        local btn=Instance.new("TextButton")
        btn.Size=UDim2.new(0,bW,0,bH); btn.Position=UDim2.new(0,col*(bW+padX),0,locY+row*(bH+padY))
        btn.BackgroundColor3=THEME.bgCard; btn.BackgroundTransparency=0.5; btn.BorderSizePixel=0
        btn.Font=Enum.Font.GothamBold; btn.TextSize=9; btn.TextColor3=THEME.textAccent; btn.Text=loc.name; btn.ZIndex=16; btn.Parent=page  -- Smaller text
        Instance.new("UICorner",btn).CornerRadius=UDim.new(0,6)
        local lbs=Instance.new("UIStroke"); lbs.Color=THEME.accentDim; lbs.Thickness=1; lbs.Transparency=0.65; lbs.Parent=btn
        table.insert(allTextLabels,btn)
        btn.MouseEnter:Connect(function() tween(btn,{BackgroundTransparency=0.3},0.15):Play() end)
        btn.MouseLeave:Connect(function() tween(btn,{BackgroundTransparency=0.5},0.15):Play() end)
        btn.MouseButton1Click:Connect(function() noClipTp(loc.pos); Notify("Teleported → "..loc.name) end)
    end
    local numRows=math.ceil(#TB3_LOCS/maxCols)
    local y=locY+numRows*(bH+padY)+10
    makeSectionHeader(page,"Teleport to Player",y); y=y+26
    local tpStatusFrame=Instance.new("Frame")
    tpStatusFrame.Size=UDim2.new(1,0,0,26); tpStatusFrame.Position=UDim2.new(0,0,0,y)  -- Smaller frame
    tpStatusFrame.BackgroundColor3=THEME.bgCardDark; tpStatusFrame.BackgroundTransparency=0.5
    tpStatusFrame.BorderSizePixel=0; tpStatusFrame.ZIndex=16; tpStatusFrame.Parent=page
    Instance.new("UICorner",tpStatusFrame).CornerRadius=UDim.new(0,6)
    local tsfs=Instance.new("UIStroke"); tsfs.Color=THEME.accentDim; tsfs.Thickness=1; tsfs.Transparency=0.5; tsfs.Parent=tpStatusFrame
    local tpStatusLbl=Instance.new("TextLabel")
    tpStatusLbl.Size=UDim2.new(1,-8,1,0); tpStatusLbl.Position=UDim2.new(0,6,0,0)
    tpStatusLbl.BackgroundTransparency=1; tpStatusLbl.Font=Enum.Font.GothamBold; tpStatusLbl.TextSize=10  -- Smaller text
    tpStatusLbl.TextColor3=THEME.textPrimary; tpStatusLbl.TextXAlignment=Enum.TextXAlignment.Left
    tpStatusLbl.TextYAlignment=Enum.TextYAlignment.Center; tpStatusLbl.Text="Select a player below"; tpStatusLbl.ZIndex=17; tpStatusLbl.Parent=tpStatusFrame
    table.insert(allTextLabels,tpStatusLbl); y=y+30
    local tpPlayerName=""
    local tpListFrame=Instance.new("ScrollingFrame")
    tpListFrame.Size=UDim2.new(1,0,0,120); tpListFrame.Position=UDim2.new(0,0,0,y)  -- Smaller frame
    tpListFrame.BackgroundColor3=THEME.bgCardDark; tpListFrame.BackgroundTransparency=0.5; tpListFrame.BorderSizePixel=0
    tpListFrame.ScrollBarThickness=3; tpListFrame.ScrollBarImageColor3=THEME.scrollBar
    tpListFrame.CanvasSize=UDim2.new(0,0,0,0); tpListFrame.ZIndex=16; tpListFrame.Parent=page
    Instance.new("UICorner",tpListFrame).CornerRadius=UDim.new(0,6)
    local tlfs=Instance.new("UIStroke"); tlfs.Color=THEME.accentDim; tlfs.Thickness=1; tlfs.Transparency=0.5; tlfs.Parent=tpListFrame
    y=y+126
    local function refreshTPPlayerList()
        for _,c in ipairs(tpListFrame:GetChildren()) do c:Destroy() end
        local py=3; local plrList=Players:GetPlayers()
        tpListFrame.CanvasSize=UDim2.new(0,0,0,#plrList*28)
        for _,p in ipairs(plrList) do
            if p~=LocalPlayer then
                local pb=Instance.new("TextButton")
                pb.Size=UDim2.new(1,-8,0,24); pb.Position=UDim2.new(0,4,0,py)  -- Smaller button
                pb.BackgroundColor3=THEME.bgCard; pb.BackgroundTransparency=0.6; pb.BorderSizePixel=0
                pb.Font=Enum.Font.GothamBold; pb.TextSize=9; pb.TextColor3=THEME.textPrimary  -- Smaller text
                pb.Text="  "..p.Name; pb.TextXAlignment=Enum.TextXAlignment.Left; pb.AutoButtonColor=false; pb.ZIndex=17; pb.Parent=tpListFrame
                Instance.new("UICorner",pb).CornerRadius=UDim.new(0,4)
                table.insert(allTextLabels,pb)
                pb.MouseButton1Click:Connect(function() tpPlayerName=p.Name; tpStatusLbl.Text="Selected: "..p.Name end); py=py+26
            end
        end
    end
    refreshTPPlayerList()
    local tpRow=makeRow(page,y); y=y+30
    makeActionBtn(tpRow,"TP to Player",0,0,100,Color3.fromRGB(40,20,90),function()
        if tpPlayerName=="" then Notify("Select a player first!"); return end
        local p=Players:FindFirstChild(tpPlayerName)
        if not p then Notify("Player not found"); return end
        local char=p.Character; local root=char and char:FindFirstChild("HumanoidRootPart")
        if not root then Notify(p.Name.." has no character"); return end
        noClipTp(root.Position+Vector3.new(3,0,0)); Notify("TP → "..p.Name)
    end)
    makeActionBtn(tpRow,"Refresh List",106,0,90,Color3.fromRGB(30,15,60),function() refreshTPPlayerList(); Notify("Player list refreshed") end)
    page.CanvasSize=UDim2.new(0,0,0,y+20)
end




-- ============================================================
-- PAGE: BRONX 3 (REORGANIZED WITH DUPE AT BOTTOM)
-- ============================================================
do
    local page=pageFrames["Bronx 3"]; local y=6
    local tb3Earned=0
    local function setStatus(msg)
        if msg then
            if not _G.percStatusLbl then return end
            _G.percStatusLbl.Text=msg
        else
            if not _G.percStatusLbl then return end
            _G.percStatusLbl.Text="Idle | Earned: ~$"..tb3Earned
        end
    end
    local statusFrame=Instance.new("Frame")
    statusFrame.Size=UDim2.new(1,0,0,28); statusFrame.Position=UDim2.new(0,0,0,y)
    statusFrame.BackgroundColor3=THEME.bgCardDark; statusFrame.BackgroundTransparency=0.5
    statusFrame.BorderSizePixel=0; statusFrame.ZIndex=16; statusFrame.Parent=page
    Instance.new("UICorner",statusFrame).CornerRadius=UDim.new(0,6)
    local sfs=Instance.new("UIStroke"); sfs.Color=THEME.accentDim; sfs.Thickness=1; sfs.Transparency=0.5; sfs.Parent=statusFrame
    local statusLbl=Instance.new("TextLabel")
    statusLbl.Size=UDim2.new(1,-8,1,0); statusLbl.Position=UDim2.new(0,6,0,0)
    statusLbl.BackgroundTransparency=1; statusLbl.Font=Enum.Font.GothamBold; statusLbl.TextSize=10
    statusLbl.TextColor3=THEME.textPrimary; statusLbl.TextXAlignment=Enum.TextXAlignment.Left
    statusLbl.TextYAlignment=Enum.TextYAlignment.Center; statusLbl.Text="Idle | Earned: ~$0"; statusLbl.ZIndex=17; statusLbl.Parent=statusFrame
    table.insert(allTextLabels,statusLbl); _G.percStatusLbl=statusLbl; y=y+32

    makeSectionHeader(page,"Exotic Shop  (Auto Buy 4 Items)",y); y=y+26
    local TB3_ITEMS={"Ice-Fruit Cupz","Ice-Fruit Bag","Cup","Plastic Bag"}
    local function buyItem(iname,qty)
        local shopR=RS:FindFirstChild("ExoticShopRemote")
        if shopR then pcall(function() shopR:InvokeServer(iname,qty or 1) end) end
        local shopR2=RS:FindFirstChild("ExoticShopRemote2")
        if shopR2 then pcall(function() shopR2:InvokeServer(iname,qty or 1) end) end
    end
    local function buyAllItems()
        setStatus("Buying via ExoticShopRemote...")
        for _,iname in ipairs(TB3_ITEMS) do setStatus("Buying "..iname.."..."); buyItem(iname,1) end
        setStatus("Done!"); Notify("Bought all 4 items!")
    end
    local buyBtn=Instance.new("TextButton")
    buyBtn.Size=UDim2.new(0,160,0,26); buyBtn.Position=UDim2.new(0,0,0,y)
    buyBtn.BackgroundColor3=THEME.navBtnActive; buyBtn.BorderSizePixel=0
    buyBtn.Font=Enum.Font.GothamBlack; buyBtn.TextSize=10; buyBtn.TextColor3=THEME.textPrimary
    buyBtn.Text="Buy All 4 Items"; buyBtn.ZIndex=16; buyBtn.Parent=page
    Instance.new("UICorner",buyBtn).CornerRadius=UDim.new(0,6)
    table.insert(allTextLabels,buyBtn)
    buyBtn.MouseButton1Click:Connect(function() task.spawn(buyAllItems) end)
    local autoBuyActive=false; local autoBuyLoop=nil
    makeToggle(page,"Auto Buy (loop every 3s)",y+30,false,function(v)
        autoBuyActive=v
        if not v then if autoBuyLoop then pcall(function() task.cancel(autoBuyLoop) end); autoBuyLoop=nil end; setStatus(); return end
        autoBuyLoop=task.spawn(function() while autoBuyActive do buyAllItems(); task.wait(3) end end)
    end); y=y+68

    makeSectionHeader(page,"Hot Pot  (Find Nearest Stove)",y); y=y+26
    local stoveBtn=Instance.new("TextButton")
    stoveBtn.Size=UDim2.new(1,0,0,26); stoveBtn.Position=UDim2.new(0,0,0,y)
    stoveBtn.BackgroundColor3=THEME.bgCard; stoveBtn.BackgroundTransparency=0.5; stoveBtn.BorderSizePixel=0
    stoveBtn.Font=Enum.Font.GothamBlack; stoveBtn.TextSize=10; stoveBtn.TextColor3=THEME.textPrimary
    stoveBtn.Text="Teleport to Nearest Stove"; stoveBtn.ZIndex=16; stoveBtn.Parent=page
    Instance.new("UICorner",stoveBtn).CornerRadius=UDim.new(0,6)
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
    end); y=y+32

    makeSectionHeader(page,"Inf Money  (Instant Prompts Bypass)",y); y=y+26
    local sellInfoLbl=Instance.new("TextLabel")
    sellInfoLbl.Size=UDim2.new(1,0,0,14); sellInfoLbl.Position=UDim2.new(0,0,0,y)
    sellInfoLbl.BackgroundTransparency=1; sellInfoLbl.Font=Enum.Font.Gotham; sellInfoLbl.TextSize=9
    sellInfoLbl.TextColor3=THEME.textSecond; sellInfoLbl.TextXAlignment=Enum.TextXAlignment.Left
    sellInfoLbl.Text="Sets MaxActivationDistance=huge — sells from anywhere"
    sellInfoLbl.ZIndex=16; sellInfoLbl.Parent=page; y=y+18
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
    end); y=y+36

    y=y+8
    local resetBtn=Instance.new("TextButton")
    resetBtn.Size=UDim2.new(0,150,0,24); resetBtn.Position=UDim2.new(0,0,0,y)
    resetBtn.BackgroundColor3=THEME.bgCard; resetBtn.BackgroundTransparency=0.5; resetBtn.BorderSizePixel=0
    resetBtn.Font=Enum.Font.GothamBold; resetBtn.TextSize=9; resetBtn.TextColor3=THEME.textPrimary
    resetBtn.Text="Reset Session Counter"; resetBtn.ZIndex=16; resetBtn.Parent=page
    Instance.new("UICorner",resetBtn).CornerRadius=UDim.new(0,6)
    table.insert(allTextLabels,resetBtn)
    resetBtn.MouseButton1Click:Connect(function() tb3Earned=0; setStatus(); Notify("[TB3] Counter reset") end)
    y=y+28

    -- ══════════════════════════════════════════════════════════
    -- DUPE SECTION AT BOTTOM (CONSOLIDATED)
    -- ══════════════════════════════════════════════════════════
    makeSectionHeader(page,"Tool Dupe (Auto + Manual)",y); y=y+26

    local dupeCooldown=false
    local function DupeCurrentTool()
        if dupeCooldown then Notify("[Dupe] On cooldown, wait..."); return end
        dupeCooldown=true

        local char=LocalPlayer.Character
        local hum=char and char:FindFirstChildOfClass("Humanoid")
        local tool=char and char:FindFirstChildOfClass("Tool")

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

        local listRemote=RS:FindFirstChild("ListWeaponRemote")
        if listRemote then pcall(function() listRemote:FireServer(gunName, 900000) end) end
        task.wait(0.25)

        local InventoryRemote=RS:FindFirstChild("Inventory")
        local BackpackRemote=RS:FindFirstChild("BackpackRemote")

        if hum then hum:UnequipTools() end
        task.wait(0.2)

        if BackpackRemote then pcall(function() BackpackRemote:InvokeServer("Store", gunName) end) end
        task.wait(0.5)

        if InventoryRemote then
            task.spawn(function() pcall(function() InventoryRemote:FireServer("Change", gunName, "Backpack", true) end) end)
        end
        task.wait(1.2)

        if BackpackRemote then pcall(function() BackpackRemote:InvokeServer("Grab", gunName) end) end
        task.wait(0.8)

        local char2=LocalPlayer.Character; local root2=char2 and char2:FindFirstChild("HumanoidRootPart")
        if root2 then root2.CFrame=CFrame.new(-185, 295, -998); task.wait(0.3) end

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

    -- Auto Dupe Toggle
    local autoDupeActive=false; local autoDupeLoop=nil
    makeToggle(page,"Auto Dupe (loops)",y,false,function(v)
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
    end); y=y+36

    -- Manual Dupe Button
    local dupeManualBtn=Instance.new("TextButton")
    dupeManualBtn.Size=UDim2.new(0,180,0,26); dupeManualBtn.Position=UDim2.new(0,0,0,y)
    dupeManualBtn.BackgroundColor3=THEME.navBtnActive; dupeManualBtn.BorderSizePixel=0
    dupeManualBtn.Font=Enum.Font.GothamBlack; dupeManualBtn.TextSize=10; dupeManualBtn.TextColor3=THEME.textPrimary
    dupeManualBtn.Text="Dupe Held Tool (Manual)"; dupeManualBtn.ZIndex=16; dupeManualBtn.Parent=page
    Instance.new("UICorner",dupeManualBtn).CornerRadius=UDim.new(0,6)
    table.insert(allTextLabels,dupeManualBtn)
    dupeManualBtn.MouseButton1Click:Connect(function() task.spawn(DupeCurrentTool) end)
    y=y+30

    local dupeTipLbl=Instance.new("TextLabel")
    dupeTipLbl.Size=UDim2.new(1,0,0,12); dupeTipLbl.Position=UDim2.new(0,0,0,y)
    dupeTipLbl.BackgroundTransparency=1; dupeTipLbl.Font=Enum.Font.Gotham; dupeTipLbl.TextSize=9
    dupeTipLbl.TextColor3=THEME.textSecond; dupeTipLbl.TextXAlignment=Enum.TextXAlignment.Left
    dupeTipLbl.Text="Tip: Equip the gun you want to dupe before pressing."; dupeTipLbl.ZIndex=16; dupeTipLbl.Parent=page
    table.insert(allTextLabels,dupeTipLbl); y=y+18

    page.CanvasSize=UDim2.new(0,0,0,y+20)
end




-- ============================================================
-- PAGE: VICTIMS (FIXED ESP)
-- ============================================================
do
    local page=pageFrames["Victims"]; local y=6
    local vicSelected=nil; local vicBtns={}
    local espBoxes={}; local espNameBoxes={}; local espObjects={}
    local espConn=nil; local espRunning=false

    makeSectionHeader(page,"Player Selection",y); y=y+26
    local vicStatusFrame=Instance.new("Frame")
    vicStatusFrame.Size=UDim2.new(1,0,0,26); vicStatusFrame.Position=UDim2.new(0,0,0,y)
    vicStatusFrame.BackgroundColor3=THEME.bgCardDark; vicStatusFrame.BackgroundTransparency=0.5
    vicStatusFrame.BorderSizePixel=0; vicStatusFrame.ZIndex=16; vicStatusFrame.Parent=page
    Instance.new("UICorner",vicStatusFrame).CornerRadius=UDim.new(0,6)
    local vsfs=Instance.new("UIStroke"); vsfs.Color=THEME.accentDim; vsfs.Thickness=1; vsfs.Transparency=0.5; vsfs.Parent=vicStatusFrame
    local vicStatusLbl=Instance.new("TextLabel")
    vicStatusLbl.Size=UDim2.new(1,-8,1,0); vicStatusLbl.Position=UDim2.new(0,6,0,0)
    vicStatusLbl.BackgroundTransparency=1; vicStatusLbl.Font=Enum.Font.GothamBold; vicStatusLbl.TextSize=10
    vicStatusLbl.TextColor3=THEME.textPrimary; vicStatusLbl.TextXAlignment=Enum.TextXAlignment.Left
    vicStatusLbl.TextYAlignment=Enum.TextYAlignment.Center; vicStatusLbl.Text="No player selected"; vicStatusLbl.ZIndex=17; vicStatusLbl.Parent=vicStatusFrame
    table.insert(allTextLabels,vicStatusLbl); y=y+30
    
    local vicListFrame=Instance.new("ScrollingFrame")
    vicListFrame.Size=UDim2.new(1,0,0,120); vicListFrame.Position=UDim2.new(0,0,0,y)
    vicListFrame.BackgroundColor3=THEME.bgCardDark; vicListFrame.BackgroundTransparency=0.5; vicListFrame.BorderSizePixel=0
    vicListFrame.ScrollBarThickness=3; vicListFrame.ScrollBarImageColor3=THEME.scrollBar
    vicListFrame.CanvasSize=UDim2.new(0,0,0,0); vicListFrame.ZIndex=16; vicListFrame.Parent=page
    Instance.new("UICorner",vicListFrame).CornerRadius=UDim.new(0,6)
    local vlfs=Instance.new("UIStroke"); vlfs.Color=THEME.accentDim; vlfs.Thickness=1; vlfs.Transparency=0.5; vlfs.Parent=vicListFrame
    y=y+126
    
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
        vicBtns={}; local py=3
        local plrList=Players:GetPlayers()
        vicListFrame.CanvasSize=UDim2.new(0,0,0,#plrList*28)
        for _,p in ipairs(plrList) do
            if p~=LocalPlayer then
                local pb=Instance.new("TextButton")
                pb.Size=UDim2.new(1,-8,0,24); pb.Position=UDim2.new(0,4,0,py)
                pb.BackgroundColor3=THEME.bgCard; pb.BackgroundTransparency=0.6; pb.BorderSizePixel=0
                pb.Font=Enum.Font.GothamBold; pb.TextSize=10; pb.TextColor3=THEME.textPrimary
                pb.Text="  "..p.Name; pb.TextXAlignment=Enum.TextXAlignment.Left; pb.AutoButtonColor=false
                pb.Name="vBtn_"..p.Name; pb.ZIndex=17; pb.Parent=vicListFrame
                Instance.new("UICorner",pb).CornerRadius=UDim.new(0,4)
                table.insert(allTextLabels,pb); table.insert(vicBtns,pb)
                pb.MouseButton1Click:Connect(function()
                    vicSelected=p; vicStatusLbl.Text="Selected: "..p.Name; refreshVicHighlights()
                end); py=py+26
            end
        end
    end
    refreshVicList()
    
    local vicBtnRow=makeRow(page,y); y=y+30
    makeActionBtn(vicBtnRow,"Refresh",0,0,90,Color3.fromRGB(40,20,80),function()
        refreshVicList(); refreshVicHighlights(); Notify("Player list refreshed")
    end)
    makeActionBtn(vicBtnRow,"Deselect",96,0,90,Color3.fromRGB(80,20,40),function()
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

    makeSectionHeader(page,"Teleport Actions",y); y=y+26
    local tpRow1=makeRow(page,y); y=y+30
    makeActionBtn(tpRow1,"TP to Player",0,0,110,Color3.fromRGB(40,20,90),function()
        local p=getVic(); if not p then return end; local r=getVicRoot(p)
        if not r then Notify(p.Name.." has no character"); return end
        noClipTp(r.Position+Vector3.new(3,0,0)); Notify("TP → "..p.Name)
    end)
    makeActionBtn(tpRow1,"Bring to Me",116,0,100,Color3.fromRGB(50,20,100),function()
        local p=getVic(); if not p then return end
        local myRoot=getMyRoot(); local vicRoot=getVicRoot(p)
        if not myRoot or not vicRoot then return end
        pcall(function() vicRoot.CFrame=myRoot.CFrame+Vector3.new(3,0,0) end); Notify("Brought "..p.Name)
    end)
    makeActionBtn(tpRow1,"TP Behind",222,0,80,Color3.fromRGB(35,18,75),function()
        local p=getVic(); if not p then return end; local r=getVicRoot(p); if not r then return end
        noClipTp((r.CFrame*CFrame.new(0,0,4)).Position); Notify("TP behind "..p.Name)
    end)
    
    local tpRow2=makeRow(page,y); y=y+30
    local followActive=false; local followLoop=nil
    local followBtn=makeActionBtn(tpRow2,"Follow: OFF",0,0,100,Color3.fromRGB(30,15,60),function() end)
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
    makeActionBtn(tpRow2,"Bring All",106,0,90,Color3.fromRGB(40,18,80),function()
        local myRoot=getMyRoot(); if not myRoot then return end; local n=0
        for _,p in ipairs(Players:GetPlayers()) do
            if p~=LocalPlayer then local r=getVicRoot(p)
                if r then pcall(function() r.CFrame=myRoot.CFrame+Vector3.new(math.random(-5,5),0,math.random(-5,5)) end); n=n+1 end
            end
        end; Notify("Brought "..n.." players")
    end)
    makeActionBtn(tpRow2,"TP All Spawn",202,0,100,Color3.fromRGB(30,14,66),function()
        local sp=workspace:FindFirstChild("SpawnLocation"); local dest=sp and sp.Position or Vector3.new(0,10,0); local n=0
        for _,p in ipairs(Players:GetPlayers()) do
            if p~=LocalPlayer then local r=getVicRoot(p)
                if r then pcall(function() r.CFrame=CFrame.new(dest+Vector3.new(math.random(-8,8),2,math.random(-8,8))) end); n=n+1 end
            end
        end; Notify("TP "..n.." to spawn")
    end)

    makeSectionHeader(page,"Combat Actions",y); y=y+26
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
    local combatRow1=makeRow(page,y); y=y+30
    makeActionBtn(combatRow1,"Kill",0,0,70,Color3.fromRGB(120,20,40),function()
        local p=getVic(); if not p then return end; killPlayer(p); Notify("Killed "..p.Name)
    end)
    makeActionBtn(combatRow1,"Kill All",76,0,70,Color3.fromRGB(100,14,34),function()
        local n=0; for _,p in ipairs(Players:GetPlayers()) do
            if p~=LocalPlayer then if killPlayer(p) then n=n+1 end; task.wait(0.05) end
        end; Notify("Killed "..n.." players")
    end)
    makeActionBtn(combatRow1,"Fling",152,0,70,Color3.fromRGB(100,50,20),function()
        local p=getVic(); if not p then return end
        local char=p.Character; local root=char and char:FindFirstChild("HumanoidRootPart"); if not root then return end
        pcall(function() root.AssemblyLinearVelocity=Vector3.new(0,500,0)+root.CFrame.LookVector*150 end); Notify("Flinged "..p.Name)
    end)
    makeActionBtn(combatRow1,"Push",228,0,70,Color3.fromRGB(80,40,10),function()
        local p=getVic(); if not p then return end
        local myRoot=getMyRoot(); local vicRoot=getVicRoot(p); if not myRoot or not vicRoot then return end
        local dir=(vicRoot.Position-myRoot.Position).Unit
        pcall(function() vicRoot.AssemblyLinearVelocity=dir*100+Vector3.new(0,30,0) end); Notify("Pushed "..p.Name)
    end)

    makeSectionHeader(page,"ESP & Visuals (FIXED)",y); y=y+26
    local espBoxOn=false; local espNameOn=false; local espHealthOn=false
    
    local function clearESP()
        for _,entry in pairs(espObjects) do
            if entry.box then pcall(function() entry.box:Destroy() end) end
            if entry.bill then pcall(function() entry.bill:Destroy() end) end
            if entry.nameLbl then pcall(function() entry.nameLbl:Destroy() end) end
            if entry.hpLbl then pcall(function() entry.hpLbl:Destroy() end) end
        end
        espObjects={}
    end
    
    local function buildESPForPlayer(p,showBox,showName,showHealth)
        if not p or not p.Character then return end
        local char=p.Character; local root=char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        
        local entry={}
        
        if showBox then
            local box=Instance.new("BoxHandleAdornment")
            box.Size=Vector3.new(4,6,0)
            box.Color3=Features.ESPColor
            box.Transparency=0.7
            box.AlwaysOnTop=true
            box.ZIndex=5
            box.Adornee=root
            box.Parent=root
            entry.box=box
        end
        
        if showName or showHealth then
            local bill=Instance.new("BillboardGui")
            bill.Adornee=root
            bill.Size=UDim2.new(0,150,0,50)
            bill.StudsOffset=Vector3.new(0,3,0)
            bill.AlwaysOnTop=true
            bill.Parent=root
            entry.bill=bill
            
            if showName then
                local nameLbl=Instance.new("TextLabel")
                nameLbl.Size=UDim2.new(1,0,0,18)
                nameLbl.Position=UDim2.new(0,0,0,0)
                nameLbl.BackgroundTransparency=1
                nameLbl.Font=Enum.Font.GothamBold
                nameLbl.TextSize=14
                nameLbl.Text=p.Name
                nameLbl.TextColor3=Features.ESPColor
                nameLbl.TextStrokeTransparency=0.5
                nameLbl.Parent=bill
                entry.nameLbl=nameLbl
            end
            
            if showHealth then
                local hpLbl=Instance.new("TextLabel")
                hpLbl.Size=UDim2.new(1,0,0,16)
                hpLbl.Position=UDim2.new(0,0,0,20)
                hpLbl.BackgroundTransparency=1
                hpLbl.Font=Enum.Font.Gotham
                hpLbl.TextSize=12
                hpLbl.Text="100/100"
                hpLbl.TextColor3=Color3.fromRGB(100,255,100)
                hpLbl.TextStrokeTransparency=0.5
                hpLbl.Parent=bill
                entry.hpLbl=hpLbl
            end
        end
        
        espObjects[p.UserId]=entry
    end
    
    local function startESP(showBox,showName,showHealth)
        if espRunning then return end
        espRunning=true
        clearESP()
        
        for _,p in ipairs(Players:GetPlayers()) do
            if p~=LocalPlayer then
                buildESPForPlayer(p,showBox,showName,showHealth)
            end
        end
        
        espConn=RunService.RenderStepped:Connect(function()
            if not espRunning then espConn:Disconnect(); return end
            
            for _,p in ipairs(Players:GetPlayers()) do
                if p~=LocalPlayer and p.Character then
                    local entry=espObjects[p.UserId]
                    local col=Features.ESPColor
                    local nameCol=Features.ESPColor
                    
                    if not entry or not entry.box or not entry.box.Parent then
                        if entry then
                            if entry.box then pcall(function() entry.box:Destroy() end) end
                            if entry.bill then pcall(function() entry.bill:Destroy() end) end
                        end
                        buildESPForPlayer(p,showBox,showName,showHealth)
                        entry=espObjects[p.UserId]
                    end
                    
                    if entry then
                        if entry.box then 
                            pcall(function() 
                                entry.box.Color3=col
                            end) 
                        end
                        if entry.nameLbl then 
                            pcall(function() 
                                entry.nameLbl.TextColor3=nameCol 
                            end) 
                        end
                        if entry.hpLbl and p.Character then
                            local hum=p.Character:FindFirstChildOfClass("Humanoid")
                            if hum then 
                                pcall(function()
                                    entry.hpLbl.Text=math.floor(hum.Health).."/"..math.floor(hum.MaxHealth)
                                    local pct=hum.Health/math.max(hum.MaxHealth,1)
                                    entry.hpLbl.TextColor3=Color3.fromRGB(
                                        math.floor(255*(1-pct)),
                                        math.floor(255*pct),
                                        0
                                    )
                                end) 
                            end
                        end
                    end
                end
            end
        end)
    end
    
    local function updateESP()
        if espBoxOn or espNameOn or espHealthOn then 
            startESP(espBoxOn,espNameOn,espHealthOn)
        else 
            espRunning=false
            clearESP()
        end
    end
    
    local espRow1=makeRow(page,y); y=y+30
    local espBoxBtn=makeActionBtn(espRow1,"Box ESP: OFF",0,0,100,Color3.fromRGB(30,15,60),function() end)
    espBoxBtn.MouseButton1Click:Connect(function()
        espBoxOn=not espBoxOn
        espBoxBtn.Text=espBoxOn and "Box ESP: ON" or "Box ESP: OFF"
        tween(espBoxBtn,{BackgroundColor3=espBoxOn and THEME.navBtnActive or Color3.fromRGB(30,15,60)},0.12):Play()
        updateESP()
        Notify("Box ESP "..(espBoxOn and "ON" or "OFF"))
    end)
    
    local espNameBtn=makeActionBtn(espRow1,"Name ESP: OFF",106,0,100,Color3.fromRGB(30,15,60),function() end)
    espNameBtn.MouseButton1Click:Connect(function()
        espNameOn=not espNameOn
        espNameBtn.Text=espNameOn and "Name ESP: ON" or "Name ESP: OFF"
        tween(espNameBtn,{BackgroundColor3=espNameOn and THEME.navBtnActive or Color3.fromRGB(30,15,60)},0.12):Play()
        updateESP()
        Notify("Name ESP "..(espNameOn and "ON" or "OFF"))
    end)
    
    local espHealthBtn=makeActionBtn(espRow1,"HP ESP: OFF",212,0,88,Color3.fromRGB(30,15,60),function() end)
    espHealthBtn.MouseButton1Click:Connect(function()
        espHealthOn=not espHealthOn
        espHealthBtn.Text=espHealthOn and "HP ESP: ON" or "HP ESP: OFF"
        tween(espHealthBtn,{BackgroundColor3=espHealthOn and THEME.navBtnActive or Color3.fromRGB(30,15,60)},0.12):Play()
        updateESP()
        Notify("HP ESP "..(espHealthOn and "ON" or "OFF"))
    end)
    
    local espRow2=makeRow(page,y); y=y+30
    local chamsActive=false; local chamsConn=nil
    local chamsBtn=makeActionBtn(espRow2,"Chams: OFF",0,0,90,Color3.fromRGB(30,15,60),function() end)
    chamsBtn.MouseButton1Click:Connect(function()
        chamsActive=not chamsActive
        chamsBtn.Text=chamsActive and "Chams: ON" or "Chams: OFF"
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
            end)
            Notify("Chams ON")
        else
            if chamsConn then chamsConn:Disconnect(); chamsConn=nil end
            for _,p in ipairs(Players:GetPlayers()) do
                if p~=LocalPlayer and p.Character then
                    for _,part in ipairs(p.Character:GetDescendants()) do
                        if part:IsA("BasePart") then
                            pcall(function() 
                                part.Material=Enum.Material.SmoothPlastic
                                part.Color=Color3.fromRGB(163,162,165) 
                            end)
                        end
                    end
                end
            end
            Notify("Chams OFF")
        end
    end)
    
    makeActionBtn(espRow2,"Highlight All",96,0,100,Color3.fromRGB(40,18,80),function()
        for _,p in ipairs(Players:GetPlayers()) do
            if p~=LocalPlayer and p.Character then
                pcall(function()
                    local h=p.Character:FindFirstChildOfClass("Highlight")
                    if h then h:Destroy(); return end
                    local newH=Instance.new("Highlight")
                    newH.FillColor=THEME.accent
                    newH.OutlineColor=THEME.accentBright
                    newH.FillTransparency=0.6
                    newH.Adornee=p.Character
                    newH.Parent=p.Character
                end)
            end
        end
        Notify("Toggled highlights")
    end)
    
    makeActionBtn(espRow2,"Clear ESP",202,0,76,Color3.fromRGB(80,20,40),function()
        espBoxOn=false; espNameOn=false; espHealthOn=false; chamsActive=false; espRunning=false
        espBoxBtn.Text="Box ESP: OFF"; espNameBtn.Text="Name ESP: OFF"; espHealthBtn.Text="HP ESP: OFF"; chamsBtn.Text="Chams: OFF"
        clearESP()
        if chamsConn then chamsConn:Disconnect(); chamsConn=nil end
        Notify("All ESP cleared")
    end)

    makeSectionHeader(page,"Misc Actions",y); y=y+26
    local miscRow=makeRow(page,y); y=y+30
    makeActionBtn(miscRow,"Steal Tools",0,0,90,Color3.fromRGB(70,44,20),function()
        local p=getVic(); if not p then return end
        local char=p.Character; if not char then return end
        local myChar=LocalPlayer.Character
        local myHum=myChar and myChar:FindFirstChildOfClass("Humanoid")
        local n=0
        local tools={}
        for _,tool in ipairs(char:GetChildren()) do if tool:IsA("Tool") then table.insert(tools,tool) end end
        pcall(function() for _,tool in ipairs(p.Backpack:GetChildren()) do if tool:IsA("Tool") then table.insert(tools,tool) end end end)
        for _,tool in ipairs(tools) do
            pcall(function() tool.Parent=LocalPlayer.Backpack; n=n+1 end)
            if myHum then
                local handle=tool:FindFirstChild("Handle") or tool:FindFirstChildOfClass("BasePart")
                if handle then pcall(function()
                    local myRoot=myChar:FindFirstChild("HumanoidRootPart")
                    local orig=myRoot and myRoot.CFrame
                    if myRoot then myRoot.CFrame=handle.CFrame+Vector3.new(0,2,0) end
                    task.wait(0.05); myHum:EquipTool(tool); task.wait(0.05)
                    if myRoot and orig then myRoot.CFrame=orig end
                end) end
            end
            task.wait(0.05)
        end
        Notify("Steal attempt: "..#tools.." tools from "..p.Name)
    end)
    
    makeActionBtn(miscRow,"Steal All",96,0,80,Color3.fromRGB(56,36,10),function()
        local myChar=LocalPlayer.Character
        local myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
        local myHum=myChar and myChar:FindFirstChildOfClass("Humanoid")
        local n=0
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
                                    local orig=myRoot.CFrame
                                    myRoot.CFrame=handle.CFrame+Vector3.new(0,2,0)
                                    task.wait(0.04); myHum:EquipTool(obj); task.wait(0.04)
                                    myRoot.CFrame=orig
                                end) end
                            end
                        end
                        break
                    end
                end
            end
        end
        Notify("Stole "..n.." tools")
    end)
    
    page.CanvasSize=UDim2.new(0,0,0,y+20)
end




-- ============================================================
-- PAGE: SETTINGS
-- ============================================================
do
    local page=pageFrames["Settings"]; local y=6
    makeSectionHeader(page,"Theme Settings",y); y=y+26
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
    end); y=y+36
    
    makeSectionHeader(page,"UI Settings",y); y=y+26
    makeToggle(page,"Background Blur",y,false,function(v) blur.Enabled=v end); y=y+36
    makeSlider(page,"UI Transparency",0,80,8,y,function(v) Main.BackgroundTransparency=v/100 end); y=y+50
    makeSlider(page,"Background Image Opacity",0,90,30,y,function(v) bgImage.ImageTransparency=v/100 end); y=y+50
    makeSlider(page,"UI Overlay Opacity",0,80,45,y,function(v) bgOverlay.BackgroundTransparency=v/100 end); y=y+50
    
    local kbLabel=Instance.new("TextLabel")
    kbLabel.Size=UDim2.new(1,0,0,40); kbLabel.Position=UDim2.new(0,0,0,y)
    kbLabel.BackgroundTransparency=1; kbLabel.Font=Enum.Font.GothamBold; kbLabel.TextSize=9
    kbLabel.Text="RightControl = Toggle UI  |  RightAlt = Toggle Crosshair  |  V = Cycle Crosshair"
    kbLabel.TextColor3=THEME.textSecond; kbLabel.TextXAlignment=Enum.TextXAlignment.Left
    kbLabel.TextWrapped=true; kbLabel.ZIndex=16; kbLabel.Parent=page
    table.insert(allTextLabels,kbLabel); y=y+44
    
    page.CanvasSize=UDim2.new(0,0,0,y+20)
end




-- ============================================================
-- PAGE: CREDITS
-- ============================================================
do
    local page=pageFrames["Credits"]
    local credFrame=Instance.new("Frame")
    credFrame.Size=UDim2.new(1,0,0,90); credFrame.Position=UDim2.new(0,0,0,10)
    credFrame.BackgroundColor3=THEME.bgCardDark; credFrame.BackgroundTransparency=0.4
    credFrame.BorderSizePixel=0; credFrame.ZIndex=16; credFrame.Parent=page
    Instance.new("UICorner",credFrame).CornerRadius=UDim.new(0,10)
    local cfS=Instance.new("UIStroke"); cfS.Color=THEME.accent; cfS.Thickness=1.5; cfS.Transparency=0.5; cfS.Parent=credFrame
    local cfG=Instance.new("UIGradient")
    cfG.Color=ColorSequence.new({
        ColorSequenceKeypoint.new(0,Color3.fromRGB(36,20,72)),
        ColorSequenceKeypoint.new(1,Color3.fromRGB(10,7,18))
    })
    cfG.Rotation=135; cfG.Parent=credFrame
    
    local title=Instance.new("TextLabel")
    title.Size=UDim2.new(1,-16,0,38); title.Position=UDim2.new(0,10,0,6)
    title.BackgroundTransparency=1; title.Font=Enum.Font.GothamBlack; title.TextScaled=true
    title.TextColor3=THEME.textPrimary; title.Text="PERC.HUB"; title.ZIndex=17; title.Parent=credFrame
    table.insert(allTextLabels,title)
    
    local subT=Instance.new("TextLabel")
    subT.Size=UDim2.new(1,-16,0,16); subT.Position=UDim2.new(0,10,0,46)
    subT.BackgroundTransparency=1; subT.Font=Enum.Font.GothamBold; subT.TextSize=10
    subT.TextColor3=THEME.textAccent; subT.Text="Made by Percolization"; subT.TextXAlignment=Enum.TextXAlignment.Left
    subT.ZIndex=17; subT.Parent=credFrame; table.insert(allTextLabels,subT)
    
    local subT2=Instance.new("TextLabel")
    subT2.Size=UDim2.new(1,-16,0,14); subT2.Position=UDim2.new(0,10,0,64)
    subT2.BackgroundTransparency=1; subT2.Font=Enum.Font.Gotham; subT2.TextSize=9
    subT2.TextColor3=THEME.textSecond; subT2.Text="discord.gg/EaSnuqU3  •  v4.5  •  Tha Bronx 3 Edition  •  "..DeviceType
    subT2.TextXAlignment=Enum.TextXAlignment.Left; subT2.ZIndex=17; subT2.Parent=credFrame; table.insert(allTextLabels,subT2)
    
    local copyBtn=Instance.new("TextButton")
    copyBtn.Size=UDim2.new(0,220,0,32); copyBtn.Position=UDim2.new(0,0,0,112)
    copyBtn.Text="Copy Discord Invite"; copyBtn.Font=Enum.Font.GothamBold; copyBtn.TextSize=11
    copyBtn.BackgroundColor3=THEME.navBtnActive; copyBtn.TextColor3=THEME.textPrimary
    copyBtn.BorderSizePixel=0; copyBtn.ZIndex=16; copyBtn.Parent=page
    Instance.new("UICorner",copyBtn).CornerRadius=UDim.new(0,8)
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
                    if lbl and lbl.Parent then 
                        lbl.TextColor3=Color3.fromHSV(hue2,0.6,1.0)
                        hue2=(hue2+0.008)%1 
                    end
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




Notify("PERC.HUB Loaded  •  v4.5  •  "..DeviceType.." Detected  •  RightControl = Toggle UI")




-- ── Crosshair (SMALLER PILLS) ─────────────────────────────────────
do
    local crosshairGui=Instance.new("ScreenGui")
    crosshairGui.Name="PercHubCrosshair"; crosshairGui.ResetOnSpawn=false
    crosshairGui.DisplayOrder=999; crosshairGui.IgnoreGuiInset=true
    crosshairGui.Parent=LocalPlayer:WaitForChild("PlayerGui")

    local PILLS={
        -- Smaller pill sizes
        {name="White PERCOCET",shape="oval",body=Color3.fromRGB(245,242,225),bevel=Color3.fromRGB(255,252,240),inner=Color3.fromRGB(230,226,205),stroke=Color3.fromRGB(185,178,148),text=Color3.fromRGB(155,142,100),dot=Color3.fromRGB(255,60,60),top="PERCOCET",bot="10/325",score=false},
        {name="Pink K56",shape="circle",body=Color3.fromRGB(248,150,175),bevel=Color3.fromRGB(255,185,205),inner=Color3.fromRGB(230,110,150),stroke=Color3.fromRGB(210,90,130),scoreC=Color3.fromRGB(175,50,90),text=Color3.fromRGB(130,20,60),dot=Color3.fromRGB(255,255,255),top="10 325",bot="K 56",score=true},
        {name="White M523",shape="oval",body=Color3.fromRGB(248,246,238),bevel=Color3.fromRGB(255,253,245),inner=Color3.fromRGB(232,228,218),stroke=Color3.fromRGB(190,185,165),scoreC=Color3.fromRGB(180,175,155),text=Color3.fromRGB(140,135,115),dot=Color3.fromRGB(200,180,140),top="M",bot="523",score=true},
        {name="Yellow V3601",shape="oval",body=Color3.fromRGB(255,240,160),bevel=Color3.fromRGB(255,248,190),inner=Color3.fromRGB(240,220,130),stroke=Color3.fromRGB(200,170,90),text=Color3.fromRGB(150,130,50),dot=Color3.fromRGB(255,200,0),top="V",bot="3601",score=false},
        {name="Blue M30",shape="circle",body=Color3.fromRGB(135,165,225),bevel=Color3.fromRGB(165,190,245),inner=Color3.fromRGB(105,135,200),stroke=Color3.fromRGB(75,105,175),scoreC=Color3.fromRGB(55,85,155),text=Color3.fromRGB(35,60,120),dot=Color3.fromRGB(255,255,255),top="M",bot="30",score=true},
        {name="Orange A215",shape="oval",body=Color3.fromRGB(255,140,90),bevel=Color3.fromRGB(255,170,130),inner=Color3.fromRGB(230,110,60),stroke=Color3.fromRGB(200,90,40),text=Color3.fromRGB(160,60,20),dot=Color3.fromRGB(255,255,255),top="A",bot="215",score=false},
        {name="White RP 10",shape="circle",body=Color3.fromRGB(250,248,245),bevel=Color3.fromRGB(255,253,250),inner=Color3.fromRGB(235,232,228),stroke=Color3.fromRGB(195,192,188),scoreC=Color3.fromRGB(175,172,168),text=Color3.fromRGB(135,132,128),dot=Color3.fromRGB(180,160,140),top="RP",bot="10",score=true},
        {name="Green A51",shape="bar",body=Color3.fromRGB(140,195,155),bevel=Color3.fromRGB(165,220,180),inner=Color3.fromRGB(115,170,130),stroke=Color3.fromRGB(90,140,105),scoreC=Color3.fromRGB(70,110,85),text=Color3.fromRGB(50,80,60),dot=Color3.fromRGB(255,255,255),secs={"A","5","1"}},
    }

    local currentPill=1; local crosshairVisible=true

    local pill=Instance.new("Frame")
    pill.Name="Pill"; pill.AnchorPoint=Vector2.new(0.5,0.5); pill.Position=UDim2.new(0.5,0,0.5,0)
    pill.BorderSizePixel=0; pill.ClipsDescendants=true; pill.Parent=crosshairGui

    local pillCorner=Instance.new("UICorner"); pillCorner.Parent=pill
    local pillStroke=Instance.new("UIStroke"); pillStroke.Thickness=1.5; pillStroke.Parent=pill  -- Smaller stroke

    local innerShadow=Instance.new("Frame")
    innerShadow.AnchorPoint=Vector2.new(0.5,0.5); innerShadow.Position=UDim2.new(0.5,0,0.5,0)
    innerShadow.BackgroundTransparency=1; innerShadow.BorderSizePixel=0; innerShadow.ZIndex=1; innerShadow.Parent=pill
    local innerShadowCorner=Instance.new("UICorner"); innerShadowCorner.Parent=innerShadow
    local innerShadowStroke=Instance.new("UIStroke"); innerShadowStroke.Thickness=1; innerShadowStroke.Parent=innerShadow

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
    dot.Size=UDim2.new(0,3,0,3); dot.AnchorPoint=Vector2.new(0.5,0.5)  -- Smaller dot
    dot.Position=UDim2.new(0.5,0,0.5,0); dot.BorderSizePixel=0; dot.ZIndex=6; dot.Parent=pill
    Instance.new("UICorner",dot).CornerRadius=UDim.new(1,0)

    local dotCore=Instance.new("Frame")
    dotCore.Size=UDim2.new(0,1,0,1); dotCore.AnchorPoint=Vector2.new(0.5,0.5)  -- Smaller core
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
    notifFrame.Size=UDim2.new(0,180,0,34); notifFrame.Position=UDim2.new(0.5,0,0.85,0)  -- Smaller notification
    notifFrame.AnchorPoint=Vector2.new(0.5,0.5); notifFrame.BackgroundColor3=Color3.fromRGB(10,7,18)
    notifFrame.BorderSizePixel=0; notifFrame.BackgroundTransparency=1; notifFrame.Parent=notifGui
    Instance.new("UICorner",notifFrame).CornerRadius=UDim.new(0,8)
    local notifStroke=Instance.new("UIStroke"); notifStroke.Color=THEME.accent; notifStroke.Thickness=1.5; notifStroke.Transparency=1; notifStroke.Parent=notifFrame
    local notifLabel=Instance.new("TextLabel")
    notifLabel.Size=UDim2.new(1,0,1,0); notifLabel.BackgroundTransparency=1
    notifLabel.Font=Enum.Font.GothamBold; notifLabel.TextSize=12  -- Smaller text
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
            local D=40  -- Reduced from 60
            pill.Size=UDim2.new(0,D,0,D); pillCorner.CornerRadius=UDim.new(1,0)
            innerShadow.Size=UDim2.new(0,D-4,0,D-4); innerShadowCorner.CornerRadius=UDim.new(1,0)
            bevel.Size=UDim2.new(0,D-10,0,D*0.28); bevelCorner.CornerRadius=UDim.new(1,0)
            if p.score then scoreLine.Size=UDim2.new(1,0,0,1.2); scoreLine.BackgroundColor3=p.scoreC end
            topLabel.Size=UDim2.new(1,0,0.5,-1); topLabel.Position=UDim2.new(0,0,0,0)
            topLabel.TextSize=7; topLabel.TextColor3=p.text; topLabel.Text=p.top
            botLabel.Size=UDim2.new(1,0,0.5,-1); botLabel.Position=UDim2.new(0,0,0.5,1)
            botLabel.TextSize=10; botLabel.TextColor3=p.text; botLabel.Text=p.bot
        elseif p.shape=="oval" then
            local W,H=64,32  -- Reduced from 96x48
            pill.Size=UDim2.new(0,W,0,H); pillCorner.CornerRadius=UDim.new(0.5,0)
            innerShadow.Size=UDim2.new(0,W-4,0,H-4); innerShadowCorner.CornerRadius=UDim.new(0.5,0)
            bevel.Size=UDim2.new(0,W-14,0,H*0.3); bevelCorner.CornerRadius=UDim.new(0.5,0)
            topLabel.Size=UDim2.new(1,0,0.5,-1); topLabel.Position=UDim2.new(0,0,0,1)
            topLabel.TextSize=6; topLabel.TextColor3=p.text; topLabel.Text=p.top
            botLabel.Size=UDim2.new(1,0,0.5,-2); botLabel.Position=UDim2.new(0,0,0.5,1)
            botLabel.TextSize=8; botLabel.TextColor3=p.text; botLabel.Text=p.bot
            if p.score then scoreLine.Size=UDim2.new(1,0,0,1); scoreLine.BackgroundColor3=p.scoreC end
        elseif p.shape=="bar" then
            local W,H=84,28  -- Reduced from 126x42
            pill.Size=UDim2.new(0,W,0,H); pillCorner.CornerRadius=UDim.new(0,6)
            innerShadow.Size=UDim2.new(0,W-4,0,H-4); innerShadowCorner.CornerRadius=UDim.new(0,4)
            bevel.Size=UDim2.new(0,W-14,0,H*0.28); bevelCorner.CornerRadius=UDim.new(0,5)
            barScore1.Size=UDim2.new(0,1.2,1,0); barScore1.Position=UDim2.new(0,28,0.5,0); barScore1.BackgroundColor3=p.scoreC
            barScore2.Size=UDim2.new(0,1.2,1,0); barScore2.Position=UDim2.new(0,56,0.5,0); barScore2.BackgroundColor3=p.scoreC
            local sw=28
            for i,lbl in ipairs(secLabels) do
                lbl.Size=UDim2.new(0,sw,1,0); lbl.Position=UDim2.new(0,(i-1)*sw,0,0)
                lbl.TextSize=(p.secs[i]=="90") and 10 or 9; lbl.TextColor3=p.text; lbl.Text=p.secs[i]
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




-- End of PERC.HUB v4.5
