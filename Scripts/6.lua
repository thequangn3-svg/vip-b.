local tbTable = GameMain:GetMod("_ModifierScript");
local tbModifier = tbTable:GetModifier("GOW_Lua_Modifier_MiniBoss_NhienHon"); 
local savelist = savelist or {}


function tbModifier:Enter(modifier, npc)
end

function tbModifier:Step(modifier, npc, dt)
	local npcid = npc.ID
	if savelist[npcid.."exist"] == nil then
		savelist[npcid.."exist"] = 0
	end
	savelist[npcid.."exist"] = savelist[npcid.."exist"]-dt
	if savelist[npcid.."exist"] <= 0 then
		savelist[npcid.."exist"] = 5
		npc:AddLing(-npc.LingV/20)
		local Fightbody = npc.FightBody
		local Fabaoid = Fightbody.FabaoID
		if Fightbody.IsFighting and  Fightbody.Target ~= nil and Fightbody.Target.Camp == g_emFightCamp.Enemy then
		
			local fabaoIDs = FightMgr.FabaoMgr:GetFabaosByCamp(g_emFightCamp.Player)
			for k,v in pairs(fabaoIDs) do
				local fabao = FightMgr.FabaoMgr:GetFaBao(v)
				if fabao then
					local item = ThingMgr:FindThingByID(fabao.FromItem.ID) 
					if fabao.FromItem.ID ~= Fightbody.FabaoID then
						fabao:SetTarget(nil)
					end
				end
			end
						
			local Fabaoid = npc.FightBody
			npc =  world:GetSelectThing()
			local fbid = npc.FightBody.FabaoID
			local a = FightMgr.FabaoMgr:GetFaBao(fbid)
			local item = ThingMgr:FindThingByID(a.FromItem.ID) 
			a:SetTarget(nil)
			npc.Equip:UnEquipItem(item,true)
			print(item,a.Target)
					
		end
		local check = GameMain:GetMod("GOW_Lua_Boss"):CheckWarProgress()
		if check then
			modifier.Duration = 0.1
		end
	end
end

function tbModifier:UpdateStack(modifier, npc, add)
end

function tbModifier:Leave(modifier, npc)
	npc.LockMove = false
	npc.PropertyMgr:RemovePropertyOverwrite("NpcFight_FabaoPowerAddP");
	npc.PropertyMgr:RemovePropertyOverwrite("NpcFight_SpellPowerAddP");
	npc.PropertyMgr:RemovePropertyOverwrite("NpcFight_ShieldConversionRateAddP");
	npc.PropertyMgr:RemovePropertyOverwrite("NpcFight_ShieldConversionRate");
	npc.PropertyMgr:RemovePropertyOverwrite("NpcFight_ShieldResistanceToJin");
	npc.PropertyMgr:RemovePropertyOverwrite("NpcFight_ShieldResistanceToMu");
	npc.PropertyMgr:RemovePropertyOverwrite("NpcFight_ShieldResistanceToShui");
	npc.PropertyMgr:RemovePropertyOverwrite("NpcFight_ShieldResistanceToHuo");
	npc.PropertyMgr:RemovePropertyOverwrite("NpcFight_ShieldResistanceToTu");
end

function tbModifier:OnGetSaveData()
	local save = savelist
	return save
end

function tbModifier:OnLoadData(modifier, npc, tbData)
	savelist = tbData or {}
end



























