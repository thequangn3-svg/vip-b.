local tbTable = GameMain:GetMod("_ModifierScript");
local tbModifier = tbTable:GetModifier("GOW_Lua_MiniBoss_SafeGuard");
local savelist = savelist or {}
local FalgList = {
	g_emNpcSpecailFlag.FLAG_NONEED,			
	g_emNpcSpecailFlag.FLAG_GODMODE,		
	g_emNpcSpecailFlag.FLAG_NOFIGHT,		
	g_emNpcSpecailFlag.FLAG_CANNOT_UNEQUPT,	
	g_emNpcSpecailFlag.FLAG_FIGHTHIDE		
	}

function tbModifier:Enter(modifier, npc)
	savelist["flaglist_SafeGuard"] = {}
	for i=1,#FalgList do
		local check = npc:CheckSpecialFlag(FalgList[i])
		savelist["flaglist_SafeGuard"][i] = check
		if check == 0 then
			npc:SetSpecialFlag(FalgList[i],1)
		end
	end
	npc.LockMove = true 
end

function tbModifier:OnGetSaveData()
	local save = savelist
	return save
end

function tbModifier:OnLoadData(modifier, npc, tbData)
	savelist = tbData or {}
end

function tbModifier:Step(modifier, npc, dt)
	local npcid = npc.ID
	if savelist[npcid.."exist"] == nil then 
		savelist[npcid.."exist"] = 0
	end
	savelist[npcid.."exist"] = savelist[npcid.."exist"]-dt
	if savelist[npcid.."exist"] <= 0 then
		savelist[npcid.."exist"] = 3
		npc:PlayAnimation("dazuo", true, 3)
		local check = GameMain:GetMod("GOW_Lua_Boss"):CheckWarProgress()
		if check then
			modifier.Duration = 0.1
		end
	end
end

function tbModifier:UpdateStack(modifier, npc, add)
end

function tbModifier:Leave(modifier, npc)
	for i=1,#FalgList do
		if savelist["flaglist_SafeGuard"][i] ~= nil then
			npc:SetSpecialFlag(FalgList[i],savelist["flaglist_SafeGuard"][i])
		end
	end
	npc.LockMove = false
end













