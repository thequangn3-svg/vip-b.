local tbTable = GameMain:GetMod("_ModifierScript");
local tbModifier = tbTable:GetModifier("GOW_Modifier_Lua_GodBuff_Hang");
local savelist = savelist or {}
local flgList = {
	--g_emNpcSpecailFlag.FLAG_NONEED,			
	g_emNpcSpecailFlag.FLAG_GODMODE,		
	--g_emNpcSpecailFlag.FLAG_NOFIGHT,		
	--g_emNpcSpecailFlag.FLAG_CANNOT_UNEQUPT,	
	--g_emNpcSpecailFlag.FLAG_FIGHTHIDE			
	}

function tbModifier:Enter(modifier, npc)
	savelist["flaglist"] = {}
	for i=1,#flgList do
		local check = npc:CheckSpecialFlag(flgList[i])
		savelist["flaglist"][i] = check
		if check == 0 then
			npc:SetSpecialFlag(flgList[i],1)
		end
	end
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
	savelist[npcid.."exist"] = savelist[npcid.."exist"]+dt
	if savelist[npcid.."exist"] >= 1 then
		modifier.Desc = "Vạn pháp bất xâm: Tại trạng thái này sẽ không chịu bất luận cái gì thương tổn, mỗi cách một đoạn thời gian sẽ tiêu hao cực thấp năng lượng. Trạng thái chiến đấu sẽ đại lượng tiêu hao năng lượng, năng lượng cạn kiệt dừng lại đặc hiệu.\n "
		if npc.IsDisciple then
			modifier.Desc = modifier.Desc..npc:GetName().." - tu tiên giả, linh lực duy trì bằng 1.5 lần cảnh giới"
		end
		local property,propertys,item = GameMain:GetMod("_GOW_MAIN"):GetItemPropertyByNpc(npc,"GOW_Property_GodBuff_Hang")
		if property ~= nil then
			local cost = 0.01+(npc.PropertyMgr.Practice.LogicStage)*0.015
			if npc.FightBody.IsFighting then
				cost = cost*5
			end
			property.addv = property.addv-cost
			if property.addv <= 0 then
				propertys:Remove(property)
				local property,propertys,item = GameMain:GetMod("_GOW_MAIN"):GetItemPropertyByNpc(npc,"GOW_Property_GodBuff_Hang")
				if property == nil then
					modifier.Duration = 0.1
				end
			end
			modifier.Desc = modifier.Desc.."\nLinh lực hiện tại: "..string.format("%.3f",property.addv*item:GetQualityEquipValue()).."\nLinh lực duy trì: "..string.format("%.3f",cost)
		else
			modifier.Duration = 0.1
		end
		savelist[npcid.."exist"] = 0
	end
end

function tbModifier:UpdateStack(modifier, npc, add)
end

function tbModifier:Leave(modifier, npc)
	for i=1,#flgList do
		if savelist["flaglist"][i] ~= nil then
			npc:SetSpecialFlag(flgList[i],savelist["flaglist"][i])
		end
	end
	savelist["flaglist"] = nil
end













