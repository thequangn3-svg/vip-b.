local tbTable = GameMain:GetMod("_ModifierScript");
local tbModifier = tbTable:GetModifier("GOW_Lua_Modifier_MiniBoss_ThuyLao"); 
local savelist = savelist or {}


function tbModifier:Enter(modifier, npc)
		local Jing = npc.PropertyMgr.Practice.LogicStage					
		local FaBao = npc:GetProperty("NpcFight_FabaoPowerAddP")				
		local FaShu = npc:GetProperty("NpcFight_SpellPowerAddP")				
		local shield1 = npc:GetProperty("NpcFight_ShieldConversionRateAddP") 	
		local shield2 = npc:GetProperty("NpcFight_ShieldConversionRate")		
		local Jin = npc:GetProperty("NpcFight_ShieldConversionRate")			
		local Mu = npc:GetProperty("NpcFight_ShieldConversionRate")				
		local Shui = npc:GetProperty("NpcFight_ShieldConversionRate")			
		local Huo = npc:GetProperty("NpcFight_ShieldConversionRate")			
		local Tu = npc:GetProperty("NpcFight_ShieldConversionRate")				
				
		npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoPowerAddP",FaBao-(FaBao/2)*(1+Jing/20));
		npc.PropertyMgr:SetPropertyOverwrite("NpcFight_SpellPowerAddP",FaShu-(FaShu/2)*(1+Jing/20));
		npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldConversionRateAddP",shield1+(shield1/5)*(1+Jing/10));
		npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldConversionRate",shield2+(shield2/5)*(1+Jing/10));
		npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToJin",Jin+Jin*(1-Jing/10));
		npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToMu",Mu+Mu*(1-Jing/10));
		npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToShui",Shui+Shui*(1-Jing/10));
		npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToHuo",Huo+Huo*(1-Jing/10));
		npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToTu",Tu+Tu*(1-Jing/10));
		npc.LockMove = true 
		modifier.Desc = modifier.def.Desc.."\n[color=#CD0000]Thương tổn hạ thấp: "..math.ceil((FaBao/2)*(1+Jing/20)*100).."％[/color]\n[color=#B452CD]Phòng ngự gia tăng: "..math.ceil((shield1/5)*(1+Jing/10)*100).."％[/color]"
end

function tbModifier:Step(modifier, npc, dt)
	local npcid = npc.ID
	if savelist[npcid.."exist"] == nil then
		savelist[npcid.."exist"] = 0
	end
	savelist[npcid.."exist"] = savelist[npcid.."exist"]-dt
	if savelist[npcid.."exist"] <= 0 then
		savelist[npcid.."exist"] = 2
		npc:AddLing(-npc.LingV/20)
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



























