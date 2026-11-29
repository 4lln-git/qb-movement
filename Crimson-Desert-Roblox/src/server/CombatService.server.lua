--[[
	CombatService  (Script — server)
	Place in: ServerScriptService/CombatService

	The REFEREE. Clients send intent ("I pressed light attack"); this script
	decides if it's legal (stamina, cooldown, winded), runs the hitbox on the
	SERVER, and applies damage. Never trust the client to report hits.

	Creates ReplicatedStorage/Remotes with three RemoteEvents: Combat, Potion, Feedback.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local CombatConfig = require(Shared:WaitForChild("CombatConfig"))
local WeaponDefs = require(Shared:WaitForChild("WeaponDefs"))

-- ---- remotes ----------------------------------------------------
local remotes = ReplicatedStorage:FindFirstChild("Remotes")
if not remotes then
	remotes = Instance.new("Folder")
	remotes.Name = "Remotes"
	remotes.Parent = ReplicatedStorage
end
local function makeRemote(name)
	local r = remotes:FindFirstChild(name)
	if not r then r = Instance.new("RemoteEvent"); r.Name = name; r.Parent = remotes end
	return r
end
local combatRemote = makeRemote("Combat")
local potionRemote = makeRemote("Potion")
local feedbackRemote = makeRemote("Feedback")  -- server -> clients: hit sparks, potion flash

-- ---- per-player state -------------------------------------------
local state = {}  -- [player] = { lastActionAt, cooldownUntil, windedUntil }
local function getState(plr)
	local s = state[plr]
	if not s then
		s = { lastActionAt = 0, cooldownUntil = 0, windedUntil = 0 }
		state[plr] = s
	end
	return s
end

local function initPlayer(plr)
	plr:SetAttribute("MaxStamina", CombatConfig.MaxStamina)
	plr:SetAttribute("Stamina", CombatConfig.MaxStamina)
	plr:SetAttribute("PotionCharges", CombatConfig.Potion.startingCharges)
	getState(plr)
end

Players.PlayerAdded:Connect(initPlayer)
for _, p in Players:GetPlayers() do initPlayer(p) end
Players.PlayerRemoving:Connect(function(p) state[p] = nil end)

-- ---- stamina regen ----------------------------------------------
RunService.Heartbeat:Connect(function(dt)
	local now = os.clock()
	for _, plr in Players:GetPlayers() do
		local s = getState(plr)
		local stam = plr:GetAttribute("Stamina") or CombatConfig.MaxStamina
		if now - s.lastActionAt >= CombatConfig.StaminaRegenDelay and stam < CombatConfig.MaxStamina then
			plr:SetAttribute("Stamina", math.min(CombatConfig.MaxStamina, stam + CombatConfig.StaminaRegenPerSec * dt))
		end
	end
end)

-- ---- helpers ----------------------------------------------------
local function aliveCharacter(plr)
	local char = plr.Character
	if not char or not char.Parent then return nil end
	local hum = char:FindFirstChildOfClass("Humanoid")
	local root = char:FindFirstChild("HumanoidRootPart")
	if not hum or hum.Health <= 0 or not root then return nil end
	return char, hum, root
end

local function runHitbox(char, root, def)
	local hb = def.hitbox
	local cframe = root.CFrame * CFrame.new(0, 0, -(hb.reach / 2 + 1))
	local size = Vector3.new(hb.width, hb.height, hb.reach)

	local op = OverlapParams.new()
	op.FilterType = Enum.RaycastFilterType.Exclude
	op.FilterDescendantsInstances = { char }

	local hitParts = workspace:GetPartBoundsInBox(cframe, size, op)
	local already = {}
	for _, part in hitParts do
		local model = part:FindFirstAncestorOfClass("Model")
		if model and model ~= char then
			local h = model:FindFirstChildOfClass("Humanoid")
			if h and h.Health > 0 and not already[h] then
				already[h] = true
				h:TakeDamage(def.damage)
				feedbackRemote:FireAllClients("hit", model, def.damage)
			end
		end
	end
end

-- ---- combat input ------------------------------------------------
combatRemote.OnServerEvent:Connect(function(plr, action)
	if typeof(action) ~= "string" then return end
	local char, _, root = aliveCharacter(plr)
	if not char then return end

	local now = os.clock()
	local s = getState(plr)
	if now < s.cooldownUntil or now < s.windedUntil then return end

	local stam = plr:GetAttribute("Stamina") or 0

	if action == "dodge" then
		local d = CombatConfig.Dodge
		if stam < d.staminaCost then return end
		plr:SetAttribute("Stamina", stam - d.staminaCost)
		s.lastActionAt = now
		s.cooldownUntil = now + d.cooldown
		char:SetAttribute("IFrame", true)
		task.delay(d.iFrameDuration, function()
			if char and char.Parent then char:SetAttribute("IFrame", false) end
		end)
		return
	end

	local def = WeaponDefs.Greatsword[action]  -- "light" or "heavy"
	if not def then return end
	if stam < def.staminaCost then return end

	stam = stam - def.staminaCost
	plr:SetAttribute("Stamina", stam)
	s.lastActionAt = now
	s.cooldownUntil = now + def.cooldown
	if stam <= 0 then s.windedUntil = now + CombatConfig.WindedDuration end

	-- hitbox goes live after the windup (the telegraph window)
	task.delay(def.windup, function()
		local c, _, r = aliveCharacter(plr)
		if c and r then runHitbox(c, r, def) end
	end)
end)

-- ---- potion ------------------------------------------------------
local lastPotion = {}
potionRemote.OnServerEvent:Connect(function(plr)
	local _, hum = aliveCharacter(plr)
	if not hum then return end
	local now = os.clock()
	if now - (lastPotion[plr] or 0) < CombatConfig.Potion.cooldown then return end
	local charges = plr:GetAttribute("PotionCharges") or 0
	if charges <= 0 then return end
	lastPotion[plr] = now
	plr:SetAttribute("PotionCharges", charges - 1)
	hum.Health = math.min(hum.MaxHealth, hum.Health + CombatConfig.Potion.healAmount)
	feedbackRemote:FireClient(plr, "potion")
end)

print("[CombatService] ready (server-authoritative).")
