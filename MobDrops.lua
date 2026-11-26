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
	AddMob(677, "Venture Co. Tinkerer", Z.STRANGLETHORN_VALE, 41.0, 43.6)
	AddMob(1032,	L["Black Ooze"], 				Z.WETLANDS, 			43.2, 28.8)
	-- Additional sources verified against Wowhead Forever.
	AddMob(2371, "Daggerspine Siren", Z.HILLSBRAD_FOOTHILLS, 57, 68)
	AddMob(4281, "Scarlet Scout", Z.TIRISFAL_GLADES, 82.6, 35.2)
	AddMob(6195, 	L["Spitelash Siren"], 			Z.AZSHARA, 				44.2, 54)
	AddMob(6229, "Crowd Pummeler 9-60", Z.GNOMEREGAN, 0, 0)
	AddMob(7437, 	L["Cobalt Mageweaver"], 		Z.WINTERSPRING, 		56.8, 51.8)
	AddMob(7800,	L["Mekgineer Thermaplugg"],		Z.GNOMEREGAN, 0, 0)
	AddMob(8504, "Dark Iron Sentry", Z.SEARING_GORGE, 40.7, 35.8)
	AddMob(8561, L["Mossflayer Shadowhunter"], 		Z.EASTERN_PLAGUELANDS, 69.6, 17.6)
	AddMob(8897,	L["Doomforge Craftsman"],		Z.BLACKROCK_DEPTHS, 0, 0)
	AddMob(8900, L["Doomforge Arcanasmith"], 		Z.BLACKROCK_DEPTHS, 0, 0)
	AddMob(8920,	L["Weapon Technician"],			Z.BLACKROCK_DEPTHS, 0, 0)
	AddMob(9499,	L["Plugger Spazzring"],			Z.BLACKROCK_DEPTHS, 0, 0)
	AddMob(10264,	L["Solakar Flamewreath"],			Z.BLACKROCK_SPIRE, 0, 0)
	AddMob(10426,	L["Crimson Inquisitor"],		Z.STRATHOLME, 0, 0)
	AddMob(218242,  L["STX-04/BD"], 				Z.GNOMEREGAN, 0, 0)
	AddMob(271750, "Tar Ooze", Z.EXCAVATION_SITE_WETLANDS, 0, 0)
	AddMob(276061, "Decrepit Harvester", Z.TIRISFAL_GLADES, 53.2, 57)

	AddMob(1054, "Dark Iron Demolitionist", Z.WETLANDS, 61.5, 27.5)
	AddMob(275045, "Dragonmaw Saboteur", Z.EXCAVATION_SITE_WETLANDS, 0.0, 0.0)
	AddMob(1094, "Venture Co. Miner", Z.STRANGLETHORN_VALE, 29.5, 9.4)
	AddMob(2570, "Boulderfist Shaman", Z.ARATHI_HIGHLANDS, 20.3, 66.7)
	AddMob(7030, "Shadowforge Geologist", Z.ULDAMAN, 0.0, 0.0)
	AddMob(5616, "Wastewander Thief", Z.TANARIS, 63.6, 31.4)
	AddMob(5839, "Dark Iron Geologist", Z.SEARING_GORGE, 62.6, 62.1)
	AddMob(2656, "Jade Ooze", Z.THE_HINTERLANDS, 57.4, 43.4)
	AddMob(5474, "Dunemaul Brute", Z.TANARIS, 40.5, 55.4)
	AddMob(2287, "Crushridge Warmonger", Z.ALTERAC_MOUNTAINS, 37.2, 53.2)
	AddMob(7033, "Firegut Ogre", Z.BURNING_STEPPES, 75.3, 46.1)
	AddMob(8527, "Scourge Guard", Z.EASTERN_PLAGUELANDS, 58.3, 31.4)
	AddMob(11058, "Ezra Grimm", Z.STRATHOLME, 0.0, 0.0)
	AddMob(250027, "Blackmaw Headhunter", Z.AZSHARA, 36.5, 29.3)
	AddMob(10498, "Spectral Tutor", Z.SCHOLOMANCE, 0.0, 0.0)
	AddMob(9862, "Jaedenar Legionnaire", Z.FELWOOD, 36.9, 53.4)
	AddMob(7037, "Thaurissan Firewalker", Z.BURNING_STEPPES, 64.8, 41.4)

	AddMob(7372, "Deadwind Warlock", Z.DEADWIND_PASS, 53.0, 64.2)
	AddMob(8545, "Abomination", Z.EASTERN_PLAGUELANDS, 31.5, 44.7)

	self.InitializeMobDrops = nil
end
