--[[
	DummySpawner  (Script — server)
	Place in: ServerScriptService/DummySpawner

	Spawns a simple training dummy you can hit. It takes damage, shows a health
	bar, dies, and respawns a few seconds later. Passive in Phase 0 (it doesn't
	fight back yet) — it's here to prove the combat loop end to end.
]]

local SPAWN_POS = Vector3.new(0, 6, -25)   -- move this if it's inside terrain
local MAX_HEALTH = 200
local RESPAWN_DELAY = 4

local IRON   = Color3.fromRGB(37, 29, 22)
local VELLUM = Color3.fromRGB(231, 217, 190)
local CRIMSON = Color3.fromRGB(177, 47, 44)

local function makePart(name, size, color, parent)
	local p = Instance.new("Part")
	p.Name = name
	p.Size = size
	p.Color = color
	p.Material = Enum.Material.Metal
	p.Anchored = true
	p.CanCollide = false
	p.Parent = parent
	return p
end

local function spawnDummy()
	local model = Instance.new("Model")
	model.Name = "TrainingDummy"

	local root = makePart("HumanoidRootPart", Vector3.new(2, 2, 1), IRON, model)
	root.CFrame = CFrame.new(SPAWN_POS)
	local torso = makePart("Torso", Vector3.new(3, 4, 1.5), IRON, model)
	torso.CFrame = root.CFrame
	local head = makePart("Head", Vector3.new(1.6, 1.6, 1.6), VELLUM, model)
	head.Shape = Enum.PartType.Block
	head.CFrame = root.CFrame * CFrame.new(0, 3, 0)

	local hum = Instance.new("Humanoid")
	hum.MaxHealth = MAX_HEALTH
	hum.Health = MAX_HEALTH
	hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None  -- we draw our own bar
	hum.Parent = model
	model.PrimaryPart = root

	-- styled health bar above the dummy
	local gui = Instance.new("BillboardGui")
	gui.Size = UDim2.fromOffset(140, 30)
	gui.StudsOffset = Vector3.new(0, 4, 0)
	gui.AlwaysOnTop = true
	gui.Parent = head

	local bg = Instance.new("Frame")
	bg.Size = UDim2.fromScale(1, 0.5)
	bg.Position = UDim2.fromScale(0, 0.5)
	bg.BackgroundColor3 = Color3.fromRGB(12, 9, 6)
	bg.BorderSizePixel = 0
	bg.Parent = gui
	local fill = Instance.new("Frame")
	fill.Name = "Fill"
	fill.Size = UDim2.fromScale(1, 1)
	fill.BackgroundColor3 = CRIMSON
	fill.BorderSizePixel = 0
	fill.Parent = bg
	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 0.5)
	label.BackgroundTransparency = 1
	label.Text = "Training Dummy"
	label.TextColor3 = VELLUM
	label.TextScaled = true
	label.Font = Enum.Font.GothamBold
	label.Parent = gui

	hum.HealthChanged:Connect(function(h)
		fill.Size = UDim2.fromScale(math.clamp(h / hum.MaxHealth, 0, 1), 1)
	end)

	hum.Died:Connect(function()
		label.Text = "Slain"
		task.delay(RESPAWN_DELAY, function()
			model:Destroy()
			spawnDummy()
		end)
	end)

	model.Parent = workspace
	return model
end

spawnDummy()
print("[DummySpawner] training dummy spawned at", SPAWN_POS)
