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

-------------------------------------------------------------------------------
-- Filter flags. Acquire types, and Reputation levels.
-------------------------------------------------------------------------------
local A = constants.ACQUIRE_TYPE_IDS
local F = constants.FILTER_IDS
local Q = constants.ITEM_QUALITIES
local Z = constants.ZONE_NAMES

local FAC = constants.FACTION_IDS
local REP = constants.REP_LEVELS

-- LoadOnAddOn gives profession modules their own namespace, so the core's
-- private helpers are not available here.  Use the current spell API locally.
local function GetSpellName(spellID)
    return _G.C_Spell.GetSpellName(spellID)
end

module.Recipes = {}

--------------------------------------------------------------------------------------------------------------------
-- Initialize!
--------------------------------------------------------------------------------------------------------------------
function module:InitializeRecipes()
    local function AddRecipe(spellID, quality)
        return addon:AddRecipe(module, {
            _acquireTypeData = {},
            _bitflags = {},
            _localizedName = GetSpellName(spellID),
            _qualityID = quality,
            _spellID = spellID,
        })
    end

    local recipe

    -------------------------------------------------------------------------------
    -- Forever
    -------------------------------------------------------------------------------

    recipe = AddRecipe(1302161, Q.COMMON)
        recipe:SetSkillLevels(65, 65, 65, 72, 80)
        recipe:SetRecipeItem(277470, "BIND_ON_PICKUP")
        recipe:SetCraftedItem(277132, "BIND_ON_PICKUP")
        recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
        recipe:AddFilters(F.ALLIANCE, F.HORDE)
        recipe:AddQuest(92911)
        recipe:AddMobDrop(276061)


    -- SAF-T Jumbo Dynamite -- 1266911
    recipe = AddRecipe(1266911, Q.COMMON)
    recipe:SetSkillLevels(150, 150, 150, 160, 170)
    recipe:SetRecipeItem(264208, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(260798, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(1054, 275045)

    -- Shafety Sheep -- 1266913
    recipe = AddRecipe(1266913, Q.COMMON)
    recipe:SetSkillLevels(175, 175, 200, 212, 225)
    recipe:SetRecipeItem(264210, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(260800, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(1094)

    -- EZ-Thro Bronze Mortar -- 1266915
    recipe = AddRecipe(1266915, Q.COMMON)
    recipe:SetSkillLevels(190, 190, 210, 220, 230)
    recipe:SetRecipeItem(264212, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(260802, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(2570)

    -- EZ-Thro Grenade -- 1266916
    recipe = AddRecipe(1266916, Q.COMMON)
    recipe:SetSkillLevels(200, 200, 200, 220, 240)
    recipe:SetRecipeItem(264213, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(260803, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE, F.INSTANCE)
    recipe:AddMobDrop(7030)

    -- SAF-T Bomb -- 1266918
    recipe = AddRecipe(1266918, Q.COMMON)
    recipe:SetSkillLevels(215, 215, 215, 230, 245)
    recipe:SetRecipeItem(264215, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(260805, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(5616)

    -- SAF-T Casing -- 1266917
    recipe = AddRecipe(1266917, Q.COMMON)
    recipe:SetSkillLevels(215, 215, 215, 217, 220)
    recipe:SetRecipeItem(264214, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(260804, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(5839)

    -- EZ-Thro Tru-Trigger -- 1266921
    recipe = AddRecipe(1266921, Q.COMMON)
    recipe:SetSkillLevels(240, 240, 240, 242, 245)
    recipe:SetRecipeItem(264218, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(260808, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(2656)

    -- Tru-Trigger Frag Bomb -- 1266922
    recipe = AddRecipe(1266922, Q.COMMON)
    recipe:SetSkillLevels(240, 240, 240, 260, 280)
    recipe:SetRecipeItem(264219, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(260809, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(5474)

    -- Unsanctified Grenade -- 1317270
    recipe = AddRecipe(1317270, Q.COMMON)
    recipe:SetSkillLevels(260, 260, 280, 290, 300)
    recipe:SetRecipeItem(284870, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(284869, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(2287)

    -- SAF-T Clever Dynamite -- 1266927
    recipe = AddRecipe(1266927, Q.COMMON)
    recipe:SetSkillLevels(275, 275, 275, 285, 295)
    recipe:SetRecipeItem(264224, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(260814, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(7033)

    -- EZ-Thro Shell -- 1266928
    recipe = AddRecipe(1266928, Q.COMMON)
    recipe:SetSkillLevels(285, 285, 285, 287, 290)
    recipe:SetRecipeItem(264225, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(260815, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(7372)

    -- EZ-Thro Thorium Grenade -- 1266929
    recipe = AddRecipe(1266929, Q.COMMON)
    recipe:SetSkillLevels(285, 285, 285, 295, 305)
    recipe:SetRecipeItem(264226, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(260816, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(8527)

    -- EZ-Thro Dark Bomb -- 1266930
    recipe = AddRecipe(1266930, Q.COMMON)
    recipe:SetSkillLevels(300, 300, 320, 330, 340)
    recipe:SetRecipeItem(264227, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(260817, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(8545)

    -- Anarchist's Workbench -- 1263083
    recipe = AddRecipe(1263083, Q.UNCOMMON)
    recipe:SetSkillLevels(300, 300, 300, 300, 300)
    recipe:SetRecipeItem(273117, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(279989, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE, F.INSTANCE)
    recipe:AddMobDrop(11058)

    -- EZ and SAF Field Transporter: Mt. Hyjal -- 1266934
    recipe = AddRecipe(1266934, Q.COMMON)
    recipe:SetSkillLevels(300, 300, 320, 330, 340)
    recipe:SetRecipeItem(264231, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(260821, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(250027)

    -- EZ-Thro Field Transporter: Gadgetzan -- 1266932
    recipe = AddRecipe(1266932, Q.COMMON)
    recipe:SetSkillLevels(300, 300, 320, 330, 340)
    recipe:SetRecipeItem(264229, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(260819, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE, F.INSTANCE)
    recipe:AddMobDrop(10498)

    -- EZ-Thro Mana Bomb -- 1266931
    recipe = AddRecipe(1266931, Q.COMMON)
    recipe:SetSkillLevels(300, 300, 320, 330, 340)
    recipe:SetRecipeItem(264228, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(260818, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(9862)

    -- SAF-T Emergency Ripper: Everlook -- 1266933
    recipe = AddRecipe(1266933, Q.COMMON)
    recipe:SetSkillLevels(300, 300, 320, 330, 340)
    recipe:SetRecipeItem(264230, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(260820, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE, F.INSTANCE)
    recipe:AddMobDrop(10426)

    -- Thorium Shells -- 19800
    recipe = AddRecipe(19800, Q.UNCOMMON)
    recipe:SetSkillLevels(285, 285, 305, 315, 325)
    recipe:SetRecipeItem(16051, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(15997, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddWorldDrop(Z.AHNQIRAJ, Z.BLACKROCK_DEPTHS, Z.BLACKROCK_SPIRE, Z.BLACKWING_LAIR, Z.DEMON_FALL_CANYON, Z.DIRE_MAUL, Z.KARAZHAN_CRYPTS, Z.MARAUDON, Z.MOLTEN_CORE, Z.NAXXRAMAS, Z.RUINS_OF_AHNQIRAJ, Z.SCARLET_ENCLAVE, Z.SCHOLOMANCE, Z.STORM_CLIFFS, Z.STRATHOLME, Z.THE_TAINTED_SCAR, Z.THE_TEMPLE_OF_ATALHAKKAR, Z.ZULGURUB, Z.EASTERN_KINGDOMS, Z.KALIMDOR)

    -- Shredder Autosalvage Unit -- 424641
    recipe = AddRecipe(424641, Q.UNCOMMON)
    recipe:SetSkillLevels(135, 135, 135, 140, 145)
    recipe:SetRecipeItem(210178, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(210147, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(643)

    -- Soul Vessel -- 431362
    recipe = AddRecipe(431362, Q.RARE)
    recipe:SetSkillLevels(205, 205, 205, 210, 215)
    recipe:SetRecipeItem(212230, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(211427, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddVendor(213077, 214070, 214096, 214098, 214099, 214101)

    -- Polished Truesilver Gears -- 435956
    recipe = AddRecipe(435956, Q.RARE)
    recipe:SetSkillLevels(200, 200, 200, 210, 220)
    recipe:SetRecipeItem(215429, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(213383, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddVendor(217689)

    -- High-Yield Radiation Bomb -- 435964
    recipe = AddRecipe(435964, Q.EPIC)
    recipe:SetSkillLevels(225, 225, 225, 230, 235)
    recipe:SetRecipeItem(215431, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(215127, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddVendor(217689)

    -- Ez-Thro Radiation Bomb -- 435966
    recipe = AddRecipe(435966, Q.EPIC)
    recipe:SetSkillLevels(225, 225, 225, 230, 235)
    recipe:SetRecipeItem(215432, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(215168, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddVendor(217689)

    -- Repair Bot -- 1263034
    recipe = AddRecipe(1263034, Q.UNCOMMON)
    recipe:SetSkillLevels(140, 140, 140, 140, 140)
    recipe:SetRecipeItem(273092, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(279949, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(643)

    -- SAF-T Bronze Bomb -- 1266910
    recipe = AddRecipe(1266910, Q.COMMON)
    recipe:SetSkillLevels(145, 145, 145, 170, 195)
    recipe:SetRecipeItem(264207, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(260797, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(4281)

    -- Centaur Banner Deployment Device -- 1286792
    recipe = AddRecipe(1286792, Q.UNCOMMON)
    recipe:SetSkillLevels(190, 190, 190, 197, 205)
    recipe:SetRecipeItem(269901, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(269900, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_TOY")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddRepVendor(FAC.MAGRAM_CLAN_CENTAUR, REP.HONORED, 253139)
    recipe:AddRepVendor(FAC.GELKIS_CLAN_CENTAUR, REP.EXALTED, 253140)
    recipe:AddQuest(1371)

    -- Hoof-Shaped Foot Pedal -- 1286796
    recipe = AddRecipe(1286796, Q.UNCOMMON)
    recipe:SetSkillLevels(140, 140, 150, 155, 160)
    recipe:SetRecipeItem(269903, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(269902, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddRepVendor(FAC.MAGRAM_CLAN_CENTAUR, REP.HONORED, 253139)
    recipe:AddRepVendor(FAC.GELKIS_CLAN_CENTAUR, REP.EXALTED, 253140)
    recipe:AddQuest(1371)

    -- 9-60 Battery Pack -- 1293088
    recipe = AddRecipe(1293088, Q.UNCOMMON)
    recipe:SetSkillLevels(125, 125, 125, 135, 145)
    recipe:SetRecipeItem(274049, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(274048, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(6229)



    -- Copper Tube -- 3924
    recipe = AddRecipe(3924, Q.COMMON)
    recipe:SetSkillLevels(50, 50, 80, 95, 110)
    recipe:SetCraftedItem(4361, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 1702, 2857, 3290, 3412, 3494, 4586, 5174, 5518, 8736, 10993, 11017, 11025, 11026, 11028, 11029, 11031, 11037, 249235, 251684)

    -- Copper Modulator -- 3926
    recipe = AddRecipe(3926, Q.COMMON)
    recipe:SetSkillLevels(65, 65, 95, 110, 125)
    recipe:SetCraftedItem(4363, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 1702, 2857, 3290, 3412, 3494, 4586, 5174, 5518, 8736, 10993, 11017, 11025, 11026, 11028, 11029, 11031, 11037, 249235, 251684)

    -- Crafted Heavy Shot -- 3930
    recipe = AddRecipe(3930, Q.COMMON)
    recipe:SetSkillLevels(75, 75, 85, 90, 95)
    recipe:SetCraftedItem(8068, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 1702, 2857, 3290, 3412, 3494, 4586, 5174, 5518, 8736, 10993, 11017, 11025, 11026, 11028, 11029, 11031, 11037, 249235, 251684)

    -- Crafted Solid Shot -- 3947
    recipe = AddRecipe(3947, Q.COMMON)
    recipe:SetSkillLevels(125, 125, 125, 135, 145)
    recipe:SetCraftedItem(8069, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 3412, 5174, 5518, 8736, 11017, 11029, 11031, 249235)

    -- Hi-Impact Mithril Slugs -- 12596
    recipe = AddRecipe(12596, Q.UNCOMMON)
    recipe:SetSkillLevels(210, 210, 210, 230, 250)
    recipe:SetCraftedItem(10512, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(5174, 8736, 11017, 249235)

    -- Mithril Gyro-Shot -- 12621
    recipe = AddRecipe(12621, Q.UNCOMMON)
    recipe:SetSkillLevels(245, 245, 245, 265, 285)
    recipe:SetCraftedItem(10513, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(8736, 249235)

    -- Salt Shaker -- 19567
    recipe = AddRecipe(19567, Q.COMMON)
    recipe:SetSkillLevels(250, 250, 270, 280, 290)
    recipe:SetCraftedItem(15846, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(8736, 249235)

    -- Reagent Bot -- 1230656
    recipe = AddRecipe(1230656, Q.COMMON)
    recipe:SetSkillLevels(20, 20, 20, 20, 20)
    recipe:SetCraftedItem(279950, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 1702, 2857, 3290, 3412, 3494, 4586, 5174, 5518, 8736, 10993, 11017, 11025, 11026, 11028, 11029, 11031, 11037, 249235, 251684)
    recipe:AddQuest(96058, 97902, 97918, 97930, 97941, 97954, 98285)

    -- Sandpaper -- 1249634
    recipe = AddRecipe(1249634, Q.UNCOMMON)
    recipe:SetSkillLevels(120, 120, 130, 142, 155)
    recipe:SetCraftedItem(249432, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(5174, 8736, 11017, 249235)

    -- SAF-T Tabs -- 1266893
    recipe = AddRecipe(1266893, Q.COMMON)
    recipe:SetSkillLevels(25, 25, 25, 27, 30)
    recipe:SetRecipeItem(264201, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(260784, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddVendor(248200, 256733)
    recipe:AddMerchantFavor(45)

    -- SAF-T Dynamite -- 1266905
    recipe = AddRecipe(1266905, Q.COMMON)
    recipe:SetSkillLevels(25, 25, 25, 30, 35)
    recipe:SetRecipeItem(264202, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(260792, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddVendor(248200, 256733)
    recipe:AddMerchantFavor(45)

    -- SAF-T Copper Bomb -- 1266906
    recipe = AddRecipe(1266906, Q.COMMON)
    recipe:SetSkillLevels(55, 55, 55, 60, 65)
    recipe:SetRecipeItem(264203, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(260793, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddVendor(248200, 256733)
    recipe:AddMerchantFavor(45)

    -- EZ-Thro Wrap -- 1266907
    recipe = AddRecipe(1266907, Q.COMMON)
    recipe:SetSkillLevels(100, 100, 100, 102, 105)
    recipe:SetRecipeItem(264204, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(260794, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddVendor(248200, 256733)
    recipe:AddMerchantFavor(45)

    -- EZ-Thro Copper Bomb XL -- 1266908
    recipe = AddRecipe(1266908, Q.COMMON)
    recipe:SetSkillLevels(130, 130, 130, 155, 180)
    recipe:SetRecipeItem(264205, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(260795, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddVendor(248200, 256733)
    recipe:AddMerchantFavor(45)

    -- No Slip SAF-T Padding -- 1266909
    recipe = AddRecipe(1266909, Q.COMMON)
    recipe:SetSkillLevels(145, 145, 145, 147, 150)
    recipe:SetRecipeItem(264206, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(260796, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddVendor(248200, 256733)
    recipe:AddMerchantFavor(45)

    -- SAF-T Bell -- 1266912
    recipe = AddRecipe(1266912, Q.COMMON)
    recipe:SetSkillLevels(175, 175, 175, 177, 180)
    recipe:SetRecipeItem(264209, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(260799, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddRepVendor(FAC.DUROTAR_SUPPLY_AND_LOGISTICS, REP.FRIENDLY, 248200)
    recipe:AddRepVendor(FAC.AZEROTH_COMMERCE_AUTHORITY, REP.FRIENDLY, 256733)
    recipe:AddMerchantFavor(180)

    -- EZ-Thro Fireproof Fuse -- 1266914
    recipe = AddRecipe(1266914, Q.COMMON)
    recipe:SetSkillLevels(190, 190, 190, 192, 195)
    recipe:SetRecipeItem(264211, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(260801, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddRepVendor(FAC.DUROTAR_SUPPLY_AND_LOGISTICS, REP.FRIENDLY, 248200)
    recipe:AddRepVendor(FAC.AZEROTH_COMMERCE_AUTHORITY, REP.FRIENDLY, 256733)
    recipe:AddMerchantFavor(180)

    -- Emergency Field Cloak -- 1266919
    recipe = AddRecipe(1266919, Q.COMMON)
    recipe:SetSkillLevels(225, 225, 245, 255, 265)
    recipe:SetRecipeItem(264216, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(260806, "BIND_ON_PICKUP")
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddRepVendor(FAC.DUROTAR_SUPPLY_AND_LOGISTICS, REP.HONORED, 248200)
    recipe:AddRepVendor(FAC.AZEROTH_COMMERCE_AUTHORITY, REP.HONORED, 256733)
    recipe:AddMerchantFavor(270)

    -- Compact Critter Carrier -- 1266920
    recipe = AddRecipe(1266920, Q.COMMON)
    recipe:SetSkillLevels(225, 225, 230, 232, 235)
    recipe:SetRecipeItem(264217, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(260807, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddRepVendor(FAC.DUROTAR_SUPPLY_AND_LOGISTICS, REP.HONORED, 248200)
    recipe:AddRepVendor(FAC.AZEROTH_COMMERCE_AUTHORITY, REP.HONORED, 256733)
    recipe:AddMerchantFavor(270)

    -- SAF-T Disposable Parachute -- 1266923
    recipe = AddRecipe(1266923, Q.COMMON)
    recipe:SetSkillLevels(250, 250, 270, 280, 290)
    recipe:SetRecipeItem(264220, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(260810, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_BACK")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddRepVendor(FAC.DUROTAR_SUPPLY_AND_LOGISTICS, REP.HONORED, 248200)
    recipe:AddRepVendor(FAC.AZEROTH_COMMERCE_AUTHORITY, REP.HONORED, 256733)
    recipe:AddMerchantFavor(270)

    -- Gnomish Army Knife -- 1266924
    recipe = AddRecipe(1266924, Q.COMMON)
    recipe:SetSkillLevels(250, 250, 250, 252, 255)
    recipe:SetRecipeItem(264221, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(260811, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddRepVendor(FAC.DUROTAR_SUPPLY_AND_LOGISTICS, REP.HONORED, 248200)
    recipe:AddRepVendor(FAC.AZEROTH_COMMERCE_AUTHORITY, REP.HONORED, 256733)
    recipe:AddMerchantFavor(270)

    -- Loot-A-Rang -- 1266925
    recipe = AddRecipe(1266925, Q.COMMON)
    recipe:SetSkillLevels(275, 275, 275, 277, 280)
    recipe:SetRecipeItem(264222, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(260812, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddRepVendor(FAC.DUROTAR_SUPPLY_AND_LOGISTICS, REP.HONORED, 248200)
    recipe:AddRepVendor(FAC.AZEROTH_COMMERCE_AUTHORITY, REP.HONORED, 256733)
    recipe:AddMerchantFavor(270)

    -- Ultrasafe Rechargeable Battery -- 1266935
    recipe = AddRecipe(1266935, Q.COMMON)
    recipe:SetSkillLevels(300, 300, 320, 330, 340)
    recipe:SetRecipeItem(264232, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(260822, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddRepVendor(FAC.DUROTAR_SUPPLY_AND_LOGISTICS, REP.HONORED, 248200)
    recipe:AddRepVendor(FAC.AZEROTH_COMMERCE_AUTHORITY, REP.HONORED, 256733)
    recipe:AddMerchantFavor(360)

    -- Gnomish Poultryizer -- 1266937
    recipe = AddRecipe(1266937, Q.COMMON)
    recipe:SetSkillLevels(300, 300, 320, 330, 340)
    recipe:SetRecipeItem(264234, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(260824, "BIND_ON_PICKUP")
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddRepVendor(FAC.DUROTAR_SUPPLY_AND_LOGISTICS, REP.HONORED, 248200)
    recipe:AddRepVendor(FAC.AZEROTH_COMMERCE_AUTHORITY, REP.HONORED, 256733)
    recipe:AddMerchantFavor(360)

    -- Ultralight Goblin Glider -- 1266938
    recipe = AddRecipe(1266938, Q.COMMON)
    recipe:SetSkillLevels(300, 300, 320, 330, 340)
    recipe:SetRecipeItem(264235, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(260825, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddRepVendor(FAC.DUROTAR_SUPPLY_AND_LOGISTICS, REP.HONORED, 248200)
    recipe:AddRepVendor(FAC.AZEROTH_COMMERCE_AUTHORITY, REP.HONORED, 256733)
    recipe:AddMerchantFavor(360)

    -- Stealthman 52 -- 1266940
    recipe = AddRecipe(1266940, Q.COMMON)
    recipe:SetSkillLevels(300, 300, 320, 330, 340)
    recipe:SetRecipeItem(264237, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(260827, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddRepVendor(FAC.DUROTAR_SUPPLY_AND_LOGISTICS, REP.HONORED, 248200)
    recipe:AddRepVendor(FAC.AZEROTH_COMMERCE_AUTHORITY, REP.HONORED, 256733)
    recipe:AddMerchantFavor(360)

    -- Whimsical Waistwrap -- 1308178
    recipe = AddRecipe(1308178, Q.UNCOMMON)
    recipe:SetSkillLevels(175, 175, 180, 182, 185)
    recipe:SetRecipeItem(280321, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(280306, "BIND_ON_PICKUP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddRepVendor(FAC.DUROTAR_SUPPLY_AND_LOGISTICS, REP.FRIENDLY, 248200)
    recipe:AddRepVendor(FAC.AZEROTH_COMMERCE_AUTHORITY, REP.FRIENDLY, 256733)
    recipe:AddMerchantFavor(180)

    -- Gizmo Girdle -- 1308179
    recipe = AddRecipe(1308179, Q.UNCOMMON)
    recipe:SetSkillLevels(175, 175, 180, 182, 185)
    recipe:SetRecipeItem(280322, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(280307, "BIND_ON_PICKUP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddRepVendor(FAC.DUROTAR_SUPPLY_AND_LOGISTICS, REP.FRIENDLY, 248200)
    recipe:AddRepVendor(FAC.AZEROTH_COMMERCE_AUTHORITY, REP.FRIENDLY, 256733)
    recipe:AddMerchantFavor(180)

    -- Clanking Cord -- 1308180
    recipe = AddRecipe(1308180, Q.UNCOMMON)
    recipe:SetSkillLevels(175, 175, 180, 182, 185)
    recipe:SetRecipeItem(280323, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(280308, "BIND_ON_PICKUP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddRepVendor(FAC.DUROTAR_SUPPLY_AND_LOGISTICS, REP.FRIENDLY, 248200)
    recipe:AddRepVendor(FAC.AZEROTH_COMMERCE_AUTHORITY, REP.FRIENDLY, 256733)
    recipe:AddMerchantFavor(180)

    -- Floppy Goggles -- 1308183
    recipe = AddRecipe(1308183, Q.UNCOMMON)
    recipe:SetSkillLevels(200, 200, 205, 207, 210)
    recipe:SetRecipeItem(280325, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(280310, "BIND_ON_PICKUP")
    recipe:SetItemFilterType("ENGINEERING_HEAD")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddRepVendor(FAC.DUROTAR_SUPPLY_AND_LOGISTICS, REP.FRIENDLY, 248200)
    recipe:AddRepVendor(FAC.AZEROTH_COMMERCE_AUTHORITY, REP.FRIENDLY, 256733)
    recipe:AddMerchantFavor(180)

    -- Bent Goggles -- 1308184
    recipe = AddRecipe(1308184, Q.UNCOMMON)
    recipe:SetSkillLevels(200, 200, 205, 207, 210)
    recipe:SetRecipeItem(280326, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(280311, "BIND_ON_PICKUP")
    recipe:SetItemFilterType("ENGINEERING_HEAD")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddRepVendor(FAC.DUROTAR_SUPPLY_AND_LOGISTICS, REP.FRIENDLY, 248200)
    recipe:AddRepVendor(FAC.AZEROTH_COMMERCE_AUTHORITY, REP.FRIENDLY, 256733)
    recipe:AddMerchantFavor(180)

    -- Stuckbutton Goggles -- 1308185
    recipe = AddRecipe(1308185, Q.UNCOMMON)
    recipe:SetSkillLevels(200, 200, 205, 207, 210)
    recipe:SetRecipeItem(280327, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(280312, "BIND_ON_PICKUP")
    recipe:SetItemFilterType("ENGINEERING_HEAD")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddRepVendor(FAC.DUROTAR_SUPPLY_AND_LOGISTICS, REP.FRIENDLY, 248200)
    recipe:AddRepVendor(FAC.AZEROTH_COMMERCE_AUTHORITY, REP.FRIENDLY, 256733)
    recipe:AddMerchantFavor(180)

    -- Dented Goggles -- 1308186
    recipe = AddRecipe(1308186, Q.UNCOMMON)
    recipe:SetSkillLevels(200, 200, 205, 207, 210)
    recipe:SetRecipeItem(280328, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(280313, "BIND_ON_PICKUP")
    recipe:SetItemFilterType("ENGINEERING_HEAD")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddRepVendor(FAC.DUROTAR_SUPPLY_AND_LOGISTICS, REP.FRIENDLY, 248200)
    recipe:AddRepVendor(FAC.AZEROTH_COMMERCE_AUTHORITY, REP.FRIENDLY, 256733)
    recipe:AddMerchantFavor(180)

    -- Satchel of Copper Bombs -- 1317958
    recipe = AddRecipe(1317958, Q.UNCOMMON)
    recipe:SetSkillLevels(85, 85, 90, 92, 95)
    recipe:SetRecipeItem(285285, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(285275, "BIND_ON_PICKUP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddVendor(248200, 256733)
    recipe:AddMerchantFavor(45)

    -- Satchel of Bronze Bombs -- 1317959
    recipe = AddRecipe(1317959, Q.UNCOMMON)
    recipe:SetSkillLevels(165, 165, 170, 172, 175)
    recipe:SetRecipeItem(285286, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(285276, "BIND_ON_PICKUP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddRepVendor(FAC.DUROTAR_SUPPLY_AND_LOGISTICS, REP.FRIENDLY, 248200)
    recipe:AddRepVendor(FAC.AZEROTH_COMMERCE_AUTHORITY, REP.FRIENDLY, 256733)
    recipe:AddMerchantFavor(180)

    -- Satchel of Iron Bombs -- 1317960
    recipe = AddRecipe(1317960, Q.UNCOMMON)
    recipe:SetSkillLevels(230, 230, 235, 237, 240)
    recipe:SetRecipeItem(285287, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(285277, "BIND_ON_PICKUP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddRepVendor(FAC.DUROTAR_SUPPLY_AND_LOGISTICS, REP.HONORED, 248200)
    recipe:AddRepVendor(FAC.AZEROTH_COMMERCE_AUTHORITY, REP.HONORED, 256733)
    recipe:AddMerchantFavor(270)

    -- Satchel of Dark Iron Bombs -- 1317961
    recipe = AddRecipe(1317961, Q.UNCOMMON)
    recipe:SetSkillLevels(285, 285, 290, 292, 295)
    recipe:SetRecipeItem(285288, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(285278, "BIND_ON_PICKUP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddRepVendor(FAC.DUROTAR_SUPPLY_AND_LOGISTICS, REP.HONORED, 248200)
    recipe:AddRepVendor(FAC.AZEROTH_COMMERCE_AUTHORITY, REP.HONORED, 256733)
    recipe:AddMerchantFavor(270)

    -- SAF-T Tube -- 1266926
    recipe = AddRecipe(1266926, Q.COMMON)
    recipe:SetSkillLevels(275, 275, 275, 277, 280)
    recipe:SetRecipeItem(264223)
    recipe:SetCraftedItem(260813)
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(7037)

    -- Dimensional Transporter - Mt. Hyjal -- 1266936
    recipe = AddRecipe(1266936, Q.UNCOMMON)
    recipe:SetSkillLevels(300, 300, 320, 330, 340)
    recipe:SetRecipeItem(264233, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(260823, "BIND_ON_USE")
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE)
    recipe:AddQuest(91564)


    -- ----------------------------------------------------------------------------
    -- Classic.
    -- ----------------------------------------------------------------------------
    -- Rough Blasting Powder -- 3918
    recipe = AddRecipe(3918, Q.COMMON)
    recipe:SetSkillLevels(1, 1, 20, 30, 40)
    recipe:SetCraftedItem(4357, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddCustom("DEFAULT_RECIPE")

    -- Rough Dynamite -- 3919
    recipe = AddRecipe(3919, Q.COMMON)
    recipe:SetSkillLevels(1, 1, 30, 45, 60)
    recipe:SetCraftedItem(4358, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddCustom("DEFAULT_RECIPE")

    -- Crafted Light Shot -- 3920
    recipe = AddRecipe(3920, Q.COMMON)
    recipe:SetSkillLevels(1, 1, 30, 45, 60)
    recipe:SetCraftedItem(8067, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddCustom("DEFAULT_RECIPE")

    -- Handful of Copper Bolts -- 3922
    recipe = AddRecipe(3922, Q.COMMON)
    recipe:SetSkillLevels(30, 30, 45, 52, 60)
    recipe:SetCraftedItem(4359, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 1702, 2857, 3290, 3412, 3494, 4586, 5174, 5518, 8736, 10993, 11017, 11025, 11026, 11028, 11029, 11031, 11037, 249235, 251684)

    -- Rough Copper Bomb -- 3923
    recipe = AddRecipe(3923, Q.COMMON)
    recipe:SetSkillLevels(30, 30, 60, 75, 90)
    recipe:SetCraftedItem(4360, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 1702, 2857, 3290, 3412, 3494, 4586, 5174, 5518, 8736, 10993, 11017, 11025, 11026, 11028, 11029, 11031, 11037, 249235, 251684)

    -- Rough Boomstick -- 3925
    recipe = AddRecipe(3925, Q.COMMON)
    recipe:SetSkillLevels(50, 50, 80, 95, 110)
    recipe:SetCraftedItem(4362, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_GUN")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 1702, 2857, 3290, 3412, 3494, 4586, 5174, 5518, 8736, 10993, 11017, 11025, 11026, 11028, 11029, 11031, 11037, 249235, 251684)

    -- Mechanical Squirrel Box -- 3928
    recipe = AddRecipe(3928, Q.UNCOMMON)
    recipe:SetSkillLevels(75, 75, 105, 120, 135)
    recipe:SetRecipeItem(4408, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(4401, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_PET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddWorldDrop(Z.GNOMEREGAN, Z.RAGEFIRE_CHASM, Z.RUINS_OF_LORDAERON, Z.SHADOWFANG_KEEP, Z.THE_DEADMINES, Z.THE_HALL_OF_THANES, Z.WAILING_CAVERNS, Z.EASTERN_KINGDOMS, Z.KALIMDOR)

    -- Coarse Blasting Powder -- 3929
    recipe = AddRecipe(3929, Q.COMMON)
    recipe:SetSkillLevels(75, 75, 85, 90, 95)
    recipe:SetCraftedItem(4364, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 1702, 2857, 3290, 3412, 3494, 4586, 5174, 5518, 8736, 10993, 11017, 11025, 11026, 11028, 11029, 11031, 11037, 249235, 251684)

    -- Coarse Dynamite -- 3931
    recipe = AddRecipe(3931, Q.COMMON)
    recipe:SetSkillLevels(75, 75, 90, 97, 105)
    recipe:SetCraftedItem(4365, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 1702, 2857, 3290, 3412, 3494, 4586, 5174, 5518, 8736, 10993, 11017, 11025, 11026, 11028, 11029, 11031, 11037, 249235, 251684)

    -- Target Dummy -- 3932
    recipe = AddRecipe(3932, Q.COMMON)
    recipe:SetSkillLevels(85, 85, 115, 130, 145)
    recipe:SetCraftedItem(4366, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 3412, 5174, 5518, 8736, 11017, 11029, 11031, 249235)

    -- Small Seaforium Charge -- 3933
    recipe = AddRecipe(3933, Q.UNCOMMON)
    recipe:SetSkillLevels(100, 100, 130, 145, 160)
    recipe:SetRecipeItem(4409, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(4367, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddWorldDrop(Z.BLACKFATHOM_DEEPS, Z.GNOMEREGAN, Z.RAGEFIRE_CHASM, Z.RAZORFEN_KRAUL, Z.RUINS_OF_LORDAERON, Z.SHADOWFANG_KEEP, Z.THE_DEADMINES, Z.THE_HALL_OF_THANES, Z.THE_STOCKADE, Z.WAILING_CAVERNS, Z.EASTERN_KINGDOMS, Z.KALIMDOR)

    -- Flying Tiger Goggles -- 3934
    recipe = AddRecipe(3934, Q.COMMON)
    recipe:SetSkillLevels(100, 100, 130, 145, 160)
    recipe:SetCraftedItem(4368, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_HEAD")
    recipe:AddFilters(F.ALLIANCE, F.HORDE, F.CASTER, F.HEALER)
    recipe:AddTrainer(1676, 3412, 5174, 5518, 8736, 11017, 11029, 11031, 249235)

    -- Deadly Blunderbuss -- 3936
    recipe = AddRecipe(3936, Q.COMMON)
    recipe:SetSkillLevels(105, 105, 130, 142, 155)
    recipe:SetCraftedItem(4369, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_GUN")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 3412, 5174, 5518, 8736, 11017, 11029, 11031, 249235)

    -- Large Copper Bomb -- 3937
    recipe = AddRecipe(3937, Q.COMMON)
    recipe:SetSkillLevels(105, 105, 105, 130, 155)
    recipe:SetCraftedItem(4370, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 3412, 5174, 5518, 8736, 11017, 11029, 11031, 249235)

    -- Bronze Tube -- 3938
    recipe = AddRecipe(3938, Q.COMMON)
    recipe:SetSkillLevels(105, 105, 105, 130, 155)
    recipe:SetCraftedItem(4371, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 3412, 5174, 5518, 8736, 11017, 11029, 11031, 249235)

    -- Lovingly Crafted Boomstick -- 3939
    recipe = AddRecipe(3939, Q.COMMON)
    recipe:SetRecipeItem(13309, "BIND_ON_PICKUP")
    recipe:SetSkillLevels(120, 120, 145, 157, 170)
    recipe:SetCraftedItem(4372, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_GUN")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddLimitedVendor(2682, 1, 6730, 1)

    -- Shadow Goggles -- 3940
    recipe = AddRecipe(3940, Q.UNCOMMON)
    recipe:SetSkillLevels(120, 120, 145, 157, 170)
    recipe:SetRecipeItem(4410, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(4373, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_HEAD")
    recipe:AddFilters(F.ALLIANCE, F.HORDE, F.CASTER, F.HEALER)
    recipe:AddWorldDrop(Z.BLACKFATHOM_DEEPS, Z.GNOMEREGAN, Z.RAGEFIRE_CHASM, Z.RAZORFEN_KRAUL, Z.RUINS_OF_LORDAERON, Z.SCARLET_MONASTERY, Z.SHADOWFANG_KEEP, Z.THE_DEADMINES, Z.THE_HALL_OF_THANES, Z.THE_STOCKADE, Z.WAILING_CAVERNS, Z.EASTERN_KINGDOMS, Z.KALIMDOR)

    -- Small Bronze Bomb -- 3941
    recipe = AddRecipe(3941, Q.COMMON)
    recipe:SetSkillLevels(120, 120, 120, 145, 170)
    recipe:SetCraftedItem(4374, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 3412, 5174, 5518, 8736, 11017, 11029, 11031, 249235)

    -- Whirring Bronze Gizmo -- 3942
    recipe = AddRecipe(3942, Q.COMMON)
    recipe:SetSkillLevels(125, 125, 125, 150, 175)
    recipe:SetCraftedItem(4375, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 3412, 5174, 5518, 8736, 11017, 11029, 11031, 249235)

    -- Flame Deflector -- 3944
    recipe = AddRecipe(3944, Q.UNCOMMON)
    recipe:AddWorldDrop(Z.GNOMEREGAN)
    recipe:SetSkillLevels(125, 125, 125, 150, 175)
    recipe:SetRecipeItem(4411, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(4376, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(7800)

    -- Heavy Blasting Powder -- 3945
    recipe = AddRecipe(3945, Q.COMMON)
    recipe:SetSkillLevels(125, 125, 125, 135, 145)
    recipe:SetCraftedItem(4377, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 3412, 5174, 5518, 8736, 11017, 11029, 11031, 249235)

    -- Heavy Dynamite -- 3946
    recipe = AddRecipe(3946, Q.COMMON)
    recipe:SetSkillLevels(125, 125, 125, 135, 145)
    recipe:SetCraftedItem(4378, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 3412, 5174, 5518, 8736, 11017, 11029, 11031, 249235)

    -- Silver-plated Shotgun -- 3949
    recipe = AddRecipe(3949, Q.COMMON)
    recipe:SetSkillLevels(130, 130, 155, 167, 180)
    recipe:SetCraftedItem(4379, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_GUN")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 3412, 5174, 5518, 8736, 11017, 11029, 11031, 249235)

    -- Big Bronze Bomb -- 3950
    recipe = AddRecipe(3950, Q.COMMON)
    recipe:SetSkillLevels(140, 140, 140, 165, 190)
    recipe:SetCraftedItem(4380, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 3412, 5174, 5518, 8736, 11017, 11029, 11031, 249235)

    -- Minor Recombobulator -- 3952
    recipe = AddRecipe(3952, Q.COMMON)
    recipe:SetSkillLevels(140, 140, 165, 177, 190)
    recipe:SetRecipeItem(14639, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(4381, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddLimitedVendor(2682, 1, 2683, 1, 216672, 1)
    recipe:AddMobDrop(1032, 271750)

    -- Bronze Framework -- 3953
    recipe = AddRecipe(3953, Q.COMMON)
    recipe:SetSkillLevels(145, 145, 145, 170, 195)
    recipe:SetCraftedItem(4382, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 3412, 5174, 5518, 8736, 11017, 11029, 11031, 249235)

    -- Moonsight Rifle -- 3954
    recipe = AddRecipe(3954, Q.UNCOMMON)
    recipe:SetSkillLevels(145, 145, 170, 182, 195)
    recipe:SetRecipeItem(4412, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(4383, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_GUN")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddWorldDrop(Z.BLACKFATHOM_DEEPS, Z.EXCAVATION_SITE_WETLANDS, Z.GNOMEREGAN, Z.RAZORFEN_DOWNS, Z.RAZORFEN_KRAUL, Z.RUINS_OF_LORDAERON, Z.SCARLET_MONASTERY, Z.SHADOWFANG_KEEP, Z.THE_DEADMINES, Z.THE_STOCKADE, Z.WAILING_CAVERNS, Z.EASTERN_KINGDOMS, Z.KALIMDOR)

    -- Explosive Sheep -- 3955
    recipe = AddRecipe(3955, Q.COMMON)
    recipe:SetSkillLevels(150, 150, 175, 187, 200)
    recipe:SetCraftedItem(4384, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 3412, 5174, 5518, 8736, 11017, 11029, 11031, 249235)

    -- Green Tinted Goggles -- 3956
    recipe = AddRecipe(3956, Q.COMMON)
    recipe:SetSkillLevels(150, 150, 175, 187, 200)
    recipe:SetCraftedItem(4385, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_HEAD")
    recipe:AddFilters(F.ALLIANCE, F.HORDE, F.CASTER, F.HEALER)
    recipe:AddTrainer(1676, 3412, 5174, 5518, 8736, 11017, 11029, 11031, 249235)

    -- Ice Deflector -- 3957
    recipe = AddRecipe(3957, Q.COMMON)
    recipe:SetSkillLevels(155, 155, 175, 185, 195)
    recipe:SetRecipeItem(13308, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(4386, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddVendor(2684, 12246)


    -- Iron Strut -- 3958
    recipe = AddRecipe(3958, Q.COMMON)
    recipe:SetSkillLevels(160, 160, 160, 170, 180)
    recipe:SetCraftedItem(4387, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(5174, 8736, 11017, 249235)

    -- Discombobulator Ray -- 3959
    recipe = AddRecipe(3959, Q.UNCOMMON)
    recipe:AddWorldDrop(Z.GNOMEREGAN)
    recipe:SetSkillLevels(160, 160, 180, 190, 200)
    recipe:SetRecipeItem(4413, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(4388, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE, F.CASTER, F.HEALER)
    recipe:AddMobDrop(7800)

    -- Portable Bronze Mortar -- 3960
    recipe = AddRecipe(3960, Q.UNCOMMON)
    recipe:SetSkillLevels(165, 165, 185, 195, 205)
    recipe:SetRecipeItem(4414, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(4403, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddWorldDrop(Z.BLACKFATHOM_DEEPS, Z.EXCAVATION_SITE_WETLANDS, Z.GNOMEREGAN, Z.RAZORFEN_DOWNS, Z.RAZORFEN_KRAUL, Z.SCARLET_MONASTERY, Z.SHADOWFANG_KEEP, Z.THE_STOCKADE, Z.ULDAMAN, Z.EASTERN_KINGDOMS, Z.KALIMDOR)

    -- Gyrochronatom -- 3961
    recipe = AddRecipe(3961, Q.COMMON)
    recipe:SetSkillLevels(170, 170, 170, 190, 210)
    recipe:SetCraftedItem(4389, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(5174, 8736, 11017, 249235)

    -- Iron Grenade -- 3962
    recipe = AddRecipe(3962, Q.COMMON)
    recipe:SetSkillLevels(175, 175, 175, 195, 215)
    recipe:SetCraftedItem(4390, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(5174, 8736, 11017, 249235)

    -- Compact Harvest Reaper Kit -- 3963
    recipe = AddRecipe(3963, Q.COMMON)
    recipe:SetSkillLevels(175, 175, 175, 195, 215)
    recipe:SetCraftedItem(4391, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(5174, 8736, 11017, 249235)

    -- Advanced Target Dummy -- 3965
    recipe = AddRecipe(3965, Q.COMMON)
    recipe:SetSkillLevels(185, 185, 185, 205, 225)
    recipe:SetCraftedItem(4392, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(5174, 8736, 11017, 249235)

    -- Craftsman's Monocle -- 3966
    recipe = AddRecipe(3966, Q.RARE)
    recipe:SetSkillLevels(185, 185, 205, 215, 225)
    recipe:SetRecipeItem(4415, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(4393, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_HEAD")
    recipe:AddFilters(F.ALLIANCE, F.HORDE, F.CASTER, F.HEALER)
    recipe:AddWorldDrop(Z.ALTERAC_VALLEY, Z.BADLANDS, Z.BLACKFATHOM_DEEPS, Z.DESOLACE, Z.GNOMEREGAN, Z.LOCH_MODAN, Z.RAZORFEN_DOWNS, Z.RAZORFEN_KRAUL, Z.SCARLET_MONASTERY, Z.STRANGLETHORN_VALE)

    -- Big Iron Bomb -- 3967
    recipe = AddRecipe(3967, Q.COMMON)
    recipe:SetSkillLevels(190, 190, 190, 210, 230)
    recipe:SetCraftedItem(4394, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(5174, 8736, 11017, 249235)

    -- Goblin Land Mine -- 3968
    recipe = AddRecipe(3968, Q.UNCOMMON)
    recipe:SetSkillLevels(195, 195, 215, 225, 235)
    recipe:SetRecipeItem(4416, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(4395, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddWorldDrop(Z.BLACKFATHOM_DEEPS, Z.EXCAVATION_SITE_WETLANDS, Z.GNOMEREGAN, Z.MARAUDON, Z.RAZORFEN_DOWNS, Z.RAZORFEN_KRAUL, Z.SCARLET_MONASTERY, Z.THE_STOCKADE, Z.THE_TEMPLE_OF_ATALHAKKAR, Z.ULDAMAN, Z.ZULFARRAK, Z.EASTERN_KINGDOMS, Z.KALIMDOR)

    -- Mechanical Dragonling -- 3969
    recipe = AddRecipe(3969, Q.COMMON)
    recipe:SetSkillLevels(200, 200, 220, 230, 240)
    recipe:SetRecipeItem(13311, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(4396, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddLimitedVendor(2687, 1)
    recipe:AddMobDrop(677)

    -- Gnomish Cloaking Device -- 3971
    recipe = AddRecipe(3971, Q.COMMON)
    recipe:AddWorldDrop(Z.GNOMEREGAN)
    recipe:SetSkillLevels(200, 200, 220, 230, 240)
    recipe:SetRecipeItem(7742, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(4397, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddLimitedVendor(6777, 1)
    recipe:AddMobDrop(7800)

    -- Large Seaforium Charge -- 3972
    recipe = AddRecipe(3972, Q.UNCOMMON)
    recipe:SetSkillLevels(200, 200, 200, 220, 240)
    recipe:SetRecipeItem(4417, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(4398, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddWorldDrop(Z.BLACKFATHOM_DEEPS, Z.EXCAVATION_SITE_WETLANDS, Z.GNOMEREGAN, Z.MARAUDON, Z.RAZORFEN_DOWNS, Z.RAZORFEN_KRAUL, Z.SCARLET_MONASTERY, Z.ULDAMAN, Z.ZULFARRAK, Z.EASTERN_KINGDOMS, Z.KALIMDOR)

    -- Silver Contact -- 3973
    recipe = AddRecipe(3973, Q.COMMON)
    recipe:SetSkillLevels(90, 90, 110, 125, 140)
    recipe:SetCraftedItem(4404, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 3412, 5174, 5518, 8736, 11017, 11029, 11031, 249235)

    -- Crude Scope -- 3977
    recipe = AddRecipe(3977, Q.COMMON)
    recipe:SetSkillLevels(60, 60, 90, 105, 120)
    recipe:SetCraftedItem(4405, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_ITEM_ENHANCEMENT")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 1702, 2857, 3290, 3412, 3494, 4586, 5174, 5518, 8736, 10993, 11017, 11025, 11026, 11028, 11029, 11031, 11037, 249235, 251684)

    -- Standard Scope -- 3978
    recipe = AddRecipe(3978, Q.COMMON)
    recipe:SetSkillLevels(110, 110, 135, 147, 160)
    recipe:SetCraftedItem(4406, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_ITEM_ENHANCEMENT")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 3412, 5174, 5518, 8736, 11017, 11029, 11031, 249235)

    -- Accurate Scope -- 3979
    recipe = AddRecipe(3979, Q.COMMON)
    recipe:SetRecipeItem(13310, "BIND_ON_PICKUP")
    recipe:SetSkillLevels(180, 180, 200, 210, 220)
    recipe:SetCraftedItem(4407, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_ITEM_ENHANCEMENT")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddLimitedVendor(2685, 1, 12246, 1)

    -- Ornate Spyglass -- 6458
    recipe = AddRecipe(6458, Q.COMMON)
    recipe:SetSkillLevels(135, 135, 160, 172, 185)
    recipe:SetCraftedItem(5507, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 3412, 5174, 5518, 8736, 11017, 11029, 11031, 249235)

    -- Arclight Spanner -- 7430
    recipe = AddRecipe(7430, Q.COMMON)
    recipe:SetSkillLevels(50, 50, 70, 80, 90)
    recipe:SetCraftedItem(6219, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MAIN_HAND")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 1702, 2857, 3290, 3412, 3494, 4586, 5174, 5518, 8736, 10993, 11017, 11025, 11026, 11028, 11029, 11031, 11037, 249235, 251684)

    -- Flash Bomb -- 8243
    recipe = AddRecipe(8243, Q.UNCOMMON)
    recipe:AddWorldDrop(Z.GNOMEREGAN)
    recipe:SetSkillLevels(185, 185, 185, 205, 225)
    recipe:SetRecipeItem(6672, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(4852, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddQuest(1559)
    recipe:AddMobDrop(7800)

    -- Clockwork Box -- 8334
    recipe = AddRecipe(8334, Q.COMMON)
    recipe:SetSkillLevels(100, 100, 115, 122, 130)
    recipe:SetCraftedItem(6712, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 3412, 5174, 5518, 8736, 11017, 11029, 11031, 249235)

    -- EZ-Thro Dynamite -- 8339
    recipe = AddRecipe(8339, Q.UNCOMMON)
    recipe:SetSkillLevels(100, 100, 115, 122, 130)
    recipe:SetRecipeItem(6716, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(6714, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddWorldDrop(Z.BLACKFATHOM_DEEPS, Z.GNOMEREGAN, Z.RAGEFIRE_CHASM, Z.RAZORFEN_KRAUL, Z.RUINS_OF_LORDAERON, Z.SCARLET_MONASTERY, Z.SHADOWFANG_KEEP, Z.THE_DEADMINES, Z.THE_HALL_OF_THANES, Z.THE_STOCKADE, Z.WAILING_CAVERNS, Z.EASTERN_KINGDOMS, Z.KALIMDOR)

    -- Goblin Rocket Boots -- 8895
    recipe = AddRecipe(8895, Q.UNCOMMON)
    recipe:AddWorldDrop(Z.GNOMEREGAN)
    recipe:SetRecipeItem(7192, "BIND_ON_EQUIP")
    recipe:SetSkillLevels(130, 130, 245, 255, 265)
    recipe:SetCraftedItem(7189, "BIND_ON_EQUIP")
    recipe:SetSpecialty(20222)
    recipe:SetItemFilterType("ENGINEERING_FEET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(8126, 8738, 260562)
    recipe:AddMobDrop(7800)

    -- Gnomish Universal Remote -- 9269
    recipe = AddRecipe(9269, Q.COMMON)
    recipe:AddWorldDrop(Z.GNOMEREGAN)
    recipe:SetSkillLevels(125, 125, 150, 162, 175)
    recipe:SetRecipeItem(7560, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(7506, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddLimitedVendor(5175, 1, 6730, 1)
    recipe:AddMobDrop(7800)

    -- Aquadynamic Fish Attractor -- 9271
    recipe = AddRecipe(9271, Q.COMMON)
    recipe:SetSkillLevels(150, 150, 150, 160, 170)
    recipe:SetCraftedItem(6533, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 3412, 5174, 5518, 8736, 11017, 11029, 11031, 249235)

    -- Goblin Jumper Cables -- 9273
    recipe = AddRecipe(9273, Q.COMMON)
    recipe:AddWorldDrop(Z.GNOMEREGAN, Z.HILLSBRAD_FOOTHILLS)
    recipe:SetSkillLevels(165, 165, 160, 180, 200)
    recipe:SetRecipeItem(7561, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(7148, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddLimitedVendor(3134, 1, 3537, 1, 4086, 1)
    recipe:AddVendor(12246)
    recipe:AddMobDrop(2371, 7800)

    -- Gold Power Core -- 12584
    recipe = AddRecipe(12584, Q.COMMON)
    recipe:SetSkillLevels(150, 150, 150, 170, 190)
    recipe:SetCraftedItem(10558, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(1676, 3412, 5174, 5518, 8736, 11017, 11029, 11031, 249235)

    -- Solid Blasting Powder -- 12585
    recipe = AddRecipe(12585, Q.COMMON)
    recipe:SetSkillLevels(175, 175, 175, 185, 195)
    recipe:SetCraftedItem(10505, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(5174, 8736, 11017, 249235)

    -- Solid Dynamite -- 12586
    recipe = AddRecipe(12586, Q.COMMON)
    recipe:SetSkillLevels(175, 175, 175, 185, 195)
    recipe:SetCraftedItem(10507, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(5174, 8736, 11017, 249235)

    -- Bright-Eye Goggles -- 12587
    recipe = AddRecipe(12587, Q.UNCOMMON)
    recipe:SetSkillLevels(175, 175, 195, 205, 215)
    recipe:SetRecipeItem(10601, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(10499, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_HEAD")
    recipe:AddFilters(F.ALLIANCE, F.HORDE, F.CASTER, F.HEALER)
    recipe:AddWorldDrop(Z.BLACKFATHOM_DEEPS, Z.EXCAVATION_SITE_WETLANDS, Z.GNOMEREGAN, Z.RAZORFEN_DOWNS, Z.RAZORFEN_KRAUL, Z.SCARLET_MONASTERY, Z.SHADOWFANG_KEEP, Z.THE_DEADMINES, Z.THE_STOCKADE, Z.ULDAMAN, Z.EASTERN_KINGDOMS, Z.KALIMDOR)

    -- Mithril Tube -- 12589
    recipe = AddRecipe(12589, Q.COMMON)
    recipe:SetSkillLevels(195, 195, 195, 215, 235)
    recipe:SetCraftedItem(10559, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(5174, 8736, 11017, 249235)

    -- Gyromatic Micro-Adjustor -- 12590
    recipe = AddRecipe(12590, Q.COMMON)
    recipe:SetSkillLevels(175, 175, 175, 195, 215)
    recipe:SetCraftedItem(10498, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(5174, 8736, 11017, 249235)

    -- Unstable Trigger -- 12591
    recipe = AddRecipe(12591, Q.COMMON)
    recipe:SetSkillLevels(200, 200, 200, 220, 240)
    recipe:SetCraftedItem(10560, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(5174, 8736, 11017, 249235)

    -- Fire Goggles -- 12594
    recipe = AddRecipe(12594, Q.COMMON)
    recipe:SetSkillLevels(205, 205, 225, 235, 245)
    recipe:SetCraftedItem(10500, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_HEAD")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(5174, 8736, 11017, 249235)

    -- Mithril Blunderbuss -- 12595
    recipe = AddRecipe(12595, Q.COMMON)
    recipe:SetSkillLevels(205, 205, 225, 235, 245)
    recipe:SetCraftedItem(10508, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_GUN")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(5174, 8736, 11017, 249235)

    -- Deadly Scope -- 12597
    recipe = AddRecipe(12597, Q.COMMON)
    recipe:SetSkillLevels(210, 210, 230, 240, 250)
    recipe:SetRecipeItem(10602, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(10546, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_ITEM_ENHANCEMENT")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddLimitedVendor(9544, 1)
    recipe:AddVendor(8679)

    -- Mithril Casing -- 12599
    recipe = AddRecipe(12599, Q.COMMON)
    recipe:SetSkillLevels(215, 215, 215, 235, 255)
    recipe:SetCraftedItem(10561, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(5174, 8736, 11017, 249235)

    -- Mithril Frag Bomb -- 12603
    recipe = AddRecipe(12603, Q.COMMON)
    recipe:SetSkillLevels(215, 215, 215, 235, 255)
    recipe:SetCraftedItem(10514, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(5174, 8736, 11017, 249235)

    -- Catseye Ultra Goggles -- 12607
    recipe = AddRecipe(12607, Q.UNCOMMON)
    recipe:SetSkillLevels(220, 220, 240, 250, 260)
    recipe:SetRecipeItem(10603, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(10501, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_HEAD")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddWorldDrop(Z.BLACKROCK_DEPTHS, Z.GNOMEREGAN, Z.MARAUDON, Z.RAZORFEN_DOWNS, Z.RAZORFEN_KRAUL, Z.SCARLET_MONASTERY, Z.THE_TEMPLE_OF_ATALHAKKAR, Z.ULDAMAN, Z.ZULFARRAK, Z.EASTERN_KINGDOMS, Z.KALIMDOR)

    -- Mithril Heavy-bore Rifle -- 12614
    recipe = AddRecipe(12614, Q.UNCOMMON)
    recipe:SetSkillLevels(220, 220, 240, 250, 260)
    recipe:SetRecipeItem(10604, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(10510, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_GUN")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddWorldDrop(Z.BLACKROCK_DEPTHS, Z.GNOMEREGAN, Z.MARAUDON, Z.RAZORFEN_DOWNS, Z.RAZORFEN_KRAUL, Z.SCARLET_MONASTERY, Z.THE_TEMPLE_OF_ATALHAKKAR, Z.ULDAMAN, Z.ZULFARRAK, Z.EASTERN_KINGDOMS, Z.KALIMDOR)

    -- Spellpower Goggles Xtreme -- 12615
    recipe = AddRecipe(12615, Q.RARE)
    recipe:SetRecipeItem(10605, "BIND_ON_EQUIP")
    recipe:SetSkillLevels(225, 225, 245, 255, 265)
    recipe:SetCraftedItem(10502, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_HEAD")
    recipe:AddFilters(F.ALLIANCE, F.HORDE, F.CASTER, F.HEALER, F.MAGE, F.PRIEST, F.WARLOCK)
    recipe:AddWorldDrop(Z.BLACKROCK_DEPTHS, Z.BLACKWING_LAIR, Z.GNOMEREGAN, Z.KARAZHAN_CRYPTS, Z.MARAUDON, Z.RAZORFEN_DOWNS, Z.SCARLET_MONASTERY, Z.STORM_CLIFFS, Z.THE_TAINTED_SCAR, Z.THE_TEMPLE_OF_ATALHAKKAR, Z.ULDAMAN, Z.ZULFARRAK, Z.EASTERN_KINGDOMS, Z.KALIMDOR)

    -- Parachute Cloak -- 12616
    recipe = AddRecipe(12616, Q.UNCOMMON)
    recipe:SetSkillLevels(225, 225, 245, 255, 265)
    recipe:SetRecipeItem(10606, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(10518, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_BACK")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddWorldDrop(Z.BLACKROCK_DEPTHS, Z.GNOMEREGAN, Z.MARAUDON, Z.RAZORFEN_DOWNS, Z.RAZORFEN_KRAUL, Z.SCARLET_MONASTERY, Z.THE_TEMPLE_OF_ATALHAKKAR, Z.ULDAMAN, Z.ZULFARRAK, Z.EASTERN_KINGDOMS, Z.KALIMDOR)

    -- Deepdive Helmet -- 12617
    recipe = AddRecipe(12617, Q.COMMON)
    recipe:SetRecipeItem(10607, "BIND_ON_PICKUP")
    recipe:SetSkillLevels(230, 230, 250, 260, 270)
    recipe:SetCraftedItem(10506, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_HEAD")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddLimitedVendor(8678, 1)

    -- Rose Colored Goggles -- 12618
    recipe = AddRecipe(12618, Q.COMMON)
    recipe:SetSkillLevels(230, 230, 250, 260, 270)
    recipe:SetCraftedItem(10503, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_HEAD")
    recipe:AddFilters(F.ALLIANCE, F.HORDE, F.CASTER, F.HEALER)
    recipe:AddTrainer(8736, 249235)

    -- Hi-Explosive Bomb -- 12619
    recipe = AddRecipe(12619, Q.COMMON)
    recipe:SetSkillLevels(235, 235, 235, 255, 275)
    recipe:SetCraftedItem(10562, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(8736, 249235)

    -- Sniper Scope -- 12620
    recipe = AddRecipe(12620, Q.RARE)
    recipe:SetSkillLevels(240, 240, 260, 270, 280)
    recipe:SetRecipeItem(10608, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(10548, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_ITEM_ENHANCEMENT")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddWorldDrop(Z.BLACKROCK_DEPTHS, Z.BLACKWING_LAIR, Z.DIRE_MAUL, Z.GNOMEREGAN, Z.KARAZHAN_CRYPTS, Z.MARAUDON, Z.STORM_CLIFFS, Z.THE_TAINTED_SCAR, Z.THE_TEMPLE_OF_ATALHAKKAR, Z.ULDAMAN, Z.ZULFARRAK, Z.EASTERN_KINGDOMS, Z.KALIMDOR)

    -- Green Lens -- 12622
    recipe = AddRecipe(12622, Q.COMMON)
    recipe:SetSkillLevels(245, 245, 265, 275, 285)
    recipe:SetCraftedItem(10504, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_HEAD")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(8736, 249235)

    -- Mithril Mechanical Dragonling -- 12624
    recipe = AddRecipe(12624, Q.COMMON)
    recipe:SetSkillLevels(250, 250, 270, 280, 290)
    recipe:SetRecipeItem(10609, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(10576, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddLimitedVendor(2688, 1)
    recipe:AddMobDrop(8504)

    -- Goblin Rocket Fuel Recipe -- 12715
    recipe = AddRecipe(12715, Q.COMMON)
    recipe:SetSkillLevels(205, 205, 205, 205, 205)
    recipe:SetCraftedItem(10644, "BIND_ON_EQUIP")
    recipe:SetSpecialty(20222)
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(8126, 8738, 260562)

    -- Goblin Mortar -- 12716
    recipe = AddRecipe(12716, Q.COMMON)
    recipe:SetSkillLevels(205, 205, 225, 235, 245)
    recipe:SetCraftedItem(10577, "BIND_ON_EQUIP")
    recipe:SetSpecialty(20222)
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(8126, 8738, 260562)

    -- Goblin Mining Helmet -- 12717
    recipe = AddRecipe(12717, Q.UNCOMMON)
    recipe:SetRecipeItem(221336, "BIND_ON_PICKUP")
    recipe:SetSkillLevels(205, 205, 225, 235, 245)
    recipe:SetCraftedItem(10542, "BIND_ON_PICKUP")
    recipe:SetSpecialty(20222)
    recipe:SetItemFilterType("ENGINEERING_HEAD")
    recipe:AddFilters(F.ALLIANCE, F.HORDE, F.HUNTER, F.SHAMAN)
    recipe:AddTrainer(8126, 8738, 260562)
    recipe:AddVendor(222261)

    -- Goblin Construction Helmet -- 12718
    recipe = AddRecipe(12718, Q.COMMON)
    recipe:SetSkillLevels(205, 205, 225, 235, 245)
    recipe:SetCraftedItem(10543, "BIND_ON_PICKUP")
    recipe:SetSpecialty(20222)
    recipe:SetItemFilterType("ENGINEERING_HEAD")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(8126, 8738, 260562)

    -- The Big One -- 12754
    recipe = AddRecipe(12754, Q.COMMON)
    recipe:SetSkillLevels(235, 235, 235, 255, 275)
    recipe:SetCraftedItem(10586, "BIND_ON_EQUIP")
    recipe:SetSpecialty(20222)
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(8126, 8738, 260562)

    -- Goblin Bomb Dispenser -- 12755
    recipe = AddRecipe(12755, Q.COMMON)
    recipe:SetSkillLevels(230, 230, 230, 250, 270)
    recipe:SetCraftedItem(10587, "BIND_ON_PICKUP")
    recipe:SetSpecialty(20222)
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(8126, 8738, 260562)

    -- Goblin Rocket Helmet -- 12758
    recipe = AddRecipe(12758, Q.COMMON)
    recipe:SetSkillLevels(245, 245, 265, 275, 285)
    recipe:SetCraftedItem(10588, "BIND_ON_EQUIP")
    recipe:SetSpecialty(20222)
    recipe:SetItemFilterType("ENGINEERING_HEAD")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(8126, 8738, 260562)

    -- Gnomish Death Ray -- 12759
    recipe = AddRecipe(12759, Q.COMMON)
    recipe:SetSkillLevels(240, 240, 260, 270, 280)
    recipe:SetCraftedItem(10645, "BIND_ON_PICKUP")
    recipe:SetSpecialty(20219)
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(7406, 7944)

    -- Goblin Sapper Charge -- 12760
    recipe = AddRecipe(12760, Q.COMMON)
    recipe:SetSkillLevels(205, 205, 205, 225, 245)
    recipe:SetCraftedItem(10646, "BIND_ON_EQUIP")
    recipe:SetSpecialty(20222)
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(8126, 8738, 260562)

    -- Inlaid Mithril Cylinder Plans -- 12895
    recipe = AddRecipe(12895, Q.COMMON)
    recipe:SetSkillLevels(205, 205, 205, 205, 205)
    recipe:SetCraftedItem(10713, "BIND_ON_EQUIP")
    recipe:SetSpecialty(20219)
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(7406, 7944)

    -- Gnomish Goggles -- 12897
    recipe = AddRecipe(12897, Q.COMMON)
    recipe:SetSkillLevels(210, 210, 230, 240, 250)
    recipe:SetCraftedItem(10545, "BIND_ON_PICKUP")
    recipe:SetSpecialty(20219)
    recipe:SetItemFilterType("ENGINEERING_HEAD")
    recipe:AddFilters(F.ALLIANCE, F.HORDE, F.CASTER, F.HEALER)
    recipe:AddTrainer(7406, 7944)

    -- Gnomish Shrink Ray -- 12899
    recipe = AddRecipe(12899, Q.COMMON)
    recipe:SetSkillLevels(205, 205, 225, 235, 245)
    recipe:SetCraftedItem(10716, "BIND_ON_EQUIP")
    recipe:SetSpecialty(20219)
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(7406, 7944)

    -- Gnomish Net-o-Matic Projector -- 12902
    recipe = AddRecipe(12902, Q.COMMON)
    recipe:SetSkillLevels(210, 210, 230, 240, 250)
    recipe:SetCraftedItem(10720, "BIND_ON_EQUIP")
    recipe:SetSpecialty(20219)
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(7406, 7944)

    -- Gnomish Harm Prevention Belt -- 12903
    recipe = AddRecipe(12903, Q.COMMON)
    recipe:SetSkillLevels(215, 215, 235, 245, 255)
    recipe:SetCraftedItem(10721, "BIND_ON_EQUIP")
    recipe:SetSpecialty(20219)
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(7406, 7944)

    -- Gnomish Rocket Boots -- 12905
    recipe = AddRecipe(12905, Q.COMMON)
    recipe:SetSkillLevels(225, 225, 245, 255, 265)
    recipe:SetCraftedItem(10724, "BIND_ON_EQUIP")
    recipe:SetSpecialty(20219)
    recipe:SetItemFilterType("ENGINEERING_FEET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(7406, 7944)

    -- Gnomish Battle Chicken -- 12906
    recipe = AddRecipe(12906, Q.COMMON)
    recipe:SetSkillLevels(230, 230, 250, 260, 270)
    recipe:SetCraftedItem(10725, "BIND_ON_PICKUP")
    recipe:SetSpecialty(20219)
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(7406, 7944)

    -- Gnomish Mind Control Cap -- 12907
    recipe = AddRecipe(12907, Q.COMMON)
    recipe:SetSkillLevels(235, 235, 255, 265, 275)
    recipe:SetCraftedItem(10726, "BIND_ON_EQUIP")
    recipe:SetSpecialty(20219)
    recipe:SetItemFilterType("ENGINEERING_HEAD")
    recipe:AddFilters(F.ALLIANCE, F.HORDE, F.CASTER, F.HEALER)
    recipe:AddTrainer(7406, 7944)

    -- Goblin Dragon Gun -- 12908
    recipe = AddRecipe(12908, Q.COMMON)
    recipe:SetSkillLevels(240, 240, 260, 270, 280)
    recipe:SetCraftedItem(10727, "BIND_ON_PICKUP")
    recipe:SetSpecialty(20222)
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(8126, 8738, 260562)

    -- The Mortar: Reloaded -- 13240
    recipe = AddRecipe(13240, Q.COMMON)
    recipe:SetCraftedItem(10577, "BIND_ON_EQUIP")
    recipe:SetSkillLevels(205, 205, 205, 205, 205)
    recipe:SetSpecialty(20222)
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)


    -- Mechanical Repair Kit -- 15255
    recipe = AddRecipe(15255, Q.COMMON)
    recipe:SetSkillLevels(200, 200, 200, 220, 240)
    recipe:SetCraftedItem(11590, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(5174, 8736, 11017, 249235)

    -- Pet Bombling -- 15628
    recipe = AddRecipe(15628, Q.UNCOMMON)
    recipe:SetSpecialty(20222)
    recipe:SetSkillLevels(205, 205, 205, 207, 210)
    recipe:SetRecipeItem(11828, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(11825, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_PET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddWorldDrop(Z.GNOMEREGAN)

    -- Lil' Smoky -- 15633
    recipe = AddRecipe(15633, Q.UNCOMMON)
    recipe:SetSpecialty(20219)
    recipe:SetSkillLevels(205, 205, 205, 205, 205)
    recipe:SetRecipeItem(11827, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(11826, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_PET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddWorldDrop(Z.GNOMEREGAN)

    -- Dense Blasting Powder -- 19788
    recipe = AddRecipe(19788, Q.COMMON)
    recipe:SetSkillLevels(250, 250, 250, 255, 260)
    recipe:SetCraftedItem(15992, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(8736, 249235)

    -- Thorium Grenade -- 19790
    recipe = AddRecipe(19790, Q.COMMON)
    recipe:SetRecipeItem(16041, "BIND_ON_EQUIP")
    recipe:SetSkillLevels(260, 260, 280, 290, 300)
    recipe:SetCraftedItem(15993, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddLimitedVendor(3413, 1, 5175, 1)

    -- Thorium Widget -- 19791
    recipe = AddRecipe(19791, Q.COMMON)
    recipe:SetRecipeItem(16042, "BIND_ON_EQUIP")
    recipe:SetSkillLevels(260, 260, 280, 290, 300)
    recipe:SetCraftedItem(15994, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddLimitedVendor(3413, 1, 5175, 1)

    -- Thorium Rifle -- 19792
    recipe = AddRecipe(19792, Q.UNCOMMON)
    recipe:SetRecipeItem(16043, "BIND_ON_EQUIP")
    recipe:SetSkillLevels(260, 260, 280, 290, 300)
    recipe:SetCraftedItem(15995, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_GUN")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddWorldDrop(Z.AHNQIRAJ, Z.BLACKROCK_DEPTHS, Z.BLACKROCK_SPIRE, Z.BLACKWING_LAIR, Z.DIRE_MAUL, Z.KARAZHAN_CRYPTS, Z.MARAUDON, Z.MOLTEN_CORE, Z.RUINS_OF_AHNQIRAJ, Z.SCHOLOMANCE, Z.STORM_CLIFFS, Z.STRATHOLME, Z.THE_TAINTED_SCAR, Z.THE_TEMPLE_OF_ATALHAKKAR, Z.ULDAMAN, Z.ZULFARRAK, Z.ZULGURUB, Z.EASTERN_KINGDOMS, Z.KALIMDOR)

    -- Lifelike Mechanical Toad -- 19793
    recipe = AddRecipe(19793, Q.UNCOMMON)
    recipe:SetSkillLevels(265, 265, 285, 295, 305)
    recipe:SetRecipeItem(16044, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(15996, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_PET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddWorldDrop(Z.BLACKROCK_DEPTHS, Z.BLACKROCK_SPIRE, Z.BLACKWING_LAIR, Z.DIRE_MAUL, Z.KARAZHAN_CRYPTS, Z.MARAUDON, Z.RUINS_OF_AHNQIRAJ, Z.SCHOLOMANCE, Z.STORM_CLIFFS, Z.STRATHOLME, Z.THE_TAINTED_SCAR, Z.ZULFARRAK, Z.ZULGURUB, Z.EASTERN_KINGDOMS, Z.KALIMDOR)

    -- Spellpower Goggles Xtreme Plus -- 19794
    recipe = AddRecipe(19794, Q.UNCOMMON)
    recipe:SetRecipeItem(16045, "BIND_ON_EQUIP")
    recipe:SetSkillLevels(270, 270, 290, 300, 310)
    recipe:SetCraftedItem(15999, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_HEAD")
    recipe:AddFilters(F.ALLIANCE, F.HORDE, F.CASTER, F.HEALER, F.MAGE, F.PRIEST, F.WARLOCK)
    recipe:AddMobDrop(6195)

    -- Thorium Tube -- 19795
    recipe = AddRecipe(19795, Q.COMMON)
    recipe:SetRecipeItem(16047, "BIND_ON_PICKUP")
    recipe:SetSkillLevels(275, 275, 295, 305, 315)
    recipe:SetCraftedItem(16000, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddLimitedVendor(11185, 1)
    recipe:AddVendor(260565)

    -- Dark Iron Rifle -- 19796
    recipe = AddRecipe(19796, Q.UNCOMMON)
    recipe:SetSkillLevels(275, 275, 295, 305, 315)
    recipe:SetRecipeItem(16048, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(16004, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_GUN")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(8897)

    -- Dark Iron Bomb -- 19799
    recipe = AddRecipe(19799, Q.UNCOMMON)
    recipe:SetSkillLevels(285, 285, 305, 315, 325)
    recipe:SetRecipeItem(16049, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(16005, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(8920)

    -- Masterwork Target Dummy -- 19814
    recipe = AddRecipe(19814, Q.COMMON)
    recipe:SetSkillLevels(275, 275, 295, 305, 315)
    recipe:SetRecipeItem(16046, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(16023, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddLimitedVendor(11185, 1)
    recipe:AddVendor(260565)

    -- Delicate Arcanite Converter -- 19815
    recipe = AddRecipe(19815, Q.COMMON)
    recipe:SetSkillLevels(285, 285, 305, 315, 325)
    recipe:SetRecipeItem(16050, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(16006, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddLimitedVendor(11185, 1)

    -- Voice Amplification Modulator -- 19819
    recipe = AddRecipe(19819, Q.UNCOMMON)
    recipe:SetSkillLevels(290, 290, 310, 320, 330)
    recipe:SetRecipeItem(16052, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(16009, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_NECK")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(10426)

    -- Master Engineer's Goggles -- 19825
    recipe = AddRecipe(19825, Q.UNCOMMON)
    recipe:SetRecipeItem(16053, "BIND_ON_EQUIP")
    recipe:SetSkillLevels(290, 290, 310, 320, 330)
    recipe:SetCraftedItem(16008, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_HEAD")
    recipe:AddFilters(F.ALLIANCE, F.HORDE, F.CASTER, F.HEALER)
    recipe:AddMobDrop(8900)

    -- Arcanite Dragonling -- 19830
    recipe = AddRecipe(19830, Q.UNCOMMON)
    recipe:SetSkillLevels(300, 300, 320, 330, 340)
    recipe:SetRecipeItem(16054, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(16022, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(7437)

    -- Arcane Bomb -- 19831
    recipe = AddRecipe(19831, Q.UNCOMMON)
    recipe:SetSkillLevels(300, 300, 320, 330, 340)
    recipe:SetRecipeItem(16055, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(16040, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddWorldDrop(Z.BLACKROCK_DEPTHS, Z.BLACKROCK_SPIRE, Z.BLACKWING_LAIR, Z.DIRE_MAUL, Z.KARAZHAN_CRYPTS, Z.MOLTEN_CORE, Z.RUINS_OF_AHNQIRAJ, Z.SCHOLOMANCE, Z.STORM_CLIFFS, Z.STRATHOLME, Z.THE_TAINTED_SCAR, Z.ZULGURUB, Z.EASTERN_KINGDOMS, Z.KALIMDOR)

    -- Flawless Arcanite Rifle -- 19833
    recipe = AddRecipe(19833, Q.UNCOMMON)
    recipe:SetSkillLevels(300, 300, 320, 330, 340)
    recipe:SetRecipeItem(16056, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(16007, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_GUN")
    recipe:AddFilters(F.ALLIANCE, F.HORDE, F.CASTER, F.HEALER)
    recipe:AddMobDrop(8561)


    -- Field Repair Bot 74A -- 22704
    recipe = AddRecipe(22704, Q.COMMON)
    recipe:SetRecipeItem(18235, "BIND_ON_EQUIP")
    recipe:SetSkillLevels(300, 300, 320, 330, 340)
    recipe:SetCraftedItem(18232, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddCustom("ENG_FLOOR_ITEM_BRD")

    -- Biznicks 247x128 Accurascope -- 22793
    recipe = AddRecipe(22793, Q.RARE)
    recipe:SetSkillLevels(300, 300, 320, 330, 340)
    recipe:SetRecipeItem(18290, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(18283, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_ITEM_ENHANCEMENT")
    recipe:AddFilters(F.ALLIANCE, F.HORDE, F.CASTER)
    recipe:AddWorldDrop(Z.MOLTEN_CORE)

    -- Core Marksman Rifle -- 22795
    recipe = AddRecipe(22795, Q.RARE)
    recipe:SetSkillLevels(300, 300, 320, 330, 340)
    recipe:SetRecipeItem(18292, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(18282, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_GUN")
    recipe:AddFilters(F.ALLIANCE, F.HORDE, F.CASTER, F.HEALER)
    recipe:AddWorldDrop(Z.MOLTEN_CORE, Z.EASTERN_KINGDOMS, Z.KALIMDOR)

    -- Force Reactive Disk -- 22797
    recipe = AddRecipe(22797, Q.RARE)
    recipe:SetSkillLevels(300, 300, 320, 330, 340)
    recipe:SetRecipeItem(18291, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(18168, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_SHIELD")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddWorldDrop(Z.MOLTEN_CORE, Z.EASTERN_KINGDOMS, Z.KALIMDOR)

    -- Red Firework -- 23066
    recipe = AddRecipe(23066, Q.COMMON)
    recipe:SetSkillLevels(150, 150, 150, 162, 175)
    recipe:SetRecipeItem(18647, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(9318, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddLimitedVendor(3413, 1)

    -- Blue Firework -- 23067
    recipe = AddRecipe(23067, Q.COMMON)
    recipe:SetSkillLevels(150, 150, 150, 162, 175)
    recipe:SetRecipeItem(18649, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(9312, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddLimitedVendor(1304, 1, 5175, 1)

    -- Green Firework -- 23068
    recipe = AddRecipe(23068, Q.COMMON)
    recipe:SetSkillLevels(150, 150, 150, 162, 175)
    recipe:SetRecipeItem(18648, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(9313, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddLimitedVendor(2838, 1, 3495, 1)

    -- EZ-Thro Dynamite II -- 23069
    recipe = AddRecipe(23069, Q.COMMON)
    recipe:SetSkillLevels(200, 200, 200, 210, 220)
    recipe:SetRecipeItem(18650, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(18588, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddLimitedVendor(8131, 1)
    recipe:AddVendor(260566)

    -- Dense Dynamite -- 23070
    recipe = AddRecipe(23070, Q.COMMON)
    recipe:SetSkillLevels(250, 250, 250, 260, 270)
    recipe:SetCraftedItem(18641, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(8736, 249235)

    -- Truesilver Transformer -- 23071
    recipe = AddRecipe(23071, Q.COMMON)
    recipe:SetRecipeItem(18651, "BIND_ON_PICKUP")
    recipe:SetSkillLevels(260, 260, 270, 275, 280)
    recipe:SetCraftedItem(18631, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_MATERIALS")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddLimitedVendor(2685, 1)

    -- Gyrofreeze Ice Reflector -- 23077
    recipe = AddRecipe(23077, Q.COMMON)
    recipe:SetSkillLevels(260, 260, 280, 290, 300)
    recipe:SetRecipeItem(18652, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(18634, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddLimitedVendor(11185, 1)

    -- Goblin Jumper Cables XL -- 23078
    recipe = AddRecipe(23078, Q.UNCOMMON)
    recipe:SetSkillLevels(265, 265, 285, 295, 305)
    recipe:SetRecipeItem(18653, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(18587, "BIND_ON_EQUIP")
    recipe:SetSpecialty(20222)
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(9499)

    -- Major Recombobulator -- 23079
    recipe = AddRecipe(23079, Q.UNCOMMON)
    recipe:SetSkillLevels(275, 275, 285, 290, 295)
    recipe:SetRecipeItem(18655, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(18637, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddCustom("DM_TRIBUTE")
    recipe:AddWorldDrop(Z.DIRE_MAUL)

    -- Powerful Seaforium Charge -- 23080
    recipe = AddRecipe(23080, Q.COMMON)
    recipe:SetSkillLevels(275, 275, 275, 285, 295)
    recipe:SetRecipeItem(18656, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(18594, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddLimitedVendor(11185, 1)

    -- Hyper-Radiant Flame Reflector -- 23081
    recipe = AddRecipe(23081, Q.UNCOMMON)
    recipe:SetSkillLevels(290, 290, 310, 320, 330)
    recipe:SetRecipeItem(18657, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(18638, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddCustom("PREREQ")
    recipe:AddMobDrop(10264)

    -- Ultra-Flash Shadow Reflector -- 23082
    recipe = AddRecipe(23082, Q.UNCOMMON)
    recipe:SetSkillLevels(300, 300, 320, 330, 340)
    recipe:SetRecipeItem(18658, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(18639, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_TRINKET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(10426)

    -- Gnomish Alarm-o-Bot -- 23096
    recipe = AddRecipe(23096, Q.UNCOMMON)
    recipe:SetSkillLevels(265, 265, 275, 280, 285)
    recipe:SetRecipeItem(18654, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(18645, "BIND_ON_EQUIP")
    recipe:SetSpecialty(20219)
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(8920)

    -- World Enlarger -- 23129
    recipe = AddRecipe(23129, Q.UNCOMMON)
    recipe:SetSkillLevels(260, 260, 260, 265, 270)
    recipe:SetRecipeItem(18661, "BIND_ON_EQUIP")
    recipe:SetCraftedItem(18660, "BIND_ON_EQUIP")
    recipe:SetSpecialty(20219)
    recipe:SetItemFilterType("ENGINEERING_TOY")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddMobDrop(8920)

    -- Dimensional Ripper - Everlook -- 23486
    recipe = AddRecipe(23486, Q.COMMON)
    recipe:SetSkillLevels(285, 285, 285, 295, 305)
    recipe:SetCraftedItem(18984, "BIND_ON_EQUIP")
    recipe:SetSpecialty(20222)
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(14742)

    -- Ultrasafe Transporter - Gadgetzan -- 23489
    recipe = AddRecipe(23489, Q.COMMON)
    recipe:SetSkillLevels(285, 285, 285, 295, 305)
    recipe:SetCraftedItem(18986, "BIND_ON_EQUIP")
    recipe:SetSpecialty(20219)
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddTrainer(14743)

    -- Snake Burst Firework -- 23507
    recipe = AddRecipe(23507, Q.COMMON)
    recipe:SetSkillLevels(250, 250, 250, 260, 270)
    recipe:SetRecipeItem(19027, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(19026, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddCustom("PREREQ")
    recipe:AddVendor(14637)

    -- Bloodvine Goggles -- 24356
    recipe = AddRecipe(24356, Q.COMMON)
    recipe:SetSkillLevels(300, 300, 320, 330, 340)
    recipe:SetRecipeItem(20000, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(19999, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_HEAD")
    recipe:AddFilters(F.ALLIANCE, F.HORDE, F.CASTER, F.HEALER, F.MAGE, F.PRIEST, F.WARLOCK)
    recipe:AddRepVendor(FAC.ZANDALAR_TRIBE, REP.HONORED, 14921)


    -- Bloodvine Lens -- 24357
    recipe = AddRecipe(24357, Q.COMMON)
    recipe:SetSkillLevels(300, 300, 320, 330, 340)
    recipe:SetRecipeItem(20001, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(19998, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_HEAD")
    recipe:AddFilters(F.ALLIANCE, F.HORDE, F.CASTER, F.HEALER, F.DRUID, F.ROGUE)
    recipe:AddRepVendor(FAC.ZANDALAR_TRIBE, REP.FRIENDLY, 14921)


    -- Tranquil Mechanical Yeti -- 26011
    recipe = AddRecipe(26011, Q.COMMON)
    recipe:SetSkillLevels(320, 320, 320, 330, 340)
    recipe:SetCraftedItem(21277, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_PET")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddQuest(8798)


    -- Small Blue Rocket -- 26416
    recipe = AddRecipe(26416, Q.UNCOMMON)
    recipe:SetSkillLevels(125, 125, 125, 137, 150)
    recipe:SetRecipeItem(21724, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(21558, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddVendor(15909)


    -- Small Green Rocket -- 26417
    recipe = AddRecipe(26417, Q.UNCOMMON)
    recipe:SetSkillLevels(125, 125, 125, 137, 150)
    recipe:SetRecipeItem(21725, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(21559, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddVendor(15909)


    -- Small Red Rocket -- 26418
    recipe = AddRecipe(26418, Q.UNCOMMON)
    recipe:SetSkillLevels(125, 125, 125, 137, 150)
    recipe:SetRecipeItem(21726, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(21557, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddVendor(15909)


    -- Large Blue Rocket -- 26420
    recipe = AddRecipe(26420, Q.UNCOMMON)
    recipe:SetSkillLevels(175, 175, 175, 187, 200)
    recipe:SetRecipeItem(21727, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(21589, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddVendor(15909)


    -- Large Green Rocket -- 26421
    recipe = AddRecipe(26421, Q.UNCOMMON)
    recipe:SetSkillLevels(175, 175, 175, 187, 200)
    recipe:SetRecipeItem(21728, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(21590, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddVendor(15909)


    -- Large Red Rocket -- 26422
    recipe = AddRecipe(26422, Q.UNCOMMON)
    recipe:SetSkillLevels(175, 175, 175, 187, 200)
    recipe:SetRecipeItem(21729, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(21592, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddVendor(15909)


    -- Blue Rocket Cluster -- 26423
    recipe = AddRecipe(26423, Q.UNCOMMON)
    recipe:SetSkillLevels(225, 225, 225, 237, 250)
    recipe:SetRecipeItem(21730, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(21571, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddVendor(15909)


    -- Green Rocket Cluster -- 26424
    recipe = AddRecipe(26424, Q.UNCOMMON)
    recipe:SetSkillLevels(225, 225, 225, 237, 250)
    recipe:SetRecipeItem(21731, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(21574, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddVendor(15909)


    -- Red Rocket Cluster -- 26425
    recipe = AddRecipe(26425, Q.UNCOMMON)
    recipe:SetSkillLevels(225, 225, 225, 237, 250)
    recipe:SetRecipeItem(21732, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(21576, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddVendor(15909)


    -- Large Blue Rocket Cluster -- 26426
    recipe = AddRecipe(26426, Q.UNCOMMON)
    recipe:SetSkillLevels(275, 275, 275, 280, 285)
    recipe:SetRecipeItem(21733, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(21714, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddVendor(15909)


    -- Large Green Rocket Cluster -- 26427
    recipe = AddRecipe(26427, Q.UNCOMMON)
    recipe:SetSkillLevels(275, 275, 275, 280, 285)
    recipe:SetRecipeItem(21734, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(21716, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddVendor(15909)


    -- Large Red Rocket Cluster -- 26428
    recipe = AddRecipe(26428, Q.UNCOMMON)
    recipe:SetSkillLevels(275, 275, 275, 280, 285)
    recipe:SetRecipeItem(21735, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(21718, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddVendor(15909)


    -- Firework Launcher -- 26442
    recipe = AddRecipe(26442, Q.UNCOMMON)
    recipe:SetSkillLevels(225, 225, 245, 255, 265)
    recipe:SetRecipeItem(21738, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(21569, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddQuest(8877)


    -- Cluster Launcher -- 26443
    recipe = AddRecipe(26443, Q.UNCOMMON)
    recipe:SetSkillLevels(275, 275, 295, 305, 315)
    recipe:SetRecipeItem(21737, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(21570, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_CREATED_ITEM")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddQuest(8882)


    -- Steam Tonk Controller -- 28327
    recipe = AddRecipe(28327, Q.COMMON)
    recipe:SetSkillLevels(275, 275, 295, 305, 315)
    recipe:SetRecipeItem(22729, "BIND_ON_PICKUP")
    recipe:SetCraftedItem(22728, "BIND_ON_EQUIP")
    recipe:SetItemFilterType("ENGINEERING_TOY")
    recipe:AddFilters(F.ALLIANCE, F.HORDE)
    recipe:AddWorldEvent("DARKMOON_FAIRE")
    recipe:AddVendor(14828)
    recipe:AddQuest(9249)


	self.InitializeRecipes = nil
end
