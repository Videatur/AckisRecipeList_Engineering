-- ----------------------------------------------------------------------------
-- Forever Engineering leveling guide.
-- ----------------------------------------------------------------------------
local _, private = ...
local addon = private.addon
if not addon then return end
local module = addon:GetModule(private.module_name)
local Z = addon.constants.ZONE_NAMES
module.Guide = {
["chapters"] = {
{
["from"] = 1,
["id"] = "apprentice",
["steps"] = {
{
["from"] = 1,
["id"] = "1-30",
["note"] = "Craft all 60 powders and reserve them for Rough Copper Bombs. Continue beyond the estimated count only if needed for skill.",
["to"] = 30,
["variants"] = {
{
["count"] = 60,
["materials"] = {
{
2835,
60
}
},
["outputCount"] = 1,
["outputItemID"] = 4357,
["requiredTools"] = {
{
["itemID"] = 5956,
["quantity"] = 1
}
},
["spellID"] = 3918,
["title"] = "Rough Blasting Powder"
}
}
},
{
["from"] = 30,
["id"] = "30-50",
["note"] = "Keep all 30 handfuls of bolts for the bombs. Acquire a Blacksmith Hammer before crafting.",
["to"] = 50,
["variants"] = {
{
["count"] = 30,
["materials"] = {
{
2840,
30
}
},
["outputCount"] = 1,
["outputItemID"] = 4359,
["requiredTools"] = {
{
["itemID"] = 5956,
["quantity"] = 1
}
},
["spellID"] = 3922,
["title"] = "Handful of Copper Bolts"
}
}
},
{
["from"] = 50,
["id"] = "50-51",
["note"] = "Craft one Arclight Spanner and keep it as a reusable tool. Learn Journeyman Engineering before continuing toward 75.",
["to"] = 51,
["variants"] = {
{
["count"] = 1,
["materials"] = {
{
2840,
6
}
},
["outputCount"] = 1,
["outputItemID"] = 6219,
["requiredTools"] = {
{
["itemID"] = 5956,
["quantity"] = 1
}
},
["spellID"] = 7430,
["title"] = "Arclight Spanner"
}
}
}
},
["title"] = "Apprentice",
["to"] = 51,
["training"] = {
["level"] = 1,
["locationIDs"] = {
"thund",
"graham-van-talen",
"sprite-jumpsprocket",
"jemma-quikswitch",
"mukdrak",
"twizwick-sprocketgrind",
"bronk-guzzlegear",
"jenna-lemkenilli",
"strange-hermit"
},
["rank"] = "Apprentice Engineering",
["skill"] = 0
}
},
{
["from"] = 51,
["id"] = "journeyman",
["steps"] = {
{
["from"] = 51,
["id"] = "51-75",
["note"] = "Use the saved bolts and rough powder. Yellow crafts may need extra materials.",
["to"] = 75,
["variants"] = {
{
["count"] = 30,
["materials"] = {
{
2589,
30
},
{
2840,
30
},
{
4357,
60
},
{
4359,
30
}
},
["requiredTools"] = {
{
["itemID"] = 5956,
["quantity"] = 1
},
{
["itemID"] = 6219,
["quantity"] = 1
}
},
["spellID"] = 3923,
["title"] = "Rough Copper Bomb"
}
}
},
{
["from"] = 75,
["id"] = "75-90",
["note"] = "Make and retain all 60 powders for Coarse Dynamite.",
["to"] = 90,
["variants"] = {
{
["count"] = 60,
["materials"] = {
{
2836,
60
}
},
["outputCount"] = 1,
["outputItemID"] = 4364,
["requiredTools"] = {
{
["itemID"] = 5956,
["quantity"] = 1
},
{
["itemID"] = 6219,
["quantity"] = 1
}
},
["spellID"] = 3929,
["title"] = "Coarse Blasting Powder"
}
}
},
{
["from"] = 90,
["id"] = "90-100",
["note"] = "Use the saved coarse powder. Skill gains become less reliable near the end.",
["to"] = 100,
["variants"] = {
{
["count"] = 20,
["materials"] = {
{
2589,
20
},
{
4364,
60
}
},
["requiredTools"] = {
{
["itemID"] = 5956,
["quantity"] = 1
},
{
["itemID"] = 6219,
["quantity"] = 1
}
},
["spellID"] = 3931,
["title"] = "Coarse Dynamite"
}
}
},
{
["from"] = 100,
["id"] = "100-105",
["note"] = "Compare five Silver Bars with 30 Light Leather and ten Tigerseye; choose the cheaper recipe.",
["to"] = 105,
["variants"] = {
{
["count"] = 5,
["materials"] = {
{
2842,
5
}
},
["requiredTools"] = {
{
["itemID"] = 5956,
["quantity"] = 1
},
{
["itemID"] = 6219,
["quantity"] = 1
}
},
["spellID"] = 3973,
["title"] = "Silver Contact"
},
{
["count"] = 5,
["materials"] = {
{
818,
10
},
{
2318,
30
}
},
["requiredTools"] = {
{
["itemID"] = 5956,
["quantity"] = 1
},
{
["itemID"] = 6219,
["quantity"] = 1
}
},
["spellID"] = 3934,
["title"] = "Flying Tiger Goggles"
}
}
},
{
["from"] = 105,
["id"] = "105-125",
["note"] = "Reserve ten tubes for Standard Scope. Buy Weak Flux from a listed supplier.",
["to"] = 125,
["variants"] = {
{
["count"] = 25,
["materials"] = {
{
2841,
50
},
{
2880,
25
}
},
["outputCount"] = 1,
["outputItemID"] = 4371,
["requiredTools"] = {
{
["itemID"] = 5956,
["quantity"] = 1
},
{
["itemID"] = 6219,
["quantity"] = 1
}
},
["spellID"] = 3938,
["title"] = "Bronze Tube"
}
}
},
{
["from"] = 125,
["id"] = "125-135",
["note"] = "Use ten reserved Bronze Tubes. Heavy Blasting Powder is an optional fallback if Moss Agate is scarce; no fixed fallback count is assumed.",
["to"] = 135,
["variants"] = {
{
["count"] = 10,
["materials"] = {
{
1206,
10
},
{
4371,
10
}
},
["requiredTools"] = {
{
["itemID"] = 5956,
["quantity"] = 1
},
{
["itemID"] = 6219,
["quantity"] = 1
}
},
["spellID"] = 3978,
["title"] = "Standard Scope"
}
}
},
{
["from"] = 135,
["id"] = "135-150",
["note"] = "First craft 30 Heavy Blasting Powder from 30 Heavy Stone, then craft 15 Whirring Bronze Gizmos from 30 Bronze Bars and 15 Wool Cloth. Both preparations are required; save all powder and gizmos for the sheep. The shopping list includes the Heavy Stone.",
["title"] = "Heavy Blasting Powder + Whirring Bronze Gizmo",
["to"] = 150,
["variants"] = {
{
["count"] = 15,
["materials"] = {
{
2592,
15
},
{
2841,
30
}
},
["outputCount"] = 1,
["outputItemID"] = 4375,
["requiredTools"] = {
{
["itemID"] = 5956,
["quantity"] = 1
},
{
["itemID"] = 6219,
["quantity"] = 1
}
},
["spellID"] = 3942,
["title"] = "Whirring Bronze Gizmo"
}
}
}
},
["title"] = "Journeyman",
["to"] = 150,
["training"] = {
["level"] = 10,
["locationIDs"] = {
"nogg",
"franklin-lloyd",
"lilliam-sparkspindle",
"trixie-quikswitch",
"finbus-geargrind"
},
["rank"] = "Journeyman Engineering",
["skill"] = 50
}
},
{
["from"] = 150,
["id"] = "expert",
["steps"] = {
{
["from"] = 150,
["id"] = "150-160",
["note"] = "Reserve all 15 frameworks for Explosive Sheep.",
["to"] = 160,
["variants"] = {
{
["count"] = 15,
["materials"] = {
{
2319,
15
},
{
2592,
15
},
{
2841,
30
}
},
["outputCount"] = 1,
["outputItemID"] = 4382,
["requiredTools"] = {
{
["itemID"] = 5956,
["quantity"] = 1
},
{
["itemID"] = 6219,
["quantity"] = 1
}
},
["spellID"] = 3953,
["title"] = "Bronze Framework"
}
}
},
{
["from"] = 160,
["id"] = "160-175",
["note"] = "Use 30 saved Heavy Blasting Powder, 15 gizmos and 15 frameworks. Beyond the beta cap, Goblin specialization may require five sheep; save them if planning that specialization.",
["to"] = 175,
["variants"] = {
{
["count"] = 15,
["materials"] = {
{
2592,
30
},
{
4375,
15
},
{
4377,
30
},
{
4382,
15
}
},
["requiredTools"] = {
{
["itemID"] = 5956,
["quantity"] = 1
},
{
["itemID"] = 6219,
["quantity"] = 1
}
},
["spellID"] = 3955,
["title"] = "Explosive Sheep"
}
}
},
{
["from"] = 175,
["id"] = "175-194",
["note"] = "Full 1-300 route: make 60 powders from 120 Solid Stone. Reserve 20 for triggers and 40 for Hi-Explosive Bombs. The source also offers a grenade route for the beta cap; this guide budgets the complete powder route.",
["to"] = 194,
["variants"] = {
{
["count"] = 60,
["materials"] = {
{
7912,
120
}
},
["outputCount"] = 1,
["outputItemID"] = 10505,
["requiredTools"] = {
{
["itemID"] = 5956,
["quantity"] = 1
},
{
["itemID"] = 6219,
["quantity"] = 1
}
},
["spellID"] = 12585,
["title"] = "Solid Blasting Powder"
}
}
},
{
["from"] = 194,
["id"] = "194-195",
["note"] = "Keep the Micro-Adjustor. If still below 195, repeat a skill-giving recipe; additional crafts are not included in the estimate.",
["to"] = 195,
["variants"] = {
{
["count"] = 1,
["materials"] = {
{
3859,
4
}
},
["outputCount"] = 1,
["outputItemID"] = 10498,
["requiredTools"] = {
{
["itemID"] = 5956,
["quantity"] = 1
},
{
["itemID"] = 6219,
["quantity"] = 1
}
},
["spellID"] = 12590,
["title"] = "Gyromatic Micro-Adjustor"
}
}
},
{
["from"] = 195,
["id"] = "195-200",
["note"] = "Allow extra Mithril Bars if six tubes do not reach 200.",
["to"] = 200,
["variants"] = {
{
["count"] = 6,
["materials"] = {
{
3860,
18
}
},
["requiredTools"] = {
{
["itemID"] = 5956,
["quantity"] = 1
},
{
["itemID"] = 6219,
["quantity"] = 1
},
{
["itemID"] = 10498,
["quantity"] = 1
}
},
["spellID"] = 12589,
["title"] = "Mithril Tube"
}
}
}
},
["title"] = "Expert",
["to"] = 200,
["training"] = {
["cost"] = "50s",
["level"] = 20,
["locationIDs"] = {
"roxxik",
"springspindle-fizzlegear"
},
["rank"] = "Expert Engineering",
["skill"] = 125
}
},
{
["from"] = 200,
["id"] = "artisan",
["steps"] = {
{
["from"] = 200,
["id"] = "200-215",
["note"] = "Untested Forever beta chapter. Visit Buzzek at 200. Reserve all 20 triggers for the bombs at 238.",
["to"] = 215,
["variants"] = {
{
["count"] = 20,
["materials"] = {
{
3860,
20
},
{
4338,
20
},
{
10505,
20
}
},
["outputCount"] = 1,
["outputItemID"] = 10560,
["requiredTools"] = {
{
["itemID"] = 5956,
["quantity"] = 1
},
{
["itemID"] = 6219,
["quantity"] = 1
},
{
["itemID"] = 10498,
["quantity"] = 1
}
},
["spellID"] = 12591,
["title"] = "Unstable Trigger"
}
}
},
{
["from"] = 215,
["id"] = "215-238",
["note"] = "Untested Forever beta chapter. Keep all 40 casings for Hi-Explosive Bombs; yellow and green crafts may need extra Mithril Bars.",
["to"] = 238,
["variants"] = {
{
["count"] = 40,
["materials"] = {
{
3860,
120
}
},
["outputCount"] = 1,
["outputItemID"] = 10561,
["requiredTools"] = {
{
["itemID"] = 5956,
["quantity"] = 1
},
{
["itemID"] = 6219,
["quantity"] = 1
},
{
["itemID"] = 10498,
["quantity"] = 1
}
},
["spellID"] = 12599,
["title"] = "Mithril Casing"
}
}
},
{
["from"] = 238,
["id"] = "238-250",
["note"] = "Untested Forever beta chapter. Use the saved casings, triggers and 40 solid powders.",
["to"] = 250,
["variants"] = {
{
["count"] = 20,
["materials"] = {
{
10505,
40
},
{
10560,
20
},
{
10561,
40
}
},
["requiredTools"] = {
{
["itemID"] = 5956,
["quantity"] = 1
},
{
["itemID"] = 6219,
["quantity"] = 1
},
{
["itemID"] = 10498,
["quantity"] = 1
}
},
["spellID"] = 12619,
["title"] = "Hi-Explosive Bomb"
}
}
},
{
["from"] = 250,
["id"] = "250-260",
["note"] = "Untested Forever beta chapter. Allow extra Dense Stone for yellow crafts.",
["to"] = 260,
["variants"] = {
{
["count"] = 30,
["materials"] = {
{
12365,
60
}
},
["requiredTools"] = {
{
["itemID"] = 5956,
["quantity"] = 1
},
{
["itemID"] = 6219,
["quantity"] = 1
},
{
["itemID"] = 10498,
["quantity"] = 1
}
},
["spellID"] = 19788,
["title"] = "Dense Blasting Powder"
}
}
},
{
["from"] = 260,
["id"] = "260-285",
["note"] = "Untested Forever beta chapter. Buy Schematic: Thorium Widget from Sovik (Horde) or Gearcutter Cogspinner (Alliance). Limited stock may require waiting.",
["to"] = 285,
["variants"] = {
{
["count"] = 35,
["materials"] = {
{
12359,
105
},
{
14047,
35
}
},
["requiredTools"] = {
{
["itemID"] = 5956,
["quantity"] = 1
},
{
["itemID"] = 6219,
["quantity"] = 1
},
{
["itemID"] = 10498,
["quantity"] = 1
}
},
["spellID"] = 19791,
["title"] = "Thorium Widget"
}
}
},
{
["from"] = 285,
["id"] = "285-300",
["note"] = "Untested Forever beta chapter. Buy Schematic: Thorium Tube from Xizzer Fizzbolt in Everlook. The Forever guide says it binds on pickup: purchase it on the character leveling Engineering.",
["to"] = 300,
["variants"] = {
{
["count"] = 20,
["materials"] = {
{
12359,
120
}
},
["requiredTools"] = {
{
["itemID"] = 5956,
["quantity"] = 1
},
{
["itemID"] = 6219,
["quantity"] = 1
},
{
["itemID"] = 10498,
["quantity"] = 1
}
},
["spellID"] = 19795,
["title"] = "Thorium Tube"
}
}
}
},
["title"] = "Artisan",
["to"] = 300,
["training"] = {
["level"] = 35,
["locationIDs"] = {
"buzzek-bracketswing"
},
["note"] = "Visit Buzzek in Gadgetzan at 200 for the next recipes. The source marks its 200-300 chapter as untested in Forever beta.",
["rank"] = "Artisan Engineering",
["skill"] = 200
}
}
},
["id"] = "forever-engineering-1-300",
["introduction"] = "Engineering 1-300 from the Forever guide. Quantities are estimates; yellow and green recipes may require extra crafts. Keep the components reserved for later steps. This follows the complete powder route, with Silver Contact or Flying Tiger Goggles at 100-105. The source marks 200-300 as untested in the beta; confirm access to Artisan recipes and schematics before buying those materials.",
["locations"] = {
["aedi-thriceforged"] = {
["faction"] = "Neutral",
["mapID"] = 2521,
["name"] = "Aedi Thriceforged",
["x"] = 44.9,
["y"] = 44.3,
["zone"] = Z["ZEPHRAS_ISLE"]
},
["bronk-guzzlegear"] = {
["faction"] = "Alliance",
["mapID"] = 1426,
["name"] = "Bronk Guzzlegear",
["x"] = 50.2,
["y"] = 50.4,
["zone"] = Z["DUN_MOROGH"]
},
["buzzek-bracketswing"] = {
["faction"] = "Neutral",
["mapID"] = 1446,
["name"] = "Buzzek Bracketswing",
["x"] = 52.3,
["y"] = 27.7,
["zone"] = Z["TANARIS"]
},
["finbus-geargrind"] = {
["faction"] = "Alliance",
["mapID"] = 1431,
["name"] = "Finbus Geargrind",
["x"] = 77.4,
["y"] = 48.5,
["zone"] = Z["DUSKWOOD"]
},
["franklin-lloyd"] = {
["faction"] = "Horde",
["mapID"] = 1458,
["name"] = "Franklin Lloyd",
["x"] = 76.3,
["y"] = 73.3,
["zone"] = Z["UNDERCITY"]
},
["gearcutter-cogspinner"] = {
["faction"] = "Alliance",
["mapID"] = 1455,
["name"] = "Gearcutter Cogspinner",
["x"] = 67.6,
["y"] = 43.0,
["zone"] = Z["IRONFORGE"]
},
["graham-van-talen"] = {
["faction"] = "Horde",
["mapID"] = 1458,
["name"] = "Graham Van Talen",
["x"] = 75.3,
["y"] = 72.7,
["zone"] = Z["UNDERCITY"]
},
["jemma-quikswitch"] = {
["faction"] = "Alliance",
["mapID"] = 1455,
["name"] = "Jemma Quikswitch",
["x"] = 67.8,
["y"] = 44.2,
["zone"] = Z["IRONFORGE"]
},
["jenna-lemkenilli"] = {
["faction"] = "Alliance",
["mapID"] = 1439,
["name"] = "Jenna Lemkenilli",
["x"] = 38.3,
["y"] = 41.1,
["zone"] = Z["DARKSHORE"]
},
["lilliam-sparkspindle"] = {
["faction"] = "Alliance",
["mapID"] = 1453,
["name"] = "Lilliam Sparkspindle",
["x"] = 62.2,
["y"] = 30.4,
["zone"] = Z["STORMWIND_CITY"]
},
["mukdrak"] = {
["faction"] = "Horde",
["mapID"] = 1411,
["name"] = "Mukdrak",
["x"] = 52.2,
["y"] = 40.8,
["zone"] = Z["DUROTAR"]
},
["nogg"] = {
["faction"] = "Horde",
["mapID"] = 1454,
["name"] = "Nogg",
["x"] = 75.8,
["y"] = 25.4,
["zone"] = Z["ORGRIMMAR"]
},
["roxxik"] = {
["faction"] = "Horde",
["mapID"] = 1454,
["name"] = "Roxxik",
["x"] = 76.0,
["y"] = 25.1,
["zone"] = Z["ORGRIMMAR"]
},
["sovik"] = {
["faction"] = "Horde",
["mapID"] = 1454,
["name"] = "Sovik",
["x"] = 75.6,
["y"] = 25.2,
["zone"] = Z["ORGRIMMAR"]
},
["springspindle-fizzlegear"] = {
["faction"] = "Alliance",
["mapID"] = 1455,
["name"] = "Springspindle Fizzlegear",
["x"] = 68.5,
["y"] = 43.5,
["zone"] = Z["IRONFORGE"]
},
["sprite-jumpsprocket"] = {
["faction"] = "Alliance",
["mapID"] = 1453,
["name"] = "Sprite Jumpsprocket",
["x"] = 61.9,
["y"] = 30.7,
["zone"] = Z["STORMWIND_CITY"]
},
["strange-hermit"] = {
["faction"] = "Neutral",
["mapID"] = 2521,
["name"] = "Strange Hermit",
["x"] = 54.0,
["y"] = 38.9,
["zone"] = Z["ZEPHRAS_ISLE"]
},
["thrawn-boltar"] = {
["faction"] = "Alliance",
["mapID"] = 1426,
["name"] = "Thrawn Boltar",
["x"] = 45.4,
["y"] = 51.6,
["zone"] = Z["DUN_MOROGH"]
},
["thund"] = {
["faction"] = "Horde",
["mapID"] = 1454,
["name"] = "Thund",
["x"] = 75.8,
["y"] = 24.4,
["zone"] = Z["ORGRIMMAR"]
},
["trixie-quikswitch"] = {
["faction"] = "Alliance",
["mapID"] = 1455,
["name"] = "Trixie Quikswitch",
["x"] = 67.6,
["y"] = 43.1,
["zone"] = Z["IRONFORGE"]
},
["twizwick-sprocketgrind"] = {
["faction"] = "Neutral",
["mapID"] = 1412,
["name"] = "Twizwick Sprocketgrind",
["x"] = 58.7,
["y"] = 39.5,
["zone"] = Z["MULGORE"]
},
["xizzer-fizzbolt"] = {
["faction"] = "Neutral",
["mapID"] = 1452,
["name"] = "Xizzer Fizzbolt",
["x"] = 60.8,
["y"] = 38.6,
["zone"] = Z["WINTERSPRING"]
}
},
["materialNames"] = {
[10498] = "Gyromatic Micro-Adjustor",
[10505] = "Solid Blasting Powder",
[10560] = "Unstable Trigger",
[10561] = "Mithril Casing",
[1206] = "Moss Agate",
[12359] = "Thorium Bar",
[12365] = "Dense Stone",
[14047] = "Runecloth",
[2318] = "Light Leather",
[2319] = "Medium Leather",
[2589] = "Linen Cloth",
[2592] = "Wool Cloth",
[2835] = "Rough Stone",
[2836] = "Coarse Stone",
[2838] = "Heavy Stone",
[2840] = "Copper Bar",
[2841] = "Bronze Bar",
[2842] = "Silver Bar",
[2880] = "Weak Flux",
[3859] = "Steel Bar",
[3860] = "Mithril Bar",
[4338] = "Mageweave Cloth",
[4357] = "Rough Blasting Powder",
[4359] = "Handful of Copper Bolts",
[4364] = "Coarse Blasting Powder",
[4371] = "Bronze Tube",
[4375] = "Whirring Bronze Gizmo",
[4377] = "Heavy Blasting Powder",
[4382] = "Bronze Framework",
[5956] = "Blacksmith Hammer",
[6219] = "Arclight Spanner",
[7912] = "Solid Stone",
[818] = "Tigerseye"
},
["materialSources"] = {
[10498] = {
["kind"] = "craft",
["note"] = "Keep the components crafted in 194-195 for later steps.",
["spellID"] = 12590,
["stepID"] = "194-195"
},
[10505] = {
["kind"] = "craft",
["note"] = "Keep the components crafted in 175-194 for later steps.",
["spellID"] = 12585,
["stepID"] = "175-194"
},
[10560] = {
["kind"] = "craft",
["note"] = "Keep the components crafted in 200-215 for later steps.",
["spellID"] = 12591,
["stepID"] = "200-215"
},
[10561] = {
["kind"] = "craft",
["note"] = "Keep the components crafted in 215-238 for later steps.",
["spellID"] = 12599,
["stepID"] = "215-238"
},
[1206] = {
["kind"] = "auction",
["note"] = "Obtain Moss Agate through gathering, trade or the Auction House."
},
[12359] = {
["kind"] = "auction",
["note"] = "Obtain Thorium Bar through gathering, trade or the Auction House."
},
[12365] = {
["kind"] = "auction",
["note"] = "Obtain Dense Stone through gathering, trade or the Auction House."
},
[14047] = {
["kind"] = "auction",
["note"] = "Obtain Runecloth through gathering, trade or the Auction House."
},
[2318] = {
["kind"] = "auction",
["note"] = "Obtain Light Leather through gathering, trade or the Auction House."
},
[2319] = {
["kind"] = "auction",
["note"] = "Obtain Medium Leather through gathering, trade or the Auction House."
},
[2589] = {
["kind"] = "auction",
["note"] = "Obtain Linen Cloth through gathering, trade or the Auction House."
},
[2592] = {
["kind"] = "auction",
["note"] = "Obtain Wool Cloth through gathering, trade or the Auction House."
},
[2835] = {
["kind"] = "auction",
["note"] = "Obtain Rough Stone through gathering, trade or the Auction House."
},
[2836] = {
["kind"] = "auction",
["note"] = "Obtain Coarse Stone through gathering, trade or the Auction House."
},
[2838] = {
["kind"] = "auction",
["note"] = "Obtain Heavy Stone with Mining or buy it from other players or the Auction House."
},
[2840] = {
["kind"] = "auction",
["note"] = "Obtain Copper Bar through gathering, trade or the Auction House."
},
[2841] = {
["kind"] = "auction",
["note"] = "Obtain Bronze Bar through gathering, trade or the Auction House."
},
[2842] = {
["kind"] = "auction",
["note"] = "Obtain Silver Bar through gathering, trade or the Auction House."
},
[2880] = {
["kind"] = "supply"
},
[3859] = {
["kind"] = "auction",
["note"] = "Obtain Steel Bar through gathering, trade or the Auction House."
},
[3860] = {
["kind"] = "auction",
["note"] = "Obtain Mithril Bar through gathering, trade or the Auction House."
},
[4338] = {
["kind"] = "auction",
["note"] = "Obtain Mageweave Cloth through gathering, trade or the Auction House."
},
[4357] = {
["kind"] = "craft",
["note"] = "Keep the components crafted in 1-30 for later steps.",
["spellID"] = 3918,
["stepID"] = "1-30"
},
[4359] = {
["kind"] = "craft",
["note"] = "Keep the components crafted in 30-50 for later steps.",
["spellID"] = 3922,
["stepID"] = "30-50"
},
[4364] = {
["kind"] = "craft",
["note"] = "Keep the components crafted in 75-90 for later steps.",
["spellID"] = 3929,
["stepID"] = "75-90"
},
[4371] = {
["kind"] = "craft",
["note"] = "Keep the components crafted in 105-125 for later steps.",
["spellID"] = 3938,
["stepID"] = "105-125"
},
[4375] = {
["kind"] = "craft",
["note"] = "Keep the components crafted in 135-150 for later steps.",
["spellID"] = 3942,
["stepID"] = "135-150"
},
[4377] = {
["ingredients"] = {
{
2838,
1
}
},
["kind"] = "craft",
["note"] = "At 135-150, craft 30 Heavy Blasting Powder before the gizmos. Reserve all 30 for Explosive Sheep.",
["outputCount"] = 1,
["spellID"] = 3945,
["stepID"] = "135-150"
},
[4382] = {
["kind"] = "craft",
["note"] = "Keep the components crafted in 150-160 for later steps.",
["spellID"] = 3953,
["stepID"] = "150-160"
},
[5956] = {
["kind"] = "supply"
},
[6219] = {
["kind"] = "craft",
["note"] = "Keep the components crafted in 50-51 for later steps.",
["spellID"] = 7430,
["stepID"] = "50-51"
},
[7912] = {
["kind"] = "auction",
["note"] = "Obtain Solid Stone through gathering, trade or the Auction House."
},
[818] = {
["kind"] = "auction",
["note"] = "Obtain Tigerseye through gathering, trade or the Auction House."
}
},
["maxSkill"] = 300,
["minSkill"] = 1,
["setupItems"] = {

},
["shoppingRequirements"] = {

},
["source"] = "https://www.wow-professions.com/forever/engineering-leveling-guide",
["sourceDate"] = "2026-10-25",
["sourceHash"] = "8e5e22d17dbab1c4f427b1d33c8f7b4acd214fb42be87326096c88d733834d10",
["supplies"] = {
{
["faction"] = "Alliance",
["id"] = "gearcutter-cogspinner",
["items"] = {
[2880] = true,
[4357] = true,
[4364] = true,
[5956] = true
},
["mapID"] = 1455,
["name"] = "Gearcutter Cogspinner",
["x"] = 67.6,
["y"] = 43.0,
["zone"] = Z["IRONFORGE"]
},
{
["faction"] = "Horde",
["id"] = "sovik",
["items"] = {
[2880] = true,
[4357] = true,
[4364] = true,
[4371] = true,
[4382] = true,
[5956] = true
},
["mapID"] = 1454,
["name"] = "Sovik",
["x"] = 75.6,
["y"] = 25.2,
["zone"] = Z["ORGRIMMAR"]
},
{
["faction"] = "Alliance",
["id"] = "thrawn-boltar",
["items"] = {
[2880] = true,
[5956] = true
},
["mapID"] = 1426,
["name"] = "Thrawn Boltar",
["x"] = 45.4,
["y"] = 51.6,
["zone"] = Z["DUN_MOROGH"]
},
{
["faction"] = "Neutral",
["id"] = "xizzer-fizzbolt",
["items"] = {
[2880] = true,
[4357] = true,
[4364] = true,
[4371] = true,
[4382] = true,
[5956] = true
},
["mapID"] = 1452,
["name"] = "Xizzer Fizzbolt",
["x"] = 60.8,
["y"] = 38.6,
["zone"] = Z["WINTERSPRING"]
}
},
["title"] = "Engineering Guide",
["tools"] = {
{
["itemID"] = 5956,
["quantity"] = 1
}
}
}
