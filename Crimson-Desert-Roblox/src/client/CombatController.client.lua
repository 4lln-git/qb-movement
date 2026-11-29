--[[
	CombatController  (LocalScript — client)
	Place in: StarterPlayer/StarterPlayerScripts/CombatController

	Reads input and sends INTENT to the server. Also does the client-side
	feel: a dodge roll impulse and a small camera punch on swings. It never
	decides damage — the server does (see CombatService).

	Controls:  LMB = light   RMB = heavy   Q = dodge   R = potion
	(plus on-screen buttons on mobile)
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local ContextActionService = game:GetService("ContextActionService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local remotes = ReplicatedStorage:WaitForChild("Remotes")
local combatRemote = remotes:WaitForChild("Combat")
local potionRemote = remotes:WaitForChild("Potion")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local CombatConfig = require(Shared:WaitForChild("CombatConfig"))

-- ---- actions ----------------------------------------------------
local function cameraPunch(amount)
	local cam = workspace.CurrentCamera
	if not cam then return end
	local base = 70
	TweenService:Create(cam, TweenInfo.new(0.06), { FieldOfView = base + amount }):Play()
	task.delay(0.08, function()
		if cam then TweenService:Create(cam, TweenInfo.new(0.18), { FieldOfView = base }):Play() end
	end)
end

local function attack(kind)
	combatRemote:FireServer(kind)
	cameraPunch(kind == "heavy" and 6 or 3)
end

local function dodge()
	combatRemote:FireServer("dodge")
	-- client-side roll impulse in the direction you're moving (or facing)
	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if not hum or not root then return end
	local dir = hum.MoveDirection
	if dir.Magnitude < 0.1 then dir = root.CFrame.LookVector end
	dir = Vector3.new(dir.X, 0, dir.Z)
	if dir.Magnitude > 0 then dir = dir.Unit end
	root.AssemblyLinearVelocity = Vector3.new(
		dir.X * CombatConfig.Dodge.dashSpeed,
		root.AssemblyLinearVelocity.Y,
		dir.Z * CombatConfig.Dodge.dashSpeed
	)
end

local function usePotion()
	potionRemote:FireServer()
end

-- ---- desktop input ----------------------------------------------
UserInputService.InputBegan:Connect(function(input, processed)
	if processed then return end
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		attack("light")
	elseif input.UserInputType == Enum.UserInputType.MouseButton2 then
		attack("heavy")
	elseif input.KeyCode == Enum.KeyCode.Q then
		dodge()
	elseif input.KeyCode == Enum.KeyCode.R then
		usePotion()
	end
end)

-- ---- mobile on-screen buttons -----------------------------------
local function bind(name, label, pos, fn)
	ContextActionService:BindAction(name, function(_, s)
		if s == Enum.UserInputState.Begin then fn() end
	end, true)  -- true = create a touch button
	ContextActionService:SetTitle(name, label)
	pcall(function() ContextActionService:SetPosition(name, pos) end)
end

if UserInputService.TouchEnabled then
	bind("CF_Light",  "⚔",  UDim2.new(1, -140, 1, -150), function() attack("light") end)
	bind("CF_Heavy",  "🗡", UDim2.new(1, -220, 1, -110), function() attack("heavy") end)
	bind("CF_Dodge",  "↻",  UDim2.new(1, -140, 1, -260), function() dodge() end)
	bind("CF_Potion", "🧪", UDim2.new(1, -60,  1, -110), function() usePotion() end)
end

print("[CombatController] ready. LMB light · RMB heavy · Q dodge · R potion.")
