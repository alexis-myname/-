-- 1. MAIN GUI SETUP
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false
ScreenGui.Name = "MexicoScriptHub_Pink"

-- Main Menu Window (White Background)
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 260, 0, 200)
MainFrame.Position = UDim2.new(0.3, 0, 0.3, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255) -- Pure White
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true 
MainFrame.Parent = ScreenGui

-- Corner Smoothing
local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 8)
MainCorner.Parent = MainFrame

-- Top Bar / Title (Pink Top Bar)
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, 0, 0, 35)
TitleLabel.BackgroundColor3 = Color3.fromRGB(255, 105, 180) -- Hot Pink
TitleLabel.Text = "  メキシコ"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255) -- White Text
TitleLabel.TextSize = 18
TitleLabel.Font = Enum.Font.SourceSansBold 
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 8)
TitleCorner.Parent = TitleLabel

-- Close Button (X)
local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -35, 0, 2)
CloseButton.BackgroundTransparency = 1
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255) -- White X on Pink Background
CloseButton.TextSize = 16
CloseButton.Font = Enum.Font.SourceSansBold
CloseButton.Parent = MainFrame

-- Minimize / Hide Button (_)
local ToggleButton = Instance.new("TextButton")
ToggleButton.Size = UDim2.new(0, 80, 0, 30)
ToggleButton.Position = UDim2.new(0, 15, 0, 20)
ToggleButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255) -- White Button
ToggleButton.Text = "メキシコ" 
ToggleButton.TextColor3 = Color3.fromRGB(255, 105, 180) -- Pink Text
ToggleButton.TextSize = 14
ToggleButton.Font = Enum.Font.SourceSansBold
ToggleButton.Visible = false
ToggleButton.Parent = ScreenGui

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 6)
ToggleCorner.Parent = ToggleButton

-- Pink Stroke/Border around the toggle button to make it pop on white backgrounds
local ToggleUIStroke = Instance.new("UIStroke")
ToggleUIStroke.Color = Color3.fromRGB(255, 105, 180)
ToggleUIStroke.Thickness = 2
ToggleUIStroke.Parent = ToggleButton

-- 2. THE BUTTONS CONTAINER
local ButtonLayout = Instance.new("UIListLayout")
local ScrollingFrame = Instance.new("ScrollingFrame")

ScrollingFrame.Size = UDim2.new(1, -20, 1, -50)
ScrollingFrame.Position = UDim2.new(0, 10, 0, 45)
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 300)
ScrollingFrame.ScrollBarThickness = 4
ScrollingFrame.Parent = MainFrame

ButtonLayout.Parent = ScrollingFrame
ButtonLayout.SortOrder = Enum.SortOrder.LayoutOrder
ButtonLayout.Padding = UDim.new(0, 8)


-- 3. FUNCTION TO CREATE BUTTONS EASILY
local function CreateScriptButton(name, callback)
	local NewButton = Instance.new("TextButton")
	NewButton.Size = UDim2.new(1, -5, 0, 35)
	NewButton.BackgroundColor3 = Color3.fromRGB(255, 240, 245) -- Soft Pastel Pink Box
	NewButton.TextColor3 = Color3.fromRGB(255, 20, 147) -- Deep Pink Text
	NewButton.Text = name
	NewButton.TextSize = 14
	NewButton.Font = Enum.Font.SourceSansBold
	NewButton.BorderSizePixel = 0
	NewButton.Parent = ScrollingFrame
	
	local ButtonCorner = Instance.new("UICorner")
	ButtonCorner.CornerRadius = UDim.new(0, 5)
	ButtonCorner.Parent = NewButton
    
    -- Adds a nice subtle pink border to each button
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = Color3.fromRGB(255, 182, 193) -- Light Pink Border
    UIStroke.Thickness = 1
    UIStroke.Parent = NewButton
	
	NewButton.MouseButton1Click:Connect(callback)
end


-- 4. SCRIPTS
CreateScriptButton("Infinite Yield", function()
	loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
end)

CreateScriptButton("Fly Script", function()
	loadstring(game:HttpGet("https://raw.githubusercontent.com/XNEOFF/Fly-Script-Roblox/main/FlyScript.lua"))()
end)

CreateScriptButton("Speed Boost (WalkSpeed 100)", function()
	game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 100
end)


-- 5. HUB SYSTEM LOGIC (Opening / Closing)
CloseButton.MouseButton1Click:Connect(function()
	MainFrame.Visible = false
	ToggleButton.Visible = true
end)

ToggleButton.MouseButton1Click:Connect(function
