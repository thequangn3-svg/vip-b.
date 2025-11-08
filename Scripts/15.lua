local tbTable = GameMain:GetMod("_SkillScript");
local tbSkill = tbTable:GetSkill("GOW_Skill_yaoshou_NormalAttack_5"); 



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
		if oldbuilding == nil and WorldLua:CheckRate(0.03+cuongdo/80) and oldplant == nil then
				local bd = ThingMgr:AddBuildingThing(key ,"GOW_Building_MiniBoss_ThuHa_"..WorldLua:RandomInt(1,10), nil)
				bd:SetName("[color=#FF7F00]Yêu linh thủ hạ chi tượng[/color]")
				bd:SetDesc("Yêu linh triệu hồi ra tinh quái thủ hạ bức tượng, nếu yêu linh phóng thích thổ thuộc tính kỹ năng đánh nát bức tượng, tức thì lập tức triệu hồi bản thể yêu linh thủ hạ.")
				bd:SetAutoDestroy(100+cuongdo*2)
				enpc:AddLing(-enpc:GetProperty("YaoShou_BaseLing")*0.01)
		end
			
		if oldbuilding ~= nil and string.find(oldbuilding.def.Name,"GOW_Building_MiniBoss_ThuHa_") then 
			if ThingMgr:GetYaoShouCount() < cuongdo then
				tbSkill:YeuLinhThuHa(enpc,cuongdo,key)
				ThingMgr:RemoveThing(oldbuilding)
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
						npc:ReduceLingDamage((canhgioi*cuongdo)/6, skilldef.Element, false, "Huyền khôn chính pháp", enpc);
						npc:AddLing(-npc:GetProperty("NpcLingMaxValue")*(0.015+cuongdo/180))
					end
				end
			end	
		end
	end
end

function tbSkill:GetValueAddv(skilldef, fightbody, from)	
end

function tbSkill:YeuLinhThuHa(enpc,num,key)
	local eling = enpc:GetProperty("YaoShou_BaseLing")/100					
	local egongji = enpc:GetProperty("YaoShou_BaseAttack")/100				
	local efabao = enpc:GetProperty("NpcFight_FabaoPowerAddP")/50			
	local efashu = enpc:GetProperty("NpcFight_SpellPowerAddP")/50			
	local ehudun1 = enpc:GetProperty("NpcFight_ShieldConversionRate")/50	
	local ehudun2 = enpc:GetProperty("NpcFight_ShieldConversionRateAddP")/50
	local canhgioi = enpc.PropertyMgr.Practice.LogicStage
		
	local yaoshoulist ={"JYRabbit","JYWolf","JYSnake","JYBoar","JYFrog","JYTurtle"}
	local yaoshouNum = world:RandomInt(1, #yaoshoulist+1)
	local yaoshou = yaoshoulist[yaoshouNum]
	
	if enpc ~= nil and num ~= nil and key ~= nil then
		if enpc.IsDeath == false then
			local npc = NpcMgr:CreateEliteEnemy(yaoshou , key, World.map , 0, math.ceil(canhgioi/2));
			npc.PropertyMgr:SetPropertyOverwrite("YaoShou_BaseLing",eling*num);
			npc.PropertyMgr:SetPropertyOverwrite("YaoShou_BaseAttack",egongji*num);
			npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoPowerAddP",efabao*num);
			npc.PropertyMgr:SetPropertyOverwrite("NpcFight_SpellPowerAddP",efashu*num);
			npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoPowerAddP",ehudun1*num);
			npc.PropertyMgr:SetPropertyOverwrite("NpcFight_SpellPowerAddP",ehudun2*num);
			npc:AddLing(npc:GetProperty("YaoShou_BaseLing")-npc.LingV)
			npc.FightBody.AttackWait = 1
			npc:SetAutoDestroy(30*(num/2))
			npc:SetName(enpc:GetName().." thủ hạ")
		end
	end
end