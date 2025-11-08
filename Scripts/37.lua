local tbTable = GameMain:GetMod("_ModifierScript");
local tbModifier = tbTable:GetModifier("GOW_Modifier_Lua_GodBuff_Linh");
local tbEvent = GameMain:GetMod("_Event");
local savelist = savelist or {}

function tbModifier:Enter(modifier, npc)
	tbEvent:RegisterEvent(g_emEvent.FabaoHitFabao, tbModifier.OnFabaoHitFabao, npc.ID.."GOW_Modifier_Lua_GodBuff_Linh");
	tbEvent:RegisterEvent(g_emEvent.FabaoHitThing, tbModifier.OnFabaoHitThing, npc.ID.."GOW_Modifier_Lua_GodBuff_Linh");
end

function tbModifier:OnGetSaveData()
	local save = savelist
	return save
end

function tbModifier:OnLoadData(modifier, npc, tbData)
	savelist = tbData or {}
	tbEvent:RegisterEvent(g_emEvent.FabaoHitFabao, tbModifier.OnFabaoHitFabao, npc.ID.."GOW_Modifier_Lua_GodBuff_Linh");
	tbEvent:RegisterEvent(g_emEvent.FabaoHitThing, tbModifier.OnFabaoHitThing, npc.ID.."GOW_Modifier_Lua_GodBuff_Linh");
end

function tbModifier:Step(modifier, npc, dt)
	local npcid = npc.ID
	if savelist[npcid.."exist"] == nil then
		savelist[npcid.."exist"] = 0	
	end
	if savelist[npcid.."linhluc1"] == nil then
		savelist[npcid.."linhluc1"] = 0		
	end
	if savelist[npcid.."linhluc2"] == nil then
		savelist[npcid.."linhluc2"] = 0		
	end
	savelist[npcid.."npcid"] = npcid		
	savelist[npcid.."exist"] = savelist[npcid.."exist"]+ dt
	if savelist[npcid.."exist"] >= 1 then
		local canhgioi = npc.PropertyMgr.Practice.LogicStage
		local property,propertys,item = GameMain:GetMod("_GOW_MAIN"):GetItemPropertyByNpc(npc,"GOW_Property_GodBuff_Linh")
		local cost = 0.005+canhgioi*0.002
		if property ~= nil then
			if npc.FightBody.IsFighting then
				property.addv = property.addv-cost
			end
			if property.addv <= 0 then
				propertys:Remove(property)
				local property,propertys,item = GameMain:GetMod("_GOW_MAIN"):GetItemPropertyByNpc(npc,"GOW_Property_GodBuff_Linh")
				if property == nil then
					modifier.Duration = 0.1
				end
			end

		else
			modifier.Duration = 0.1
		end
		modifier.Name = "Linh - lấy chiến dưỡng chiến"
		modifier.Desc = "Trong chiến đấu kích phát công kích đặc hiệu, cướp đoạt linh khí khôi phục tự thân:\nCông kích pháp bảo: cướp đoạt pháp bảo linh lực\nCông kích địch nhân: cướp đoạt nhân vật linh lực\nTrạng thái chiến đấu sẽ tiêu hao năng lượng, năng lượng cạn kiệt dừng lại đặc hiệu."
		modifier.Desc = modifier.Desc.."\nPháp bảo khôi phục linh lực: "..string.format("%.1f",savelist[npcid.."linhluc1"])
		modifier.Desc = modifier.Desc.."\nNhân vật khôi phục linh lực: "..string.format("%.1f",savelist[npcid.."linhluc2"])
		savelist[npcid.."exist"] = 0
	end	
end

function tbModifier:UpdateStack(modifier, npc, add)
end

function tbModifier:Leave(modifier, npc)
end

function tbModifier.OnFabaoHitFabao(t,target,obj)	
	local fabao = obj[0]
	local efabao = obj[1]
	local npc = ThingMgr:FindThingByID(obj[0].FromItem.EquipByWho)
	local enpc = ThingMgr:FindThingByID(obj[1].FromItem.EquipByWho)
	if npc and enpc then
		local npcid = npc.ID
		local touqu = 0
		local num = string.gsub(t,"GOW_Modifier_Lua_GodBuff_Linh","")
		if npc.ID == tonumber(num) then
			local num = fabao:GetAtkPower(2, nil, fabao) * 0.1
			local rate = fabao.FromItem.Rate/efabao.FromItem.Rate
			touqu = rate * WorldLua:RandomFloat(num*0.8,num*1.2)
		end
		if touqu > 0 then
			fabao:AddLing(touqu)
			efabao:AddLing(-touqu)
			savelist[npcid.."linhluc1"] = savelist[npcid.."linhluc1"]+touqu
			local shuoming = "Trong chiến đấu đối "..enpc:GetName().." pháp bảo 【"..efabao.FromItem:GetName().."】 linh lực tổn thất, khôi phục tự thân pháp bảo "..string.format(" %.2f ",touqu).." điểm linh lực."
			MessageMgr:AddMessage(9261,{npc}, shuoming, -1, npc.Key, 0)
		end
	end
end

function tbModifier.OnFabaoHitThing(t,target,obj)	
	local fabao = obj[0]
	local enpc = target
	local npc = ThingMgr:FindThingByID(obj[0].FromItem.EquipByWho)
	if enpc and npc then
		local npcid = npc.ID
		local ecanhgioi = enpc.PropertyMgr.Practice.LogicStage
		local touqu = 0
		local num = string.gsub(t,"GOW_Modifier_Lua_GodBuff_Linh","")
		if npc.ID == tonumber(num) then
			local num = fabao:GetAtkPower(2, nil, fabao) * 0.1
			local rate = fabao.FromItem.Rate/(ecanhgioi+1)
			touqu = rate * WorldLua:RandomFloat(num*0.8,num*1.2)
		end
		if touqu > 0 then
			fabao:AddLing(touqu)
			enpc:AddLing(-touqu)
			savelist[npcid.."linhluc1"] = savelist[npcid.."linhluc1"]+touqu
			local shuoming = "Trong chiến đấu cướp đoạt "..enpc:GetName().." linh lực, khôi phục tự thân pháp bảo "..string.format(" %.2f ",touqu).." điểm linh lực."
			MessageMgr:AddMessage(9261,{npc}, shuoming, -1, npc.Key, 0)
		end
	end
	
end

















































