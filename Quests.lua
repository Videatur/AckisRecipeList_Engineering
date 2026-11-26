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

local Z = constants.ZONE_NAMES
local L = _G.LibStub("AceLocale-3.0"):GetLocale(addon.constants.addon_name)

-----------------------------------------------------------------------
-- What we _really_ came here to see...
-----------------------------------------------------------------------
function module:InitializeQuests()
	local function AddQuest(questID, zoneName, coordX, coordY, faction)
		addon.AcquireTypes.Quest:AddEntity(module, {
			coord_x = coordX,
			coord_y = coordY,
			faction = faction,
			identifier = questID,
			item_list = {},
			locationName = zoneName,
			name = nil, -- Handled by memoizing table in the core.
		})
	end



	-- Additional sources verified against Wowhead Forever.
	AddQuest(1371, Z.DESOLACE, 74.8, 68, "Neutral")
	AddQuest(1559, 		Z.BADLANDS, 		42.4, 52.8, "Neutral")
	-- A Yeti of Your Own, offered by Umi Rumplesnicker.
	AddQuest(8798, Z.WINTERSPRING, 60.8, 37.6, "Neutral")
	AddQuest(8877, 		Z.MOONGLADE, 		53.6, 35.4, "Neutral")
	AddQuest(8882, 		Z.MOONGLADE, 		53.6, 35.4, "Neutral")
	-- Darkmoon Faire
	AddQuest(9249, 		L["Darkmoon Faire"], 0, 0, 	"Neutral")
	-- Additional sources verified against Wowhead Forever.
	AddQuest(92911, Z.WESTFALL, 51.4, 32.2, "Alliance")
	-- Camping 101: Engineering
	AddQuest(96058, 	Z.DUN_MOROGH, 		46.6, 53.8, "Alliance")
	AddQuest(97902, 	Z.DUROTAR, 			52.0, 47.2, "Horde")
	AddQuest(97918, 	Z.ELWYNN_FOREST, 	44.8, 63.2, "Alliance")
	AddQuest(97930, 	Z.MULGORE, 46.2, 67.2, "Horde")
	AddQuest(97941, Z.TELDRASSIL, 			57.6, 56.6, "Alliance")
	AddQuest(97954, Z.TIRISFAL_GLADES, 		57.2, 55.6, "Horde")
	AddQuest(98285, Z.ZEPHRAS_ISLE, 		54.0, 39.0, "Neutral")
	AddQuest(91564, Z.MOUNT_HYJAL, 15.6, 50.1, "Alliance")

	self.InitializeQuests = nil
end
