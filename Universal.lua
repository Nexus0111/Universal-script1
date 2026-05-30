-- ND Script v1.3 - Redesigned GUI, Mobile Pill Button, Animations
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")
local StarterGui = game:GetService("StarterGui")

-- Device detection
local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and not UserInputService.MouseEnabled

-- Screen size
local screenSize = Workspace.CurrentCamera.ViewportSize

-- Create GUI
local gui = Instance.new("ScreenGui")
gui.Name = "NDScript"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.IgnoreGuiInset = true
gui.Parent = game.CoreGui

-- Discord notification
StarterGui:SetCore("SendNotification", {
    Title = "ND Script v1.3",
    Text = "discord.gg/8ycCx8PQb",
    Duration = 8,
})

-- ==================== PILL BUTTON (MOBILE ONLY) ====================
local pillButton = nil
local main = nil

if isMobile then
    pillButton = Instance.new("TextButton")
    pillButton.Size = UDim2.new(0, 120, 0, 32)
    pillButton.Position = UDim2.new(0.5, -60, 0, 10)
    pillButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    pillButton.BorderSizePixel = 0
    pillButton.Text = "ND SCRIPT"
    pillButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    pillButton.TextSize = 12
    pillButton.Font = Enum.Font.SourceSansBold
    pillButton.ZIndex = 1000
    pillButton.AutoButtonColor = false
    pillButton.Parent = gui
    
    local pillCorner = Instance.new("UICorner")
    pillCorner.CornerRadius = UDim.new(1, 0)
    pillCorner.Parent = pillButton
    
    local pillStroke = Instance.new("UIStroke")
    pillStroke.Color = Color3.fromRGB(255, 255, 255)
    pillStroke.Thickness = 1
    pillStroke.Parent = pillButton
    
    -- Pill tap animation
    local pillTweenIn = TweenService:Create(pillButton, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 124, 0, 34),
        Position = UDim2.new(0.5, -62, 0, 9),
    })
    
    local pillTweenOut = TweenService:Create(pillButton, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 120, 0, 32),
        Position = UDim2.new(0.5, -60, 0, 10),
    })
    
    pillButton.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then
            pillTweenIn:Play()
        end
    end)
    
    pillButton.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then
            pillTweenOut:Play()
            if main then
                main.Visible = not main.Visible
                if main.Visible then
                    -- Animate main in
                    main.Position = UDim2.new(0.5, -(isMobile and 180 or 170), 1.2, 0)
                    local slideIn = TweenService:Create(main, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Position = UDim2.new(0.5, -(isMobile and 180 or 170), 0.5, -(isMobile and 270 or 230))
                    })
                    slideIn:Play()
                end
            end
        end
    end)
end

-- ==================== MAIN GUI ====================
main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, isMobile and 360 or 340, 0, isMobile and 500 or 440)
main.Position = UDim2.new(0.5, -(isMobile and 180 or 170), 0.5, -(isMobile and 250 or 220))
main.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Visible = true
main.ZIndex = 100
main.ClipsDescendants = true
main.Parent = gui

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(255, 255, 255)
mainStroke.Thickness = 1
mainStroke.Parent = main

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 6)
mainCorner.Parent = main

-- Top bar
local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, isMobile and 44 or 34)
topBar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
topBar.BorderSizePixel = 0
topBar.Parent = main

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 6)
topCorner.Parent = topBar

-- Bottom cover for corner
local bottomCover = Instance.new("Frame")
bottomCover.Size = UDim2.new(1, 0, 0, 6)
bottomCover.Position = UDim2.new(0, 0, 1, -6)
bottomCover.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
bottomCover.BorderSizePixel = 0
bottomCover.Parent = topBar

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(0, 180, 1, 0)
titleLabel.Position = UDim2.new(0, 14, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "ND SCRIPT v1.3"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextSize = isMobile and 15 or 13
titleLabel.Font = Enum.Font.SourceSansBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = topBar

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, isMobile and 34 or 26, 0, isMobile and 34 or 26)
closeBtn.Position = UDim2.new(1, -(isMobile and 38 or 30), 0, isMobile and 5 or 4)
closeBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
closeBtn.BorderSizePixel = 0
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = isMobile and 16 or 12
closeBtn.Font = Enum.Font.SourceSansBold
closeBtn.AutoButtonColor = false
closeBtn.Parent = topBar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 4)
closeCorner.Parent = closeBtn

closeBtn.MouseEnter:Connect(function()
    TweenService:Create(closeBtn, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(255, 255, 255), TextColor3 = Color3.fromRGB(0, 0, 0)}):Play()
end)
closeBtn.MouseLeave:Connect(function()
    TweenService:Create(closeBtn, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(20, 20, 20), TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
end)
closeBtn.MouseButton1Click:Connect(function()
    shutdown()
    gui:Destroy()
end)

-- Tab buttons
local tabFrame = Instance.new("Frame")
tabFrame.Size = UDim2.new(1, 0, 0, isMobile and 36 or 28)
tabFrame.Position = UDim2.new(0, 0, 0, isMobile and 44 or 34)
tabFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
tabFrame.BorderSizePixel = 0
tabFrame.Parent = main

local tabHighlight = Instance.new("Frame")
tabHighlight.Size = UDim2.new(0.2, 0, 0, 2)
tabHighlight.Position = UDim2.new(0, 0, 1, -2)
tabHighlight.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tabHighlight.BorderSizePixel = 0
tabHighlight.Parent = tabFrame

-- Pages
local flyPage = Instance.new("Frame")
flyPage.Size = UDim2.new(1, 0, 1, -(isMobile and 82 or 64))
flyPage.Position = UDim2.new(0, 0, 0, isMobile and 82 or 64)
flyPage.BackgroundTransparency = 1
flyPage.Visible = true
flyPage.Parent = main

local aimPage = Instance.new("Frame")
aimPage.Size = UDim2.new(1, 0, 1, -(isMobile and 82 or 64))
aimPage.Position = UDim2.new(0, 0, 0, isMobile and 82 or 64)
aimPage.BackgroundTransparency = 1
aimPage.Visible = false
aimPage.Parent = main

local visualsPage = Instance.new("Frame")
visualsPage.Size = UDim2.new(1, 0, 1, -(isMobile and 82 or 64))
visualsPage.Position = UDim2.new(0, 0, 0, isMobile and 82 or 64)
visualsPage.BackgroundTransparency = 1
visualsPage.Visible = false
visualsPage.Parent = main

local mm2Page = Instance.new("Frame")
mm2Page.Size = UDim2.new(1, 0, 1, -(isMobile and 82 or 64))
mm2Page.Position = UDim2.new(0, 0, 0, isMobile and 82 or 64)
mm2Page.BackgroundTransparency = 1
mm2Page.Visible = false
mm2Page.Parent = main

local trollPage = Instance.new("Frame")
trollPage.Size = UDim2.new(1, 0, 1, -(isMobile and 82 or 64))
trollPage.Position = UDim2.new(0, 0, 0, isMobile and 82 or 64)
trollPage.BackgroundTransparency = 1
trollPage.Visible = false
trollPage.Parent = main

local allPages = {flyPage, aimPage, visualsPage, mm2Page, trollPage}
local allTabBtns = {}

local currentTabIndex = 1

local function switchTab(page, btn, index)
    for _, p in pairs(allPages) do p.Visible = false end
    for _, b in pairs(allTabBtns) do
        b.TextColor3 = Color3.fromRGB(150, 150, 150)
    end
    page.Visible = true
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    
    -- Animate highlight
    local targetX = (index - 1) * 0.2
    TweenService:Create(tabHighlight, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = UDim2.new(targetX, 0, 1, -2)
    }):Play()
    
    currentTabIndex = index
end

local function createTab(name, x, page, index)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.2, 0, 1, 0)
    btn.Position = UDim2.new(x, 0, 0, 0)
    btn.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    btn.BorderSizePixel = 0
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(150, 150, 150)
    btn.TextSize = isMobile and 11 or 9
    btn.Font = Enum.Font.SourceSansBold
    btn.AutoButtonColor = false
    btn.Parent = tabFrame
    
    btn.MouseButton1Click:Connect(function()
        switchTab(page, btn, index)
    end)
    
    table.insert(allTabBtns, btn)
    return btn
end

createTab("FLY", 0, flyPage, 1)
createTab("AIM", 0.2, aimPage, 2)
createTab("VISUAL", 0.4, visualsPage, 3)
createTab("MM2", 0.6, mm2Page, 4)
createTab("TROLL", 0.8, trollPage, 5)

-- Set initial tab
if allTabBtns[1] then
    allTabBtns[1].TextColor3 = Color3.fromRGB(255, 255, 255)
end

local function makeScroller(parent)
    local sc = Instance.new("ScrollingFrame")
    sc.Size = UDim2.new(1, 0, 1, 0)
    sc.BackgroundTransparency = 1
    sc.ScrollBarThickness = isMobile and 6 or 3
    sc.ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
    sc.CanvasSize = UDim2.new(0, 0, 0, 1000)
    sc.ScrollingDirection = Enum.ScrollingDirection.Y
    sc.Parent = parent
    return sc
end

local flyScroller = makeScroller(flyPage)
local aimScroller = makeScroller(aimPage)
local visualsScroller = makeScroller(visualsPage)
local mm2Scroller = makeScroller(mm2Page)
local trollScroller = makeScroller(trollPage)

local btnH = isMobile and 38 or 30
local lblH = isMobile and 20 or 16
local sliderH = isMobile and 46 or 34
local txtSize = isMobile and 13 or 11
local smallTxt = isMobile and 11 or 9
local gap = isMobile and 6 or 4

function notify(msg)
    spawn(function()
        for _, v in pairs(main:GetChildren()) do
            if v.Name == "Notif" then v:Destroy() end
        end
        local n = Instance.new("TextLabel")
        n.Name = "Notif"
        n.Size = UDim2.new(0, 200, 0, isMobile and 26 or 20)
        n.Position = UDim2.new(0.5, -100, 0, -40)
        n.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        n.BorderSizePixel = 0
        n.Text = msg
        n.TextColor3 = Color3.fromRGB(255, 255, 255)
        n.TextSize = isMobile and 11 or 9
        n.Font = Enum.Font.SourceSansBold
        n.Parent = main
        n.ZIndex = 10
        n.BackgroundTransparency = 0
        
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 4)
        corner.Parent = n
        
        local stroke = Instance.new("UIStroke")
        stroke.Color = Color3.fromRGB(255, 255, 255)
        stroke.Thickness = 1
        stroke.Parent = n
        
        -- Fade in
        n.BackgroundTransparency = 1
        n.TextTransparency = 1
        TweenService:Create(n, TweenInfo.new(0.2), {BackgroundTransparency = 0, TextTransparency = 0}):Play()
        
        wait(2)
        TweenService:Create(n, TweenInfo.new(0.3), {BackgroundTransparency = 1, TextTransparency = 1}):Play()
        wait(0.3)
        n:Destroy()
    end)
end

local function inTable(tbl, val)
    for _, v in pairs(tbl) do
        if v == val then return true end
    end
    return false
end

-- Section label with accent line
local function addSection(sc, text, y)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -20, 0, lblH + 6)
    container.Position = UDim2.new(0, 10, 0, y)
    container.BackgroundTransparency = 1
    container.Parent = sc
    
    local line = Instance.new("Frame")
    line.Size = UDim2.new(0, 2, 0, lblH)
    line.Position = UDim2.new(0, 0, 0, 3)
    line.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    line.BorderSizePixel = 0
    line.Parent = container
    
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -8, 0, lblH)
    lbl.Position = UDim2.new(0, 8, 0, 3)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(200, 200, 200)
    lbl.TextSize = smallTxt
    lbl.Font = Enum.Font.SourceSansBold
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = container
end

local function addToggle(sc, text, y, callback)
    local state = false
    
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -20, 0, btnH)
    container.Position = UDim2.new(0, 10, 0, y)
    container.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    container.BorderSizePixel = 0
    container.Parent = sc
    
    local containerCorner = Instance.new("UICorner")
    containerCorner.CornerRadius = UDim.new(0, 4)
    containerCorner.Parent = container
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0, 180, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(220, 220, 220)
    label.TextSize = txtSize
    label.Font = Enum.Font.SourceSansBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = container
    
    local toggleBg = Instance.new("Frame")
    toggleBg.Size = UDim2.new(0, 36, 0, 20)
    toggleBg.Position = UDim2.new(1, -46, 0.5, -10)
    toggleBg.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    toggleBg.BorderSizePixel = 0
    toggleBg.Parent = container
    
    local toggleCorner = Instance.new("UICorner")
    toggleCorner.CornerRadius = UDim.new(1, 0)
    toggleCorner.Parent = toggleBg
    
    local toggleDot = Instance.new("Frame")
    toggleDot.Size = UDim2.new(0, 16, 0, 16)
    toggleDot.Position = UDim2.new(0, 2, 0.5, -8)
    toggleDot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    toggleDot.BorderSizePixel = 0
    toggleDot.Parent = toggleBg
    
    local dotCorner = Instance.new("UICorner")
    dotCorner.CornerRadius = UDim.new(1, 0)
    dotCorner.Parent = toggleDot
    
    local dotTweenOn = TweenService:Create(toggleDot, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = UDim2.new(1, -18, 0.5, -8),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    })
    local dotTweenOff = TweenService:Create(toggleDot, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = UDim2.new(0, 2, 0.5, -8),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    })
    local bgTweenOn = TweenService:Create(toggleBg, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(255, 255, 255)})
    local bgTweenOff = TweenService:Create(toggleBg, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(40, 40, 40)})
    
    container.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            state = not state
            if state then
                dotTweenOn:Play()
                bgTweenOn:Play()
            else
                dotTweenOff:Play()
                bgTweenOff:Play()
            end
            callback(state)
        end
    end)
end

local sliderDragging = false

local function addSlider(sc, text, min, max, default, y, callback)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -20, 0, lblH)
    lbl.Position = UDim2.new(0, 10, 0, y)
    lbl.BackgroundTransparency = 1
    lbl.Text = text .. ": " .. default
    lbl.TextColor3 = Color3.fromRGB(180, 180, 180)
    lbl.TextSize = smallTxt
    lbl.Font = Enum.Font.SourceSans
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = sc

    local barBg = Instance.new("Frame")
    barBg.Size = UDim2.new(1, -20, 0, isMobile and 28 or 22)
    barBg.Position = UDim2.new(0, 10, 0, y + lblH + 2)
    barBg.BackgroundTransparency = 1
    barBg.Parent = sc

    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, 0, 0, isMobile and 8 or 4)
    bar.Position = UDim2.new(0, 0, 0, isMobile and 10 or 9)
    bar.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    bar.BorderSizePixel = 0
    bar.Parent = barBg
    
    local barCorner = Instance.new("UICorner")
    barCorner.CornerRadius = UDim.new(1, 0)
    barCorner.Parent = bar

    local fill = Instance.new("Frame")
    local ratio = (default - min) / (max - min)
    fill.Size = UDim2.new(ratio, 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    fill.BorderSizePixel = 0
    fill.Parent = bar
    
    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(1, 0)
    fillCorner.Parent = fill

    local dragging = false

    local function updateFromPos(inputX)
        local relX = math.clamp(inputX - bar.AbsolutePosition.X, 0, bar.AbsoluteSize.X)
        local pos = relX / bar.AbsoluteSize.X
        local val = math.floor(min + (max - min) * pos + 0.5)
        fill.Size = UDim2.new(pos, 0, 1, 0)
        lbl.Text = text .. ": " .. val
        callback(val)
    end

    bar.InputBegan:Connect(function(input)
        if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) and not sliderDragging then
            dragging = true
            sliderDragging = true
            updateFromPos(input.Position.X)
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
            dragging = false
            sliderDragging = false
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            updateFromPos(input.Position.X)
        end
    end)
end

local function addButton(sc, text, y, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -20, 0, btnH)
    btn.Position = UDim2.new(0, 10, 0, y)
    btn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    btn.BorderSizePixel = 0
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(220, 220, 220)
    btn.TextSize = txtSize
    btn.Font = Enum.Font.SourceSansBold
    btn.AutoButtonColor = false
    btn.Parent = sc
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = btn
    
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(255, 255, 255), TextColor3 = Color3.fromRGB(0, 0, 0)}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(20, 20, 20), TextColor3 = Color3.fromRGB(220, 220, 220)}):Play()
    end)
    btn.MouseButton1Click:Connect(callback)
end

-- ==================== FLY ====================
local flyEnabled = false
local flySpeed = 50
local flyBodyGyro = nil
local flyBodyVelocity = nil
local flyConnection = nil

local function flyCleanup()
    if flyBodyGyro then flyBodyGyro:Destroy(); flyBodyGyro = nil end
    if flyBodyVelocity then flyBodyVelocity:Destroy(); flyBodyVelocity = nil end
    if flyConnection then flyConnection:Disconnect(); flyConnection = nil end
end

local function flyAttach(root)
    flyCleanup()
    if not root then return end
    flyBodyGyro = Instance.new("BodyGyro")
    flyBodyGyro.MaxTorque = Vector3.new(400000, 400000, 400000)
    flyBodyGyro.P = 15000
    flyBodyGyro.D = 500
    flyBodyGyro.CFrame = root.CFrame
    flyBodyGyro.Parent = root
    flyBodyVelocity = Instance.new("BodyVelocity")
    flyBodyVelocity.MaxForce = Vector3.new(400000, 400000, 400000)
    flyBodyVelocity.Velocity = Vector3.zero
    flyBodyVelocity.P = 1000
    flyBodyVelocity.Parent = root
end

local smoothVelocity = Vector3.zero

local function flyStart()
    local char = LocalPlayer.Character
    if not char then notify("No character!"); return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then notify("No root!"); return end
    smoothVelocity = Vector3.zero
    flyAttach(root)
    flyConnection = RunService.Heartbeat:Connect(function()
        if not flyEnabled then return end
        local char = LocalPlayer.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        if flyBodyVelocity and flyBodyVelocity.Parent ~= root then flyAttach(root) end
        local cam = Workspace.CurrentCamera
        if not cam then return end
        local targetDir = Vector3.zero
        
        if not isMobile then
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then targetDir += cam.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then targetDir -= cam.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then targetDir -= cam.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then targetDir += cam.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then targetDir += Vector3.yAxis end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then targetDir -= Vector3.yAxis end
        else
            local hum = char:FindFirstChild("Humanoid")
            if hum and hum.MoveDirection.Magnitude > 0 then
                local moveDir = hum.MoveDirection
                if moveDir.Z > 0.1 then targetDir += cam.CFrame.LookVector * moveDir.Z
                elseif moveDir.Z < -0.1 then targetDir += cam.CFrame.LookVector * moveDir.Z end
                if moveDir.X > 0.1 then targetDir += cam.CFrame.RightVector * moveDir.X
                elseif moveDir.X < -0.1 then targetDir += cam.CFrame.RightVector * moveDir.X end
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.ButtonR2) then targetDir += Vector3.yAxis end
            if UserInputService:IsKeyDown(Enum.KeyCode.ButtonL2) then targetDir -= Vector3.yAxis end
        end
        
        local targetVelocity = targetDir.Magnitude > 0 and targetDir.Unit * flySpeed or Vector3.zero
        smoothVelocity = smoothVelocity:Lerp(targetVelocity, 0.15)
        if flyBodyVelocity then flyBodyVelocity.Velocity = smoothVelocity end
        if flyBodyGyro then
            flyBodyGyro.CFrame = CFrame.new(root.Position, root.Position + cam.CFrame.LookVector)
        end
    end)
    notify("Fly ON")
end

local function flyStop()
    flyEnabled = false
    smoothVelocity = Vector3.zero
    flyCleanup()
    notify("Fly OFF")
end

LocalPlayer.CharacterAdded:Connect(function(char)
    if flyEnabled then
        task.wait(0.5)
        local root = char:FindFirstChild("HumanoidRootPart")
        if root then
            smoothVelocity = Vector3.zero
            flyAttach(root)
        end
    end
end)

-- ==================== NOCLIP ====================
local noclipEnabled = false
local noclipConnection = nil

local function noclipStart()
    if noclipConnection then noclipConnection:Disconnect() end
    noclipConnection = RunService.Stepped:Connect(function()
        if not noclipEnabled then return end
        pcall(function()
            local char = LocalPlayer.Character
            if char then
                for _, p in pairs(char:GetDescendants()) do
                    if p:IsA("BasePart") then p.CanCollide = false end
                end
            end
        end)
    end)
end

local function noclipStop()
    if noclipConnection then noclipConnection:Disconnect(); noclipConnection = nil end
    pcall(function()
        local char = LocalPlayer.Character
        if char then
            for _, p in pairs(char:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = true end
            end
        end
    end)
end

-- ==================== SPEED ====================
local speedEnabled = false
local speedVal = 50
local speedConnection = nil

local function speedStart()
    if speedConnection then speedConnection:Disconnect() end
    speedConnection = RunService.Heartbeat:Connect(function()
        if not speedEnabled then return end
        pcall(function()
            local char = LocalPlayer.Character
            if char then
                local hum = char:FindFirstChild("Humanoid")
                if hum then hum.WalkSpeed = speedVal end
            end
        end)
    end)
    pcall(function()
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChild("Humanoid")
            if hum then hum.WalkSpeed = speedVal end
        end
    end)
end

local function speedStop()
    if speedConnection then speedConnection:Disconnect(); speedConnection = nil end
    pcall(function()
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChild("Humanoid")
            if hum then hum.WalkSpeed = 16 end
        end
    end)
end

-- ==================== ESP ====================
local espEnabled = false
local espHighlights = {}

local function espCleanup()
    for _, h in pairs(espHighlights) do
        pcall(function() h:Destroy() end)
    end
    espHighlights = {}
end

local function espAddHighlight(part)
    if not part:IsA("BasePart") then return end
    local h = Instance.new("Highlight")
    h.FillColor = Color3.fromRGB(255, 255, 255)
    h.FillTransparency = 0.85
    h.OutlineColor = Color3.fromRGB(255, 255, 255)
    h.OutlineTransparency = 0
    h.Adornee = part
    h.Parent = part
    table.insert(espHighlights, h)
end

local function espAddPlayer(player)
    local function onChar(char)
        for _, p in pairs(char:GetDescendants()) do
            espAddHighlight(p)
        end
        char.DescendantAdded:Connect(function(p) espAddHighlight(p) end)
    end
    if player.Character then onChar(player.Character) end
    player.CharacterAdded:Connect(onChar)
end

local function espStart()
    espCleanup()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then espAddPlayer(p) end
    end
    Players.PlayerAdded:Connect(function(p)
        if espEnabled then espAddPlayer(p) end
    end)
end

local function espStop()
    espCleanup()
end

-- ==================== AIMBOT ====================
local aimbotEnabled = false
local aimbotFov = 200
local aimbotSmooth = 5
local aimbotWallCheck = true
local aimbotTargetPart = "Head"
local aimbotConnection = nil
local aimbotCircle = nil

local function aimbotCleanup()
    if aimbotConnection then aimbotConnection:Disconnect(); aimbotConnection = nil end
    if aimbotCircle then aimbotCircle:Destroy(); aimbotCircle = nil end
end

local function aimbotUpdateCircle()
    if not aimbotCircle then return end
    local cam = Workspace.CurrentCamera
    if not cam then return end
    local size = cam.ViewportSize
    aimbotCircle.Size = UDim2.new(0, aimbotFov * 2, 0, aimbotFov * 2)
    aimbotCircle.Position = UDim2.new(0, size.X/2 - aimbotFov, 0, size.Y/2 - aimbotFov)
end

local function isVisible(part)
    if not aimbotWallCheck then return true end
    local cam = Workspace.CurrentCamera
    if not cam then return true end
    local origin = cam.CFrame.Position
    local dir = (part.Position - origin)
    local rayParams = RaycastParams.new()
    rayParams.FilterType = Enum.RaycastFilterType.Blacklist
    local char = LocalPlayer.Character
    rayParams.FilterDescendantsInstances = char and {char} or {}
    local result = Workspace:Raycast(origin, dir.Unit * dir.Magnitude, rayParams)
    if result and result.Instance then
        if result.Instance:IsDescendantOf(part.Parent) then return true end
        return false
    end
    return true
end

local function aimbotGetTarget()
    local cam = Workspace.CurrentCamera
    if not cam then return nil end
    local size = cam.ViewportSize
    local center = Vector2.new(size.X/2, size.Y/2)
    local best, bestDist = nil, aimbotFov
    
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local targetPart = p.Character:FindFirstChild(aimbotTargetPart)
            if not targetPart and aimbotTargetPart == "Legs" then
                targetPart = p.Character:FindFirstChild("LeftLowerLeg") or p.Character:FindFirstChild("RightLowerLeg")
            end
            if not targetPart and aimbotTargetPart == "Torso" then
                targetPart = p.Character:FindFirstChild("UpperTorso") or p.Character:FindFirstChild("Torso") or p.Character:FindFirstChild("HumanoidRootPart")
            end
            local hum = p.Character:FindFirstChild("Humanoid")
            if targetPart and hum and hum.Health > 0 then
                if aimbotWallCheck and not isVisible(targetPart) then continue end
                local sp, onScreen = cam:WorldToViewportPoint(targetPart.Position)
                if not onScreen then continue end
                local dist = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                if dist < bestDist then
                    bestDist = dist
                    best = targetPart
                end
            end
        end
    end
    return best
end

local function aimbotStart()
    aimbotCleanup()
    aimbotCircle = Instance.new("Frame")
    aimbotCircle.BackgroundTransparency = 1
    aimbotCircle.ZIndex = 999
    aimbotCircle.Parent = gui
    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(255, 255, 255)
    stroke.Thickness = 1
    stroke.Transparency = 0.5
    stroke.Parent = aimbotCircle
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = aimbotCircle
    aimbotUpdateCircle()
    local cam = Workspace.CurrentCamera
    if cam then
        cam:GetPropertyChangedSignal("ViewportSize"):Connect(aimbotUpdateCircle)
    end
    aimbotConnection = RunService.Heartbeat:Connect(function()
        if not aimbotEnabled then return end
        if not UserInputService:IsMouseButtonPressed(1) then return end
        local targetPart = aimbotGetTarget()
        if targetPart then
            local cam = Workspace.CurrentCamera
            if cam then
                local goal = CFrame.new(cam.CFrame.Position, targetPart.Position)
                cam.CFrame = cam.CFrame:Lerp(goal, aimbotSmooth / 100)
            end
        end
    end)
    notify("Aimbot ON")
end

local function aimbotStop()
    aimbotCleanup()
    notify("Aimbot OFF")
end

-- ==================== MM2 ESP ====================
local mm2espEnabled = false
local mm2espObjects = {}
local mm2espUpdate = nil
local playerRoles = {}

local function detectMM2Role(player)
    local char = player.Character
    if not char then return playerRoles[player] or "Innocent" end
    local foundRole = nil
    for _, t in pairs(char:GetChildren()) do
        if t:IsA("Tool") then
            local n = t.Name:lower()
            if n:find("knife") or n:find("blade") then foundRole = "Murderer" break end
        end
    end
    if not foundRole then
        local bp = player:FindFirstChild("Backpack")
        if bp then
            for _, t in pairs(bp:GetChildren()) do
                if t:IsA("Tool") then
                    local n = t.Name:lower()
                    if n:find("knife") or n:find("blade") then foundRole = "Murderer" break end
                end
            end
        end
    end
    if not foundRole then
        for _, t in pairs(char:GetChildren()) do
            if t:IsA("Tool") and t.Name:lower():find("sheriff") then foundRole = "Sheriff" break end
        end
    end
    if not foundRole then
        for _, t in pairs(char:GetChildren()) do
            if t:IsA("Tool") and (t.Name:lower():find("gun") or t.Name:lower():find("pistol")) then foundRole = "Hero" break end
        end
    end
    if foundRole then playerRoles[player] = foundRole; return foundRole end
    return playerRoles[player] or "Innocent"
end

local function getRoleColor(role)
    if role == "Murderer" then return Color3.fromRGB(255, 0, 0)
    elseif role == "Sheriff" then return Color3.fromRGB(0, 100, 255)
    elseif role == "Hero" then return Color3.fromRGB(255, 255, 0)
    else return Color3.fromRGB(0, 255, 0) end
end

local function mm2espCleanup()
    for _, d in pairs(mm2espObjects) do
        for _, h in pairs(d.Highlights) do pcall(function() h:Destroy() end) end
    end
    mm2espObjects = {}
    if mm2espUpdate then mm2espUpdate:Disconnect(); mm2espUpdate = nil end
    playerRoles = {}
end

local function mm2espAdd(player)
    local data = {Player = player, Highlights = {}}
    local function addH(part, col)
        if not part:IsA("BasePart") then return end
        local h = Instance.new("Highlight")
        h.FillColor = col; h.FillTransparency = 0.7
        h.OutlineColor = col; h.OutlineTransparency = 0
        h.Adornee = part; h.Parent = part
        table.insert(data.Highlights, h)
    end
    local function updateAll()
        local col = getRoleColor(detectMM2Role(player))
        for _, h in pairs(data.Highlights) do if h and h.Parent then h.FillColor = col; h.OutlineColor = col end end
    end
    local function onChar(char)
        local col = getRoleColor(detectMM2Role(player))
        for _, p in pairs(char:GetDescendants()) do addH(p, col) end
        char.DescendantAdded:Connect(function(p) addH(p, getRoleColor(detectMM2Role(player))); updateAll() end)
    end
    if player.Character then onChar(player.Character) end
    player.CharacterAdded:Connect(onChar)
    table.insert(mm2espObjects, data)
end

local function mm2espUpdateColors()
    for _, d in pairs(mm2espObjects) do
        local col = getRoleColor(detectMM2Role(d.Player))
        for _, h in pairs(d.Highlights) do if h and h.Parent then h.FillColor = col; h.OutlineColor = col end end
    end
end

local function mm2espStart()
    mm2espCleanup()
    for _, p in pairs(Players:GetPlayers()) do if p ~= LocalPlayer then mm2espAdd(p) end end
    Players.PlayerAdded:Connect(function(p) if mm2espEnabled then mm2espAdd(p) end end)
    mm2espUpdate = RunService.Heartbeat:Connect(function() if not mm2espEnabled then return end; pcall(mm2espUpdateColors) end)
end

local function mm2espStop() mm2espCleanup() end

-- ==================== FAKE BADGE ====================
local fakeBadgeEnabled = false
local fakeBadgeType = "Verified"
local fakeBadgeConnection = nil
local verifiedEmojis = {Verified = "☑️", Premium = "⭐", RobloxPlus = "➕"}

local function startFakeBadge()
    fakeBadgeEnabled = true
    fakeBadgeConnection = RunService.Heartbeat:Connect(function()
        if not fakeBadgeEnabled then return end
        pcall(function()
            local emoji = verifiedEmojis[fakeBadgeType] or "☑️"
            for _, v in pairs(game:GetDescendants()) do
                if v:IsA("BillboardGui") and v:FindFirstChild("NameTag") then
                    local tag = v.NameTag
                    if tag:IsA("TextLabel") and not tag.Text:find(emoji) then
                        tag.Text = emoji .. " " .. tag.Text:gsub("☑️ ", ""):gsub("⭐ ", ""):gsub("➕ ", "")
                    end
                end
            end
        end)
    end)
    notify("Fake " .. fakeBadgeType .. " ON")
end

local function stopFakeBadge()
    fakeBadgeEnabled = false
    if fakeBadgeConnection then fakeBadgeConnection:Disconnect(); fakeBadgeConnection = nil end
    pcall(function()
        for _, v in pairs(game:GetDescendants()) do
            if v:IsA("BillboardGui") and v:FindFirstChild("NameTag") then
                local tag = v.NameTag
                if tag:IsA("TextLabel") then tag.Text = tag.Text:gsub("☑️ ", ""):gsub("⭐ ", ""):gsub("➕ ", "") end
            end
        end
    end)
    notify("Fake Badge OFF")
end

local function setBadgeType(t)
    fakeBadgeType = t
    if fakeBadgeEnabled then stopFakeBadge(); task.wait(0.1); startFakeBadge() end
    notify("Badge: " .. t)
end

-- ==================== FOV ====================
local fovEnabled = false
local fovValue = 70
local fovConnection = nil

local function updateFov(v)
    fovValue = v
    if fovEnabled then pcall(function() Workspace.CurrentCamera.FieldOfView = v end) end
end

local function startFov()
    fovEnabled = true
    if fovConnection then fovConnection:Disconnect() end
    fovConnection = RunService.Heartbeat:Connect(function()
        if not fovEnabled then return end
        pcall(function() Workspace.CurrentCamera.FieldOfView = fovValue end)
    end)
    pcall(function() Workspace.CurrentCamera.FieldOfView = fovValue end)
    notify("FOV: " .. fovValue)
end

local function stopFov()
    fovEnabled = false
    if fovConnection then fovConnection:Disconnect(); fovConnection = nil end
    pcall(function() Workspace.CurrentCamera.FieldOfView = 70 end)
    notify("FOV OFF")
end

-- ==================== TROLLING ====================
local function spinChar()
    local char = LocalPlayer.Character
    if not char then notify("No character!"); return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local b = Instance.new("BodyAngularVelocity")
    b.MaxTorque = Vector3.new(9e9, 9e9, 9e9); b.AngularVelocity = Vector3.new(0, 50, 0); b.Parent = root
    task.delay(5, function() if b then b:Destroy() end end)
    notify("Spin!")
end

local function flingChar()
    local char = LocalPlayer.Character
    if not char then notify("No character!"); return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local b = Instance.new("BodyVelocity")
    b.MaxForce = Vector3.new(9e9, 9e9, 9e9); b.Velocity = Vector3.new(0, 500, 0); b.Parent = root
    task.delay(3, function() if b then b:Destroy() end end)
    notify("Fling!")
end

local function sitChar()
    local char = LocalPlayer.Character
    if not char then notify("No character!"); return end
    local hum = char:FindFirstChild("Humanoid")
    if hum then hum.Sit = not hum.Sit; notify("Sit toggled!") end
end

local function freezeChar()
    local char = LocalPlayer.Character
    if not char then notify("No character!"); return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    root.Anchored = not root.Anchored
    notify(root.Anchored and "Frozen!" or "Unfrozen!")
end

local function crashServer()
    notify("Crashing...")
    spawn(function()
        for i = 1, 500 do
            pcall(function()
                local p = Instance.new("Part")
                p.Size = Vector3.new(10,10,10); p.Position = Vector3.new(math.random(-100,100), math.random(0,50), math.random(-100,100))
                p.Anchored = true; p.Parent = Workspace
            end)
        end
    end)
end

local function lagServer()
    notify("Lagging...")
    spawn(function()
        for i = 1, 1000 do
            pcall(function()
                local s = Instance.new("Sound"); s.SoundId = "rbxassetid://0"; s.Volume = 10; s.Parent = Workspace
            end)
        end
    end)
end

-- ==================== SHUTDOWN ====================
function shutdown()
    flyEnabled = false; noclipEnabled = false; espEnabled = false; aimbotEnabled = false
    speedEnabled = false; mm2espEnabled = false; fakeBadgeEnabled = false; fovEnabled = false
    smoothVelocity = Vector3.zero
    flyCleanup(); noclipStop(); espCleanup(); aimbotCleanup(); mm2espCleanup(); stopFakeBadge()
    if fovConnection then fovConnection:Disconnect() end
    if speedConnection then speedConnection:Disconnect(); speedConnection = nil end
    pcall(function()
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChild("Humanoid")
            if hum then hum.WalkSpeed = 16 end
            for _, p in pairs(char:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = true end end
        end
        Workspace.CurrentCamera.FieldOfView = 70
    end)
end

-- ==================== PC BIND ====================
if not isMobile then
    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        if input.KeyCode == Enum.KeyCode.RightShift then
            main.Visible = not main.Visible
            if main.Visible then
                TweenService:Create(main, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Size = UDim2.new(0, isMobile and 360 or 340, 0, isMobile and 500 or 440),
                    BackgroundTransparency = 0
                }):Play()
            end
        end
    end)
end

-- ==================== BUILD UI ====================
-- FLY TAB
local y = 5
addSection(flyScroller, "FLIGHT", y)
y = y + lblH + 8
addToggle(flyScroller, "Fly", y, function(s) flyEnabled = s; if s then flyStart() else flyStop() end end)
y = y + btnH + gap
addSlider(flyScroller, "Speed", 10, 200, 50, y, function(v) flySpeed = v end)
y = y + sliderH + gap
addSection(flyScroller, "NOCLIP", y)
y = y + lblH + 8
addToggle(flyScroller, "Noclip", y, function(s) noclipEnabled = s; if s then noclipStart() else noclipStop() end end)
y = y + btnH + gap
addSection(flyScroller, "SPEED", y)
y = y + lblH + 8
addToggle(flyScroller, "Speed Boost", y, function(s) speedEnabled = s; if s then speedStart() else speedStop() end end)
y = y + btnH + gap
addSlider(flyScroller, "Walk Speed", 16, 200, 50, y, function(v)
    speedVal = v
    if speedEnabled then pcall(function() local char = LocalPlayer.Character; if char then local hum = char:FindFirstChild("Humanoid"); if hum then hum.WalkSpeed = v end end end) end
end)
y = y + sliderH + 15
flyScroller.CanvasSize = UDim2.new(0, 0, 0, y)

-- AIM TAB
y = 5
addSection(aimScroller, "AIMBOT", y)
y = y + lblH + 8
addToggle(aimScroller, "Aimbot", y, function(s) aimbotEnabled = s; if s then aimbotStart() else aimbotStop() end end)
y = y + btnH + gap
addSlider(aimScroller, "FOV", 50, 500, 200, y, function(v) aimbotFov = v; aimbotUpdateCircle() end)
y = y + sliderH + gap
addSlider(aimScroller, "Smooth", 1, 30, 5, y, function(v) aimbotSmooth = v end)
y = y + sliderH + gap
addToggle(aimScroller, "Wall Check", y, function(s) aimbotWallCheck = s end)
y = y + btnH + gap
addSection(aimScroller, "TARGET PART", y)
y = y + lblH + 8

local targetParts = {"Head", "Torso", "Legs"}
for idx, partName in pairs(targetParts) do
    local partBtn = Instance.new("TextButton")
    partBtn.Size = UDim2.new(0.3, -6, 0, btnH - 4)
    partBtn.Position = UDim2.new(0.03 + (idx - 1) * 0.32, 0, 0, y)
    partBtn.BackgroundColor3 = partName == aimbotTargetPart and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(20, 20, 20)
    partBtn.BorderSizePixel = 0
    partBtn.Text = partName
    partBtn.TextColor3 = partName == aimbotTargetPart and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(220, 220, 220)
    partBtn.TextSize = smallTxt - 1
    partBtn.Font = Enum.Font.SourceSansBold
    partBtn.AutoButtonColor = false
    partBtn.Parent = aimScroller
    local pc = Instance.new("UICorner"); pc.CornerRadius = UDim.new(0, 4); pc.Parent = partBtn
    partBtn.MouseButton1Click:Connect(function()
        aimbotTargetPart = partName
        for _, c in pairs(aimScroller:GetChildren()) do
            if c:IsA("TextButton") and inTable(targetParts, c.Text) then
                TweenService:Create(c, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(20, 20, 20), TextColor3 = Color3.fromRGB(220, 220, 220)}):Play()
            end
        end
        TweenService:Create(partBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(255, 255, 255), TextColor3 = Color3.fromRGB(0, 0, 0)}):Play()
    end)
end
y = y + btnH + gap + 15
aimScroller.CanvasSize = UDim2.new(0, 0, 0, y)

-- VISUALS TAB
y = 5
addSection(visualsScroller, "FAKE BADGE", y)
y = y + lblH + 8
addToggle(visualsScroller, "Fake Badge", y, function(s) if s then startFakeBadge() else stopFakeBadge() end end)
y = y + btnH + gap

local badgeTypes = {"Verified", "Premium", "RobloxPlus"}
for idx, badgeName in pairs(badgeTypes) do
    local badgeBtn = Instance.new("TextButton")
    badgeBtn.Size = UDim2.new(0.3, -6, 0, btnH - 4)
    badgeBtn.Position = UDim2.new(0.03 + (idx - 1) * 0.32, 0, 0, y)
    badgeBtn.BackgroundColor3 = badgeName == fakeBadgeType and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(20, 20, 20)
    badgeBtn.BorderSizePixel = 0
    badgeBtn.Text = badgeName
    badgeBtn.TextColor3 = badgeName == fakeBadgeType and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(220, 220, 220)
    badgeBtn.TextSize = smallTxt - 1
    badgeBtn.Font = Enum.Font.SourceSansBold
    badgeBtn.AutoButtonColor = false
    badgeBtn.Parent = visualsScroller
    local bc = Instance.new("UICorner"); bc.CornerRadius = UDim.new(0, 4); bc.Parent = badgeBtn
    badgeBtn.MouseButton1Click:Connect(function()
        setBadgeType(badgeName)
        for _, c in pairs(visualsScroller:GetChildren()) do
            if c:IsA("TextButton") and inTable(badgeTypes, c.Text) then
                TweenService:Create(c, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(20, 20, 20), TextColor3 = Color3.fromRGB(220, 220, 220)}):Play()
            end
        end
        TweenService:Create(badgeBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(255, 255, 255), TextColor3 = Color3.fromRGB(0, 0, 0)}):Play()
    end)
end
y = y + btnH + gap

addSection(visualsScroller, "FOV CHANGER", y)
y = y + lblH + 8
addToggle(visualsScroller, "FOV", y, function(s) if s then startFov() else stopFov() end end)
y = y + btnH + gap
addSlider(visualsScroller, "FOV Value", 30, 120, 70, y, function(v) updateFov(v) end)
y = y + sliderH + gap

addSection(visualsScroller, "PLAYER ESP", y)
y = y + lblH + 8
addToggle(visualsScroller, "ESP", y, function(s) espEnabled = s; if s then espStart() else espStop() end end)
y = y + btnH + 15
visualsScroller.CanvasSize = UDim2.new(0, 0, 0, y)

-- MM2 TAB
y = 5
addSection(mm2Scroller, "MM2 ESP", y)
y = y + lblH + 8
addToggle(mm2Scroller, "MM2 ESP", y, function(s) mm2espEnabled = s; if s then mm2espStart() else mm2espStop() end end)
y = y + btnH + gap
addSection(mm2Scroller, "ROLES", y)
y = y + lblH + 8

local roleInfo = {
    {"Murderer", Color3.fromRGB(255, 0, 0)},
    {"Sheriff", Color3.fromRGB(0, 100, 255)},
    {"Hero", Color3.fromRGB(255, 255, 0)},
    {"Innocent", Color3.fromRGB(0, 255, 0)},
}
for _, info in pairs(roleInfo) do
    local dot = Instance.new("Frame")
    dot.Size = UDim2.new(0, 10, 0, 10)
    dot.Position = UDim2.new(0, 14, 0, y + 4)
    dot.BackgroundColor3 = info[2]; dot.BorderSizePixel = 0; dot.Parent = mm2Scroller
    local dc = Instance.new("UICorner"); dc.CornerRadius = UDim.new(1, 0); dc.Parent = dot
    local rl = Instance.new("TextLabel")
    rl.Size = UDim2.new(1, -32, 0, lblH); rl.Position = UDim2.new(0, 28, 0, y); rl.BackgroundTransparency = 1
    rl.Text = info[1]; rl.TextColor3 = info[2]; rl.TextSize = smallTxt; rl.Font = Enum.Font.SourceSansBold
    rl.TextXAlignment = Enum.TextXAlignment.Left; rl.Parent = mm2Scroller
    y = y + lblH + 2
end
y = y + 15
mm2Scroller.CanvasSize = UDim2.new(0, 0, 0, y)

-- TROLL TAB
y = 5
addSection(trollScroller, "SELF", y)
y = y + lblH + 8
addButton(trollScroller, "SPIN", y, spinChar)
y = y + btnH + gap
addButton(trollScroller, "FLING", y, flingChar)
y = y + btnH + gap
addButton(trollScroller, "SIT / STAND", y, sitChar)
y = y + btnH + gap
addButton(trollScroller, "FREEZE", y, freezeChar)
y = y + btnH + gap
addSection(trollScroller, "SERVER", y)
y = y + lblH + 8
addButton(trollScroller, "CRASH", y, crashServer)
y = y + btnH + gap
addButton(trollScroller, "LAG", y, lagServer)
y = y + btnH + 15
trollScroller.CanvasSize = UDim2.new(0, 0, 0, y)

notify("ND Script v1.3 ready!")
