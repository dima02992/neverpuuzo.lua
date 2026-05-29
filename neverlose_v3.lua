--// NEVERLOSE MOBILE UI V3 — MODERN REDESIGN
--// Glassmorphism, premium palette, smooth animations, icons

repeat task.wait() until game:IsLoaded() and game.Players.LocalPlayer

local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local Stats = game:GetService("Stats")

local player = Players.LocalPlayer
local mouse = player:GetMouse()

-- ===================== ТЕМА =====================
local Theme = {
    Background    = Color3.fromRGB(14, 14, 18),
    Surface       = Color3.fromRGB(20, 20, 26),
    SurfaceAlt    = Color3.fromRGB(26, 26, 34),
    SurfaceHover  = Color3.fromRGB(32, 32, 42),
    Border        = Color3.fromRGB(40, 40, 52),
    Accent        = Color3.fromRGB(138, 99, 255),
    AccentDark    = Color3.fromRGB(95,  60, 220),
    AccentSoft    = Color3.fromRGB(180, 140, 255),
    Success       = Color3.fromRGB(80, 220, 140),
    Danger        = Color3.fromRGB(255, 90, 110),
    TextPrimary   = Color3.fromRGB(240, 240, 245),
    TextSecondary = Color3.fromRGB(150, 150, 165),
    TextMuted     = Color3.fromRGB(95, 95, 110),
}

local Settings = {
    Enabled = false, AutoFire = true, RemoteMode = true,
    FOV = 120, MaxDistance = 2000, BulletSpeed = 9999,
    DoubleTap = true, DoubleTapDelay = 0.01,
    HitchanceEnabled = false, Hitchance = 80,
    MinDamageEnabled = false, MinDamageValue = 30,
    HitboxMode = "Head", Wallbang = true,
    ResolverMode = "Dynamic", ResolverStrength = 4.2,
    AdaptivePredict = true, PredictionStrength = 1.2,
    SpeedHack = false, SpeedMultiplier = 3, SpeedMethod = "Velocity",
    Bunnyhop = false, AutoStrafe = false, AirStrafeMultiplier = 3,
    ShowFOV = false, EspBox = false, EspHealth = false, EspName = false, Chams = false,
    -- Kill Message
    KillMsgEnabled = true,
    KillMsgText    = "1tap by neverlose.cc",
    KillMsgSound   = true,
    KillMsgChat    = false,
    KillMsgToast   = true,
    KillMsgCustom  = "",
    UseCustomMsg   = false,
}

pcall(function()
    if CoreGui:FindFirstChild("NL_MOBILE") then CoreGui.NL_MOBILE:Destroy() end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "NL_MOBILE"
gui.Parent = CoreGui
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true

local function corner(parent, radius)
    local c = Instance.new("UICorner", parent)
    c.CornerRadius = UDim.new(0, radius or 8)
    return c
end
local function stroke(parent, color, thickness, transparency)
    local s = Instance.new("UIStroke", parent)
    s.Color = color or Theme.Border
    s.Thickness = thickness or 1
    s.Transparency = transparency or 0
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    return s
end
local function padding(parent, top, right, bottom, left)
    local p = Instance.new("UIPadding", parent)
    p.PaddingTop = UDim.new(0, top or 0)
    p.PaddingRight = UDim.new(0, right or top or 0)
    p.PaddingBottom = UDim.new(0, bottom or top or 0)
    p.PaddingLeft = UDim.new(0, left or right or top or 0)
    return p
end
local function tween(obj, time, props, style, dir)
    local ti = TweenInfo.new(time or 0.2, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out)
    local t = TweenService:Create(obj, ti, props)
    t:Play()
    return t
end

local Main = Instance.new("Frame")
Main.Parent = gui
Main.Name = "MainWindow"
Main.Size = UDim2.new(0, 460, 0, 320)
Main.Position = UDim2.new(0.5, -230, 0.5, -160)
Main.BackgroundColor3 = Theme.Background
Main.BorderSizePixel = 0
corner(Main, 16)
stroke(Main, Theme.Border, 1, 0.3)

local OuterGlow = Instance.new("ImageLabel", Main)
OuterGlow.BackgroundTransparency = 1
OuterGlow.Image = "rbxassetid://5028857084"
OuterGlow.Size = UDim2.new(1, 100, 1, 100)
OuterGlow.Position = UDim2.new(0, -50, 0, -50)
OuterGlow.ImageColor3 = Theme.Accent
OuterGlow.ImageTransparency = 0.7
OuterGlow.ZIndex = 0

local Container = Instance.new("Frame", Main)
Container.Size = UDim2.new(1, 0, 1, 0)
Container.BackgroundTransparency = 1
Container.ClipsDescendants = true
corner(Container, 16)

local AccentBlob = Instance.new("ImageLabel", Container)
AccentBlob.BackgroundTransparency = 1
AccentBlob.Image = "rbxassetid://5028857084"
AccentBlob.Size = UDim2.new(0, 280, 0, 280)
AccentBlob.Position = UDim2.new(0, -80, 0, -80)
AccentBlob.ImageColor3 = Theme.Accent
AccentBlob.ImageTransparency = 0.85
AccentBlob.ZIndex = 1

local AccentBlob2 = Instance.new("ImageLabel", Container)
AccentBlob2.BackgroundTransparency = 1
AccentBlob2.Image = "rbxassetid://5028857084"
AccentBlob2.Size = UDim2.new(0, 320, 0, 320)
AccentBlob2.Position = UDim2.new(1, -200, 1, -200)
AccentBlob2.ImageColor3 = Color3.fromRGB(60, 180, 255)
AccentBlob2.ImageTransparency = 0.9
AccentBlob2.ZIndex = 1

local Header = Instance.new("Frame", Container)
Header.Size = UDim2.new(1, 0, 0, 52)
Header.BackgroundTransparency = 1
Header.ZIndex = 5

local LogoDot = Instance.new("Frame", Header)
LogoDot.Size = UDim2.new(0, 10, 0, 10)
LogoDot.Position = UDim2.new(0, 18, 0.5, -5)
LogoDot.BackgroundColor3 = Theme.Accent
LogoDot.BorderSizePixel = 0
LogoDot.ZIndex = 6
corner(LogoDot, 5)

local LogoDotGlow = Instance.new("ImageLabel", LogoDot)
LogoDotGlow.BackgroundTransparency = 1
LogoDotGlow.Image = "rbxassetid://5028857084"
LogoDotGlow.Size = UDim2.new(3, 0, 3, 0)
LogoDotGlow.Position = UDim2.new(-1, 0, -1, 0)
LogoDotGlow.ImageColor3 = Theme.Accent
LogoDotGlow.ImageTransparency = 0.5
LogoDotGlow.ZIndex = 5

local Title = Instance.new("TextLabel", Header)
Title.Position = UDim2.new(0, 36, 0, 0)
Title.Size = UDim2.new(0, 200, 1, 0)
Title.BackgroundTransparency = 1
Title.Text = "neverlose"
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.TextColor3 = Theme.TextPrimary
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.ZIndex = 6

local Version = Instance.new("TextLabel", Header)
Version.Position = UDim2.new(0, 115, 0, 0)
Version.Size = UDim2.new(0, 60, 1, 0)
Version.BackgroundTransparency = 1
Version.Text = "v3.0"
Version.Font = Enum.Font.Gotham
Version.TextSize = 11
Version.TextColor3 = Theme.TextMuted
Version.TextXAlignment = Enum.TextXAlignment.Left
Version.ZIndex = 6

local StatusChip = Instance.new("Frame", Header)
StatusChip.AnchorPoint = Vector2.new(1, 0.5)
StatusChip.Position = UDim2.new(1, -60, 0.5, 0)
StatusChip.Size = UDim2.new(0, 70, 0, 22)
StatusChip.BackgroundColor3 = Theme.SurfaceAlt
StatusChip.BorderSizePixel = 0
StatusChip.ZIndex = 6
corner(StatusChip, 11)
stroke(StatusChip, Theme.Border, 1, 0.4)

local StatusDot = Instance.new("Frame", StatusChip)
StatusDot.Position = UDim2.new(0, 8, 0.5, -3)
StatusDot.Size = UDim2.new(0, 6, 0, 6)
StatusDot.BackgroundColor3 = Theme.TextMuted
StatusDot.BorderSizePixel = 0
StatusDot.ZIndex = 7
corner(StatusDot, 3)

local StatusText = Instance.new("TextLabel", StatusChip)
StatusText.Position = UDim2.new(0, 20, 0, 0)
StatusText.Size = UDim2.new(1, -24, 1, 0)
StatusText.BackgroundTransparency = 1
StatusText.Text = "idle"
StatusText.Font = Enum.Font.GothamMedium
StatusText.TextSize = 10
StatusText.TextColor3 = Theme.TextSecondary
StatusText.TextXAlignment = Enum.TextXAlignment.Left
StatusText.ZIndex = 7

local MinimizeBtn = Instance.new("TextButton", Header)
MinimizeBtn.AnchorPoint = Vector2.new(1, 0.5)
MinimizeBtn.Position = UDim2.new(1, -18, 0.5, 0)
MinimizeBtn.Size = UDim2.new(0, 26, 0, 26)
MinimizeBtn.BackgroundColor3 = Theme.SurfaceAlt
MinimizeBtn.Text = "─"
MinimizeBtn.Font = Enum.Font.GothamBold
MinimizeBtn.TextSize = 14
MinimizeBtn.TextColor3 = Theme.TextSecondary
MinimizeBtn.AutoButtonColor = false
MinimizeBtn.ZIndex = 6
corner(MinimizeBtn, 8)
stroke(MinimizeBtn, Theme.Border, 1, 0.4)

local HeaderDivider = Instance.new("Frame", Container)
HeaderDivider.Position = UDim2.new(0, 16, 0, 52)
HeaderDivider.Size = UDim2.new(1, -32, 0, 1)
HeaderDivider.BackgroundColor3 = Theme.Border
HeaderDivider.BackgroundTransparency = 0.5
HeaderDivider.BorderSizePixel = 0
HeaderDivider.ZIndex = 3

local Sidebar = Instance.new("Frame", Container)
Sidebar.Position = UDim2.new(0, 12, 0, 62)
Sidebar.Size = UDim2.new(0, 130, 1, -74)
Sidebar.BackgroundTransparency = 1
Sidebar.ZIndex = 4
local TabLayout = Instance.new("UIListLayout", Sidebar)
TabLayout.Padding = UDim.new(0, 4)
TabLayout.SortOrder = Enum.SortOrder.LayoutOrder

local TabIndicator = Instance.new("Frame", Container)
TabIndicator.Position = UDim2.new(0, 12, 0, 62)
TabIndicator.Size = UDim2.new(0, 3, 0, 32)
TabIndicator.BackgroundColor3 = Theme.Accent
TabIndicator.BorderSizePixel = 0
TabIndicator.ZIndex = 5
corner(TabIndicator, 2)

local Content = Instance.new("Frame", Container)
Content.Position = UDim2.new(0, 152, 0, 62)
Content.Size = UDim2.new(1, -164, 1, -74)
Content.BackgroundColor3 = Theme.Surface
Content.BackgroundTransparency = 0.3
Content.BorderSizePixel = 0
Content.ZIndex = 3
corner(Content, 12)
stroke(Content, Theme.Border, 1, 0.5)

local ToggleButton = Instance.new("TextButton", gui)
ToggleButton.Size = UDim2.new(0, 48, 0, 48)
ToggleButton.Position = UDim2.new(0, 20, 0.5, -24)
ToggleButton.BackgroundColor3 = Theme.Background
ToggleButton.Text = ""
ToggleButton.AutoButtonColor = false
ToggleButton.ZIndex = 100
corner(ToggleButton, 14)
stroke(ToggleButton, Theme.Accent, 1.5, 0.2)

local ToggleGlow = Instance.new("ImageLabel", ToggleButton)
ToggleGlow.BackgroundTransparency = 1
ToggleGlow.Image = "rbxassetid://5028857084"
ToggleGlow.Size = UDim2.new(1, 30, 1, 30)
ToggleGlow.Position = UDim2.new(0, -15, 0, -15)
ToggleGlow.ImageColor3 = Theme.Accent
ToggleGlow.ImageTransparency = 0.6
ToggleGlow.ZIndex = 99

local ToggleDot = Instance.new("Frame", ToggleButton)
ToggleDot.AnchorPoint = Vector2.new(0.5, 0.5)
ToggleDot.Position = UDim2.new(0.5, 0, 0.5, 0)
ToggleDot.Size = UDim2.new(0, 8, 0, 8)
ToggleDot.BackgroundColor3 = Theme.Accent
ToggleDot.BorderSizePixel = 0
ToggleDot.ZIndex = 101
corner(ToggleDot, 4)

local menuVisible = true
local function setMenuVisible(v)
    menuVisible = v
    if v then
        Main.Visible = true
        tween(Main, 0.35, {Size = UDim2.new(0, 460, 0, 320)}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        tween(ToggleDot, 0.2, {Size = UDim2.new(0, 8, 0, 8), BackgroundColor3 = Theme.Accent})
    else
        local t = tween(Main, 0.25, {Size = UDim2.new(0, 460, 0, 0)})
        tween(ToggleDot, 0.2, {Size = UDim2.new(0, 14, 0, 14), BackgroundColor3 = Theme.AccentSoft})
        t.Completed:Connect(function() if not menuVisible then Main.Visible = false end end)
    end
end
ToggleButton.MouseButton1Click:Connect(function() setMenuVisible(not menuVisible) end)
MinimizeBtn.MouseButton1Click:Connect(function() setMenuVisible(false) end)
MinimizeBtn.MouseEnter:Connect(function() tween(MinimizeBtn, 0.15, {BackgroundColor3 = Theme.Danger, TextColor3 = Theme.TextPrimary}) end)
MinimizeBtn.MouseLeave:Connect(function() tween(MinimizeBtn, 0.15, {BackgroundColor3 = Theme.SurfaceAlt, TextColor3 = Theme.TextSecondary}) end)

local btnDragging, btnDragStart, btnStartPos
ToggleButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        btnDragging = true
        btnDragStart = input.Position
        btnStartPos = ToggleButton.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then btnDragging = false end
        end)
    end
end)
UIS.InputChanged:Connect(function(input)
    if btnDragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local delta = input.Position - btnDragStart
        ToggleButton.Position = UDim2.new(btnStartPos.X.Scale, btnStartPos.X.Offset + delta.X, btnStartPos.Y.Scale, btnStartPos.Y.Offset + delta.Y)
    end
end)

local Pages = {}
local TabButtons = {}
local activeTab = nil

local function CreatePage(name)
    local Page = Instance.new("ScrollingFrame")
    Page.Name = name
    Page.Parent = Content
    Page.Size = UDim2.new(1, 0, 1, 0)
    Page.BackgroundTransparency = 1
    Page.BorderSizePixel = 0
    Page.ScrollBarThickness = 2
    Page.ScrollBarImageColor3 = Theme.Accent
    Page.ScrollBarImageTransparency = 0.3
    Page.CanvasSize = UDim2.new(0, 0, 0, 0)
    Page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Page.Visible = false
    Page.ZIndex = 4
    local listLayout = Instance.new("UIListLayout", Page)
    listLayout.Padding = UDim.new(0, 8)
    listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    padding(Page, 12, 14, 12, 14)
    Pages[name] = Page
    return Page
end

local function CreateSection(parent, title, layoutOrder)
    local section = Instance.new("Frame", parent)
    section.Size = UDim2.new(1, 0, 0, 18)
    section.BackgroundTransparency = 1
    section.LayoutOrder = layoutOrder
    local line = Instance.new("Frame", section)
    line.Position = UDim2.new(0, 0, 0.5, 0)
    line.Size = UDim2.new(0, 12, 0, 1)
    line.BackgroundColor3 = Theme.Border
    line.BorderSizePixel = 0
    local label = Instance.new("TextLabel", section)
    label.Position = UDim2.new(0, 20, 0, 0)
    label.Size = UDim2.new(1, -20, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = string.upper(title)
    label.Font = Enum.Font.GothamBold
    label.TextSize = 10
    label.TextColor3 = Theme.TextMuted
    label.TextXAlignment = Enum.TextXAlignment.Left
end

local function CreateToggle(parent, text, layoutOrder, callback, default)
    default = default or false
    local Holder = Instance.new("Frame", parent)
    Holder.Size = UDim2.new(1, 0, 0, 38)
    Holder.BackgroundColor3 = Theme.SurfaceAlt
    Holder.BackgroundTransparency = 0.4
    Holder.BorderSizePixel = 0
    Holder.LayoutOrder = layoutOrder
    corner(Holder, 10)
    local hStroke = stroke(Holder, Theme.Border, 1, 0.6)
    local TextLabel = Instance.new("TextLabel", Holder)
    TextLabel.BackgroundTransparency = 1
    TextLabel.Position = UDim2.new(0, 14, 0, 0)
    TextLabel.Size = UDim2.new(1, -70, 1, 0)
    TextLabel.Font = Enum.Font.GothamMedium
    TextLabel.Text = text
    TextLabel.TextSize = 12
    TextLabel.TextColor3 = Theme.TextSecondary
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    local Toggle = Instance.new("Frame", Holder)
    Toggle.AnchorPoint = Vector2.new(1, 0.5)
    Toggle.Size = UDim2.new(0, 36, 0, 20)
    Toggle.Position = UDim2.new(1, -12, 0.5, 0)
    Toggle.BackgroundColor3 = default and Theme.Accent or Theme.Border
    Toggle.BorderSizePixel = 0
    corner(Toggle, 10)
    local Circle = Instance.new("Frame", Toggle)
    Circle.Size = UDim2.new(0, 14, 0, 14)
    Circle.Position = default and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7)
    Circle.BackgroundColor3 = Color3.new(1, 1, 1)
    Circle.BorderSizePixel = 0
    corner(Circle, 7)
    local enabled = default
    local function updateVisuals()
        if enabled then
            tween(Toggle, 0.2, {BackgroundColor3 = Theme.Accent})
            tween(Circle, 0.25, {Position = UDim2.new(1, -17, 0.5, -7)}, Enum.EasingStyle.Back)
            tween(TextLabel, 0.2, {TextColor3 = Theme.TextPrimary})
        else
            tween(Toggle, 0.2, {BackgroundColor3 = Theme.Border})
            tween(Circle, 0.25, {Position = UDim2.new(0, 3, 0.5, -7)}, Enum.EasingStyle.Back)
            tween(TextLabel, 0.2, {TextColor3 = Theme.TextSecondary})
        end
    end
    updateVisuals()
    Holder.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            enabled = not enabled
            updateVisuals()
            callback(enabled)
        end
    end)
    Holder.MouseEnter:Connect(function()
        tween(hStroke, 0.15, {Transparency = 0.3})
        tween(Holder, 0.15, {BackgroundTransparency = 0.2})
    end)
    Holder.MouseLeave:Connect(function()
        tween(hStroke, 0.15, {Transparency = 0.6})
        tween(Holder, 0.15, {BackgroundTransparency = 0.4})
    end)
end

local function CreateSlider(parent, text, layoutOrder, min, max, default, callback, step)
    step = step or 1
    local Holder = Instance.new("Frame", parent)
    Holder.Size = UDim2.new(1, 0, 0, 54)
    Holder.BackgroundColor3 = Theme.SurfaceAlt
    Holder.BackgroundTransparency = 0.4
    Holder.BorderSizePixel = 0
    Holder.LayoutOrder = layoutOrder
    corner(Holder, 10)
    local hStroke = stroke(Holder, Theme.Border, 1, 0.6)
    local Label = Instance.new("TextLabel", Holder)
    Label.BackgroundTransparency = 1
    Label.Position = UDim2.new(0, 14, 0, 8)
    Label.Size = UDim2.new(1, -80, 0, 16)
    Label.Text = text
    Label.Font = Enum.Font.GothamMedium
    Label.TextSize = 12
    Label.TextColor3 = Theme.TextSecondary
    Label.TextXAlignment = Enum.TextXAlignment.Left
    local ValuePill = Instance.new("Frame", Holder)
    ValuePill.AnchorPoint = Vector2.new(1, 0)
    ValuePill.Position = UDim2.new(1, -12, 0, 8)
    ValuePill.Size = UDim2.new(0, 56, 0, 18)
    ValuePill.BackgroundColor3 = Theme.Background
    ValuePill.BorderSizePixel = 0
    corner(ValuePill, 9)
    stroke(ValuePill, Theme.Border, 1, 0.5)
    local ValueLabel = Instance.new("TextLabel", ValuePill)
    ValueLabel.BackgroundTransparency = 1
    ValueLabel.Size = UDim2.new(1, 0, 1, 0)
    ValueLabel.Font = Enum.Font.GothamMedium
    ValueLabel.TextSize = 10
    ValueLabel.TextColor3 = Theme.AccentSoft
    ValueLabel.Text = (step >= 1) and tostring(math.floor(default)) or string.format("%.1f", default)
    local Track = Instance.new("Frame", Holder)
    Track.Position = UDim2.new(0, 14, 1, -18)
    Track.Size = UDim2.new(1, -28, 0, 5)
    Track.BackgroundColor3 = Theme.Border
    Track.BorderSizePixel = 0
    corner(Track, 3)
    local Fill = Instance.new("Frame", Track)
    Fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    Fill.BackgroundColor3 = Theme.Accent
    Fill.BorderSizePixel = 0
    corner(Fill, 3)
    local FillGradient = Instance.new("UIGradient", Fill)
    FillGradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Theme.AccentDark),
        ColorSequenceKeypoint.new(1, Theme.Accent),
    }
    local Knob = Instance.new("Frame", Track)
    Knob.AnchorPoint = Vector2.new(0.5, 0.5)
    Knob.Size = UDim2.new(0, 12, 0, 12)
    Knob.Position = UDim2.new((default - min) / (max - min), 0, 0.5, 0)
    Knob.BackgroundColor3 = Color3.new(1, 1, 1)
    Knob.BorderSizePixel = 0
    corner(Knob, 6)
    stroke(Knob, Theme.Accent, 2, 0)
    local function setValue(val)
        val = math.clamp(val, min, max)
        if step >= 1 then val = math.floor(val + 0.5) end
        local frac = (val - min) / (max - min)
        Fill.Size = UDim2.new(frac, 0, 1, 0)
        Knob.Position = UDim2.new(frac, 0, 0.5, 0)
        ValueLabel.Text = (step >= 1) and tostring(val) or string.format("%.1f", val)
        callback(val)
    end
    local dragging = false
    local function onInput(input)
        local relX = math.clamp(input.Position.X - Track.AbsolutePosition.X, 0, Track.AbsoluteSize.X)
        setValue(min + relX / Track.AbsoluteSize.X * (max - min))
    end
    Holder.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            if input.Position.Y >= Track.AbsolutePosition.Y - 10 then
                dragging = true
                tween(Knob, 0.15, {Size = UDim2.new(0, 16, 0, 16)})
                onInput(input)
            end
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
            onInput(input)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            if dragging then tween(Knob, 0.15, {Size = UDim2.new(0, 12, 0, 12)}) end
            dragging = false
        end
    end)
    Holder.MouseEnter:Connect(function() tween(hStroke, 0.15, {Transparency = 0.3}) end)
    Holder.MouseLeave:Connect(function() tween(hStroke, 0.15, {Transparency = 0.6}) end)
end

local function CreateDropdown(parent, text, layoutOrder, options, default, callback)
    local idx = 1
    for i, v in ipairs(options) do if v == default then idx = i break end end
    local Holder = Instance.new("Frame", parent)
    Holder.Size = UDim2.new(1, 0, 0, 38)
    Holder.BackgroundColor3 = Theme.SurfaceAlt
    Holder.BackgroundTransparency = 0.4
    Holder.BorderSizePixel = 0
    Holder.LayoutOrder = layoutOrder
    corner(Holder, 10)
    local hStroke = stroke(Holder, Theme.Border, 1, 0.6)
    local Label = Instance.new("TextLabel", Holder)
    Label.BackgroundTransparency = 1
    Label.Position = UDim2.new(0, 14, 0, 0)
    Label.Size = UDim2.new(0.5, -14, 1, 0)
    Label.Font = Enum.Font.GothamMedium
    Label.Text = text
    Label.TextSize = 12
    Label.TextColor3 = Theme.TextSecondary
    Label.TextXAlignment = Enum.TextXAlignment.Left
    local Btn = Instance.new("TextButton", Holder)
    Btn.AnchorPoint = Vector2.new(1, 0.5)
    Btn.Position = UDim2.new(1, -12, 0.5, 0)
    Btn.Size = UDim2.new(0, 110, 0, 24)
    Btn.BackgroundColor3 = Theme.Background
    Btn.Text = options[idx] .. "  >"
    Btn.Font = Enum.Font.GothamMedium
    Btn.TextSize = 11
    Btn.TextColor3 = Theme.AccentSoft
    Btn.AutoButtonColor = false
    corner(Btn, 8)
    stroke(Btn, Theme.Border, 1, 0.4)
    Btn.MouseButton1Click:Connect(function()
        idx = idx % #options + 1
        Btn.Text = options[idx] .. "  >"
        callback(options[idx])
        tween(Btn, 0.1, {BackgroundColor3 = Theme.Accent})
        task.wait(0.1)
        tween(Btn, 0.2, {BackgroundColor3 = Theme.Background})
    end)
    Holder.MouseEnter:Connect(function() tween(hStroke, 0.15, {Transparency = 0.3}) end)
    Holder.MouseLeave:Connect(function() tween(hStroke, 0.15, {Transparency = 0.6}) end)
end

local tabIcons = { Combat = "C", Visuals = "V", Movement = "M", Settings = "S", ["Kill Msg"] = "K" }

local function SwitchTab(name)
    for _, v in pairs(Pages) do v.Visible = false end
    Pages[name].Visible = true
    activeTab = name
    local btn = TabButtons[name]
    if btn then
        tween(TabIndicator, 0.3, {Position = UDim2.new(0, 12, 0, btn.AbsolutePosition.Y - Container.AbsolutePosition.Y + 6)})
    end
    for n, b in pairs(TabButtons) do
        if n == name then
            tween(b, 0.2, {BackgroundColor3 = Theme.SurfaceAlt, BackgroundTransparency = 0.2})
            tween(b.Label, 0.2, {TextColor3 = Theme.TextPrimary})
            tween(b.Icon, 0.2, {TextColor3 = Theme.Accent})
        else
            tween(b, 0.2, {BackgroundColor3 = Theme.SurfaceAlt, BackgroundTransparency = 1})
            tween(b.Label, 0.2, {TextColor3 = Theme.TextSecondary})
            tween(b.Icon, 0.2, {TextColor3 = Theme.TextMuted})
        end
    end
end

local function CreateTab(name)
    local Button = Instance.new("TextButton", Sidebar)
    Button.Size = UDim2.new(1, 0, 0, 36)
    Button.BackgroundColor3 = Theme.SurfaceAlt
    Button.BackgroundTransparency = 1
    Button.Text = ""
    Button.AutoButtonColor = false
    corner(Button, 8)
    local Icon = Instance.new("TextLabel", Button)
    Icon.Name = "Icon"
    Icon.Position = UDim2.new(0, 14, 0, 0)
    Icon.Size = UDim2.new(0, 20, 1, 0)
    Icon.BackgroundTransparency = 1
    Icon.Text = tabIcons[name] or "*"
    Icon.Font = Enum.Font.GothamBold
    Icon.TextSize = 14
    Icon.TextColor3 = Theme.TextMuted
    Icon.TextXAlignment = Enum.TextXAlignment.Left
    local Label = Instance.new("TextLabel", Button)
    Label.Name = "Label"
    Label.Position = UDim2.new(0, 38, 0, 0)
    Label.Size = UDim2.new(1, -38, 1, 0)
    Label.BackgroundTransparency = 1
    Label.Text = name
    Label.Font = Enum.Font.GothamMedium
    Label.TextSize = 12
    Label.TextColor3 = Theme.TextSecondary
    Label.TextXAlignment = Enum.TextXAlignment.Left
    TabButtons[name] = Button
    Button.MouseButton1Click:Connect(function() SwitchTab(name) end)
    Button.MouseEnter:Connect(function()
        if activeTab ~= name then
            tween(Button, 0.15, {BackgroundTransparency = 0.5})
            tween(Label, 0.15, {TextColor3 = Theme.TextPrimary})
        end
    end)
    Button.MouseLeave:Connect(function()
        if activeTab ~= name then
            tween(Button, 0.15, {BackgroundTransparency = 1})
            tween(Label, 0.15, {TextColor3 = Theme.TextSecondary})
        end
    end)
end

local CombatPage   = CreatePage("Combat")
local VisualsPage  = CreatePage("Visuals")
local MovementPage = CreatePage("Movement")
local SettingsPage = CreatePage("Settings")
local KillPage     = CreatePage("Kill Msg")

CreateTab("Combat"); CreateTab("Visuals"); CreateTab("Movement"); CreateTab("Settings"); CreateTab("Kill Msg")

-- ===================== COMBAT PAGE =====================
CreateSection(CombatPage, "Core",  1)
CreateToggle(CombatPage, "Silent Aim", 2, function(v) Settings.Enabled = v end, false)
CreateToggle(CombatPage, "Auto Fire", 3, function(v) Settings.AutoFire = v end, true)
CreateToggle(CombatPage, "Double Tap", 4, function(v) Settings.DoubleTap = v end, true)
CreateToggle(CombatPage, "Wallbang", 5, function(v) Settings.Wallbang = v end, true)
CreateSection(CombatPage, "Target", 6)
CreateDropdown(CombatPage, "Hitbox", 7, {"Head","Body","Arms","Legs"}, "Head", function(v) Settings.HitboxMode = v end)
CreateSlider(CombatPage, "FOV", 8, 0, 360, 120, function(v) Settings.FOV = v end, 1)
CreateSlider(CombatPage, "Max Distance", 9, 100, 3000, 2000, function(v) Settings.MaxDistance = v end, 10)
CreateSection(CombatPage, "Prediction", 10)
CreateToggle(CombatPage, "Adaptive Ping Predict", 11, function(v) Settings.AdaptivePredict = v end, true)
CreateSlider(CombatPage, "Prediction Strength", 12, 0, 3, 1.2, function(v) Settings.PredictionStrength = v end, 0.1)
CreateSlider(CombatPage, "Resolver Strength", 13, 0, 10, 4.2, function(v) Settings.ResolverStrength = v end, 0.1)
CreateSection(CombatPage, "Filters", 14)
CreateToggle(CombatPage, "Hitchance", 15, function(v) Settings.HitchanceEnabled = v end, false)
CreateSlider(CombatPage, "Hitchance %", 16, 0, 100, 80, function(v) Settings.Hitchance = v end, 1)
CreateToggle(CombatPage, "Min Damage", 17, function(v) Settings.MinDamageEnabled = v end, false)
CreateSlider(CombatPage, "Min Damage Value", 18, 0, 200, 30, function(v) Settings.MinDamageValue = v end, 1)

-- ===================== VISUALS PAGE =====================
CreateSection(VisualsPage, "ESP", 1)
CreateToggle(VisualsPage, "2D Boxes",  2, function(v) Settings.EspBox = v end, false)
CreateToggle(VisualsPage, "Healthbar", 3, function(v) Settings.EspHealth = v end, false)
CreateToggle(VisualsPage, "Names",     4, function(v) Settings.EspName = v end, false)
CreateToggle(VisualsPage, "Chams",     5, function(v) Settings.Chams = v end, false)
CreateToggle(VisualsPage, "FOV Circle",6, function(v) Settings.ShowFOV = v end, false)

-- ===================== MOVEMENT PAGE =====================
CreateSection(MovementPage, "Speed Hack", 1)
CreateToggle(MovementPage, "Speed Hack", 2, function(v)
    Settings.SpeedHack = v
    if not v then
        -- сброс скорости при выключении
        local char = player.Character
        if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if hum then hum.WalkSpeed = 16 end
            if hrp then hrp.AssemblyLinearVelocity = Vector3.new(0, hrp.AssemblyLinearVelocity.Y, 0) end
        end
    end
end, false)
CreateDropdown(MovementPage, "Speed Method", 3, {"Velocity", "WalkSpeed"}, "Velocity", function(v)
    Settings.SpeedMethod = v
end)
CreateSlider(MovementPage, "Speed Multiplier", 4, 1, 10, 3, function(v)
    Settings.SpeedMultiplier = v
end, 0.1)

CreateSection(MovementPage, "Air Strafe", 5)
CreateToggle(MovementPage, "Air Strafe (Velocity)", 6, function(v)
    Settings.AutoStrafe = v
end, false)
CreateSlider(MovementPage, "Strafe Multiplier", 7, 1, 10, 3, function(v)
    Settings.AirStrafeMultiplier = v
end, 0.1)

CreateSection(MovementPage, "Other", 8)
CreateToggle(MovementPage, "Bunny Hop", 9, function(v) Settings.Bunnyhop = v end, false)

-- ===================== АИМ =====================
local lastHitResult = true
local currentResolverInvert = false
local velocityHistory = {}

local function smoothVelocity(userId, currentVel)
    if not velocityHistory[userId] then velocityHistory[userId] = {} end
    local hist = velocityHistory[userId]
    table.insert(hist, currentVel)
    if #hist > 5 then table.remove(hist, 1) end
    local avg = Vector3.zero
    for _, v in ipairs(hist) do avg = avg + v end
    return avg / #hist
end

local function getBodyPart(character, partName)
    if partName == "Head" then return character:FindFirstChild("Head")
    elseif partName == "Body" then return character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Torso")
    elseif partName == "Arms" then return character:FindFirstChild("LeftUpperArm") or character:FindFirstChild("RightUpperArm")
    elseif partName == "Legs" then return character:FindFirstChild("LeftUpperLeg") or character:FindFirstChild("RightUpperLeg")
    else return character:FindFirstChild("HumanoidRootPart")
    end
end

local function getExtremeMultipoints(character, partName)
    local part = getBodyPart(character, partName)
    if not part then
        local fallback = character:FindFirstChild("HumanoidRootPart")
        if fallback then return {fallback.Position} end
        return {}
    end
    local points = {}
    local size = part.Size * 0.6
    local cf = part.CFrame
    table.insert(points, cf.Position)
    table.insert(points, (cf * CFrame.new(size.X/2, 0, 0)).Position)
    table.insert(points, (cf * CFrame.new(-size.X/2, 0, 0)).Position)
    table.insert(points, (cf * CFrame.new(0, size.Y/2, 0)).Position)
    table.insert(points, (cf * CFrame.new(0, -size.Y/2, 0)).Position)
    return points
end

local function getBestTarget()
    local camPos = Workspace.CurrentCamera.CFrame.Position
    local camLook = Workspace.CurrentCamera.CFrame.LookVector
    local bestTarget, bestDist = nil, Settings.MaxDistance
    for _, other in ipairs(Players:GetPlayers()) do
        if other == player or (player.Team and other.Team and player.Team == other.Team) then continue end
        local chr = other.Character
        if not chr or not chr:FindFirstChild("Humanoid") or chr.Humanoid.Health <= 0 then continue end
        local points = getExtremeMultipoints(chr, Settings.HitboxMode)
        if #points == 0 then continue end
        local chosenPoint = points[1]
        local foundVis = false
        for _, pt in ipairs(points) do
            local ray = Workspace:Raycast(camPos, pt - camPos)
            if not ray or ray.Instance:IsDescendantOf(chr) then
                chosenPoint = pt
                foundVis = true
                break
            end
        end
        if not foundVis and not Settings.Wallbang then continue end
        local dist = (chosenPoint - camPos).Magnitude
        if dist > bestDist then continue end
        if Settings.FOV < 360 then
            local dir = (chosenPoint - camPos).Unit
            local angle = math.acos(math.clamp(camLook:Dot(dir), -1, 1))
            if math.deg(angle) > Settings.FOV then continue end
        end
        bestTarget = {
            player = other, character = chr, position = chosenPoint,
            part = getBodyPart(chr, Settings.HitboxMode) or chr.HumanoidRootPart
        }
        bestDist = dist
    end
    return bestTarget
end

local function getAdaptivePrediction(target, finalPos)
    local currentVel = target.part and target.part.AssemblyLinearVelocity or Vector3.zero
    local userId = target.player.UserId
    local smoothVel = smoothVelocity(userId, currentVel)
    local hist = velocityHistory[userId]
    local acceleration = Vector3.zero
    if hist and #hist >= 2 then
        local prevVel = hist[#hist-1]
        acceleration = (currentVel - prevVel) / 0.016
    end
    local ping = Stats.Network.ServerStatsItem["Data Ping"]:GetValue() / 1000
    local dist = (finalPos - Workspace.CurrentCamera.CFrame.Position).Magnitude
    local bulletTime = (Settings.BulletSpeed < 9999) and (dist / Settings.BulletSpeed) or 0.03
    local totalTime = bulletTime + ping + 0.05
    if Settings.AdaptivePredict then
        return finalPos + smoothVel * (totalTime * Settings.PredictionStrength) + 0.5 * acceleration * totalTime * totalTime
    else
        return finalPos + smoothVel * (totalTime * Settings.PredictionStrength)
    end
end

local function calculateResolver(target)
    if Settings.ResolverMode == "Off" then return Vector3.zero end
    if not lastHitResult then
        currentResolverInvert = not currentResolverInvert
        lastHitResult = true
    end
    local multiplier = currentResolverInvert and 1 or -1
    local currentVel = target.part and target.part.AssemblyLinearVelocity or Vector3.zero
    local smoothVel = smoothVelocity(target.player.UserId, currentVel)
    local perp = Vector3.new(-smoothVel.Z, 0, smoothVel.X).Unit
    return perp * Settings.ResolverStrength * multiplier
end

-- ===================== ESP / CHAMS / FOV CIRCLE =====================
local fovCircle = Drawing.new("Circle")
fovCircle.Color = Theme.Accent
fovCircle.Thickness = 1.5
fovCircle.Filled = false

local espObjects = {}
local function clearEsp()
    for _, obj in pairs(espObjects) do
        pcall(function()
            obj.box:Destroy(); obj.healthBg:Destroy(); obj.healthLine:Destroy(); obj.name:Destroy()
        end)
    end
    table.clear(espObjects)
end
local function updateEsp()
    if not (Settings.EspBox or Settings.EspHealth or Settings.EspName) then clearEsp(); return end
    for _, other in ipairs(Players:GetPlayers()) do
        if other == player or (player.Team and other.Team and player.Team == other.Team) then continue end
        local chr = other.Character
        local hrp = chr and chr:FindFirstChild("HumanoidRootPart")
        local hum = chr and chr:FindFirstChild("Humanoid")
        if hrp and hum and hum.Health > 0 then
            if not espObjects[other] then
                espObjects[other] = {
                    box = Drawing.new("Square"), healthBg = Drawing.new("Square"),
                    healthLine = Drawing.new("Square"), name = Drawing.new("Text")
                }
            end
            local obj = espObjects[other]
            local pos, onScreen = Workspace.CurrentCamera:WorldToViewportPoint(hrp.Position)
            if onScreen then
                local scale = 1000 / pos.Z
                local w, h = 3.5 * scale, 4.5 * scale
                obj.box.Size = Vector2.new(w, h)
                obj.box.Position = Vector2.new(pos.X - w/2, pos.Y - h/2)
                obj.box.Color = Theme.Accent
                obj.box.Thickness = 1.5
                obj.box.Visible = Settings.EspBox
                obj.healthBg.Size = Vector2.new(3, h)
                obj.healthBg.Position = Vector2.new(pos.X - w/2 - 6, pos.Y - h/2)
                obj.healthBg.Color = Color3.fromRGB(40,40,40)
                obj.healthBg.Filled = true
                obj.healthBg.Visible = Settings.EspHealth
                local hpPercent = math.clamp(hum.Health / hum.MaxHealth, 0, 1)
                obj.healthLine.Size = Vector2.new(3, h * hpPercent)
                obj.healthLine.Position = Vector2.new(pos.X - w/2 - 6, pos.Y - h/2 + (h - (h * hpPercent)))
                obj.healthLine.Color = Theme.Success
                obj.healthLine.Filled = true
                obj.healthLine.Visible = Settings.EspHealth
                obj.name.Text = other.Name
                obj.name.Size = math.clamp(14 * (scale*0.5), 10, 14)
                obj.name.Position = Vector2.new(pos.X, pos.Y - h/2 - 15)
                obj.name.Center = true
                obj.name.Outline = true
                obj.name.Color = Color3.new(1,1,1)
                obj.name.Visible = Settings.EspName
            else
                obj.box.Visible = false; obj.healthBg.Visible = false; obj.healthLine.Visible = false; obj.name.Visible = false
            end
        end
    end
end

local activeChams = {}
local function runChams()
    if not Settings.Chams then
        for _, c in pairs(activeChams) do pcall(function() c:Destroy() end) end
        table.clear(activeChams)
        return
    end
    for _, other in ipairs(Players:GetPlayers()) do
        if other == player or (player.Team and other.Team and player.Team == other.Team) then continue end
        local chr = other.Character
        if chr and chr:FindFirstChild("Humanoid") and chr.Humanoid.Health > 0 then
            local hl = chr:FindFirstChildOfClass("Highlight")
            if not hl then
                hl = Instance.new("Highlight", chr)
                table.insert(activeChams, hl)
            end
            hl.FillTransparency = 0.7
            hl.FillColor = Theme.Accent
            hl.OutlineColor = Theme.AccentSoft
            hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        end
    end
end

-- ===================== ОБНОВЛЕНИЕ СТАТУСА =====================
task.spawn(function()
    while task.wait(0.4) do
        if Settings.Enabled then
            tween(StatusDot, 0.2, {BackgroundColor3 = Theme.Success})
            StatusText.Text = "active"
            StatusText.TextColor3 = Theme.Success
        elseif Settings.AAEnabled then
            tween(StatusDot, 0.2, {BackgroundColor3 = Theme.Accent})
            StatusText.Text = "anti-aim"
            StatusText.TextColor3 = Theme.AccentSoft
        else
            tween(StatusDot, 0.2, {BackgroundColor3 = Theme.TextMuted})
            StatusText.Text = "idle"
            StatusText.TextColor3 = Theme.TextSecondary
        end
    end
end)

-- ===================== ГЛАВНЫЙ ЦИКЛ =====================
local lastFireTime = 0
local toolRemote, lastTool = nil, nil
local recentlyAttacked = {}

RunService.Heartbeat:Connect(function()
    -- FOV circle
    if Settings.ShowFOV then
        fovCircle.Position = Vector2.new(UIS:GetMouseLocation().X, UIS:GetMouseLocation().Y)
        fovCircle.Radius = Settings.FOV
        fovCircle.Visible = true
    else
        fovCircle.Visible = false
    end

    updateEsp()
    runChams()

    local char = player.Character
    if char and char:FindFirstChild("HumanoidRootPart") and char:FindFirstChild("Humanoid") then
        local hum = char.Humanoid
        local hrp = char.HumanoidRootPart

        -- ===== SPEED HACK =====
        if Settings.SpeedHack then
            if Settings.SpeedMethod == "WalkSpeed" then
                hum.WalkSpeed = 16 * Settings.SpeedMultiplier
            else
                -- Velocity method: держим WalkSpeed стандартным, толкаем по velocity
                hum.WalkSpeed = 16
                local moveDir = hum.MoveDirection
                if moveDir.Magnitude > 0 then
                    hrp.AssemblyLinearVelocity = Vector3.new(
                        moveDir.X * (16 * Settings.SpeedMultiplier),
                        hrp.AssemblyLinearVelocity.Y,
                        moveDir.Z * (16 * Settings.SpeedMultiplier)
                    )
                end
            end
        end

        -- ===== AIR STRAFE (Velocity) =====
        if Settings.AutoStrafe and hum.FloorMaterial == Enum.Material.Air then
            local moveDir = hum.MoveDirection
            if moveDir.Magnitude > 0 then
                hrp.AssemblyLinearVelocity = Vector3.new(
                    moveDir.X * (16 * Settings.AirStrafeMultiplier),
                    hrp.AssemblyLinearVelocity.Y,
                    moveDir.Z * (16 * Settings.AirStrafeMultiplier)
                )
            end
        end

        -- ===== BUNNY HOP =====
        if Settings.Bunnyhop and hum.MoveDirection.Magnitude > 0 and hum.FloorMaterial ~= Enum.Material.Air then
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end

    -- ===== SILENT AIM =====
    if not Settings.Enabled then return end
    local target = getBestTarget()
    if not target then return end

    -- Трекаем кого атакуем
    recentlyAttacked[target.player] = tick()

    local char2 = player.Character
    local tool = char2 and char2:FindFirstChildOfClass("Tool")
    if not tool then return end
    if tool ~= lastTool then
        lastTool = tool
        toolRemote = tool:FindFirstChildOfClass("RemoteEvent") or tool:FindFirstChild("Remote")
    end

    if Settings.HitchanceEnabled then
        if math.random(1,100) > Settings.Hitchance then return end
    end
    if Settings.MinDamageEnabled and target.part then
        local partHP = target.part:FindFirstChild("HP") or target.part:FindFirstChild("health")
        if partHP and partHP:IsA("NumberValue") and partHP.Value < Settings.MinDamageValue then return end
    end

    local basePos = target.position + calculateResolver(target)
    local finalAimPos = getAdaptivePrediction(target, basePos)

    mouse.Hit = CFrame.new(finalAimPos)

    if Settings.AutoFire and (tick() - lastFireTime >= 0.01) then
        if Settings.RemoteMode and toolRemote then
            toolRemote:FireServer(finalAimPos)
            if Settings.DoubleTap then
                task.delay(Settings.DoubleTapDelay, function()
                    if toolRemote then toolRemote:FireServer(finalAimPos) end
                end)
            end
        else
            tool:Activate()
        end
        lastFireTime = tick()
    end
end)

-- ===================== ПЕРЕТАСКИВАНИЕ ОКНА =====================
local dragging, dragInput, dragStart, startPos
local function updateDrag(input)
    local delta = input.Position - dragStart
    Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end
Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
Header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)
UIS.InputChanged:Connect(function(input)
    if input == dragInput and dragging then updateDrag(input) end
end)

-- ===================== ПУЛЬСАЦИЯ ЛОГО-ТОЧКИ =====================
task.spawn(function()
    while task.wait(1.2) do
        tween(LogoDotGlow, 0.6, {ImageTransparency = 0.2, Size = UDim2.new(4, 0, 4, 0)})
        task.wait(0.6)
        tween(LogoDotGlow, 0.6, {ImageTransparency = 0.5, Size = UDim2.new(3, 0, 3, 0)})
    end
end)

-- ===================== АНИМАЦИЯ ОТКРЫТИЯ =====================
Main.Size = UDim2.new(0, 460, 0, 0)
Main.BackgroundTransparency = 1
tween(Main, 0.5, {Size = UDim2.new(0, 460, 0, 320), BackgroundTransparency = 0}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

-- ===================== AA ЛОГИКА =====================
Settings.AAEnabled = false
Settings.AAPitch = "Down"
Settings.AAYawBase = "Backward"
Settings.AAYawOffset = 0
Settings.AAYawMod = "Jitter"
Settings.AAJitterRange = 35
Settings.AASpinSpeed = 8
Settings.AADesync = 0
Settings.AAEdgeYaw = false
Settings.AAOnMove = true
Settings.AAOnAir = true
Settings.AAFakeLag = false
Settings.AAFakeLagAmount = 3
Settings.AAPitchCustom = 60

local jitterFlip = false
local lastFlipTime = 0
local lagCounter = 0
local cachedCFrame = nil
local savedAutoRotate = nil
local realCF = nil

local function shouldRunAA(hum, hrp)
    if not Settings.AAEnabled then return false end
    if not hrp or not hum or hum.Health <= 0 then return false end
    local moving = hum.MoveDirection.Magnitude > 0.1
    local inAir = hum.FloorMaterial == Enum.Material.Air
    if moving and not Settings.AAOnMove then return false end
    if inAir and not Settings.AAOnAir then return false end
    return true
end

local function computePitch()
    local m = Settings.AAPitch
    if m == "Down"   then return math.rad(89)
    elseif m == "Up"     then return math.rad(-89)
    elseif m == "Zero"   then return 0
    elseif m == "Custom" then return math.rad(Settings.AAPitchCustom)
    end
    return 0
end

local function computeBaseYaw()
    local cam = Workspace.CurrentCamera
    local lv = cam.CFrame.LookVector
    local base = math.atan2(-lv.X, -lv.Z)
    local m = Settings.AAYawBase
    if m == "Backward" then base = base + math.pi
    elseif m == "Left" then base = base + math.pi/2
    elseif m == "Right" then base = base - math.pi/2
    end
    return base
end

local function computeYaw()
    local yaw = computeBaseYaw() + math.rad(Settings.AAYawOffset)
    local mod = Settings.AAYawMod
    local now = tick()
    if mod == "Jitter" then
        if now - lastFlipTime > 0.08 then
            jitterFlip = not jitterFlip
            lastFlipTime = now
        end
        yaw = yaw + math.rad(jitterFlip and Settings.AAJitterRange or -Settings.AAJitterRange)
    elseif mod == "Spin" then
        yaw = yaw + now * Settings.AASpinSpeed
    elseif mod == "Random" then
        yaw = yaw + math.rad(math.random(-Settings.AAJitterRange, Settings.AAJitterRange))
    end
    if Settings.AADesync > 0 then
        yaw = yaw + math.sin(now * 18) * math.rad(Settings.AADesync) * 0.5
    end
    if Settings.AAEdgeYaw then
        local char = player.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp then
            local dir = Vector3.new(-math.sin(yaw), 0, -math.cos(yaw)) * 3
            local ray = Workspace:Raycast(hrp.Position, dir)
            if ray then yaw = computeBaseYaw() end
        end
    end
    return yaw
end

RunService.Stepped:Connect(function()
    local char = player.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not shouldRunAA(hum, hrp) then
        if savedAutoRotate ~= nil and hum then
            hum.AutoRotate = savedAutoRotate
            savedAutoRotate = nil
        end
        return
    end
    if savedAutoRotate == nil then
        savedAutoRotate = hum.AutoRotate
        hum.AutoRotate = false
    end
    if Settings.AAFakeLag then
        lagCounter = lagCounter + 1
        if lagCounter < Settings.AAFakeLagAmount then
            if cachedCFrame then pcall(function() hrp.CFrame = cachedCFrame end) end
            return
        else
            lagCounter = 0
        end
    end
    realCF = hrp.CFrame
    local pos = realCF.Position
    local pitch = computePitch()
    local yaw = computeYaw()
    local upright = CFrame.lookAt(pos, pos + Vector3.new(-math.sin(yaw), 0, -math.cos(yaw)))
    local fakeCF = upright * CFrame.Angles(pitch, 0, 0)
    cachedCFrame = fakeCF
    pcall(function() hrp.CFrame = fakeCF end)
end)

RunService.Heartbeat:Connect(function()
    if not realCF then return end
    local char = player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if hrp then
        local pos = realCF.Position
        local yaw = computeYaw()
        local upright = CFrame.lookAt(pos, pos + Vector3.new(-math.sin(yaw), 0, -math.cos(yaw)))
        pcall(function() hrp.CFrame = upright end)
    end
    realCF = nil
end)

player.CharacterAdded:Connect(function(char)
    lagCounter = 0
    cachedCFrame = nil
    savedAutoRotate = nil
    realCF = nil
    task.wait(0.3)
    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum then hum:ChangeState(Enum.HumanoidStateType.GettingUp) end
end)

task.spawn(function()
    while task.wait(0.5) do
        if not Settings.AAEnabled then
            local char = player.Character
            if char then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum and hum.PlatformStand then
                    hum.PlatformStand = false
                    hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                end
            end
        end
    end
end)

-- ============================================================
-- ==================== KILL MESSAGE MODULE ===================
-- ============================================================

-- ===== ГЕТТЕР АКТИВНОГО СООБЩЕНИЯ =====
local function getKillMsg()
    if Settings.UseCustomMsg and Settings.KillMsgCustom ~= "" then
        return Settings.KillMsgCustom
    end
    return Settings.KillMsgText
end

-- ===== KILL MSG PAGE UI =====
CreateSection(KillPage, "Notifications", 1)
CreateToggle(KillPage, "Enabled",      2, function(v) Settings.KillMsgEnabled = v end, true)
CreateToggle(KillPage, "Toast Popup",  3, function(v) Settings.KillMsgToast = v end, true)
CreateToggle(KillPage, "Sound FX",     4, function(v) Settings.KillMsgSound = v end, true)
CreateToggle(KillPage, "Send To Chat", 5, function(v) Settings.KillMsgChat = v end, false)

CreateSection(KillPage, "Preset", 6)
local presets = {
    "1tap by neverlose.cc",
    "get rekt",
    "easy frag",
    "skill issue",
    "headshot.",
    "down bad",
    "ratio + L",
    "gg ez",
}
CreateDropdown(KillPage, "Preset Text", 7, presets, presets[1], function(v)
    Settings.KillMsgText = v
end)

-- ===== CUSTOM MESSAGE SECTION =====
CreateSection(KillPage, "Custom Message", 8)
CreateToggle(KillPage, "Use Custom Text", 9, function(v)
    Settings.UseCustomMsg = v
end, false)

-- Поле ввода кастомного сообщения
local InputHolder = Instance.new("Frame", KillPage)
InputHolder.Size = UDim2.new(1, 0, 0, 38)
InputHolder.BackgroundColor3 = Theme.SurfaceAlt
InputHolder.BackgroundTransparency = 0.4
InputHolder.BorderSizePixel = 0
InputHolder.LayoutOrder = 10
corner(InputHolder, 10)
local iStroke = stroke(InputHolder, Theme.Border, 1, 0.6)

local InputLabel = Instance.new("TextLabel", InputHolder)
InputLabel.BackgroundTransparency = 1
InputLabel.Position = UDim2.new(0, 14, 0, 0)
InputLabel.Size = UDim2.new(0, 70, 1, 0)
InputLabel.Text = "Message"
InputLabel.Font = Enum.Font.GothamMedium
InputLabel.TextSize = 12
InputLabel.TextColor3 = Theme.TextSecondary
InputLabel.TextXAlignment = Enum.TextXAlignment.Left

local InputBox = Instance.new("TextBox", InputHolder)
InputBox.AnchorPoint = Vector2.new(1, 0.5)
InputBox.Position = UDim2.new(1, -12, 0.5, 0)
InputBox.Size = UDim2.new(0, 160, 0, 24)
InputBox.BackgroundColor3 = Theme.Background
InputBox.Text = ""
InputBox.PlaceholderText = "your text here..."
InputBox.Font = Enum.Font.GothamMedium
InputBox.TextSize = 11
InputBox.TextColor3 = Theme.AccentSoft
InputBox.PlaceholderColor3 = Theme.TextMuted
InputBox.ClearTextOnFocus = false
InputBox.BorderSizePixel = 0
InputBox.ZIndex = 5
corner(InputBox, 8)
stroke(InputBox, Theme.Border, 1, 0.4)

InputBox.Focused:Connect(function()
    tween(iStroke, 0.15, {Transparency = 0.1})
    tween(InputBox, 0.15, {BackgroundColor3 = Theme.SurfaceAlt})
end)
InputBox.FocusLost:Connect(function()
    tween(iStroke, 0.15, {Transparency = 0.6})
    tween(InputBox, 0.15, {BackgroundColor3 = Theme.Background})
    Settings.KillMsgCustom = InputBox.Text
end)
InputBox:GetPropertyChangedSignal("Text"):Connect(function()
    Settings.KillMsgCustom = InputBox.Text
end)

-- ===== TOAST UI =====
local ToastContainer = Instance.new("Frame", gui)
ToastContainer.AnchorPoint = Vector2.new(1, 1)
ToastContainer.Position = UDim2.new(1, -20, 1, -20)
ToastContainer.Size = UDim2.new(0, 280, 0, 300)
ToastContainer.BackgroundTransparency = 1
ToastContainer.ZIndex = 200

local ToastLayout = Instance.new("UIListLayout", ToastContainer)
ToastLayout.Padding = UDim.new(0, 8)
ToastLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
ToastLayout.SortOrder = Enum.SortOrder.LayoutOrder

local function showToast(victimName)
    local toast = Instance.new("Frame", ToastContainer)
    toast.Size = UDim2.new(1, 0, 0, 56)
    toast.BackgroundColor3 = Theme.Background
    toast.BackgroundTransparency = 0.05
    toast.BorderSizePixel = 0
    toast.ZIndex = 201
    corner(toast, 12)
    stroke(toast, Theme.Accent, 1.5, 0.2)

    local g = Instance.new("ImageLabel", toast)
    g.BackgroundTransparency = 1
    g.Image = "rbxassetid://5028857084"
    g.Size = UDim2.new(1, 40, 1, 40)
    g.Position = UDim2.new(0, -20, 0, -20)
    g.ImageColor3 = Theme.Accent
    g.ImageTransparency = 0.6
    g.ZIndex = 200

    local bar = Instance.new("Frame", toast)
    bar.Size = UDim2.new(0, 3, 1, -16)
    bar.Position = UDim2.new(0, 10, 0, 8)
    bar.BackgroundColor3 = Theme.Accent
    bar.BorderSizePixel = 0
    bar.ZIndex = 202
    corner(bar, 2)

    local icon = Instance.new("TextLabel", toast)
    icon.Position = UDim2.new(0, 22, 0.5, -10)
    icon.Size = UDim2.new(0, 20, 0, 20)
    icon.BackgroundTransparency = 1
    icon.Text = "X"
    icon.Font = Enum.Font.GothamBold
    icon.TextSize = 16
    icon.TextColor3 = Theme.Danger
    icon.ZIndex = 202

    local title = Instance.new("TextLabel", toast)
    title.Position = UDim2.new(0, 48, 0, 10)
    title.Size = UDim2.new(1, -58, 0, 16)
    title.BackgroundTransparency = 1
    title.Text = getKillMsg()   -- ← использует геттер
    title.Font = Enum.Font.GothamBold
    title.TextSize = 12
    title.TextColor3 = Theme.TextPrimary
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.ZIndex = 202

    local sub = Instance.new("TextLabel", toast)
    sub.Position = UDim2.new(0, 48, 0, 28)
    sub.Size = UDim2.new(1, -58, 0, 14)
    sub.BackgroundTransparency = 1
    sub.Text = "→ " .. victimName
    sub.Font = Enum.Font.GothamMedium
    sub.TextSize = 11
    sub.TextColor3 = Theme.AccentSoft
    sub.TextXAlignment = Enum.TextXAlignment.Left
    sub.ZIndex = 202

    local progress = Instance.new("Frame", toast)
    progress.Position = UDim2.new(0, 0, 1, -2)
    progress.Size = UDim2.new(1, 0, 0, 2)
    progress.BackgroundColor3 = Theme.Accent
    progress.BorderSizePixel = 0
    progress.ZIndex = 202

    toast.Position = UDim2.new(1, 50, 0, 0)
    tween(toast, 0.35, {Position = UDim2.new(0, 0, 0, 0)}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    tween(progress, 3.5, {Size = UDim2.new(0, 0, 0, 2)}, Enum.EasingStyle.Linear)

    task.delay(3.7, function()
        tween(toast, 0.3, {Position = UDim2.new(1, 50, 0, 0), BackgroundTransparency = 1})
        for _, c in ipairs(toast:GetDescendants()) do
            pcall(function()
                if c:IsA("TextLabel") then tween(c, 0.3, {TextTransparency = 1}) end
                if c:IsA("Frame") then tween(c, 0.3, {BackgroundTransparency = 1}) end
                if c:IsA("ImageLabel") then tween(c, 0.3, {ImageTransparency = 1}) end
                if c:IsA("UIStroke") then tween(c, 0.3, {Transparency = 1}) end
            end)
        end
        task.wait(0.35)
        toast:Destroy()
    end)
end

-- ===== SOUND FX =====
local function playKillSound()
    if not Settings.KillMsgSound then return end
    pcall(function()
        local s = Instance.new("Sound", gui)
        s.SoundId = "rbxassetid://3120208166"
        s.Volume = 0.6
        s:Play()
        task.delay(2, function() s:Destroy() end)
    end)
end

-- ===== CHAT =====
local function sendChat(msg)
    if not Settings.KillMsgChat then return end
    pcall(function()
        local ev = game:GetService("ReplicatedStorage"):FindFirstChild("DefaultChatSystemChatEvents")
        if ev and ev:FindFirstChild("SayMessageRequest") then
            ev.SayMessageRequest:FireServer(msg, "All")
        else
            local TCS = game:GetService("TextChatService")
            local gen = TCS.TextChannels:FindFirstChild("RBXGeneral")
            if gen then gen:SendAsync(msg) end
        end
    end)
end

-- ===== ОТСЛЕЖИВАНИЕ УБИЙСТВ =====
local function bindPlayer(p)
    if p == player then return end
    local function hookHumanoid(chr)
        local hum = chr:WaitForChild("Humanoid", 5)
        if not hum then return end
        hum.Died:Connect(function()
            if not Settings.KillMsgEnabled then return end
            local lastAtk = recentlyAttacked[p]
            if lastAtk and (tick() - lastAtk) < 2 then
                recentlyAttacked[p] = nil
                if Settings.KillMsgToast then showToast(p.Name) end
                playKillSound()
                sendChat(getKillMsg() .. " → " .. p.Name)   -- ← геттер
            end
        end)
    end
    p.CharacterAdded:Connect(hookHumanoid)
    if p.Character then hookHumanoid(p.Character) end
end

for _, p in ipairs(Players:GetPlayers()) do bindPlayer(p) end
Players.PlayerAdded:Connect(bindPlayer)
Players.PlayerRemoving:Connect(function(p) recentlyAttacked[p] = nil end)

-- ===================== ПЕРВЫЙ ТАБ =====
SwitchTab("Combat")
