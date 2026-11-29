--[[
	CombatConfig  (ModuleScript)
	Place in: ReplicatedStorage/Shared/CombatConfig
	Global combat tuning shared by server and client. Tune freely.
]]

local CombatConfig = {
	MaxStamina = 100,
	StaminaRegenPerSec = 20,
	StaminaRegenDelay = 1.0,   -- seconds after your last action before stamina refills
	WindedDuration = 1.0,      -- if stamina hits 0, you're locked out this long

	Dodge = {
		staminaCost = 25,
		iFrameDuration = 0.35, -- invulnerability window (matters once enemies attack)
		cooldown = 0.6,
		dashSpeed = 46,        -- client-side roll impulse
	},

	Potion = {
		healAmount = 40,
		startingCharges = 5,
		cooldown = 0.8,
	},
}

return CombatConfig
