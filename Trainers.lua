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

-----------------------------------------------------------------------
-- What we _really_ came here to see...
-----------------------------------------------------------------------
function module:InitializeTrainers()
	local function AddTrainer(trainerID, trainerName, zoneName, coordX, coordY, faction)
		return addon:AddTrainer(module, {
			coord_x = coordX,
			coord_y = coordY,
			faction = faction,
			identifier = trainerID,
			item_list = {},
			locationName = zoneName,
			name = trainerName,
		})
	end



	AddTrainer(1676, "Finbus Geargrind", 			Z.DUSKWOOD, 					77.4, 48.6, "Alliance")
	AddTrainer(1702, "Bronk Guzzlegear", 			Z.DUN_MOROGH, 					50.1, 50.4, "Alliance")
	AddTrainer(2857, "Thund", 						Z.ORGRIMMAR, 					75.9, 24.5, "Horde")
	AddTrainer(3290, "Deek Fizzlebizz", 			Z.LOCH_MODAN, 					45.8, 13.6, "Alliance")
	AddTrainer(3412, "Nogg", 						Z.ORGRIMMAR, 					75.9, 25.2, "Horde")
	AddTrainer(3494, "Tinkerwiz", 					Z.THE_BARRENS, 					62.7, 36.3, "Neutral")
	AddTrainer(4586, "Graham Van Talen", 			Z.UNDERCITY, 					75.4, 73.0, "Horde")
	AddTrainer(4941, "Caz Twosprocket", 			Z.DUSTWALLOW_MARSH, 			64.7, 50.4, "Alliance")
	AddTrainer(5174, "Springspindle Fizzlegear",	Z.IRONFORGE, 					68.4, 44.3, "Alliance")
	AddTrainer(5518, "Lilliam Sparkspindle", 		Z.STORMWIND_CITY, 				62.1, 30.6, "Alliance")
	AddTrainer(7406, "Oglethorpe Obnoticus", 		Z.STRANGLETHORN_VALE, 			28.4, 76.3, "Neutral")
	AddTrainer(7944, "Tinkmaster Overspark",		Z.IRONFORGE, 					69.8, 50.5, "Alliance")
	AddTrainer(8126, "Nixx Sprocketspring", 		Z.TANARIS, 						52.4, 27.2, "Neutral")
	AddTrainer(8736, "Buzzek Bracketswing", 		Z.TANARIS, 						52.3, 27.6, "Neutral")
	AddTrainer(8738, "Vazario Linkgrease", 			Z.THE_BARRENS, 					62.6, 36.2, "Neutral")
	AddTrainer(10993, "Twizwick Sprocketgrind", 	Z.MULGORE, 						58.6, 39.4, "Horde")
	AddTrainer(11017, "Roxxik", 					Z.ORGRIMMAR, 					76.1, 25.1, "Horde")
	AddTrainer(11025, "Mukdrak", 					Z.DUROTAR, 						52.2, 40.8, "Horde")
	AddTrainer(11026, "Sprite Jumpsprocket", 		Z.STORMWIND_CITY, 				61.9, 30.8, "Alliance")
	AddTrainer(11028, "Jemma Quikswitch", 			Z.IRONFORGE, 					68.1, 44.4, "Alliance")
	AddTrainer(11029, "Trixie Quikswitch", 			Z.IRONFORGE, 					67.8, 43.2, "Alliance")
	AddTrainer(11031, "Franklin Lloyd", 			Z.UNDERCITY, 					76.0, 73.8, "Horde")
	AddTrainer(11037, "Jenna Lemkenilli", 			Z.DARKSHORE, 					38.3, 41.1, "Alliance")
	AddTrainer(14742, "Zap Farflinger", 			Z.WINTERSPRING, 				61.2, 37.6, "Neutral")
	AddTrainer(14743, "Jhordy Lapforge", 			Z.TANARIS, 						52.2, 26.8, "Neutral")
    AddTrainer(249235, "Kaylaena Springwhisper", 	Z.MOUNT_HYJAL, 					60.2, 61.4, "Neutral")
	AddTrainer(251684, "Strange Hermit", 			Z.ZEPHRAS_ISLE, 				54.0, 38.9, "Neutral")
	AddTrainer(260562, "Melbin Powderfuse", 		Z.RIVERGLADES, 					77.8, 50.9, "Neutral")

	self.InitializeTrainers = nil
end
