local tbTable = GameMain:GetMod("_ModifierScript");
local tbModifier = tbTable:GetModifier("GOW_Modifier_Lua_GodBuff_Bao");
local tbEvent = GameMain:GetMod("_Event");
local savelist = savelist or {}

function tbModifier:Enter(modifier, npc)
	tbEvent:RegisterEvent(g_emEvent.FabaoHitFabao, tbModifier.OnFabaoHitFabao, npc.ID.."GOW_Modifier_Lua_GodBuff_Bao");
	tbEvent:RegisterEvent(g_emEvent.FabaoHitThing, tbModifier.OnFabaoHitThing, npc.ID.."GOW_Modifier_Lua_GodBuff_Bao");
end

function tbModifier:OnGetSaveData()
	local save = savelist
	return save
end

function tbModifier:OnLoadData(modifier, npc, tbData)
	savelist = tbData or {}
	tbEvent:RegisterEvent(g_emEvent.FabaoHitFabao, tbModifier.OnFabaoHitFabao, npc.ID.."GOW_Modifier_Lua_GodBuff_Bao");
	tbEvent:RegisterEvent(g_emEvent.FabaoHitThing, tbModifier.OnFabaoHitThing, npc.ID.."GOW_Modifier_Lua_GodBuff_Bao");
end

function tbModifier:Step(modifier, npc, dt)
	local npcid = npc.ID
	if savelist[npcid.."exist"] == nil then
		savelist[npcid.."exist"] = 0		
	end
	if savelist[npcid.."uyluc1"] == nil then
		savelist[npcid.."uyluc1"] = 0	
	end
	if savelist[npcid.."uyluc2"] == nil then
		savelist[npcid.."uyluc2"] = 0		
	end
	savelist[npcid.."npcid"] = npcid		
	savelist[npcid.."exist"] = savelist[npcid.."exist"]+ dt
	if savelist[npcid.."exist"] >= 1 then
		local canhgioi = npc.PropertyMgr.Practice.LogicStage 
		local property,propertys,item = GameMain:GetMod("_GOW_MAIN"):GetItemPropertyByNpc(npc,"GOW_Property_GodBuff_Bao")
		local cost = 0.005+canhgioi*0.002
		if property ~= nil then
			if npc.FightBody.IsFighting then
				property.addv = property.addv-cost
			end
			if property.addv <= 0 then
				propertys:Remove(property)
				local property,propertys,item = GameMain:GetMod("_GOW_MAIN"):GetItemPropertyByNpc(npc,"GOW_Property_GodBuff_Bao")
				if property == nil then
					modifier.Duration = 0.1
				end
			end

		else
			modifier.Duration = 0.1
		end
		modifier.Name = "Bảo - lấy chiến dưỡng chiến"
		modifier.Desc = "Trong chiến đấu kích phát công kích đặc hiệu, vĩnh cửu cướp đoạt:\nCông kích pháp bảo - cướp đoạt pháp bảo uy lực theo giá trị.\nCông kích địch nhân - cướp đoạt pháp bảo uy lực theo tỷ lệ.\nTrạng thái chiến đấu sẽ tiêu hao năng lượng, năng lượng cạn kiệt dừng lại đặc hiệu."
		modifier.Desc = modifier.Desc.."\nCướp đoạt pháp bảo uy lực giá trị: "..string.format("%.1f",savelist[npcid.."uyluc1"])
		modifier.Desc = modifier.Desc.."\nCướp đoạt pháp bảo uy lực tỷ lệ: "..string.format("%.1f",savelist[npcid.."uyluc2"]*100).."％"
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
		local canhgioi = npc.PropertyMgr.Practice.LogicStage
		local ecanhgioi = enpc.PropertyMgr.Practice.LogicStage
		local touqu = 0
		local num = string.gsub(t,"GOW_Modifier_Lua_GodBuff_Bao","")
		if npc.ID == tonumber(num) then
			touqu = WorldLua:RandomFloat(0.15,0.25)+canhgioi/20-ecanhgioi/20
		end
		if touqu > 0 and efabao.FromItem.Fabao:GetProperty("AttackPower") > 1 then
			GameMain:GetMod("_GOW_MAIN"):AddFaBaoShuXing(fabao.FromItem,"AttackPower",touqu)
			GameMain:GetMod("_GOW_MAIN"):AddFaBaoShuXing(efabao.FromItem,"AttackPower",-touqu)
			savelist[npcid.."uyluc1"] = savelist[npcid.."uyluc1"]+touqu
			local shuoming = "Trong chiến đấu cướp đoạt "..enpc:GetName().." pháp bảo 【"..efabao.FromItem:GetName().."】 "..string.format(" %.2f ",touqu).." giá trị uy lực."
			MessageMgr:AddMessage(9261,{npc}, shuoming, -1, npc.Key, 0)
		end
	end
end

function tbModifier.OnFabaoHitThing(t,target,obj)	
	local enpc = target
	local npc = ThingMgr:FindThingByID(obj[0].FromItem.EquipByWho)
	if enpc and npc then
		local npcid = npc.ID
		local canhgioi = npc.PropertyMgr.Practice.LogicStage
		local ecanhgioi = enpc.PropertyMgr.Practice.LogicStage
		local touqu = 0
		local num = string.gsub(t,"GOW_Modifier_Lua_GodBuff_Bao","")
		if npc.ID == tonumber(num) then
			touqu = WorldLua:RandomFloat(0.003,0.005)+canhgioi*0.0012-ecanhgioi*0.001
		end
		if touqu > 0 and enpc:GetProperty("NpcFight_FabaoPowerAddP") > 0.01 then
			npc.LuaHelper:ModifierProperty("NpcFight_FabaoPowerAddP",touqu)
			enpc.LuaHelper:ModifierProperty("NpcFight_FabaoPowerAddP",-touqu)
			local shuoming = "Trong chiến đấu cướp đoạt "..enpc:GetName().." pháp bảo "..string.format("%.2f",touqu*100).."% uy lực"
			savelist[npcid.."uyluc2"] = savelist[npcid.."uyluc2"]+touqu
			MessageMgr:AddMessage(9261,{npc}, shuoming, -1, npc.Key, 0)
		end
	end
end







































