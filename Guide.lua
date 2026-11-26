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
["note"] = "Make 66 powders. Reserve all of them for Rough Copper Bombs.",
["to"] = 30,
["from"] = 1,
["id"] = "1-30",
["variants"] = {
{
["outputItemID"] = 4357,
["requiredTools"] = {

},
["count"] = 66,
["outputCount"] = 1,
["title"] = "Rough Blasting Powder",
["materials"] = {
{
2835,
66
}
},
["spellID"] = 3918
}
}
},
{
["note"] = "Make and save 33 handfuls of bolts for the bombs. Buy a Blacksmith Hammer before crafting.",
["to"] = 50,
["from"] = 30,
["id"] = "30-50",
["variants"] = {
{
["outputItemID"] = 4359,
["requiredTools"] = {
{
["itemID"] = 5956,
["quantity"] = 1
}
},
["count"] = 33,
["outputCount"] = 1,
["title"] = "Handful of Copper Bolts",
["materials"] = {
{
2840,
33
}
},
["spellID"] = 3922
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
["note"] = "Use the saved bolts and powders. Train Journeyman before reaching 75 to keep gaining skill.",
["to"] = 75,
["from"] = 51,
["id"] = "51-75",
["variants"] = {
{
["requiredTools"] = {
{
["itemID"] = 5956,
["quantity"] = 1
}
},
["count"] = 33,
["title"] = "Rough Copper Bomb",
["materials"] = {
{
2589,
33
},
{
2840,
33
},
{
4357,
66
},
{
4359,
33
}
},
["spellID"] = 3923
}
}
},
{
["note"] = "Save all 51 powders for Coarse Dynamite.",
["to"] = 90,
["from"] = 75,
["id"] = "75-90",
["variants"] = {
{
["outputItemID"] = 4364,
["requiredTools"] = {

},
["count"] = 51,
["outputCount"] = 1,
["title"] = "Coarse Blasting Powder",
["materials"] = {
{
2836,
51
}
},
["spellID"] = 3929
}
}
},
{
["note"] = "Use the saved coarse powder. If the green crafts leave you short, use another recipe that still grants skill.",
["to"] = 100,
["from"] = 90,
["id"] = "90-100",
["variants"] = {
{
["requiredTools"] = {

},
["count"] = 17,
["title"] = "Coarse Dynamite",
["materials"] = {
{
2589,
17
},
{
4364,
51
}
},
["spellID"] = 3931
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

},
["spellID"] = 3953,
["title"] = "Bronze Framework"
}
}
},
{
["from"] = 160,
["id"] = "160-175",
["note"] = "Use 30 saved Heavy Blasting Powder, 15 gizmos and 15 frameworks. For Goblin Engineering, keep five Explosive Sheep. Nixx Sprocketspring in Gadgetzan also requires 20 Big Iron Bombs and 20 Solid Dynamite for Show Your Work.",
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
["note"] = "Make 60 powders from 120 Solid Stone. Reserve 20 for Unstable Triggers and 40 for Hi-Explosive Bombs.",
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

},
["spellID"] = 12585,
["title"] = "Solid Blasting Powder"
}
}
},
{
["from"] = 194,
["id"] = "194-195",
["note"] = "Keep the Micro-Adjustor. If you are still below 195, make Iron Grenades or another recipe that can still grant skill. Budget extra materials for those crafts.",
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
["note"] = "Allow extra Mithril Bars if six tubes do not reach 200. For Gnomish Engineering, keep six Mithril Tubes and bring an Accurate Scope and two Advanced Target Dummies to Tinkmaster Overspark in Ironforge (Alliance) or Oglethorpe Obnoticus in Booty Bay (Horde). Both specializations open at level 30 and Engineering 200.",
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
["note"] = "Visit Buzzek at 200. Reserve all 20 triggers for the bombs at 238.",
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
["note"] = "Keep all 40 casings for Hi-Explosive Bombs; yellow and green crafts may need extra Mithril Bars.",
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
["note"] = "Use the saved casings, triggers and 40 solid powders.",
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
}
},
["spellID"] = 12619,
["title"] = "Hi-Explosive Bomb"
}
}
},
{
["note"] = "Set aside 30 Dense Blasting Powders if you plan to make Thorium Grenades. Bring extra Dense Stone if skill gains slow down.",
["to"] = 260,
["from"] = 250,
["id"] = "250-260",
["variants"] = {
{
["requiredTools"] = {

},
["count"] = 44,
["title"] = "Dense Blasting Powder",
["materials"] = {
{
12365,
88
}
},
["spellID"] = 19788,
["outputItemID"] = 15992,
["outputCount"] = 1
}
}
},
{
["note"] = "Choose 20 Thorium Widgets or make 10 widgets first and use them in 10 Thorium Grenade crafts. Sovik and Gearcutter Cogspinner sell both schematics.",
["to"] = 280,
["from"] = 260,
["id"] = "260-280",
["variants"] = {
{
["recipeItemID"] = 16042,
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
["count"] = 20,
["title"] = "Thorium Widget",
["materials"] = {
{
12359,
60
},
{
14047,
20
}
},
["shoppingRequirements"] = {
{
16042,
1
}
},
["spellID"] = 19791
},
{
["spellID"] = 19790,
["title"] = "Thorium Widgets, then Thorium Grenades",
["recipeItemID"] = 16041,
["note"] = "Make 10 Thorium Widgets with 30 Thorium Bars and 10 Runecloth before crafting the grenades. Keep the powders from the previous step.",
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
["shoppingRequirements"] = {
{
16042,
1
},
{
16041,
1
}
},
["count"] = 10,
["materials"] = {
{
12359,
30
},
{
14047,
30
},
{
15992,
30
},
{
15994,
10
}
}
}
}
},
{
["note"] = "Buy the limited-stock schematic from Xizzer Fizzbolt in Everlook on the engineer who will learn it. Thorium Tube turns yellow at 295. Prepare extra bars if you fall short.",
["to"] = 300,
["from"] = 280,
["id"] = "280-300",
["variants"] = {
{
["recipeItemID"] = 16047,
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
["count"] = 21,
["title"] = "Thorium Tube",
["materials"] = {
{
12359,
126
}
},
["shoppingRequirements"] = {
{
16047,
1
}
},
["spellID"] = 19795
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
["note"] = "Visit Buzzek in Gadgetzan at 200 to learn the next recipes. Artisan training also requires character level 35.",
["rank"] = "Artisan Engineering",
["skill"] = 200
}
}
},
["id"] = "forever-engineering-1-300",
["introduction"] = "Engineering 1-300 from the Forever guide. Quantities are estimates; yellow and green recipes may require extra crafts. Keep the components reserved for later steps. Choose Silver Contact or Flying Tiger Goggles at 100-105. Use an anvil for the metalwork and assembled devices that require it.",
["locations"] = {
["aedi-thriceforged"] = {
["faction"] = "Neutral",
["mapID"] = 2521,
["name"] = "Aedi Thriceforged",
["x"] = 44.9,
["y"] = 44.2,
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
["x"] = 61.8,
["y"] = 30.7,
["zone"] = Z["STORMWIND_CITY"]
},
["strange-hermit"] = {
["faction"] = "Neutral",
["mapID"] = 2521,
["name"] = "Strange Hermit",
["x"] = 54.0,
["y"] = 39.0,
["zone"] = Z["ZEPHRAS_ISLE"]
},
["thrawn-boltar"] = {
["faction"] = "Alliance",
["mapID"] = 1426,
["name"] = "Thrawn Boltar",
["x"] = 45.3,
["y"] = 51.5,
["zone"] = Z["DUN_MOROGH"]
},
["thund"] = {
["faction"] = "Horde",
["mapID"] = 1454,
["name"] = "Thund",
["x"] = 75.9,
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
["y"] = 38.5,
["zone"] = Z["WINTERSPRING"]
}
},
["materialNames"] = {
[15992] = "Dense Blasting Powder",
[15994] = "Thorium Widget",
[16041] = "Schematic: Thorium Grenade",
[10498] = "Gyromatic Micro-Adjustor",
[10505] = "Solid Blasting Powder",
[10560] = "Unstable Trigger",
[10561] = "Mithril Casing",
[1206] = "Moss Agate",
[12359] = "Thorium Bar",
[12365] = "Dense Stone",
[14047] = "Runecloth",
[16042] = "Schematic: Thorium Widget",
[16047] = "Schematic: Thorium Tube",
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
[15992] = {
["kind"] = "craft",
["stepID"] = "250-260",
["spellID"] = 19788,
["ingredients"] = {
{
12365,
2
}
},
["outputCount"] = 1
},
[15994] = {
["kind"] = "craft",
["stepID"] = "260-280",
["spellID"] = 19791,
["ingredients"] = {
{
12359,
3
},
{
14047,
1
}
},
["outputCount"] = 1
},
[16041] = {
["kind"] = "supply",
["note"] = "Buy the schematic from Sovik or Gearcutter Cogspinner."
},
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
[16042] = {
["kind"] = "supply"
},
[16047] = {
["kind"] = "supply"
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
["sourceDate"] = "2026-11-20",
["sourceHash"] = "54e68794b85bcbe9ed24afa2aa3991a45ab583ba6c4c922023a371cac964383c",
["stepProgressMigrations"] = {
["260-285"] = {
"260-280"
},
["285-300"] = {
"280-300"
}
},
["supplies"] = {
{
["faction"] = "Alliance",
["id"] = "gearcutter-cogspinner",
["items"] = {
[16041] = true,
[16042] = true,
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
[16041] = true,
[16042] = true,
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
["x"] = 45.3,
["y"] = 51.5,
["zone"] = Z["DUN_MOROGH"]
},
{
["faction"] = "Neutral",
["id"] = "xizzer-fizzbolt",
["items"] = {
[16047] = true,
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
["y"] = 38.5,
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
