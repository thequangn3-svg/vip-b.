local tbTable = GameMain:GetMod("_SkillScript");
local tbSkill = tbTable:GetSkill("GOW_Skill_yaoshou_NormalAttack_4"); 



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
	for i =0,  keys.Count-1,1 do
		local key = keys[i];
		WorldLua:PlayEffect(37, key, 1);
		local npcs = Map.Things:GetNpcByKey(key);
		if npcs ~= nil then
			for i = 0, npcs.Count-1,1 do
				local npc = npcs[i];
				if npc.IsDisciple then
					local linglibi = npc.LingV/npc:GetProperty("NpcLingMaxValue")
					local canhgioi = npc.PropertyMgr.Practice.LogicStage
						
					if npc.IsPlayerThing and npc.IsDeath == false and enpc.IsDeath == false then
						npc:ReduceLingDamage((canhgioi*cuongdo)/8, skilldef.Element, false, "Nhiên hồn chân pháp", from);
						npc:AddLing(-npc:GetProperty("NpcLingMaxValue")*(0.01+cuongdo/200))
						npc:AddModifier("GOW_Modifier_MiniBoss_NhienHon",1,false, 1,10+cuongdo/10)
					end
				end
			end
		end
	end
end

function tbSkill:GetValueAddv(skilldef, fightbody, from)
end


