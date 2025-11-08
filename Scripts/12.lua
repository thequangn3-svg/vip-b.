local tbTable = GameMain:GetMod("_SkillScript");
local tbSkill = tbTable:GetSkill("GOW_Lua_yaoshou_NormalAttack_2"); 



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
		local oldbuilding = Map.Things:GetThingAtGrid(key,4);
		local oldplant = Map.Things:GetThingAtGrid(key,"Plant");
		if oldplant ~= nil then
			local oldplantling = oldplant.LingV
			WorldLua:PlayEffect(12, key, 1);
			oldplant:AddLing(-oldplantling/cuongdo)
			enpc:AddLing(oldplantling*(1+cuongdo/10))
		else
			if oldbuilding == nil and WorldLua:CheckRate(0.03+cuongdo/100) and oldplant == nil then
				bd = ThingMgr:AddPlantThing(key,"GOW_Plant_Miniboss_MocLinh", nil)
				bd:AddLing(enpc:GetProperty("YaoShou_BaseLing")*0.01*cuongdo)
				bd:SetName("[color=#FF7F00]Yêu linh hồi linh thụ[/color]")
				bd:SetDesc("Yêu linh phóng ra mộc hệ kỹ năng sinh sinh sôi linh thụ\nLinh thụ sẽ rút ra phụ cận đệ tử linh lực giá trị\nYêu linh lặp lại phóng thích mộc hệ kỹ năng lúc ấy rút ra thực vật linh lực để khôi phục tự thân")
				bd:SetAutoDestroy(100*(1+cuongdo/4))
				enpc:AddLing(-enpc:GetProperty("YaoShou_BaseLing")*0.01)
			end
		end
			
		local npcs = Map.Things:GetNpcByKey(key);
		if npcs ~= nil then
			for i = 0, npcs.Count-1,1 do
				local npc = npcs[i];
				if npc.IsDisciple then
					local linglibi = npc.LingV/npc:GetProperty("NpcLingMaxValue")
					local canhgioi = npc.PropertyMgr.Practice.LogicStage
						
					if npc.IsPlayerThing and npc.IsDeath == false and enpc.IsDeath == false then
						npc:ReduceLingDamage((canhgioi*cuongdo)/5, skilldef.Element, false, "Vạn mộc quy nguyên", enpc);
						npc:AddLing(-npc:GetProperty("NpcLingMaxValue")*(0.015+cuongdo/150))
					end
				end
			end
		end	
	end
end

function tbSkill:GetValueAddv(skilldef, fightbody, from)
end


