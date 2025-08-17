-- bonus names
BONUSSCANNER_NAMES = {	
	STR 		= "力量",
	AGI 		= "敏捷",
	STA 		= "耐力",
	INT 		= "智力",
	SPI 		= "精神",
	ARMOR 		= "护甲",
	
	ARCANERES 	= "奥术抗性",	
	FIRERES 	= "火焰抗性",
	NATURERES 	= "自然抗性",
	FROSTRES 	= "冰霜抗性",
	SHADOWRES 	= "阴影抗性",
	
	FISHING 	= "钓鱼",
	MINING 		= "挖矿",
	HERBALISM 	= "草药",
	SKINNING 	= "剥皮",
	DEFENSE 	= "防御技能",
	
	BLOCK 		= "格挡率",
	BLOCKVALUE = "格挡值",
	DODGE 		= "躲闪",
	PARRY 		= "招架",
	ATTACKPOWER = "攻击强度",
	ATTACKPOWERUNDEAD = "对亡灵攻击强度",
	ATTACKPOWERFERAL = "对野兽攻击强度",
	CRIT 		= "暴击",
	RANGEDATTACKPOWER = "远程攻击强度",
	RANGEDCRIT 	= "远程攻击致命",
	TOHIT 		= "命中率",
	
	DMG 		= "法术伤害",
	DMGUNDEAD	= "对亡灵法术伤害",
	ARCANEDMG 	= "奥术伤害",
	FIREDMG 	= "火焰伤害",
	FROSTDMG 	= "冰霜伤害",
	HOLYDMG 	= "神圣伤害",
	NATUREDMG 	= "自然伤害",
	SHADOWDMG 	= "暗影伤害",
	SPELLCRIT 	= "法术致命",
	SPELLTOHIT 	= "法术命中率",
	SPELLPEN 	= "降低目标抗性",
	HEAL 		= "治疗",
	HOLYCRIT 	= "神圣法术致命",

	HEALTHREG 	= "生命再生",
	MANAREG 	= "法力再生",
	HEALTH 		= "生命值",
	MANA 		= "法力值"
};

-- equip and set bonus prefixes:
BONUSSCANNER_PREFIX_EQUIP = "装备： ";
BONUSSCANNER_PREFIX_SET = "套装：";

-- passive bonus patterns. checked against lines which start with above prefixes
BONUSSCANNER_PATTERNS_PASSIVE = {
	{pattern = "+(%d+) 远程攻击强度。", effect = "RANGEDATTACKPOWER"},
	{pattern = "+(%d+) 攻击强度。", effect = "ATTACKPOWER"},
	{pattern = "使你用盾牌格挡攻击的几率提高(%d+)%%。", effect = "BLOCK" },
	{pattern = "使你的盾牌的格挡值提高(%d+)点。", effect = "BLOCKVALUE"},
	{pattern = "使你躲闪攻击的几率提高(%d+)%%。", effect = "DODGE" },
	{pattern = "使你招架攻击的几率提高(%d+)%%。", effect = "PARRY" },
	{pattern = "使你的法术造成致命一击的几率提高(%d+)%%。", effect = "SPELLCRIT" },
	{pattern = "使你的神圣系法术的致命一击和极效治疗几率提高(%d+)%%。", effect = "HOLYCRIT" },
	{pattern = "使你的神圣法术造成致命一击的几率提高(%d+)%%。", effect = "HOLYCRIT" },
	{pattern = "使你造成致命一击的几率提高(%d+)%%。", effect = "CRIT" },
	{pattern = "使你的远程武器造成致命一击的几率提高(%d+)%%%。", effect = "RANGEDCRIT"},
	{pattern = "提高奥术法术和效果所造成的伤害，最多(%d+)点。", effect = "ARCANEDMG" },
	{pattern = "提高火焰法术和效果所造成的伤害，最多(%d+)点。", effect = "FIREDMG" },
	{pattern = "提高冰霜法术和效果所造成的伤害，最多(%d+)点。", effect = "FROSTDMG" },
	{pattern = "提高神圣法术和效果所造成的伤害，最多(%d+)点。", effect = "HOLYDMG" },
	{pattern = "提高自然法术和效果所造成的伤害，最多(%d+)点。", effect = "NATUREDMG" },
	{pattern = "提高暗影法术和效果所造成的伤害，最多(%d+)点。", effect = "SHADOWDMG" },
    {pattern = "使暗影法术和效果所造成的伤害提高(%d+)点。", effect = "SHADOWDMG" },
	{pattern = "使法术的治疗效果提高最多(%d+)点。", effect = "HEAL" },
	{pattern = "提高法术所造成的治疗效果，最多(%d+)点。", effect = "HEAL" },
	{pattern = "提高所有法术和魔法效果所造成的伤害和治疗效果，最多(%d+)点。", effect = {"HEAL", "DMG"} },
	{pattern = "提高所有法术和效果对亡灵所造成的伤害，最多(%d+)点。", effect = "DMGUNDEAD" },
	{pattern = "与亡灵作战时的攻击强度提高(%d+)%点。", effect = "ATTACKPOWERUNDEAD"},
	{pattern = "每5秒回复(%d+)点生命值。", effect = "HEALTHREG" }, 
	{pattern = "每5秒恢复(%d+)点生命值。", effect = "HEALTHREG" },  -- both versions ('per' and 'every') seem to be used
	{pattern = "每5秒回复(%d+)点法力值。", effect = "MANAREG" },
	{pattern = "每5秒恢复(%d+)点法力值。", effect = "MANAREG" },
	{pattern = "使你击中目标的几率提高(%d+)%%。", effect = "TOHIT" },
	{pattern = "使你的法术击中敌人的几率提高(%d+)%%。", effect = "SPELLTOHIT" },
	{pattern = "使你的法术目标的魔法抗性降低(%d+)点。", effect = "SPELLPEN" },
	{pattern = "防御技能提高(%d+)点。", effect = "DEFENSE"}
};

-- generic patterns have the form "+xx bonus" or "bonus +xx" with an optional % sign after the value.

-- first the generic bonus string is looked up in the following table
BONUSSCANNER_PATTERNS_GENERIC_LOOKUP = {
	["所有属性"] 			= {"STR", "AGI", "STA", "INT", "SPI"},
	["力量"]			= "STR",
	["敏捷"]				= "AGI",
	["耐力"]				= "STA",
	["智力"]			= "INT",
	["精神"] 				= "SPI",
	
	["所有抗性"] 	= { "ARCANERES", "FIRERES", "FROSTRES", "NATURERES", "SHADOWRES"},

	["钓鱼"]				= "FISHING",
	["鱼饵"]		= "FISHING",
	["提高钓鱼"]	= "FISHING",
	["挖矿"]				= "MINING",
	["草药"]			= "HERBALISM",
	["剥皮"]			= "SKINNING",
	["防御"]				= "DEFENSE",
	["防御技能"]	= "DEFENSE",
	
	["攻击强度"] = "ATTACKPOWER",
	["与亡灵作战时的攻击强度"] = "ATTACKPOWERUNDEAD",
	["在猎豹、熊和巨熊形态下的攻击强度"] = "ATTACKPOWERFERAL",
	
	["躲闪"] = "DODGE",
	["格挡"] = "BLOCK",
	["格挡值"] = "BLOCKVALUE",
	["命中"] = "TOHIT",
	["法术命中"] = "SPELLTOHIT",
	["盾牌格挡"] = "BLOCK",
	["远程攻击强度"] = "RANGEDATTACKPOWER",
	["每5秒回复生命"] = "HEALTHREG",
	["治疗法术"] 		= "HEAL",
	["提高治疗"] 	= "HEAL",
	["治疗和法术伤害"] = {"HEAL", "DMG"},
	["伤害和治疗法术"] = {"HEAL", "DMG"},
	["法术伤害和治疗"] = {"HEAL", "DMG"},
	["每5秒恢复法力"] 	= "MANAREG",
	["法力回复"] 			= "MANAREG",
	["法术伤害"] 		= "DMG",
	["致命一击"] 			= "CRIT",
	["致命一击率"] 		= "CRIT",
	["伤害"] 				= "DMG",
	["生命值"]				= "HEALTH",
	["HP"]					= "HEALTH",
	["法力值"]				= "MANA",
	["护甲"]				= "ARMOR",
	["护甲抗性"]	= "ARMOR",
};	

-- next we try to match against one pattern of stage 1 and one pattern of stage 2 and concatenate the effect strings
BONUSSCANNER_PATTERNS_GENERIC_STAGE1 = {
	{pattern = "奥术", 	effect = "ARCANE" },	
	{pattern = "火焰", 	effect = "FIRE" },
	{pattern = "冰霜", 	effect = "FROST" },
	{pattern = "神圣", 	effect = "HOLY" },	
	{pattern = "阴影",	effect = "SHADOW" },
	{pattern = "暗影",	effect = "SHADOW" },
	{pattern = "自然", 	effect = "NATURE" }
}; 	

BONUSSCANNER_PATTERNS_GENERIC_STAGE2 = {
	{pattern = "抗性", 	effect = "RES" },	
	{pattern = "伤害", 	effect = "DMG" },
	{pattern = "效果", 	effect = "DMG" },
}; 	

-- finally if we got no match, we match against some special enchantment patterns.
BONUSSCANNER_PATTERNS_OTHER = {
	{pattern = "每5秒回复(%d+)点法力值。", effect = "MANAREG" },
	
	{pattern = "初级巫师之油", effect = {"DMG", "HEAL"}, value = 8 },
	{pattern = "次级巫师之油 ", effect = {"DMG", "HEAL"}, value = 16 },
	{pattern = "巫师之油", effect = {"DMG", "HEAL"}, value = 24 },
	{pattern = "卓越巫师之油", effect = {"DMG", "HEAL", "SPELLCRIT"}, value = {36, 36, 1} },
	
	{pattern = "初级法力之油", effect = "MANAREG", value = 4 },
	{pattern = "次级法力之油", effect = "MANAREG", value = 8 },
	{pattern = "卓越法力之油", effect = { "MANAREG", "HEAL"}, value = {12, 25} },
	
	{pattern = "渔线", effect = "FISHING", value = 5},  
	
	{ pattern = "Healing %+31 and 5 mana per 5 sec%.", effect = { "MANAREG", "HEAL"}, value = {5, 31} },
	{ pattern = "Stamina %+16 and Armor %+100", effect = { "STA", "ARMOR"}, value = {16, 100} },
	{ pattern = "Attack Power %+26 and %+1%% Critical Strike", effect = { "ATTACKPOWER", "CRIT"}, value = {26, 1} },
	{ pattern = "Spell Damage %+15 and %+1%% Spell Critical Strike", effect = { "DMG", "HEAL", "SPELLCRIT"}, value = {15, 15, 1} },

};
