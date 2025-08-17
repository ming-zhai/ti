
----------------------------------
--      Module Declaration      --
----------------------------------

local module, L = BigWigs:ModuleDeclaration("General Rajaxx", "Ruins of Ahn'Qiraj")
local andorov = AceLibrary("Babble-Boss-2.2")["Lieutenant General Andorov"]


----------------------------
--      Localization      --
----------------------------

L:RegisterTranslations("enUS", function() return {
	--汉显端汉化，wind
	cmd = "Rajaxx",

	wave_cmd = "wave",
	wave_name = "来袭警报",
	wave_desc = "当新一批敌人来袭时发出警报",

	trigger0 = "Remember, Rajaxx, when I said I'd kill you last?",
	trigger1 = "Kill first, ask questions later... Incoming!",
	trigger2 = "?????",  -- There is no callout for wave 2 ><
	trigger3 = "The time of our retribution is at hand! Let darkness reign in the hearts of our enemies!",
	trigger4 = "No longer will we wait behind barred doors and walls of stone! No longer will our vengeance be denied! The dragons themselves will tremble before our wrath!",
	trigger5 = "Fear is for the enemy! Fear and death!",
	trigger6 = "Staghelm will whimper and beg for his life, just as his whelp of a son did! One thousand years of injustice will end this day!",
	trigger7 = "Fandral! Your time has come! Go and hide in the Emerald Dream and pray we never find you!",
	trigger8 = "Impudent fool! I will kill you myself!",
	trigger10 = "I lied...",

	shield_trigger ="gains Shield of Rajaxx",
	shield = "拉贾克斯之盾(免疫魔法)",
	shield_cd = "拉贾克斯之盾CD (免疫魔法)",

	trigger2_2 = "Kill ",

    warn0 = "波数 1/8", -- trigger for starting the event by pulling the first wave instead of talking to andorov
	warn1 = "波数 1/8",
	warn2 = "波数 2/8",
	warn3 = "波数 3/8",
	warn4 = "波数 4/8",
	warn5 = "波数 5/8",
	warn6 = "波数 6/8",
	warn7 = "波数 7/8",
	warn8 = "拉贾克斯将军亲自上阵！",


} end )


L:RegisterTranslations("zhCN", function() return {
	--中文端汉化，wind
	cmd = "Rajaxx",

	wave_cmd = "wave",
	wave_name = "来袭警报",
	wave_desc = "当新一批敌人来袭时发出警报",

	trigger0 = "记住，拉贾克斯，我说过我会最后杀了你的吗？",
	trigger1 = "先杀了他们，再问问题... 攻击！",
	trigger2 = "?????",  -- There is no callout for wave 2 ><
	trigger3 = "我们报仇的时刻到了！让黑暗统治我们敌人的心灵！",
	trigger4 = "我们不再守在铁栅栏和石头墙后面！我们的复仇不再被拒绝！龙族将在我们的愤怒面前颤抖！",
	trigger5 = "恐惧只留给敌人！恐惧和死亡！",
	trigger6 = "斯塔格海姆将哭泣并乞求饶命，就像他的孩子一样！一千年的不公将在今天结束！",
	trigger7 = "范达尔！你的时刻已经到了！去躲在翡翠梦境中，祈祷我们永远找不到你！",
	trigger8 = "傲慢的蠢货！我会亲手杀了你！",
	trigger10 = "我撒谎了...",

	shield_trigger ="获得了拉贾克斯之盾效果",
	shield = "拉贾克斯之盾(免疫魔法)",
	shield_cd = "拉贾克斯之盾CD (免疫魔法)",

	trigger2_2 = "Kill ",

    warn0 = "波数 1/8", -- trigger for starting the event by pulling the first wave instead of talking to andorov
	warn1 = "波数 1/8",
	warn2 = "波数 2/8",
	warn3 = "波数 3/8",
	warn4 = "波数 4/8",
	warn5 = "波数 5/8",
	warn6 = "波数 6/8",
	warn7 = "波数 7/8",
	warn8 = "拉贾克斯将军亲自上阵！",


} end )


L:RegisterTranslations("deDE", function() return {
	wave_name = "Wellen",
	wave_desc = "Warnung vor den ankommenden Gegner Wellen.",

	trigger0 = "Erinnerst du dich daran, Rajaxx, wann ich dir das letzte Mal sagte, ich w\195\188rde dich t\195\182ten?",
	trigger1 = "Hier kommen sie. Bleibt am Leben, Welpen.",
	trigger2 = "?????",  -- There is no callout for wave 2 ><
	trigger3 = "Die Zeit der Vergeltung ist gekommen!",
	trigger4 = "Wir werden nicht l\195\164nger hinter verbarrikadierten Toren und Mauern aus Stein ausharren!",
	trigger5 = "Wir kennen keine Furcht!",
	trigger6 = "Staghelm wird winseln und um sein Leben betteln, genau wie sein r\195\164udiger Sohn!",
	trigger7 = "Fandral! Deine Zeit ist gekommen!",
	trigger8 = "Unversch\195\164mter Narr! Ich werde Euch h\195\182chstpers\195\182nlich t\195\182ten!",

	warn0 = "Welle 1/8", -- trigger for starting the event by pulling the first wave instead of talking to andorov
	warn1 = "Welle 1/8",
	warn2 = "Welle 2/8",
	warn3 = "Welle 3/8",
	warn4 = "Welle 4/8",
	warn5 = "Welle 5/8",
	warn6 = "Welle 6/8",
	warn7 = "Welle 7/8",
	warn8 = "General Rajaxx kommt!",
} end )



---------------------------------
--      	Variables 		   --
---------------------------------

-- module variables
module.revision = 20006 -- To be overridden by the module!
module.enabletrigger = {module.translatedName, andorov} -- string or table {boss, add1, add2}
module.toggleoptions = {--[["wave",]] "bosskill"}


-- locals
local timer = {
	wave = 180,
	yeggethShield = 6,
--yeggethShieldCD = 15,
}
local icon = {
	wave = "Spell_Holy_PrayerOfHealing",
	yeggethShield = "Spell_Holy_SealOfProtection",
}
local syncName = {}

local wave = nil

------------------------------
--      Initialization      --
------------------------------
module:RegisterYellEngage(L["trigger1"])

-- called after module is enabled
function module:OnEnable()
	self:RegisterEvent("CHAT_MSG_SPELL_PERIODIC_CREATURE_BUFFS")
	--self:RegisterEvent("CHAT_MSG_MONSTER_YELL")

	--self.warnsets = {}
	--for i=0,8 do
	--	self.warnsets[L["trigger"..i]] = L["warn"..i]
	--end
	--
	--wave = 0
end

-- called after module is enabled and after each wipe
function module:OnSetup()
end

-- called after boss is engaged
function module:OnEngage()
--wave = 1
end

-- called after boss is disengaged (wipe(retreat) or victory)
function module:OnDisengage()
end


------------------------------
--      Event Handlers	    --
------------------------------

function module:CheckForWipe()
-- ignore wipe check
end

function module:CHAT_MSG_SPELL_PERIODIC_CREATURE_BUFFS(msg)
	if string.find(msg, L["shield_trigger"])then
		--self:CancelDelayedBar(L["shield_cd"])
		--self:RemoveBar(L["shield_cd"])
		self:Bar(L["shield"], timer.yeggethShield, icon.yeggethShield)
		--self:DelayedBar(timer.yeggethShield, L["shield_cd"], timer.yeggethShieldCD-timer.yeggethShield, icon.yeggethShield)
	end
end
