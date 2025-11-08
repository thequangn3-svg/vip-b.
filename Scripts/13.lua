local tbTable = GameMain:GetMod("_SkillScript");
local tbSkill = tbTable:GetSkill("GOW_Skill_yaoshou_NormalAttack_3"); 



function tbSkill:Apply(skilldef, key, from)	
end

function tbSkill:FightBodyApply(skilldef, fightbody, from)
end

function tbSkill:MissileBomb(skilldef, pos, from)	
end

function tbSkill:FlyCheck(skilldef, keys, from)
	local enpc = from
	
	if enpc == nil then
		return false
	end
	
	local cuongdo = savelist["MiniBoss_CuongDo"] or 10
	world:PlayAudio("Ogg/Skill/leidian.ogg");
	for i =0,  keys.Count-1,4 do
		local key = keys[i];
			
		WorldLua:PlayEffect(67, key, 1);
		local oldplant = Map.Things:GetThingAtGrid(key,"Plant");
		if oldplant ~= nil then
			local growday = oldplant.GrowAddKeep
			if growday < 10 and oldplant.def.Plant.Kind ~= g_emPlantKind.HighPlant then
				oldplant:SetGrowEffectAddP(10, 100, true)
				oldplant:AddLing(oldplant.LingV*(1+cuongdo/2))
			end
		end
	end
			
	for i =0,  keys.Count-1,1 do
		local key = keys[i];
		local npcs = Map.Things:GetNpcByKey(key);
		if npcs ~= nil then
			for i = 0, npcs.Count-1,1 do
				local npc = npcs[i];
				if npc.IsDisciple then
					local linglibi = npc.LingV/npc:GetProperty("NpcLingMaxValue")
					local canhgioi = npc.PropertyMgr.Practice.LogicStage
						
					if npc.IsPlayerThing and npc.IsDeath == false and enpc.IsDeath == false then
						npc:ReduceLingDamage((canhgioi*cuongdo)/5, skilldef.Element, false, "Thủy linh chân pháp", from);
						npc:AddLing(-npc:GetProperty("NpcLingMaxValue")*(0.02+cuongdo/150))
						npc:AddModifier("GOW_Modifier_MiniBoss_ThuyLao",1,false, 1,10+cuongdo/10)
					end
				end
			end
		end
	end
end

function tbSkill:GetValueAddv(skilldef, fightbody, from)
end


