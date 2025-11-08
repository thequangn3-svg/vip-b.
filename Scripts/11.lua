local tbTable = GameMain:GetMod("_SkillScript");
local tbSkill = tbTable:GetSkill("GOW_Lua_yaoshou_NormalAttack_1"); 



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
		WorldLua:PlayEffect(10002, key, 1);
		local npcs = Map.Things:GetNpcByKey(key);
		if npcs ~= nil then
			for i = 0, npcs.Count-1,1 do
				local npc = npcs[i];
				if npc.IsDisciple then
					local linglibi = npc.LingV/npc:GetProperty("NpcLingMaxValue")
					local canhgioi = npc.PropertyMgr.Practice.LogicStage
						
					if npc.IsPlayerThing and npc.IsDeath == false and enpc.IsDeath == false then
						npc:ReduceLingDamage((canhgioi*cuongdo)/3, skilldef.Element, false, "Vạn lôi thiên dẫn", from);
							
						World.map:StrikePoint(npc.Key , canhgioi*(0.2+cuongdo/4) , 0.01)
							
						npc:AddLing(-npc:GetProperty("NpcLingMaxValue")*(0.025+cuongdo/100))
					end
				end
			end
		end	
	end
end

function tbSkill:GetValueAddv(skilldef, fightbody, from)
end


