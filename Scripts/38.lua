local tbTable = GameMain:GetMod("_ModifierScript");
local tbModifier = tbTable:GetModifier("GOW_Modifier_Lua_GodBuff_Thuat");
local tbEvent = GameMain:GetMod("_Event");
local savelist = savelist or {}

function tbModifier:Enter(modifier, npc)
	tbEvent:RegisterEvent(g_emEvent.FabaoHitFabao, tbModifier.OnFabaoHitFabao, npc.ID.."GOW_Modifier_Lua_GodBuff_Thuat");
	tbEvent:RegisterEvent(g_emEvent.FabaoHitThing, tbModifier.OnFabaoHitThing, npc.ID.."GOW_Modifier_Lua_GodBuff_Thuat");
end

function tbModifier:OnGetSaveData()
	local save = savelist
	return save
end

function tbModifier:OnLoadData(modifier, npc, tbData)
	savelist = tbData or {}
	tbEvent:RegisterEvent(g_emEvent.FabaoHitFabao, tbModifier.OnFabaoHitFabao, npc.ID.."GOW_Modifier_Lua_GodBuff_Thuat");
	tbEvent:RegisterEvent(g_emEvent.FabaoHitThing, tbModifier.OnFabaoHitThing, npc.ID.."GOW_Modifier_Lua_GodBuff_Thuat");
end

function tbModifier:Step(modifier, npc, dt)
	local npcid = npc.ID
	if savelist[npcid.."exist"] == nil then
		savelist[npcid.."exist"] = 0		
	end
	if savelist[npcid.."linhlucmax1"] == nil then
		savelist[npcid.."linhlucmax1"] = 0		
	end
	if savelist[npcid.."linhlucmax2"] == nil then
		savelist[npcid.."linhlucmax2"] = 0		
	end
	savelist[npcid.."npcid"] = npcid			
	savelist[npcid.."exist"] = savelist[npcid.."exist"]+ dt
	if savelist[npcid.."exist"] >= 1 then
		local canhgioi = npc.PropertyMgr.Practice.LogicStage
		local property,propertys,item = GameMain:GetMod("_GOW_MAIN"):GetItemPropertyByNpc(npc,"GOW_Property_GodBuff_Thuat")
		local cost = 0.005+canhgioi*0.002
		if property ~= nil then
			if npc.FightBody.IsFighting then
				property.addv = property.addv-cost
			end
			if property.addv <= 0 then
				propertys:Remove(property)
				local property,propertys,item = GameMain:GetMod("_GOW_MAIN"):GetItemPropertyByNpc(npc,"GOW_Property_GodBuff_Thuat")
				if property == nil then
					modifier.Duration = 0.1
				end
			end

		else
			modifier.Duration = 0.1
		end
		modifier.Name = "Thuật - lấy chiến dưỡng chiến"
		modifier.Desc = "Trong chiến đấu kích phát công kích đặc hiệu, vĩnh cửu ăn cắp đối ứng thuộc tính giá trị \nCông kích pháp bảo: cướp đoạt pháp bảo linh lực hạn mức cao nhất\nCông kích địch nhân: cướp đoạt địch nhân linh lực hạn mức cao nhất\nTrạng thái chiến đấu sẽ đại lượng tiêu hao năng lượng, năng lượng cạn kiệt dừng lại đặc hiệu."
		modifier.Desc = modifier.Desc.."\nCướp đoạt pháp bảo linh lực: "..string.format("%.1f",savelist[npcid.."linhlucmax1"])
		modifier.Desc = modifier.Desc.."\nCướp đoạt địch nhân linh lực: "..string.format("%.1f",savelist[npcid.."linhlucmax2"])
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
		local num = string.gsub(t,"GOW_Modifier_Lua_GodBuff_Thuat","")
		if npc.ID == tonumber(num) then
			touqu =  WorldLua:RandomFloat(0.3,0.5)+canhgioi/13-ecanhgioi/15
		end
		if touqu > 0 and efabao.FromItem.Fabao:GetProperty("MaxLing") > 10 then
			GameMain:GetMod("_GOW_MAIN"):AddFaBaoShuXing(fabao.FromItem,"MaxLing",touqu)
			GameMain:GetMod("_GOW_MAIN"):AddFaBaoShuXing(efabao.FromItem,"MaxLing",-touqu)
			savelist[npcid.."linhlucmax1"] = savelist[npcid.."linhlucmax1"]+touqu
			local shuoming = "Trong chiến đấu cướp đoạt "..enpc:GetName().." pháp bảo 【"..efabao.FromItem:GetName().."】  linh lực hạn mức cao nhất "..string.format("%.2f",touqu).." điểm."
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
		local num = string.gsub(t,"GOW_Modifier_Lua_GodBuff_Thuat","")
		if npc.ID == tonumber(num) then
			touqu = WorldLua:RandomFloat(0.6,1.2)+canhgioi*1.2-ecanhgioi
		end
		if touqu > 0 and enpc:GetProperty("NpcLingMaxValue") > 100 then
			npc.LuaHelper:ModifierProperty("NpcLingMaxValue",touqu)
			enpc.LuaHelper:ModifierProperty("NpcLingMaxValue",-touqu)
			local shuoming = "Trong chiến đấu cướp đoạt "..enpc:GetName().." linh lực hạn mức cao nhất "..string.format(" %.1f ",touqu).." điểm."
			savelist[npcid.."linhlucmax2"] = savelist[npcid.."linhlucmax2"]+touqu
			MessageMgr:AddMessage(9261,{npc}, shuoming, -1, npc.Key, 0)
		end
	end
end


















































