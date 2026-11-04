-------------------------------------------------------------------------------
-- Module namespace.
-------------------------------------------------------------------------------
local FOLDER_NAME, private = ...

local addon = private.addon
if not addon then
	return
end

local constants = addon.constants
local module = addon:GetModule(private.module_name)
local L = _G.LibStub("AceLocale-3.0"):GetLocale(addon.constants.addon_name)

local Z = constants.ZONE_NAMES

-----------------------------------------------------------------------
-- What we _really_ came here to see...
-----------------------------------------------------------------------
function module:InitializeMobDrops()
	local function AddMob(npcID, npcName, zoneName, coordX, coordY)
		addon.AcquireTypes.MobDrop:AddEntity(module, {
			coord_x = coordX or 0,
			coord_y = coordY or 0,
			faction = nil,
			identifier = npcID,
			item_list = {},
			locationName = zoneName,
			name = npcName,
		})
	end

	-- Additional sources verified against Wowhead Forever.
	AddMob(643, "Sneed", Z.THE_DEADMINES, 0, 0)
	AddMob(1032,	L["Black Ooze"], 				Z.WETLANDS, 			43.2, 28.8)
	AddMob(4281, "Scarlet Scout", Z.TIRISFAL_GLADES, 82.6, 35.2)
	AddMob(6195, 	L["Spitelash Siren"], 			Z.AZSHARA, 				44.2, 54)
	AddMob(6229, "Crowd Pummeler 9-60", Z.GNOMEREGAN, 0, 0)
	AddMob(7437, 	L["Cobalt Mageweaver"], 		Z.WINTERSPRING, 		56.8, 51.8)
	AddMob(7800,	L["Mekgineer Thermaplugg"],		Z.GNOMEREGAN, 0, 0)
	AddMob(8561, L["Mossflayer Shadowhunter"], 		Z.EASTERN_PLAGUELANDS, 69.6, 17.6)
	AddMob(8897,	L["Doomforge Craftsman"],		Z.BLACKROCK_DEPTHS, 0, 0)
	AddMob(8900, L["Doomforge Arcanasmith"], 		Z.BLACKROCK_DEPTHS, 0, 0)
	AddMob(8920,	L["Weapon Technician"],			Z.BLACKROCK_DEPTHS, 0, 0)
	AddMob(9499,	L["Plugger Spazzring"],			Z.BLACKROCK_DEPTHS, 0, 0)
	AddMob(10264,	L["Solakar Flamewreath"],			Z.BLACKROCK_SPIRE, 0, 0)
	AddMob(10426,	L["Crimson Inquisitor"],		Z.STRATHOLME, 0, 0)
	AddMob(218242,  L["STX-04/BD"], 				Z.GNOMEREGAN, 0, 0)

	self.InitializeMobDrops = nil
end
