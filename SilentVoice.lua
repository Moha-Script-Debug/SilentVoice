local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local TweenService = game:GetService("TweenService")

local ScreenGui = Instance.new("ScreenGui", PlayerGui)
ScreenGui.Name = "SilentVoiceUI"
ScreenGui.ResetOnSpawn = false

local Blur = Instance.new("Frame", ScreenGui)
Blur.Size = UDim2.new(0, 260, 0, 320)
Blur.Position = UDim2.new(0.5, -130, 0.5, -160)
Blur.BackgroundColor3 = Color3.fromRGB(5, 5, 20)
Blur.BackgroundTransparency = 0.2
Blur.BorderSizePixel = 0
Blur.Active = true
Blur.Draggable = true

local Border = Instance.new("UIStroke", Blur)
Border.Color = Color3.fromRGB(120, 0, 200)
Border.Thickness = 2

local Corner = Instance.new("UICorner", Blur)
Corner.CornerRadius = UDim.new(0, 16)

local Header = Instance.new("Frame", Blur)
Header.Size = UDim2.new(1, 0, 0, 60)
Header.BackgroundColor3 = Color3.fromRGB(20, 0, 50)
Header.BorderSizePixel = 0
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 16)

local HeaderFix = Instance.new("Frame", Header)
HeaderFix.Size = UDim2.new(1, 0, 0.5, 0)
HeaderFix.Position = UDim2.new(0, 0, 0.5, 0)
HeaderFix.BackgroundColor3 = Color3.fromRGB(20, 0, 50)
HeaderFix.BorderSizePixel = 0

local HeaderIcon = Instance.new("TextLabel", Header)
HeaderIcon.Size = UDim2.new(0, 40, 0, 40)
HeaderIcon.Position = UDim2.new(0, 10, 0.5, -20)
HeaderIcon.BackgroundTransparency = 1
HeaderIcon.Text = "X"
HeaderIcon.TextColor3 = Color3.fromRGB(160, 120, 220)
HeaderIcon.Font = Enum.Font.GothamBold
HeaderIcon.TextScaled = true

local Title = Instance.new("TextLabel", Header)
Title.Size = UDim2.new(0.7, 0, 1, 0)
Title.Position = UDim2.new(0.18, 0, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "A Silent Voice"
Title.TextColor3 = Color3.fromRGB(200, 170, 255)
Title.Font = Enum.Font.GothamBold
Title.TextScaled = true

local SubTitle = Instance.new("TextLabel", Blur)
SubTitle.Size = UDim2.new(0.9, 0, 0, 20)
SubTitle.Position = UDim2.new(0.05, 0, 0, 68)
SubTitle.BackgroundTransparency = 1
SubTitle.Text = "Marquer un joueur"
SubTitle.TextColor3 = Color3.fromRGB(100, 80, 150)
SubTitle.Font = Enum.Font.Gotham
SubTitle.TextScaled = true

local Sep = Instance.new("Frame", Blur)
Sep.Size = UDim2.new(0.85, 0, 0, 1)
Sep.Position = UDim2.new(0.075, 0, 0, 95)
Sep.BackgroundColor3 = Color3.fromRGB(80, 0, 150)
Sep.BorderSizePixel = 0

local InputLabel = Instance.new("TextLabel", Blur)
InputLabel.Size = UDim2.new(0.85, 0, 0, 20)
InputLabel.Position = UDim2.new(0.075, 0, 0, 108)
InputLabel.BackgroundTransparency = 1
InputLabel.Text = "PSEUDO DU JOUEUR"
InputLabel.TextColor3 = Color3.fromRGB(120, 90, 180)
InputLabel.Font = Enum.Font.GothamBold
InputLabel.TextScaled = true
InputLabel.TextXAlignment = Enum.TextXAlignment.Left

local InputBG = Instance.new("Frame", Blur)
InputBG.Size = UDim2.new(0.85, 0, 0, 45)
InputBG.Position = UDim2.new(0.075, 0, 0, 132)
InputBG.BackgroundColor3 = Color3.fromRGB(15, 5, 35)
InputBG.BorderSizePixel = 0
Instance.new("UICorner", InputBG).CornerRadius = UDim.new(0, 10)
local InputStroke = Instance.new("UIStroke", InputBG)
InputStroke.Color = Color3.fromRGB(80, 0, 150)
InputStroke.Thickness = 1.5

local Input = Instance.new("TextBox", InputBG)
Input.Size = UDim2.new(1, -16, 1, 0)
Input.Position = UDim2.new(0, 8, 0, 0)
Input.BackgroundTransparency = 1
Input.PlaceholderText = "ex: Roblox ou all"
Input.PlaceholderColor3 = Color3.fromRGB(80, 60, 110)
Input.Text = ""
Input.TextColor3 = Color3.fromRGB(220, 200, 255)
Input.Font = Enum.Font.Gotham
Input.TextScaled = true
Input.TextXAlignment = Enum.TextXAlignment.Left

local ApplyButton = Instance.new("TextButton", Blur)
ApplyButton.Size = UDim2.new(0.85, 0, 0, 50)
ApplyButton.Position = UDim2.new(0.075, 0, 0, 192)
ApplyButton.BackgroundColor3 = Color3.fromRGB(90, 0, 180)
ApplyButton.Text = ""
ApplyButton.BorderSizePixel = 0
Instance.new("UICorner", ApplyButton).CornerRadius = UDim.new(0, 12)
Instance.new("UIStroke", ApplyButton).Color = Color3.fromRGB(160, 80, 255)

local ApplyGrad = Instance.new("UIGradient", ApplyButton)
ApplyGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(120, 0, 220)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(60, 0, 140))
})
ApplyGrad.Rotation = 90

local ApplyText = Instance.new("TextLabel", ApplyButton)
ApplyText.Size = UDim2.new(1, 0, 1, 0)
ApplyText.BackgroundTransparency = 1
ApplyText.Text = "X  Appliquer Croix"
ApplyText.TextColor3 = Color3.fromRGB(255, 255, 255)
ApplyText.Font = Enum.Font.GothamBold
ApplyText.TextScaled = true

local RemoveButton = Instance.new("TextButton", Blur)
RemoveButton.Size = UDim2.new(0.85, 0, 0, 40)
RemoveButton.Position = UDim2.new(0.075, 0, 0, 252)
RemoveButton.BackgroundColor3 = Color3.fromRGB(30, 0, 60)
RemoveButton.Text = ""
RemoveButton.BorderSizePixel = 0
Instance.new("UICorner", RemoveButton).CornerRadius = UDim.new(0, 12)
local RemoveStroke = Instance.new("UIStroke", RemoveButton)
RemoveStroke.Color = Color3.fromRGB(80, 0, 150)
RemoveStroke.
