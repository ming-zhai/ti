-- Version : English
-- Last Update 06/12/05




--Help Terms
BGFLAG_HELP_DISABLE		= "  Disables the display of flag status\n"
BGFLAG_HELP_ENABLE		= "  Enables the display of flag status\n"
BGFLAG_HELP_CLEAR			= "     In case the display is erroneous, clears the text\n"
BGFLAG_HELP_LOCK			= "       Lock the frame from being moved (default)\n"
BGFLAG_HELP_UNLOCK		= "   Allow the frame to be dragged\n"
BGFLAG_HELP_RESET			= "     Move the score back to the original position"

--Messages to Chat Frame
BGFLAG_CHAT_ENABLED		= "BGFlag enabled...";
BGFLAG_CHAT_LOCKED		= "BGFlag frame is locked...";
BGFLAG_CHAT_UNLOCKED		= "BGFlag frame is movable...";
BGFLAG_CHAT_OUTOFRANGE		= " is not in range."

--Flag Statuses
BGFLAG_STATUS_PICKED		= "picked";
BGFLAG_STATUS_DROPPED		= "dropped";
BGFLAG_STATUS_CAPTURED		= "captured";
BGFLAG_STATUS_WIN			= "wins";
BGFLAG_STATUS_RETURNED		= "returned";
BGFLAG_STATUS_FACTION_HORDE	= "Horde";
BGFLAG_STATUS_FACTION_ALLIANCE= "Alliance";
BGFLAG_STATUS_ATBASE		= "At Base";
BGFLAG_STATUS_UNKNOWN		= "Unknown...";

-- Localization text
BINDING_HEADER_BGFLAG                = "BG Flag";
BINDING_NAME_BGFLAG_TARGET_HOSTILE   = "Target the enemy flag carrier";
BINDING_NAME_BGFLAG_TARGET_FRIENDLY  = "Target the friendly flag carrier";

if ( GetLocale() == "zhCN" ) then
	--Help Terms
	BGFLAG_HELP_DISABLE		= "  禁用旗帜标志\n"
	BGFLAG_HELP_ENABLE		= "   启用旗帜标志\n"
	BGFLAG_HELP_CLEAR		= "     如果显示错误，则清除文本\n"
	BGFLAG_HELP_LOCK		= "      锁定BGFlag（默认）\n"
	BGFLAG_HELP_UNLOCK		= "  解锁BGFlag\n"
	BGFLAG_HELP_RESET		= "    还原默认位置"

	--Messages to Chat Frame
	BGFLAG_CHAT_ENABLED		= "BGFlag已启用";
	BGFLAG_CHAT_LOCKED		= "BGFlag已锁定";
	BGFLAG_CHAT_UNLOCKED		= "BGFlag可移动";
	BGFLAG_CHAT_OUTOFRANGE		= " 不在范围内"

	--Name of person who yells in Warsong Gulch
	BGFLAG_HERALD			= "H\195\169raut du Goulet des Warsong";

	--Flag Statuses
	BGFLAG_STATUS_PICKED		= "picked";
	BGFLAG_STATUS_DROPPED		= "dropped";
	BGFLAG_STATUS_CAPTURED		= "a pris";
	BGFLAG_STATUS_WIN		= "captured";
	BGFLAG_STATUS_RETURNED		= "returned";
	BGFLAG_STATUS_FACTION_HORDE	= "部落";
	BGFLAG_STATUS_FACTION_ALLIANCE	= "联盟";
	BGFLAG_STATUS_ATBASE		= "At Base";
	BGFLAG_STATUS_UNKNOWN		= "未知...";

	-- Localization text
	BINDING_HEADER_BGFLAG                = "BG Flag";
	BINDING_NAME_BGFLAG_TARGET_HOSTILE   = "Target the enemy flag carrier";
	BINDING_NAME_BGFLAG_TARGET_FRIENDLY  = "Target the friendly flag carrier";
end