local semount = AceLibrary("SpecialEvents-Mount-2.0")
local pont, pofft, ont, offt, ons, offs, offh, onh = 0, 0, 0, 0, 0, 0, 0, 0

local last_auto_hit = 0
local castblock
if not(abar) then abar={} end

function Abar_loaded()
	SlashCmdList["ATKBAR"] = Abar_chat;
	SLASH_ATKBAR1 = "/abar";
	SLASH_ATKBAR2 = "/atkbar";
	if abar.range == nil then
		abar.range = true
	end
	if abar.h2h == nil then
		abar.h2h = true
	end
	if abar.timer == nil then
		abar.timer = true
	end
	Abar_Mhr:SetPoint("LEFT",Abar_Frame,"TOPLEFT",6,-13)
	Abar_Oh:SetPoint("LEFT",Abar_Frame,"TOPLEFT",6,-35)
	Abar_MhrText:SetJustifyH("Left")
	Abar_OhText:SetJustifyH("Left")
end

function Abar_chat(msg)
	msg = strlower(msg)
	if msg == "fix" then
		Abar_reset()
	elseif msg == "lock" then
		Abar_Frame:Hide()
	elseif msg == "unlock" then
		Abar_Frame:Show()
	else
		DEFAULT_CHAT_FRAME:AddMessage('fix: 计时重置')
		DEFAULT_CHAT_FRAME:AddMessage('lock: 锁定');
		DEFAULT_CHAT_FRAME:AddMessage('unlock: 解锁');
	end
end

function Abar_selfhit()
	ons, offs = UnitAttackSpeed("player");
	hd, ld, ohd,old = UnitDamage("player")
	hd, ld = hd - math.mod(hd, 1),ld - math.mod(ld, 1)
	if old then
		ohd,old = ohd - math.mod(ohd, 1),old - math.mod(old, 1)
	end	
	if offs then
		ont, offt = GetTime(), GetTime()
		if ((math.abs((ont - pont) - ons) <= math.abs((offt - pofft) - offs))and not(onh <= offs/ons)) or offh >= ons/offs then
			if pofft == 0 then pofft = offt end
			pont = ont
			tons = ons
			offh = 0
			onh = onh + 1
			ons = ons - math.mod(ons, 0.01)
			Abar_Mhrs(tons, "主手 "..ons.."s", 0, 0, 1)
		else
			pofft = offt
			offh = offh + 1
			onh = 0
			ohd, old = ohd-math.mod(ohd, 1),old-math.mod(old, 1)
			offs = offs - math.mod(offs, 0.01)
			Abar_Ohs(offs, "副手 "..offs.."s", 0, 0, 1)
		end
	else
		ont = GetTime()
		tons = ons
		ons = ons - math.mod(ons, 0.01)
		Abar_Mhrs(tons, "主手 "..ons.."s", 0, 0, 1)
	end
end

function Abar_reset()
	pont, pofft, ont, offt = 0, 0, 0, 0
end

local eventtexts = {
	"击中", "致命一击",
}
		
function Abar_event(event)
	if event=="CHAT_MSG_COMBAT_SELF_HITS" and abar.h2h == true then
		for _, eventtext in eventtexts do
			if strfind(arg1, eventtext) then
				Abar_selfhit()
			end
		end
	end
	if event=="CHAT_MSG_COMBAT_SELF_MISSES" then Abar_selfhit() end
	if event=="PLAYER_LEAVE_COMBAT" then Abar_reset() end
	if event == "CHAT_MSG_SPELL_SELF_DAMAGE" then Abar_spellhit(arg1) end
	if event == "VARIABLES_LOADED" then Abar_loaded() end
	if event == "SPELLCAST_INTERRUPTED" then Abar_Mhr:Hide() end
	if event == "SPELLCAST_STOP" then castblock = nil end
end

local combatSpells = {
	["英勇打击"] = 1,
	["顺劈斩"] = 1,
	["猛击"] = 1,
	["猛禽一击"] = 1,
	["槌击"] = 1,
}

local combatStrings = {
	SPELLLOGSELFOTHER,			-- 你的%s击中%s造成%d点伤害。
	SPELLLOGCRITSELFOTHER,		-- 你的%s对%s造成%d的致命一击伤害。
	SPELLDODGEDSELFOTHER,		-- 你的%s被%s躲闪过去了。
	SPELLPARRIEDSELFOTHER,		-- 你的%s被%s招架了。
	SPELLMISSSELFOTHER,			-- 你的%s没有击中%s。
	SPELLBLOCKEDSELFOTHER,		-- 你的%s被%s格挡了。
	SPELLDEFLECTEDSELFOTHER,	-- 你的%s被%s偏斜了。
	SPELLEVADEDSELFOTHER,		-- 你的%s被%s闪避过去了。
	SPELLIMMUNESELFOTHER,		-- 你的%s施放失败。%s对此免疫。
	SPELLLOGABSORBSELFOTHER,	-- 你的%s被%s吸收了。
	SPELLREFLECTSELFOTHER,		-- 你的%s被%s反弹回来。
	SPELLRESISTSELFOTHER,		-- 你的%s被%s抵抗了。
	SPELLLOGCRITSELFSELF,		-- 你的%s致命一击对你造成%d点伤害。
	IMMUNESPELLSELFOTHER,		-- %s对你的%s免疫。
}
for index in combatStrings do
	for _, pattern in {"%%s", "%%d"} do
		combatStrings[index] = gsub(combatStrings[index], pattern, "(.*)")
	end
end

function Abar_spellhit(arg1)
	for _, str in combatStrings do
		local _, _, spell = strfind(arg1, str)
		local rs = UnitRangedDamage("player")
		if spell == "自动射击" and abar.range == true then
			trs = rs
			rs = rs - math.mod(rs, 0.01)
			Abar_Mhrs(trs - 0.65, "自动射击"..(rs - 0.65).."s", 0, 1, 0)
		elseif spell and combatSpells[spell] and abar.h2h==true then
			Abar_selfhit()
		end
	end
end

function abar_spelldir(spellname)
	local mount = semount:PlayerOnMount()

	if abar.range and not mount and not castblock then
		local sparse
		if spellname then
			_, _, sparse = string.find (spellname, "(.+)%(")
		end
		if sparse then 
			spellname = sparse
		end
		
		local rs = UnitRangedDamage("player")

		if spellname == "瞄准射击" then
			-- 来自于 Aviana/YaHT 的计时
			trs=3
			for i=1,32 do
				if UnitBuff("player",i) == "Interface\\Icons\\Ability_Warrior_InnerRage" then
					trs = trs/1.3
				end
				if UnitBuff("player",i) == "Interface\\Icons\\Ability_Hunter_RunningShot" then
					trs = trs/1.4
				end
				if UnitBuff("player",i) == "Interface\\Icons\\Racial_Troll_Berserk" then
					berserkValue=0
					if((UnitHealth("player")/UnitHealthMax("player")) >= 0.40) then
						berserkValue = (1.30 - (UnitHealth("player")/UnitHealthMax("player")))/3
					else
						berserkValue = 0.3
					end
					trs = trs / (1 + berserkValue)
				end
				if UnitBuff("player",i) == "Interface\\Icons\\Inv_Trinket_Naxxramas04" then
					trs = trs/1.2
				end
				if UnitDebuff("player",i) == "Interface\\Icons\\Spell_Shadow_CurseOfTounges" then
					trs = trs/0.5
				end
			end			
			rs = 3
			castblock = true
			if trs < 2.99 and trs > 3.01 then 
				rs = trs-math.mod(trs,0.01) 
			end
			Abar_Mhrs(trs + 0.2,"瞄准射击["..(rs).."s]", 1, .1, .1)
		elseif spellname == "多重射击" then
			trs = 0.5
			rs = 0.5
			Abar_Mhrs(0.5,"多重射击".." "..(rs).."s",1,.1,.1)			
		end
	end
end

function Abar_Update()
	local ttime = GetTime()
	local left = 0.00
	tSpark = getglobal(this:GetName().. "Spark")
	tText = getglobal(this:GetName().. "Tmr")
	if abar.timer == true then
		left = (this.et - GetTime()) - (math.mod((this.et - GetTime()), .1))	
		tText:SetText(left)
		tText:SetPoint("LEFT", this, "LEFT", 114, 5);
		tText:Show()
	else
		tText:Hide()
	end
	this:SetValue(ttime)
	tSpark:SetPoint("CENTER", this, "LEFT", (ttime - this.st)/(this.et - this.st)*200, 0);	--200为AbarBar的长度
	if ttime>=this.et then 
	this:Hide() 
	tSpark:SetPoint("CENTER", this, "LEFT",195, 0);
	end
end

function Abar_Mhrs(bartime, text, r, g, b)
	Abar_Mhr:Hide()
	Abar_Mhr.txt = text
	local _, _, latencyAb = GetNetStats()
	Abar_Mhr.st = GetTime() - (latencyAb/1000)
	Abar_Mhr.et = GetTime() + bartime
	Abar_Mhr:SetStatusBarColor(1, 0, 0)
	Abar_MhrText:SetText(text)
	Abar_Mhr:SetMinMaxValues(Abar_Mhr.st, Abar_Mhr.et)
	Abar_Mhr:SetValue(Abar_Mhr.st)
	Abar_Mhr:Show()
end

function Abar_Ohs(bartime, text, r, g, b)
	Abar_Oh:Hide()
	Abar_Oh.txt = text
	local _, _, latencyAb = GetNetStats()
	Abar_Oh.st = GetTime() - (latencyAb/1000)
	Abar_Oh.et = GetTime() + bartime
	Abar_Oh:SetStatusBarColor(r, g, b)
	Abar_OhText:SetText(text)
	Abar_Oh:SetMinMaxValues(Abar_Oh.st, Abar_Oh.et)
	Abar_Oh:SetValue(Abar_Oh.st)
	Abar_Oh:Show()
end

--hook:CastSpellByName
preabar_csbn = CastSpellByName
function abar_csbn(pass, onSelf)
	preabar_csbn(pass, onSelf)

	for i=1,120 do
		if IsCurrentAction(i) then
			break
		end
		if i == 120 then return end
	end
	abar_spelldir(pass)
end
CastSpellByName = abar_csbn

--hook:UseAction
preabar_useact = UseAction
function abar_useact(p1, p2, p3)
	preabar_useact(p1, p2, p3)
	if GetActionText(p1) or not IsCurrentAction(p1) then return end

    local a, b = IsUsableAction(p1)
    if a then
    	if UnitCanAttack("player", "target")then
    		if IsActionInRange(p1) == 1 then
				Abar_Tooltip:ClearLines()
				Abar_Tooltip:SetAction(p1)
				local spellname = Abar_TooltipTextLeft1:GetText()
				if spellname then abar_spelldir(spellname) end
			end
    	end
    end
end
UseAction = abar_useact

--hook:CastSpell
preabar_cassple = CastSpell
function abar_casspl(p1, p2)
	preabar_cassple(p1, p2)
	local spell = GetSpellName(p1, p2)
	abar_spelldir(spell)
end
CastSpell = abar_casspl