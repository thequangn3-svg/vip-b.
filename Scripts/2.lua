local tbTable = GameMain:GetMod("_ModifierScript");
local tbModifier = tbTable:GetModifier("GOW_Lua_MiniBoss_Buff");
local tbEvent = GameMain:GetMod("_Event");
local savelist = savelist or {}

function tbModifier:Enter(modifier, npc)
	npc:AddSpecialFlag(g_emNpcSpecailFlag.FLAG_CANTBEMAGIC,1)
	npc:AddSpecialFlag(g_emNpcSpecailFlag.FLAG_NONEED,1)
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
	local cuongdo = savelist["MiniBoss_CuongDo"] or 10
	if savelist[npcid.."exist"] == nil then 
		savelist[npcid.."exist"] = 100
	end
		
	savelist[npcid.."exist"] = savelist[npcid.."exist"] - math.min(dt*cuongdo,90)
	if savelist[npcid.."exist"] <= 0 then
		savelist[npcid.."exist"] = 100
	end
		
	if npc.FightBody.IsFighting then
	
		local zybuff = npc.PropertyMgr:FindModifier("GOW_Modifier_MiniBoss_Shield") 
		if zybuff == nil then
			npc:AddModifier("GOW_Modifier_MiniBoss_Shield")
		end
			
		local npclist = {} 
		for k,v in pairs(Map.Things.m_lisNpcs) do
			if v.IsDisciple and (v.IsPlayerThing or v.Camp == g_emFightCamp.Friend) and v.IsDeath == false and v.FightBody.IsFighting and not v.IsSleeping then
				local linglibi = v.LingV/v:GetProperty("NpcLingMaxValue")
				if linglibi > 0.05 or not v.IsSleeping then
					table.insert(npclist,v) 
				end
			end
		end
			
		if #npclist == 0 then
			local job = CS.XiaWorld.JobMgr.Instance:CreateJob("JobLeaveMap",nil)
			npc.JobEngine:BeginJob(job)
			npc:AddSpecialFlag(g_emNpcSpecailFlag.FLAG_ANIMAL_LEAVEMAP,1)
			npc:AddSpecialFlag(g_emNpcSpecailFlag.FLAG_CANTSELECT,1)
			npc:AddSpecialFlag(g_emNpcSpecailFlag.FLAG_FLYGAWALY,1)
			npc:AddSpecialFlag(g_emNpcSpecailFlag.FLAG_RUNAWAY,1)
			npc:AddSpecialFlag(g_emNpcSpecailFlag.FLAG_GODMODE,1)
			world:ShowMsgBox("Bốn phương đối thủ mất đi sức chiến đấu, yêu linh sắp rời đi, rời đi với trạng thái vô địch bất khả xâm phạm.","Khiêu chiến thất bại")
			savelist["MiniBoss_War"] = false
			return false
		end
		
		for k,v in pairs(Map.Things.m_lisNpcs) do
			if not v.IsDisciple and v.IsPlayerThing and v.IsDeath == false then
				local bhbuff = v.PropertyMgr:FindModifier("GOW_Modifier_MiniBoss_SafeGuard") 
				if bhbuff == nil then
					v:AddModifier("GOW_Modifier_MiniBoss_SafeGuard")
				end
			end
		end
			
		local tnpc = npclist[WorldLua:RandomInt(1,#npclist+1)]
		npc:FightWith(tnpc, true, false)
			
		if savelist[npcid.."warExist"] == nil then 
			savelist[npcid.."warExist"] = 0
		end
		savelist[npcid.."warExist"] = savelist[npcid.."warExist"] - math.min(dt*cuongdo,195)
		if savelist[npcid.."warExist"] <= 0 then
			savelist[npcid.."warExist"] = 200
			local tnpc = ThingMgr:FindThingByID(npc.FightBody.TargetID)
			if tnpc ~= nil then
				local skilllist = {"GOW_Skill_yaoshou_NormalAttack_1","GOW_Skill_yaoshou_NormalAttack_2","GOW_Skill_yaoshou_NormalAttack_3","GOW_Skill_yaoshou_NormalAttack_4","GOW_Skill_yaoshou_NormalAttack_5"}
				npc:DoCastSkill(skilllist[WorldLua:RandomInt(1, #skilllist+1)], tnpc.Key,tnpc.ID)
			end
		end
	end
end

function tbModifier:UpdateStack(modifier, npc, add)
end

function tbModifier:Leave(modifier, npc)
end

function tbModifier:YaoShouLeave(npc,num)
	if npc ~= nil and num ~= nil then
		if num == 0 then
			npc.PropertyMgr.BodyData:Kill("Khiêu chiến thất bại", false)
			npc:SetName("Bất bại yêu linh")
			return false
		end
		if npc:GetName() == "Bất bại yêu linh" then
			return false
		end
	
		local robot = CS.XiaWorld.ThingMgr.Instance:AddPuppet(10*(1+num/2),npc.Key);
		robot:SetName("Cực phẩm khôi lỗi")
		robot:SetDesc("Bởi chiến thắng thành tích, hệ thống gửi tặng một công cụ nhân khôi lỗi.")
		robot.Rate = 12
		robot:ChangeBeauty(48)
		local elem = {g_emElementKind.Jin, g_emElementKind.Mu, g_emElementKind.Shui, g_emElementKind.Huo, g_emElementKind.Tu}
		robot:SetElementKind(elem[WorldLua:RandomInt(1,#elem+1)]);
		robot.Author= "Khôi lỗi sư"
		robot:SetAutoDestroy(150*(1+num/5))
		robot:AddNpcModPath("Mod/Npc/KuiLei-wu/KuiLei-wu.FBX")
		if robot.view ~= nil then
			robot.view.needUpdateMod = true;
		end
	end
end

function tbModifier:QiangDu(npcid)
	if npcid ~= nil then
		return savelist[npcid.."jishu"]
	end
end



























