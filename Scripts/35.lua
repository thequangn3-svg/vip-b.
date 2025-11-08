local tbTable = GameMain:GetMod("_ModifierScript");
local tbModifier = tbTable:GetModifier("GOW_Modifier_Lua_GodBuff_Dao");
local savelist = savelist or {}

function tbModifier:Enter(modifier, npc)
end

function tbModifier:OnGetSaveData()
	local save = savelist
	return save
end

function tbModifier:OnLoadData(modifier, npc, tbData)
	savelist = tbData or {}
end

function tbModifier:Step(modifier, npc, dt)
	local npcid = npc.ID
	if savelist[npcid.."exist"] == nil then
		savelist[npcid.."exist"] = 0	
	end
	savelist[npcid.."exist"] = savelist[npcid.."exist"]+dt
	if savelist[npcid.."exist"] >= 1 then
		modifier.Desc = "Thiên nhân hợp nhất: mang trang bị này có tỷ lệ tiến vào thiên nhân hợp nhất trạng thái. Tiến vào thiên nhân hợp nhất trạng thái sẽ đại lượng tiêu hao năng lượng, năng lượng cạn kiệt dừng lại đặc hiệu.\n "
		
		local property,propertys,item = GameMain:GetMod("_GOW_MAIN"):GetItemPropertyByNpc(npc,"GOW_Property_GodBuff_Dao")
		if property ~= nil then
			local xiaohao = 0.01
			property.addv = property.addv-0.01

			if WorldLua:CheckRate(0.001) then
				if npc.FightBody.IsFighting and npc.IsDisciple then
					tbModifier:ZhanDouLingWu(npc)
				else
					tbModifier:LingWu(npc)
				end
			end

			if property.addv <= 0 then
				propertys:Remove(property)
				local property,propertys,item = GameMain:GetMod("_GOW_MAIN"):GetItemPropertyByNpc(npc,"GOW_Property_GodBuff_Dao")
				if property == nil then
					modifier.Duration = 0.1
				end
			end

		else
			modifier.Duration = 0.1
		end

		savelist[npcid.."exist"] = 0
	end
end

function tbModifier:UpdateStack(modifier, npc, add)
end

function tbModifier:Leave(modifier, npc)
end

function tbModifier:ZhanDouLingWu(npc)
end

function tbModifier:LingWu(npc)
	local trangthai = npc.JobEngine.CurJob:GetCurToil():GetToilKey() 
	local shuoming = nil
	if trangthai == "toil" then 			
	elseif trangthai == "absorbgong" then 		
		shuoming = "Tại thời điểm thi triển thần thông"
	elseif trangthai == "brokenneck" then 		
	elseif trangthai == "basepractice" then 	
	elseif trangthai == "practiceskill1" then 
		if npc.IsDisciple then
			local canhgioi = npc.PropertyMgr.Practice.LogicStage
			local skill = GameMain:GetMod("_GOW_MAIN"):CreateSkill(CS.XiaWorld.Fight.g_emFightSkillKind.Skill,nil,nil,nil,nil,nil,nil,canhgioi)
			npc.FightBody:AddSkill(skill.Name)
			shuoming = "Tại thời điểm luyện tập thuật pháp tiến vào trạng thái thiên nhân hợp nhất, thẳng truy Thiên Đạo căn nguyên, lĩnh ngộ một cái thần thông tăng cường pháp thuật - "..skill.DisplayName
		end
	elseif trangthai == "practiceskill2" then 
		if npc.IsDisciple then
			local canhgioi = npc.PropertyMgr.Practice.LogicStage
			local skill = GameMain:GetMod("_GOW_MAIN"):CreateSkill(CS.XiaWorld.Fight.g_emFightSkillKind.Sheild,nil,nil,nil,nil,nil,nil,canhgioi)
			npc.FightBody:AddSkill(skill.Name)
			shuoming = "Tại thời điểm luyện tập thuật pháp tiến vào trạng thái thiên nhân hợp nhất, thẳng truy Thiên Đạo căn nguyên, lĩnh ngộ một cái thần thông tăng cường hộ thuẫn - "..skill.DisplayName
		end
	elseif trangthai == "practiceskill3" then 	
		if npc.IsDisciple then
			local canhgioi = npc.PropertyMgr.Practice.LogicStage
			local skill = GameMain:GetMod("_GOW_MAIN"):CreateSkill(CS.XiaWorld.Fight.g_emFightSkillKind.Fabao,nil,nil,nil,nil,nil,nil,canhgioi)
			npc.FightBody:AddSkill(skill.Name)
			shuoming = "Tại thời điểm luyện tập thuật pháp tiến vào trạng thái thiên nhân hợp nhất, thẳng truy Thiên Đạo căn nguyên, lĩnh ngộ một cái thần thông tăng cường pháp bảo - "..skill.DisplayName
		end
	elseif trangthai == "refining" then 		
		local Esoteric = npc.LuaHelper:LearnEsotericCustomize("Thiên tâm khí thuật - ",0 , 5,true,3,5,npc:GetName().." tại thời điểm luyện chế pháp bảo lĩnh ngộ Thiên Đạo thần thuật\n")
		shuoming = "Tại thời điểm luyện bảo tiến vào trạng thái thiên nhân hợp nhất, thẳng truy Thiên Đạo căn nguyên, lĩnh ngộ luyện bảo bí thuật "..Esoteric:GetName()
	elseif trangthai == "build" or trangthai == "setupbuilding" or trangthai == "fixbuilding" then 					
	elseif trangthai == "harvest" or trangthai == "plant" then 															
	elseif trangthai == "smithing" or trangthai == "handwork" or trangthai == "sew" or trangthai == "stonework" then 	
	elseif trangthai == "treat" or trangthai == "drugproduct" then 														
	elseif trangthai == "cutwood" then 																					
	elseif trangthai == "refiningdan" then 																				
		local Esoteric = npc.LuaHelper:LearnEsotericCustomize("Thiên tâm đan thuật - ",0, 4,true,3,5,npc:GetName().." tại thời điểm luyện chế đan dược lĩnh ngộ Thiên Đạo thần thuật\n ")
		shuoming = "Tại thời điểm luyện đan tiến vào trạng thái thiên nhân hợp nhất, thẳng truy Thiên Đạo căn nguyên, lĩnh ngộ luyện đan bí thuật "..Esoteric:GetName()
	elseif trangthai == "mine" or trangthai == "slaughter" or trangthai == "cutoff" then 								
	elseif trangthai == "run" then 																						
		local Random = WorldLua:RandomInt(1,10)
		if Random <= 2 then
			if npc.IsDisciple then
				local Esoteric = npc.LuaHelper:LearnEsotericCustomize("Thiên tâm bí thuật - ",0, 0,true,3,5,npc:GetName().." tại đi trên đường thời điểm lĩnh ngộ bí thuật\n ")
				shuoming = "Tại đi trên đường thời điểm tiến vào trạng thái thiên nhân hợp nhất, thẳng truy Thiên Đạo căn nguyên, lĩnh ngộ thiên tâm bí thuật "..Esoteric:GetName()
			else
				npc.LuaHelper:ModifierProperty("MoveSpeed",Random)
				shuoming = "Tại đi trên đường thời điểm tiến vào trạng thái thiên nhân hợp nhất, lĩnh ngộ thần hành bí thuật, di động tốc độ trên diện rộng gia tăng"
			end
		elseif Random <= 9 then
			local items = {"Item_Fruit","Item_Mint","Item_MagicHerb","Item_Ginseng","Item_GanodermaLucidum","Item_PurpleGanodermaLucidum","Item_RedGinseng"}
			local item = npc.LuaHelper:DropAwardItem(items[WorldLua:RandomInt(1,#items+1)],WorldLua:RandomInt(1,20))
			for k,v in pairs(item) do
				shuoming = "Tại trên đường hành tẩu thời điểm tiến vào thiên nhân hợp nhất trạng thái, linh giác trở lên linh mẫn. Vậy mà phát hiện một nơi bí ẩn, tiến vào thu hoạch được "..v.Count.." "..v:GetName()
			end
		else

		end
	elseif trangthai == "seach"then 										
	elseif trangthai == "eat" or trangthai == "drink" then 					
	elseif trangthai == "removefloor" or trangthai == "dismantle" then 		
	elseif trangthai == "feed" then 										
	elseif trangthai == "sleep" then 										
	elseif trangthai == "getfun" then 									
	elseif trangthai == "carry" then 										
	elseif trangthai == "idle" then 										
	end
	if shuoming ~= nil then
		local jiyi = npc.LuaHelper:ParseNpcStory(shuoming)
		npc.LuaHelper:AddMemery(jiyi)
		MessageMgr:AddMessage(9265,{npc}, shuoming, -1, npc.Key, 0)
	end
end












