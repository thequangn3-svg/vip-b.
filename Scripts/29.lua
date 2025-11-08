--BUFF
local tbTable = GameMain:GetMod("_ModifierScript");
local tbModifier = tbTable:GetModifier("Lua_Modifier_Animal_Crazy");
local tbEvent = GameMain:GetMod("_Event");
local savelist = savelist or {}

function tbModifier:Enter(modifier, npc)
	tbEvent:RegisterEvent(g_emEvent.FabaoHitFabao, tbModifier.OnFabaoHitFabao, npc.ID);
	tbEvent:RegisterEvent(g_emEvent.FabaoHitThing, tbModifier.OnFabaoHitThing, npc.ID);
	npc:AddSpecialFlag(g_emNpcSpecailFlag.FLAG_CANTBEMAGIC,1)
	npc:AddSpecialFlag(g_emNpcSpecailFlag.FLAG_NONEED,1)
	npc:AddSpecialFlag(g_emNpcSpecailFlag.FLAG_ADDTIONFLY,1)
end

function tbModifier:OnGetSaveData()
	local save = savelist
	return save
end

function tbModifier:OnLoadData(modifier, npc, tbData)
	savelist = tbData or {}
	tbEvent:RegisterEvent(g_emEvent.FabaoHitFabao, tbModifier.OnFabaoHitFabao, npc.ID);
	tbEvent:RegisterEvent(g_emEvent.FabaoHitThing, tbModifier.OnFabaoHitThing, npc.ID);
end

function tbModifier:Step(modifier, npc, dt)
end

function tbModifier:UpdateStack(modifier, npc, add)
end

function tbModifier:Leave(modifier, npc)

end























