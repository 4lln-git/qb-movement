--[[
	WeaponDefs  (ModuleScript)
	Place in: ReplicatedStorage/Shared/WeaponDefs
	Per-weapon movesets. Phase 0 ships the Greatsword. Add more weapons here
	later as their own tables (this is the data the weapon skill trees build on).
]]

local WeaponDefs = {
	Greatsword = {
		displayName = "Greatsword",
		light = {
			damage = 14,
			staminaCost = 15,
			windup = 0.18,     -- delay before the hitbox goes live (telegraph)
			cooldown = 0.55,   -- min time before you can act again
			poise = 10,
			hitbox = { reach = 9, width = 6, height = 8 },
		},
		heavy = {
			damage = 30,
			staminaCost = 30,
			windup = 0.42,
			cooldown = 0.95,
			poise = 25,
			hitbox = { reach = 11, width = 7, height = 9 },
		},
	},
}

return WeaponDefs
