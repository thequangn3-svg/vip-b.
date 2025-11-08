--BUFF
local tbTable = GameMain:GetMod("_ModifierScript");
local tbModifier = tbTable:GetModifier("Modifier_LUA_Buff_Fly");

function tbModifier:Enter(modifier, npc)
	npc:SetSpecialFlag(g_emNpcSpecailFlag.FLAG_ADDTIONFLY,1)
end

--modifier step
function tbModifier:Step(modifier, npc, dt)
	if not npc.FightBody.IsFighting then
		modifier.Duration = 0.1
	end
end

function tbModifier:Leave(modifier, npc)
	npc:RemoveSpecialFlag(g_emNpcSpecailFlag.FLAG_ADDTIONFLY)
end













