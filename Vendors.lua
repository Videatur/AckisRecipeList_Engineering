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
function module:InitializeVendors()
	local function AddVendor(vendorID, vendorName, zoneName, coordX, coordY, faction)
		addon.AcquireTypes.Vendor:AddEntity(module, {
			coord_x = coordX,
			coord_y = coordY,
			faction = faction,
			identifier = vendorID,
			item_list = {},
			locationName = zoneName,
			name = vendorName,
		})
	end


	AddVendor(1304,		L["Darian Singh"],					Z.STORMWIND_CITY,				42.5, 	77.1,	"Alliance")
	AddVendor(2682, 	L["Fradd Swiftgear"], 				Z.WETLANDS, 					26.4, 	25.9, 	"Alliance")
	AddVendor(2683, 	L["Namdo Bizzfizzle"], 				Z.DUN_MOROGH, 					21.9, 	31.9, 	"Alliance")
	AddVendor(2684, 	L["Rizz Loosebolt"], 				Z.ALTERAC_MOUNTAINS, 			47.4, 	35.3, 	"Neutral")
	AddVendor(2685, 	L["Mazk Snipeshot"], 				Z.STRANGLETHORN_VALE, 			28.4, 	75.1, 	"Neutral")
	AddVendor(2687,		L["Gnaz Blunderflame"],				Z.STRANGLETHORN_VALE,			51.0, 	35.2,	"Neutral")
	AddVendor(2688,		L["Ruppo Zipcoil"],					Z.THE_HINTERLANDS,				34.2,	37.8,	"Neutral")
	AddVendor(2838,		L["Crazk Sparks"],					Z.STRANGLETHORN_VALE,			28.3, 	76.7,	"Neutral")
	AddVendor(3134, 	L["Kzixx"], 						Z.DUSKWOOD, 					81.9, 	19.9, 	"Neutral")
	AddVendor(3413,		L["Sovik"],							Z.ORGRIMMAR,					75.7, 	25.2,	"Horde")
	AddVendor(3495,		L["Gagsprocket"],					Z.THE_BARRENS,					62.7, 	36.3,	"Neutral")
	AddVendor(3537, 	L["Zixil"], 						Z.HILLSBRAD_FOOTHILLS, 			55.6, 	34.6, 	"Neutral")
	AddVendor(4086, 	L["Veenix"], 						Z.STONETALON_MOUNTAINS, 		58.3, 	51.7, 	"Neutral")
	AddVendor(5175,		L["Gearcutter Cogspinner"],			Z.IRONFORGE,					67.7,	43.4,	"Alliance")
	AddVendor(6730,		L["Jinky Twizzlefixxit"],			Z.THOUSAND_NEEDLES, 			77.7, 	77.8, 	"Neutral")
	AddVendor(6777,		L["Zan Shivsproket"],				Z.ALTERAC_MOUNTAINS,			85.9, 	80.0,	"Neutral")
	AddVendor(8131,		L["Blizrik Buckshot"],				Z.TANARIS,						50.8, 	27.6,	"Neutral")
	AddVendor(8678, 	L["Jubie Gadgetspring"], 			Z.AZSHARA, 						45.2, 	90.8, 	"Neutral")
	AddVendor(8679,		L["Knaz Blunderflame"],				Z.STRANGLETHORN_VALE,			50.9, 	35.8,	"Neutral")
	AddVendor(9544, 	L["Yuka Screwspigot"], 				Z.BURNING_STEPPES, 				66.0, 	22.0, 	"Neutral")
	AddVendor(11185,	L["Xizzer Fizzbolt"],				Z.WINTERSPRING,					60.8, 	38.6,	"Neutral")
	AddVendor(12246, 	L["Super-Seller 680"], 				Z.DESOLACE, 					40.5, 	79.4, 	"Neutral")
	AddVendor(14637,	L["Zorbin Fandazzle"],				Z.FERALAS,						44.8, 	43.4,	"Neutral")
	AddVendor(14828, "Gelvas Grimegate", L["Darkmoon Faire"], 0, 0, "Neutral")
	AddVendor(14921, 	L["Rin'wosho the Trader"], 			Z.STRANGLETHORN_VALE, 			15.0, 	16.0, 	"Neutral")
	AddVendor(15909, 	L["Fariel Starsong"], 				Z.MOONGLADE, 					53.6, 	35.4, 	"Neutral")
	AddVendor(213077, 	L["Elaine Compton"], 				Z.STORMWIND_CITY, 				54.4, 	60.8, 	"Alliance")
	AddVendor(214070, 	L["Jornah"], 						Z.ORGRIMMAR, 					51.4, 	63.8, 	"Horde")
	AddVendor(214096, 	L["Dokimi"], 						Z.THUNDER_BLUFF, 				39.4, 	53.4, 	"Horde")
	AddVendor(214098, 	L["Gishah"], 						Z.UNDERCITY, 					64.4, 	38.4, 	"Horde")
	AddVendor(214099, 	L["Tamelyn Aldridge"], 				Z.IRONFORGE, 					24.4, 	67.4, 	"Alliance")
	AddVendor(214101, 	L["Marcy Baker"], 					Z.DARNASSUS, 					59.8, 	56.4, 	"Alliance")
   	AddVendor(216672, 	L["Namdo Bizzfizzle"], 				Z.DUN_MOROGH, 					21.9, 	31.9, 	"Alliance")
	AddVendor(217689, 	L["Ziri \"The Wrench\" Littlesprocket"], Z.GNOMEREGAN, 				0, 		0, 		"Neutral")
    AddVendor(222261, 	L["Maximillian \"The Greaser\""], 	Z.THOUSAND_NEEDLES, 			79.8, 	77.2, 	"Neutral")
	AddVendor(248200, 	L["Fizzlefuse"], 					Z.THE_BARRENS, 					49.8, 	29.7, 	"Horde")
	AddVendor(253139, 	L["Gorhak"], 						Z.DESOLACE, 					66.3, 	79.5, 	"Neutral")
	AddVendor(253140, 	L["Molkar"], 						Z.DESOLACE, 					35.7, 	92.2, 	"Neutral")
	AddVendor(256733, 	L["Fritz Fizzle"], 					Z.REDRIDGE_MOUNTAINS, 			10.5, 	74.0, 	"Alliance")
	AddVendor(260565, 	L["Kor'gar"], 						Z.RIVERGLADES, 					77.6, 	51.0, 	"Neutral")
	AddVendor(260566, 	L["Fizzix Boomshot"], 				Z.RIVERGLADES, 					78.6, 	53.6, 	"Neutral")

	self.InitializeVendors = nil
end
