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
local V = constants.GAME_VERSIONS

-----------------------------------------------------------------------
-- What we _really_ came here to see...
-----------------------------------------------------------------------
function module:InitializeTrainers()
	local function AddTrainer(trainerID, trainerName, zoneName, coordX, coordY, faction, expansionID)
		return addon:AddTrainer(module, {
			coord_x = coordX,
			coord_y = coordY,
			expansionID = expansionID,
			faction = faction,
			identifier = trainerID,
			item_list = {},
			locationName = zoneName,
			name = trainerName,
		})
	end


	-----------------------------------------------------------------------
	-- Vanilla
	-----------------------------------------------------------------------
	AddTrainer(1676, "Finbus Geargrind", 			Z.DUSKWOOD, 					77.4, 48.6, "Alliance",	V.ORIG)
	AddTrainer(1702, "Bronk Guzzlegear", 			Z.DUN_MOROGH, 					50.2, 50.4, "Alliance",	V.ORIG)
	AddTrainer(3290, "Deek Fizzlebizz", 			Z.LOCH_MODAN, 					45.8, 13.6, "Alliance",	V.ORIG)
	AddTrainer(3494, "Tinkerwiz", 					Z.THE_BARRENS, 					62.6, 36.2, "Neutral",	V.ORIG)
	AddTrainer(4941, "Caz Twosprocket", 			Z.DUSTWALLOW_MARSH, 			64.7, 50.4, "Alliance",	V.ORIG)
	AddTrainer(5174, "Springspindle Fizzlegear",	Z.IRONFORGE, 					68.4, 44.0, "Alliance",	V.ORIG)
	AddTrainer(5518, "Lilliam Sparkspindle", 		Z.STORMWIND_CITY, 				55.0, 8.6, 	"Alliance",	V.ORIG)
	AddTrainer(7406, "Oglethorpe Obnoticus", 		Z.STRANGLETHORN_VALE, 			28.2, 76.2, "Neutral",	V.ORIG)
	AddTrainer(7944, "Tinkmaster Overspark",		Z.IRONFORGE, 					69.8, 50.0, "Alliance",	V.ORIG)
	AddTrainer(8126, "Nixx Sprocketspring", 		Z.TANARIS, 						52.4, 27.2, "Neutral",	V.ORIG)
	AddTrainer(8736, "Buzzek Bracketswing", 		Z.TANARIS, 						52.2, 27.6, "Neutral",	V.ORIG)
	AddTrainer(8738, "Vazario Linkgrease", 			Z.THE_BARRENS, 					62.6, 36.2, "Neutral",	V.ORIG)
	AddTrainer(11017, "Roxxik", 					Z.ORGRIMMAR, 					76.0, 25.0, "Horde",	V.ORIG)
	AddTrainer(11025, "Mukdrak", 					Z.DUROTAR, 						52.2, 40.8, "Horde",	V.ORIG)
	AddTrainer(11031, "Franklin Lloyd", 			Z.UNDERCITY, 					75.9, 73.7, "Horde",	V.ORIG)
	AddTrainer(11037, "Jenna Lemkenilli", 			Z.DARKSHORE, 					38.2, 41.0, "Alliance",	V.ORIG)
	AddTrainer(14742, "Zap Farflinger", 			Z.WINTERSPRING, 				61.2, 37.6, "Neutral",	V.ORIG)
	AddTrainer(14743, "Jhordy Lapforge", 			Z.TANARIS, 						52.2, 26.8, "Neutral",	V.ORIG)

	-----------------------------------------------------------------------
	-- TBC
	-----------------------------------------------------------------------
	AddTrainer(16667, "Danwe", 						Z.SILVERMOON_CITY, 				76.5, 40.9, "Horde",	V.TBC)
	AddTrainer(16726, "Ockil", 						Z.THE_EXODAR, 					54.0, 92.1, "Alliance",	V.TBC)
	AddTrainer(17222, "Artificer Daelo", 			Z.AZUREMYST_ISLE, 				48.0, 51.0, "Alliance",	V.TBC)
	AddTrainer(17634, "K. Lee Smallfry", 			Z.ZANGARMARSH, 					68.6, 50.2, "Alliance",	V.TBC)
	AddTrainer(17637, "Mack Diver", 				Z.ZANGARMARSH, 					34.0, 50.8, "Horde",	V.TBC)
	AddTrainer(18752, "Zebig", 						Z.HELLFIRE_PENINSULA, 			54.8, 38.5, "Horde",	V.TBC)
	AddTrainer(18775, "Lebowski", 					Z.HELLFIRE_PENINSULA, 			55.7, 65.5, "Alliance",	V.TBC)
	AddTrainer(19576, "Xyrol", 						Z.NETHERSTORM, 					32.5, 66.7, "Neutral",	V.TBC)
	AddTrainer(21493, "Kablamm Farflinger", 		Z.NETHERSTORM, 					32.9, 63.7, "Neutral",	V.TBC)
	AddTrainer(21494, "Smiles O'Byron", 			Z.BLADES_EDGE_MOUNTAINS, 		60.3, 65.2, "Neutral",	V.TBC)
	AddTrainer(24868, "Niobe Whizzlespark", 		Z.SHADOWMOON_VALLEY_OUTLAND,	36.7, 54.8, "Alliance",	V.TBC)
	AddTrainer(25099, "Jonathan Garrett", 			Z.SHADOWMOON_VALLEY_OUTLAND,	29.2, 28.5, "Horde",	V.TBC)

	-----------------------------------------------------------------------
	-- Wrath of The Lich King
	-----------------------------------------------------------------------
	AddTrainer(25277, "Chief Engineer Leveny",		Z.BOREAN_TUNDRA, 				42.6, 53.7, "Horde",	V.WOTLK)
	AddTrainer(26907, "Tisha Longbridge", 			Z.HOWLING_FJORD, 				59.7, 64.0, "Alliance",	V.WOTLK)
	AddTrainer(26955, "Jamesina Watterly", 			Z.HOWLING_FJORD, 				78.5, 30.0, "Horde",	V.WOTLK)
	AddTrainer(26991, "Sock Brightbolt", 			Z.BOREAN_TUNDRA, 				57.7, 72.2, "Alliance",	V.WOTLK)
	AddTrainer(28697, "Timofey Oshenko", 			Z.DALARAN_NORTHREND, 			39.0, 27.5, "Neutral",	V.WOTLK)
	AddTrainer(29513, "Didi the Wrench", 			Z.DALARAN_NORTHREND, 			39.5, 25.5, "Neutral",	V.WOTLK)
	AddTrainer(29514, "Findle Whistlesteam",		Z.DALARAN_NORTHREND, 			39.5, 25.2, "Neutral",	V.WOTLK)
	AddTrainer(33586, "Binkie Brightgear", 			Z.ICECROWN, 					72.1, 20.9, "Neutral",	V.WOTLK)
	AddTrainer(33611, "Engineering", 				Z.SHATTRATH_CITY, 				43.7, 90.1, "Neutral",	V.WOTLK)
	AddTrainer(33634, "Engineer Sinbei", 			Z.SHATTRATH_CITY, 				43.1, 64.9, "Neutral",	V.WOTLK)
	AddTrainer(33677, "Technician Mihila", 			Z.SHATTRATH_CITY, 				37.7, 31.0, "Neutral",	V.WOTLK)

	-----------------------------------------------------------------------
	-- Cataclysm
	-----------------------------------------------------------------------
	AddTrainer(1702, "Bronk Guzzlegear", 			Z.DUN_MOROGH, 					57.2, 48.6, "Alliance",	V.CATA)
	AddTrainer(3290, "Deek Fizzlebizz", 			Z.LOCH_MODAN, 					42.8, 10.0, "Alliance",	V.CATA)
	AddTrainer(3494, "Tinkerwiz", 					Z.NORTHERN_BARRENS, 			68.4, 69.2, "Neutral",	V.CATA)
	AddTrainer(5518, "Lilliam Sparkspindle", 		Z.STORMWIND_CITY, 				62.8, 32.2, "Alliance",	V.CATA)
	AddTrainer(7406, "Oglethorpe Obnoticus", 		Z.THE_CAPE_OF_STRANGLETHORN, 	43.0, 72.1, "Neutral",	V.CATA)
	AddTrainer(8736, "Buzzek Bracketswing", 		Z.TANARIS, 						51.6, 30.2, "Neutral",	V.CATA)
	AddTrainer(8738, "Vazario Linkgrease", 			Z.NORTHERN_BARRENS, 			68.4, 69.2, "Neutral",	V.CATA)
	AddTrainer(11017, "Roxxik", 					Z.ORGRIMMAR, 					56.8, 56.4, "Horde",	V.CATA)
	AddTrainer(11037, "Jenna Lemkenilli", 			Z.DARKSHORE, 					50.6, 20.6, "Alliance",	V.CATA)
	AddTrainer(14742, "Zap Farflinger", 			Z.WINTERSPRING, 				59.6, 49.8, "Neutral",	V.CATA)
	AddTrainer(45545, "\"Jack\" Pisarek Slamfix", 	Z.ORGRIMMAR, 					36.3, 86.7, "Horde",	V.CATA)
	AddTrainer(52636, "Tana Lentner", 				Z.DARNASSUS, 					49.6, 32.3, "Alliance",	V.CATA)
	AddTrainer(52651, "Engineer Palehoof", 			Z.THUNDER_BLUFF, 				36.1, 59.6, "Horde",	V.CATA)

	-----------------------------------------------------------------------
	-- Mists of Pandaria
	-----------------------------------------------------------------------
	AddTrainer(55143, "Sally Fizzlefury", 			Z.VALLEY_OF_THE_FOUR_WINDS, 	16.1, 83.1, "Neutral",	V.MOP)
	AddTrainer(64924, "Guyo Crystalgear",			Z.VALE_OF_ETERNAL_BLOSSOMS,		61.0, 48.2, "Horde",	V.MOP)

	-----------------------------------------------------------------------
	-- Warlords of Draenor
	-----------------------------------------------------------------------
	AddTrainer(85918, "Hilda Copperfuze", 			Z.STORMSHIELD, 					48.2, 40.5, "Alliance",	V.WOD)
	AddTrainer(86012, "Han Leaprocket", 			Z.WARSPEAR, 					71.8, 39.2, "Horde",	V.WOD)

	-----------------------------------------------------------------------
	-- Legion
	-----------------------------------------------------------------------
	AddTrainer(92194, "Timofey Oshenko",			Z.DALARAN_BROKENISLES,			38.2, 26.1, "Neutral",	V.LEGION)
	AddTrainer(93520, "Didi the Wrench",			Z.DALARAN_BROKENISLES,			38.8, 24.9, "Neutral",	V.LEGION)

	-----------------------------------------------------------------------
	-- Battle for Azeroth
	-----------------------------------------------------------------------
	AddTrainer(131840, "Shuga Blastcaps",			Z.DAZARALOR, 					45.0, 40.5, "Horde",	V.BFA)
	AddTrainer(136059, "Layla Evenkeel", 			Z.BORALUS, 						77.3, 14.2, "Alliance",	V.BFA)
	AddTrainer(150630, "Flip Quickcharge", 			Z.MECHAGON_ISLAND, 				70.8, 39.1, "Neutral",	V.BFA)
	AddTrainer(150631, "Pristy Quickcharge", 		Z.MECHAGON_ISLAND, 				70.8, 38.4, "Neutral",	V.BFA)

	-----------------------------------------------------------------------
	-- Shadowlands
	-----------------------------------------------------------------------
	AddTrainer(156691, "Machinist Au'gur", 			Z.ORIBOS,						37.4, 44.4, "Neutral")

	self.InitializeTrainers = nil
end
