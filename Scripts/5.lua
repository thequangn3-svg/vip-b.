local tbTable = GameMain:GetMod("_ModifierScript");
local tbModifier = tbTable:GetModifier("GOW_Lua_MiniBoss_Shield");
local savelist = savelist or {}


function tbModifier:Enter(modifier, npc)
end

function tbModifier:Step(modifier, npc, dt)
	local npcid = npc.ID
	local cuongdo = savelist["MiniBoss_CuongDo"] or 10
	if savelist[npcid.."exist"] == nil then 
		savelist[npcid.."exist"] = 0
	end
	if savelist[npcid.."jishu"] == nil then
		savelist[npcid.."jishu"] = 0
	end
	local jybuff = npc.PropertyMgr:FindModifier("Modifier_Sys_GodMode")
	if jybuff ~= nil then
		jybuff.Desc = "Trạng thái vô địch, vô pháp thụ thương tổn."
		return false
	end
	savelist[npcid.."exist"] = savelist[npcid.."exist"]-dt
	if savelist[npcid.."exist"] <= 0 then
		savelist[npcid.."exist"] = 5
		local canhgioi = npc.PropertyMgr.Practice.LogicStage		
		local count = 0.01*cuongdo*canhgioi
		npc.LuaHelper:ModifierProperty("NpcFight_ShieldConversionRateAddP",0,count)
		npc.LuaHelper:ModifierProperty("NpcFight_ShieldConversionRate",0, count)
		
		npc.LuaHelper:ModifierProperty("YaoShou_BaseAttack",0,-count)
		npc.LuaHelper:ModifierProperty("NpcFight_FabaoPowerAddP",0,-count)
		npc.LuaHelper:ModifierProperty("NpcFight_SpellPowerAddP",0,-count)
		savelist[npcid.."jishu"] = savelist[npcid.."jishu"]+1
		modifier:UpdateStack(1)
		modifier.Desc = "Theo quá trình chiến đấu diễn ra, "..npc:GetName().." sẽ liên tục đạt được tăng cường hộ thuẫn và giảm đi sức mạnh công kích.\nTại tích lũy đến 20 tầng sẽ đạt được trạng thái vô địch bất khả xâm phạm."
		local duration = canhgioi*(1+cuongdo/5)
		if modifier.Stack >= 20 then
			modifier:UpdateStack(1-modifier.Stack)
			npc:AddModifier("Modifier_Sys_GodMode", 1, false, 1, duration)
		end
	end
end

function tbModifier:UpdateStack(modifier, npc, add)
end

function tbModifier:Leave(modifier, npc)
end

function tbModifier:OnGetSaveData()
	local save = savelist
	return save
end

function tbModifier:OnLoadData(modifier, npc, tbData)
	savelist = tbData or {}
end



























