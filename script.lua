local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")
local TweenService = game:GetService("TweenService")
local lp = Players.LocalPlayer
local STEAL_RADIUS = 60
local STEAL_DURATION = 1.4
local isStealing = false
local StealData = {}
local progressBarBg = nil
local progressFill = nil
local percentLabel = nil
local bannerFrame = nil
local infoLabel = nil
local function updateTopBar()
    if not infoLabel then return end
    local fps = 60
    local ping = 0
    local framesCount = 0
    local last = tick()
    RunService.RenderStepped:Connect(function()
        framesCount = framesCount + 1
        if tick() - last >= 1 then
            fps = framesCount
            framesCount = 0
            last = tick()
        end
        local network = Stats:FindFirstChild("Network")
        if network and network:FindFirstChild("ServerStatsItem") then
            local dataPing = network.ServerStatsItem:FindFirstChild("Data Ping")
            if dataPing then ping = math.floor(dataPing:GetValue()) end
        end
        infoLabel.Text = "404 AUTO GRAB  |  Ping: " .. ping .. "ms  |  FPS: " .. fps
    end)
end
local function setupUI()
    local sg = lp.PlayerGui:FindFirstChild("FourOhFourGrab")
    if not sg then
        sg = Instance.new("ScreenGui")
        sg.Name = "FourOhFourGrab"
        sg.ResetOnSpawn = false
        sg.IgnoreGuiInset = true
        sg.Parent = lp.PlayerGui
    end
    if not progressBarBg then
        local container = Instance.new("Frame")
        container.Size = UDim2.new(0, 320, 0, 78)
        container.Position = UDim2.new(0.5, -160, 0, 28)
        container.BackgroundTransparency = 1
        container.Parent = sg
        -- Banner (deep navy with cyan glow border)
        bannerFrame = Instance.new("Frame")
        bannerFrame.Size = UDim2.new(1, 0, 0, 42)
        bannerFrame.Position = UDim2.new(0, 0, 0, 0)
        bannerFrame.BackgroundColor3 = Color3.fromRGB(10, 18, 38)
        bannerFrame.BackgroundTransparency = 0.05
        bannerFrame.BorderSizePixel = 0
        bannerFrame.Parent = container
        Instance.new("UICorner", bannerFrame).CornerRadius = UDim.new(0, 12)
        local bannerGrad = Instance.new("UIGradient", bannerFrame)
        bannerGrad.Rotation = 90
        bannerGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(14, 24, 50)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(6, 12, 28)),
        })
        local bannerStroke = Instance.new("UIStroke", bannerFrame)
        bannerStroke.Color = Color3.fromRGB(64, 180, 255)
        bannerStroke.Thickness = 2
        bannerStroke.Transparency = 0.05
        bannerStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        -- Outer glow
        local glow = Instance.new("ImageLabel")
        glow.BackgroundTransparency = 1
        glow.Image = "rbxassetid://5028857084"
        glow.ImageColor3 = Color3.fromRGB(64, 180, 255)
        glow.ImageTransparency = 0.5
        glow.ScaleType = Enum.ScaleType.Slice
        glow.SliceCenter = Rect.new(24, 24, 276, 276)
        glow.Size = UDim2.new(1, 24, 1, 24)
        glow.Position = UDim2.new(0, -12, 0, -12)
        glow.ZIndex = 0
        glow.Parent = bannerFrame
        infoLabel = Instance.new("TextLabel")
        infoLabel.Size = UDim2.new(1, -20, 1, 0)
        infoLabel.Position = UDim2.new(0, 10, 0, 0)
        infoLabel.BackgroundTransparency = 1
        infoLabel.Font = Enum.Font.GothamBold
        infoLabel.TextSize = 16
        infoLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        infoLabel.Text = "404 AUTO GRAB  |  Ping: 0ms  |  FPS: 0"
        infoLabel.TextXAlignment = Enum.TextXAlignment.Center
        infoLabel.TextYAlignment = Enum.TextYAlignment.Center
        infoLabel.ZIndex = 2
        infoLabel.Parent = bannerFrame
        -- Progress bar
        progressBarBg = Instance.new("Frame")
        progressBarBg.Size = UDim2.new(1, 0, 0, 22)
        progressBarBg.Position = UDim2.new(0, 0, 0, 50)
        progressBarBg.BackgroundColor3 = Color3.fromRGB(8, 12, 22)
        progressBarBg.BackgroundTransparency = 0
... (135 lines left)
