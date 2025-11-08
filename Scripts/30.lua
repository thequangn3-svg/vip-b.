--BUFF
local tbTable = GameMain:GetMod("_ModifierScript");
local tbModifier = tbTable:GetModifier("Lua_Modifier_Fabao_Prison");
local tbEvent = GameMain:GetMod("_Event");
local savelist = savelist or {}

function tbModifier:Enter(modifier, npc)
	tbEvent:RegisterEvent(g_emEvent.FabaoHitThing, tbModifier.OnFabaoHitThing, npc.ID)
end

function tbModifier:OnGetSaveData()
	local save = savelist
	return save
end

function tbModifier:OnLoadData(modifier, npc, tbData)
	savelist = tbData or {}
	tbEvent:RegisterEvent(g_emEvent.FabaoHitThing, tbModifier.OnFabaoHitThing, npc.ID)
end

function tbModifier:Step(modifier, npc, dt)
	savelist[npc.ID.."check"] = math.min(0.5,modifier.Scale*0.55)
	savelist[npc.ID.."time"] = math.min(8,modifier.Scale*8)
	modifier.Desc = "Khi bị pháp bảo công kích có "..string.format("%.1f",savelist[npc.ID.."check"]*100).."％ tỷ lệ đem pháp bảo giam cầm, liên tục "..string.format("%.1f",savelist[npc.ID.."time"]).." giây"
end

function tbModifier:UpdateStack(modifier, npc, add)
end

function tbModifier:Leave(modifier, npc)
	tbEvent:UnRegisterEvent(g_emEvent.FabaoHitThing, npc.ID)
end

function tbModifier.OnFabaoHitThing(t,target,obj)	
	local fabao = obj[0]
	local enpc = ThingMgr:FindThingByID(fabao.FromItem.EquipByWho) 
	local target = target
	local npc = ThingMgr:FindThingByID(tonumber(t))
	if npc and target and fabao then
		if npc ~= target then
			return nil
		end
		local shuoming = nil
		local num = savelist[npc.ID.."time"] or 1
		if WorldLua:CheckRate(savelist[npc.ID.."check"]) then
			fabao:Freezen(savelist[npc.ID.."time"])
			shuoming = enpc:GetName().." Pháp bảo "..fabao.FromItem:GetName().." bị giam cầm, "..string.format("%.1f",savelist[npc.ID.."time"]).." giây vô pháp sử dụng"
		end
		if shuoming ~= nil then
			local jiyi = npc.LuaHelper:ParseNpcStory(shuoming)
			npc.LuaHelper:AddMemery(jiyi)
			MessageMgr:AddMessage(6291,nil, shuoming, -1, npc.Key, 0)
		end
	end
end





















