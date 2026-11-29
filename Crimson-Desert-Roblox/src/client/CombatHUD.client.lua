--[[
	CombatHUD  (LocalScript — client)
	Place in: StarterPlayer/StarterPlayerScripts/CombatHUD

	Draws the Crimson Frontier HUD: a Vitae (health) bar, a Stamina bar, and a
	potion quick-slot — in the game's dark-fantasy palette. Pure presentation;
	it reads values the server owns (your Humanoid health + player Attributes).
	Click the potion slot, or press R, to drink.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local remotes = ReplicatedStorage:WaitForChild("Remotes")
local potionRemote = remotes:WaitForChild("Potion")
local feedbackRemote = remotes:WaitForChild("Feedback")

-- palette
local GROUND  = Color3.fromRGB(16, 12, 7)
local IRON    = Color3.fromRGB(29, 23, 18)
local EDGE    = Color3.fromRGB(58, 46, 34)
local VELLUM  = Color3.fromRGB(231, 217, 190)
local CRIMSON = Color3.fromRGB(177, 47, 44)
local STAMINA = Color3.fromRGB(201, 162, 74)
local EMBER   = Color3.fromRGB(217, 154, 60)
local GOOD    = Color3.fromRGB(111, 143, 78)

local gui = Instance.new("ScreenGui")
gui.Name = "CrimsonHUD"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = player:WaitForChild("PlayerGui")

-- bottom-left panel holding the two bars
local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(300, 86)
panel.Position = UDim2.new(0, 24, 1, -110)
panel.BackgroundColor3 = IRON
panel.BackgroundTransparency = 0.15
panel.BorderSizePixel = 0
panel.Parent = gui
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 3)
local stroke = Instance.new("UIStroke", panel)
stroke.Color = EDGE
stroke.Thickness = 1

local function makeBar(y, color, labelText)
	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromOffset(60, 16)
	label.Position = UDim2.fromOffset(12, y - 2)
	label.BackgroundTransparency = 1
	label.Text = labelText
	label.TextColor3 = Color3.fromRGB(147, 130, 106)
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Font = Enum.Font.GothamBold
	label.TextSize = 11
	label.Parent = panel

	local track = Instance.new("Frame")
	track.Size = UDim2.fromOffset(210, 12)
	track.Position = UDim2.fromOffset(76, y)
	track.BackgroundColor3 = Color3.fromRGB(12, 9, 6)
	track.BorderSizePixel = 0
	track.Parent = panel
	Instance.new("UICorner", track).CornerRadius = UDim.new(0, 2)

	local fill = Instance.new("Frame")
	fill.Size = UDim2.fromScale(1, 1)
	fill.BackgroundColor3 = color
	fill.BorderSizePixel = 0
	fill.Parent = track
	Instance.new("UICorner", fill).CornerRadius = UDim.new(0, 2)
	return fill
end

local vitaeFill = makeBar(16, CRIMSON, "VITAE")
local stamFill  = makeBar(52, STAMINA, "STAMINA")

-- potion quick-slot (bottom center-left of the panel)
local potion = Instance.new("TextButton")
potion.Size = UDim2.fromOffset(54, 54)
potion.Position = UDim2.new(0, 334, 1, -108)
potion.BackgroundColor3 = IRON
potion.AutoButtonColor = false
potion.Text = ""
potion.Parent = gui
Instance.new("UICorner", potion).CornerRadius = UDim.new(0, 4)
local pStroke = Instance.new("UIStroke", potion)
pStroke.Color = EDGE
pStroke.Thickness = 1

local pIcon = Instance.new("TextLabel")
pIcon.Size = UDim2.fromScale(1, 1)
pIcon.BackgroundTransparency = 1
pIcon.Text = "🧪"
pIcon.TextScaled = true
pIcon.Parent = potion
local pCount = Instance.new("TextLabel")
pCount.Size = UDim2.fromOffset(20, 16)
pCount.Position = UDim2.fromOffset(34, 36)
pCount.BackgroundTransparency = 1
pCount.TextColor3 = VELLUM
pCount.Font = Enum.Font.GothamBold
pCount.TextSize = 13
pCount.Text = "5"
pCount.Parent = potion
local pKey = Instance.new("TextLabel")
pKey.Size = UDim2.fromOffset(16, 12)
pKey.Position = UDim2.fromOffset(2, 2)
pKey.BackgroundTransparency = 1
pKey.TextColor3 = Color3.fromRGB(147, 130, 106)
pKey.Font = Enum.Font.Code
pKey.TextSize = 11
pKey.Text = "R"
pKey.Parent = potion

potion.MouseButton1Click:Connect(function() potionRemote:FireServer() end)

-- ---- live updates -----------------------------------------------
RunService.RenderStepped:Connect(function()
	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum and hum.MaxHealth > 0 then
		vitaeFill.Size = UDim2.fromScale(math.clamp(hum.Health / hum.MaxHealth, 0, 1), 1)
	end
	local stam = player:GetAttribute("Stamina")
	local maxStam = player:GetAttribute("MaxStamina")
	if stam and maxStam and maxStam > 0 then
		local ratio = math.clamp(stam / maxStam, 0, 1)
		stamFill.Size = UDim2.fromScale(ratio, 1)
		-- flash crimson when winded (empty)
		stamFill.BackgroundColor3 = ratio <= 0.001 and CRIMSON or STAMINA
	end
	local charges = player:GetAttribute("PotionCharges") or 0
	pCount.Text = tostring(charges)
	pIcon.TextTransparency = charges > 0 and 0 or 0.6
end)

-- ---- feedback (server -> client) --------------------------------
feedbackRemote.OnClientEvent:Connect(function(kind)
	if kind == "potion" then
		pStroke.Color = GOOD
		TweenService:Create(pStroke, TweenInfo.new(0.4), { Color = EDGE }):Play()
	end
end)

print("[CombatHUD] drawn.")
