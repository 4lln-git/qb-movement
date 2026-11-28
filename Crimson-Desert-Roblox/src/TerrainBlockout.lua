--!strict
-- TerrainBlockout  (ServerScriptService — a Script, run once in Studio)
-- ------------------------------------------------------------------
-- Generates a playable GREY-BOX of the Marches so you can walk the world
-- and feel the layout before any art pass. It uses Roblox's built-in
-- Terrain (not an imported Blender mesh — that's the right pipeline for a
-- Roblox map). Elevation comes from layered value-noise; regions get
-- different materials; camps/boss/quest spots get marker pillars.
--
-- HOW TO USE
--   1. Put this in ServerScriptService and press Play once (or use the
--      Command Bar). It builds terrain, then disables itself.
--   2. Walk it, tweak the CONFIG numbers, delete the terrain, re-run.
--   3. When you like the shape, art-pass it by hand in the Terrain editor.
--
-- ⚠️ This writes a lot of terrain. Save your place first. To clear it,
--    run `workspace.Terrain:Clear()` in the Command Bar.

local Terrain = workspace.Terrain

-- CONFIG ------------------------------------------------------------
local MAP_SIZE   = 1024        -- studs across (square). Start smaller (512) to iterate fast.
local RESOLUTION = 16          -- stud step between height samples (smaller = finer, slower)
local SEA_LEVEL  = 0           -- Y of the flats
local MAX_HEIGHT = 180         -- tallest peaks (Vetr's Teeth)
local BASE_DEPTH = 40          -- how far terrain extends below the surface (solid ground)
local SEED       = 1337

-- Regions are chosen by position so the map reads like the UI world map:
--   NW = Scorched Reach (sand), SE = Kholish Basin (grass/ground),
--   S  = Vetr's Teeth (rock, the high peaks).
local function materialFor(x: number, z: number, height: number): Enum.Material
	if height > MAX_HEIGHT * 0.6 then
		return Enum.Material.Rock            -- peaks
	end
	local nx, nz = x / MAP_SIZE, z / MAP_SIZE  -- 0..1 across the map
	if nx < 0.45 and nz < 0.45 then
		return Enum.Material.Sand            -- The Scorched Reach (NW)
	elseif nz > 0.7 then
		return Enum.Material.Slate           -- Vetr's Teeth foothills (S)
	else
		return Enum.Material.Ground          -- Kholish Basin
	end
end

-- Layered value-noise heightmap (fractal Brownian motion).
local function heightAt(x: number, z: number): number
	local freq, amp, sum, norm = 1 / 350, 1.0, 0.0, 0.0
	for _ = 1, 4 do               -- 4 octaves
		sum = sum + math.noise(x * freq + SEED, z * freq - SEED) * amp
		norm = norm + amp
		freq = freq * 2
		amp = amp * 0.5
	end
	local n = (sum / norm + 1) / 2         -- 0..1
	n = n ^ 1.8                             -- bias toward lowlands, sharper peaks
	return SEA_LEVEL + n * MAX_HEIGHT
end

-- BUILD -------------------------------------------------------------
local function build()
	local half = MAP_SIZE / 2
	local t0 = os.clock()
	for x = -half, half, RESOLUTION do
		for z = -half, half, RESOLUTION do
			local h = heightAt(x, z)
			local mat = materialFor(x + half, z + half, h)
			local columnHeight = (h - SEA_LEVEL) + BASE_DEPTH
			local centerY = SEA_LEVEL - BASE_DEPTH / 2 + columnHeight / 2
			Terrain:FillBlock(
				CFrame.new(x, centerY, z),
				Vector3.new(RESOLUTION, columnHeight, RESOLUTION),
				mat
			)
		end
		if x % (RESOLUTION * 16) == 0 then
			task.wait()  -- yield so Studio doesn't freeze on large maps
		end
	end
	print(string.format("[TerrainBlockout] built %dx%d in %.1fs", MAP_SIZE, MAP_SIZE, os.clock() - t0))
end

-- Marker pillars so you can see where key locations sit (matches the map).
local function marker(name: string, x: number, z: number, color: Color3)
	local y = heightAt(x, z)
	local p = Instance.new("Part")
	p.Name = "Marker_" .. name
	p.Anchored = true
	p.Size = Vector3.new(6, 60, 6)
	p.Position = Vector3.new(x, y + 30, z)
	p.Color = color
	p.Material = Enum.Material.Neon
	p.Parent = workspace

	local label = Instance.new("BillboardGui")
	label.Size = UDim2.fromOffset(200, 40)
	label.StudsOffset = Vector3.new(0, 4, 0)
	label.AlwaysOnTop = true
	label.Parent = p
	local text = Instance.new("TextLabel")
	text.Size = UDim2.fromScale(1, 1)
	text.BackgroundTransparency = 1
	text.Text = name
	text.TextColor3 = color
	text.TextScaled = true
	text.Font = Enum.Font.GothamBold
	text.Parent = label
end

local function placeMarkers()
	local CRIMSON = Color3.fromRGB(177, 47, 44)
	local EMBER   = Color3.fromRGB(217, 154, 60)
	local STEEL   = Color3.fromRGB(79, 125, 140)
	marker("Restwater Camp", -220, 120, STEEL)   -- fast travel
	marker("Ironhold",        300, 260, STEEL)   -- fast travel
	marker("Behemoth Roost", -120, -260, CRIMSON)-- boss hunt
	marker("Ash Beneath the Dunes", -300, -120, EMBER) -- quest
end

build()
placeMarkers()

-- Disable self so it doesn't rebuild on every server start.
script.Disabled = true
print("[TerrainBlockout] done. Edit CONFIG and re-run to iterate. Clear with workspace.Terrain:Clear()")
