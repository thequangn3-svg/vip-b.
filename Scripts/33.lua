local GOWMAIN = GameMain:GetMod("_GOW_MAIN");
local tbEvent = GameMain:GetMod("_Event");
local savelist = savelist or {}
local LS1,LS2,LS3 = 0,0,0


function GOWMAIN:OnSave()
	GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Storage"):OnGetSaveData()
	GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):OnGetSaveData()
	local save = savelist or {}
	return save
end

function GOWMAIN:OnLoad(t)
	savelist = t or {}
end

function GOWMAIN:OnInit()
	tbEvent:RegisterEvent(g_emEvent.DayChange, GOWMAIN.OnDayChange, "_GOW_MAIN");
	if GOWMAIN:GetGameMode() then
		GameMain:GetMod("Windows"):CreateWindow("GOW_UI_Window_Door"):Show()
		GameMain:GetMod("Windows"):CreateWindow("GOW_UI_Window_Main"):Show()
	end
end

function GOWMAIN:OnEnter()	
end
 
function GOWMAIN:OnStep(dt)
	if GOWMAIN:GetGameMode() then
		if GameMain:GetMod('ThingHelper'):GetThing('GOW_Lua_Storage'):GetBuilding() == nil then
			ThingMgr:AddBuildingThing(0,"GOW_Building_Storage", World.map)
		end
		if GameMain:GetMod('ThingHelper'):GetThing('GOW_Lua_Inventory'):GetBuilding() == nil then
			ThingMgr:AddBuildingThing(0,"GOW_Building_Inventory", World.map)
		end
	end
end

function GOWMAIN.OnDayChange()
	GOWMAIN:GetRankRewardOnDay()
end

function GOWMAIN:GetGameMode(bool)
	local gGM = CS.XiaWorld.g_emGameMode
	local GameWatch = CS.GameWatch.Instance
	if World.GameMode == gGM.Build or World.GameMode == gGM.Fight or GameWatch.NewbeeMode == true or GameWatch.LoadFile == ".Teach." then
		if bool == true then
			world:ShowMsgBox( "Đang trong trạng thái không thể tiến hành thao tác", "Vô pháp thao tác" )
		end
		return false
	end
	return true
end

function GOWMAIN:OnSetHotKey()
	local HotKey = {
		{ID = "GOW_UI_Main_DragItems" , Name = "DragItems" , Type = "Mod", InitialKey1 = "RightControl" },
	};
	return HotKey;
end

function GOWMAIN:OnHotKey(ID,state)
	if state == "down" then
		if ID == "GOW_UI_Main_DragItems" then
			GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Storage"):DragItems()
			return nil
		end
	end
end

function GOWMAIN:GetRankReward()	
	local levellist = {
		{500,			"Đồng",						0.01,		1		},
		{1000,			"Bạc",						0.03,		2		},
		{2000,			"Vàng",						0.06,		2		},
		{5000,			"Bạch Kim",					0.1,		3		},
		{10000,			"Kim Cương",				0.15,		3		},
		{20000,			"Cao Thủ",					0.25,		4		},
		{50000,			"Thách Đấu",				0.4,		4		},
		{100000,		"Chiến Cuồng",				0.6,		5		},
		{150000,		"Chiến Thần",				0.8,		5		},
		{200000,		"Tông Sư",					1.0,		6		},
		{300000,		"Chấn Cổ",					1.2,		7		},
		{500000,		"Vô Song",					1.5,		8		},
		{700000,		"Thiên nhân",				2.0,		9		},
		{999999999,		"Nhập Thánh",				3.0,		10		},
		{999999999999,	"Hợp Đạo",					5.0,		10		},
	}	
	local level = GOWMAIN:AddRankLevelNum()
	return levellist[level]
end

function GOWMAIN:AddKNBNum(cost,bool)
	local cost = cost or 0
	if savelist["Get_KNB1"] == nil then
		savelist["Get_KNB1"] = "5000"
	end
	local Get_KNB1 = tonumber(savelist["Get_KNB1"])
	local Get_KNB2 = savelist["Get_KNB2"] or 0
	local KNB = Get_KNB1 + Get_KNB2
	local KNBReward = cost * GOWMAIN:GetRankReward()[3]
	local cost = cost + math.max(0, KNBReward)
	LS1 = LS1 + cost 
	KNB = KNB+LS1
	KNB = tonumber(string.format("%.2f", KNB))
	savelist["Get_KNB1"] = string.format("%.0f",math.floor(KNB))
	savelist["Get_KNB2"] = KNB - savelist["Get_KNB1"]
	LS1 = 0
	if bool ==  true then
		MessageMgr:AddMessage(9264,nil,"Ngươi được thưởng thêm [color=#FF6600]"..string.format("%.2f", KNBReward).." KNB[/color]", -1,0, 0)
	end
	return KNB,KNBReward
end

function GOWMAIN:AddRankExperienceNum(cost)
	local cost = cost or 0
	local RankExp = savelist["Get_RankExp"] or 0
	LS2 = LS2 + cost
	RankExp = LS2 + RankExp	
	local Exp = GOWMAIN:GetRankReward()[1]
	if RankExp >= Exp then
		GOWMAIN:AddRankLevelNum(1)
		local title = ""
		for k,v in pairs(#GOWMAIN:GetRankReward()+1) do
			if k == GOWMAIN:AddRankLevelNum() then
				title = v[2]
			end
		end	
		MessageMgr:AddMessage(9264,nil,"Xếp hạng của ngươi đã được tăng lên một bậc --- [color=#FF6600][ Rank : "..title.." ][/color]", -1,0, 0)
	end	
	savelist["Get_RankExp"] = RankExp
	LS2 = 0
	return RankExp
end

function GOWMAIN:AddRankLevelNum(cost)
	local cost = cost or 0
	local Get_RankLevel = tonumber(savelist["Get_RankLevel"]) or 0
	local ranklevel = math.max(1,Get_RankLevel/25)
	LS3 = LS3 + cost 
	ranklevel = ranklevel + LS3
	ranklevel = math.min(15, ranklevel)
	if cost ~= nil and cost ~= 0 then
		GameMain:GetMod("Windows"):CreateWindow("GOW_UI_Window_Main"):SetKNBDesc()
	end
	savelist["Get_RankLevel"] = string.format("%.0f",ranklevel*25)
	LS3 = 0
	return ranklevel
end

function GOWMAIN:OnGetRankLevelDesc(progressbar)	
	local list = GOWMAIN:GetRankReward()
	local Experience = GOWMAIN:AddRankExperienceNum()
	local NeedNumber = list[1]
	local ThingName = list[2]
	local Addition = list[3]
	local Count = list[4]
	local LevelValue = (Experience/NeedNumber)*100
	local RankTooltips = ""
	RankTooltips = RankTooltips.."[color=#FF6600][ Rank ] : "..ThingName.."[/color]"
	RankTooltips = RankTooltips.."\n[color=#FF8C00][ AllReward ] : +"..math.floor(Addition*100).."％ (KNB)[/color]"
	RankTooltips = RankTooltips.."\n[color=#FF8C00][ Quest ] : tỷ lệ tăng thêm số lượng Nhiệm vụ danh mục, tăng phần thưởng đãi ngộ mỗi ngày.[/color]"
	local progressbar = progressbar
	if progressbar ~= nil then
		progressbar.value = LevelValue
	end
	return LevelValue, RankTooltips
end

function GOWMAIN:GetRankRewardOnDay()
	local list = {
		{"Item_DelicacyFood",10},
		{"Item_LingStone",5},
		{"Item_LingWater",1}
	}
	local rank = GOWMAIN:AddRankLevelNum()
	local itemname = nil
	local count = 0
	local newitem = nil
	local desc = "Đãi ngộ mỗi ngày (Rank: "..rank.."):"
	local knbadv = rank*2

	for k,v in pairs(list) do
		itemname = v[1]
		count = v[2] * rank
		if itemname ~= nil then
			newitem = ItemRandomMachine.RandomItem(itemname,nil,1,1,1,count)
			local check = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Storage"):FindItemInBuilding(itemname)
			if check ~= nil then
				GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Storage"):SubItemInBuilding(itemname,-count)
			else			
				GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Storage"):Classify_SaveItems(newitem)
			end
			desc = desc.."\n[color=#FF6600]"..newitem:GetName().." ("..count..")[/color]"
		end
	end
	GOWMAIN:AddKNBNum(knbadv)
	desc = desc.."\n[color=#FF6600]Kim nguyên bảo ("..knbadv..")[/color]"
	MessageMgr:AddMessage(9264,nil,desc, -1,0, 0)
end

function GOWMAIN:GetItemCountInMap(name)	
	local itemlist = World.map.Things:FindItems(nil, 50, 999999, name, 0, nil, 0, 9999, nil, false, false)
	local count = 0
	if itemlist then
		for k,v in pairs(itemlist) do
			count = count + v.Count
		end
	end
	return count
end

function GOWMAIN:CreateItems_SaveInStorage(itemname,count,minrate,maxrate)
	local itemname = itemname
	local count = count or 1
	local minrate = minrate or 1
	local maxrate = maxrate or 12
	if itemname ~= nil then
		local newitem = ItemRandomMachine.RandomItem(itemname,nil,minrate,maxrate,1,1)
		local building = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Storage"):GetBuilding()
		for i=1,count do
			building.Bag:AddItem(newitem)
		end
	end
end
function GOWMAIN:CreateItems_SaveInInventory(itemname,count)
	local itemname = itemname
	local count = count or 1
	if itemname ~= nil then
		local newitem = ItemRandomMachine.RandomItem(itemname,nil,1,1,1,count)
		local check = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):FindItemInBuilding(itemname)
		if check ~= nil then
			GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):SubItemInBuilding(itemname,-count)
		else			
			GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):AddItemInBuilding(newitem)
		end
	end
end

function GOWMAIN:GetItemPropertyByNpc(npc,property)
	for k,v in pairs(npc.Bag.m_lisItems) do
		if v.EquptData ~= nil and v.EquptData.Count > 0 then
			for i=0,v.EquptData.Count-1 do
				if v.EquptData[i].name == property then
					return v.EquptData[i],v.EquptData,v
				end
			end
		end
	end
end

function GOWMAIN:AddFaBaoShuXing(item,sxname,num)
	local item = item
	local sxname = sxname
	local num = num
	if item.Fabao ~= nil and sxname ~= nil and num ~= nil then
		local fabao = item.Fabao
		fabao:SetProperty(sxname, fabao:GetProperty(sxname)+num)
	end
end

function GOWMAIN:MiBaoAbility(item,Ability)	
	local gA = CS.XiaWorld.Fight.g_emFabaoSpecialAbility
	local Ability = Ability
	if Ability == nil then
		local Alist = {"HitCountAddDamage","FlyDamageAddP","HitCountCostSkill","AtkRateDamageAddp","HitSameFabaoAndEffect","HitCountAddMirror","HitAddRecovery","FunctionEffectPower","HitCountAddSubColdDown","MultiKillAddPowerUp","DanCountAddPowerUp","Sync_AddFlag","Sync_AddEquptData","Sync_AddEquptDataModifier","AgeAddPowerUp","FristHitPowerUp","LastLingCostPowerUp"}
		Ability = gA[Alist[WorldLua:RandomInt(1,#Alist+1)]]
	end
	local data = {Kind = Ability}
	local fParam1,fParam2,nParam1,nParam2,sParam1,sParam2,Desc

	if Ability == gA.HitCountAddDamage then
		nParam1 = WorldLua:RandomInt(10,21)	
		sParam1 = "TheWholeBody"	
		sParam2 = "FivePoison"			
		Desc = "Mỗi "..nParam1.." lần công kích người tu hành bản thể, sẽ xuyên thấu hộ thuẫn tạo thành thêm vào thương tổn."
	elseif Ability == gA.FlyDamageAddP then
		fParam1 = WorldLua:RandomFloat(0.01,0.03)	
		Desc = "Pháp bảo sau mỗi giây phi hành, cơ sở uy lực liền đề cao "..string.format("%.1f",fParam1*100).."％, phản hồi sẽ về 0."
	elseif Ability == gA.HitCountCostSkill then
		nParam1 = WorldLua:RandomInt(8,16)		
		local Skilldef,FSSM = GOWMAIN:CreateSkill()	
		sParam1 = Skilldef.Name		
		Desc = "Mỗi "..nParam1.." lần công kích sẽ đối với mục tiêu phát động một lần "..FSSM
		if Skilldef.Value2 ~= nil and Skilldef.Value2 > 0 then
			Desc = Desc.." liên tục "..string.format("%.1f",Skilldef.Value2).." giây"
		end
	elseif Ability == gA.CantAttack then
		Desc = "Vờn quanh quanh thân sẽ không chủ động tiến công, chuyên chú phòng ngự."
	elseif Ability == gA.AtkRateDamageAddp then
		local Random = WorldLua:RandomInt(1,10)
		if Random <= 6 then
			fParam1 = WorldLua:RandomFloat(0.3,1.05)	
			fParam1 = math.min(fParam1,1)				
			fParam2 = 1*(1/fParam1)	
			nParam1 = 0			
			local wuxing1 = {"Jin","Mu","Shui","Huo","Tu"}
			local wuxing2 = { "Kim", "Mộc", "Thủy", "Hỏa", "Thổ" }
			local Random2 = WorldLua:RandomInt(1,#wuxing1+1)
			sParam1 = wuxing1[Random2]		
			Desc = "Đối "..wuxing2[Random2].." thuộc tính mục tiêu có "..string.format("%.0f",fParam1*100).."% tỷ lệ gia tăng "..string.format("%.0f",fParam2*100).."% thương tổn."
		elseif Random <= 10 then
			nParam1 = WorldLua:RandomInt(1,3)	
			if nParam1 == 1 then
				fParam1 = WorldLua:RandomFloat(0.05,1.05)	
				fParam1 = math.min(fParam1,1)				
				fParam2 = 0.5*(1/fParam1)	
				Desc = "Công kích địch quân bản thể, có "..string.format("%.0f",fParam1*100).."% tỷ lệ tạo thành "..string.format("%.1f",1+fParam2).." lần thương tổn."
				if WorldLua:CheckRate(0.3) then
					nParam2 = WorldLua:RandomInt(1,3) 		
					local D = ""		
					if nParam2 ==  1 then
						fParam1 = WorldLua:RandomFloat(0.005,0.012)	
						fParam2 = 0.12*(0.012/fParam1)	
						fParam2 = WorldLua:RandomFloat(fParam2*0.8,fParam2*1.5)	
						D = "hiện tại"
					elseif nParam2 ==  2 then
						fParam1 = WorldLua:RandomFloat(0.001,0.007)	
						fParam2 = 0.4*(0.007/fParam1)	
						fParam2 = WorldLua:RandomFloat(fParam2*0.8,fParam2*1.5)	
						D = "lớn nhất"
					end
					Desc = "Công kích địch quân bản thể, có "..string.format("%.1f",fParam1*100).."% tỷ lệ thêm vào tạo thành mục tiêu "..D.." linh khí "..string.format("%.1f",fParam2*100).."% phụ gia thương tổn."
				end
			elseif nParam1 == 2 then
				fParam1 = WorldLua:RandomFloat(0.05,1.05)	
				fParam1 = math.min(fParam1,1)			
				fParam2 = 0.5*(1/fParam1)	
				Desc = "Cùng pháp bảo đánh nhau chết sống, tạo thành "..string.format("%.0f",fParam1*100).."% tỷ lệ tạo thành "..string.format("%.1f",1+fParam2).." lần thương tổn."
			end
		end
	elseif Ability == gA.HitSameFabaoAndEffect then
		nParam1 = WorldLua:RandomInt(8,18)	
		nParam2 = 1 
		Desc = "Mỗi "..nParam1.." lần công kích cùng một cái pháp bảo, có thể làm cho pháp bảo đó mất đi hiệu lực, duy trì thời gian cùng với phẩm giai có quan hệ."
	elseif Ability == gA.HitCountAddMirror then
		nParam1 = WorldLua:RandomInt(3,8)	
		nParam2 = math.floor(WorldLua:RandomInt(4,8)*(nParam1/8))	
		fParam1 = nParam1*3-nParam2			
		Desc = "Mỗi "..nParam1.." lần công kích, sinh ra "..nParam2.." đạo pháp bảo phân hình, duy trì "..fParam1.." giây."
	elseif Ability == gA.HitAddRecovery then
		fParam1 = WorldLua:RandomFloat(0.08,0.15)
		Desc="Tạo thành thương tổn "..string.format("%.0f",fParam1*100).."% sẽ bổ sung pháp bảo tự thân linh khí."
	elseif Ability == gA.FunctionEffectPower then
		nParam1 = -1	
		fParam1 = WorldLua:RandomFloat(0.03,0.08)	
		nParam2 = 1		
		local Desc2 = "Khỏe mạnh"
		local Desc3 = "giảm"
		if WorldLua:CheckRate(0.3) then
			nParam1 = WorldLua:RandomInt(6,12)	
			Desc2s = {"Đau đớn", "Ý thức", "Kinh mạch", "Di chuyển", "Thân thủ", "Cảm giác"}
			Desc2 = Desc2s[nParam1-5]
		end
		if nParam1 > 6 then
			nParam2 = 0
			Desc3 = "tăng"
		end
		Desc = Desc2.." giá trị mỗi "..Desc3.." 1%, pháp bảo uy lực gia tăng "..string.format("%.1f",fParam1*100).."%"
	elseif Ability == gA.HitCountAddSubColdDown then
		nParam1 = WorldLua:RandomInt(1,11)			
		fParam1 = nParam1/2			
		Desc = "Mỗi "..nParam1.." lần công kích sẽ giảm bớt "..fParam1.." giây kỹ năng hồi chiêu."
	elseif Ability == gA.MultiKillAddPowerUp then
		local Random = WorldLua:RandomInt(4,12)	
		nParam1 = Random*6		
		fParam1 = WorldLua:RandomFloat(0.08,0.12)*(6/Random)	
		Desc = "Mỗi khi đánh chết một cái sinh linh uy lực đề cao "..string.format("%.0f",fParam1*100).."%, tối đa "..nParam1.." tầng. Nếu một ngày chưa uống huyết liền sẽ hiệu quả sẽ về 0"
	elseif Ability == gA.DanCountAddPowerUp then
		fParam1 = WorldLua:RandomFloat(0.03,0.07)
		Desc = "Mỗi khi dùng qua một loại đan dược, uy lực đề cao "..string.format("%.0f",fParam1*100).."%"
	elseif Ability == gA.Sync_AddFlag then
		sParam1 = "FLAG_ITEM_RESURRECTION"	
		nParam1 = 1
		if item ~= nil then
			item:AddSpecialFlag(g_emNpcSpecailFlag[sParam1],1)
		end
		Desc = "Lấy tự bạo pháp bảo làm đại giới, ngăn cản một lần tử vong cùng khôi phục sở hữu thương tổn."
	elseif Ability == gA.Sync_AddEquptData then
		local fuwenlist = {"NpcFight_FabaoLingRecoverAddP","NpcFight_FabaoRepelDistanceAddV","NpcFight_FabaoFlySpeedAddP","NpcLingMaxValue","NpcFight_FabaoPowerAddP","NpcFight_FabaoTurnSpeedAddP"}
		if item ~= nil then
			sParam1 = fuwenlist[WorldLua:RandomInt(1,#fuwenlist+1)]
			fParam2 = WorldLua:RandomFloat(0.15,0.45)
			GOWMAIN:AddEquptData(item,sParam1,nil,fParam2,1,true)
			Desc = "Từ căn bản nâng lên cao tự thân "..CS.XiaWorld.PropertyMgr.Instance:GetDef(sParam1).DisplayName..string.format("%.0f",fParam2*100).."%"
		end
	elseif Ability == gA.Sync_AddEquptDataModifier then
		if item ~= nil then
			local modifiers = {"HoThe","NguKhi","ThuatPhap","ChienDau","LuyenKhi","LuyenDan","KhiCam","TranPhap"}
			sParam1 = "GOW_Modifier_Mibao_"..modifiers[WorldLua:RandomInt(1,#modifiers+1)]
			local modifierdef = CS.XiaWorld.ModifierMgr.Instance:GetDef(sParam1)
			sParam2 = WorldLua:RandomInt(3,16)
			item:AddEquiptData(nil, 0, 0, 0, 0, g_emNpcSpecailFlag.None, sParam1, true)
			Desc = modifierdef.DisplayName.." kỹ năng hạn mức cao nhất đề cao "..sParam2.."."
		end
	elseif Ability == gA.AgeAddPowerUp then
		fParam1 = WorldLua:RandomInt(3,7)		
		fParam2 = WorldLua:RandomFloat(fParam1/10,fParam1/15)	
		Desc = "Tại người sử dụng trải qua mỗi "..string.format("%.0f",fParam2*100).."% tổng tuổi thọ, thọ mệnh càng tiếp cận cực hạn thì pháp bảo uy lực càng lớn"
	elseif Ability == gA.FristHitPowerUp then
		fParam1 = WorldLua:RandomFloat(2,7)
		Desc = "Bí bảo lần đầu tiên công kích uy lực gia tăng "..string.format("%.1f",fParam1*100).." lần, pháp bảo bổ sung linh khí thì về 0"
	elseif Ability == gA.LastLingCostPowerUp then
		nParam1 = WorldLua:RandomInt(8800,23333)
		fParam1 = WorldLua:RandomFloat(0.06,0.15)
		fParam2 =  WorldLua:RandomFloat(5,15)
		Desc="Mỗi tiêu hao "..string.format("%.0f",nParam1).." điểm linh khí, thương tổn đề cao "..string.format("%.0f",fParam1*100).."%, tối cao đề cao "..string.format("%.0f",fParam2*100).."%. Pháp bảo bổ sung linh khí thì về 0"
	end
	if fParam1 ~= nil then
		data.fParam1 = fParam1
	end
	if fParam2 ~= nil then
		data.fParam2 = fParam2
	end
	if nParam1 ~= nil then
		data.nParam1 = nParam1
	end
	if nParam2 ~= nil then
		data.nParam2 = nParam2
	end
	if sParam1 ~= nil then
		data.sParam1 = sParam1
	end
	if sParam2 ~= nil then
		data.sParam2 = sParam2
	end
	if Desc ~= nil then
		data.Desc = Desc
	end
	if item ~= nil then
		item.Fabao:AddAbilityData(data)
		return	data
	else
		if Ability  ~= gA.Sync_AddFlag or Ability  ~= gA.Sync_AddEquptData or Ability  ~= gA.Sync_AddEquptDataModifier then
			return	data
		end 
	end
end

function GOWMAIN:CreateSkill(SkillKind, ElementKind,DisplayName,SingTime,CD,Value,Value2,Level)		
	local K = CS.XiaWorld.Fight.g_emFightSkillKind
	local SkillKind = SkillKind
	if SkillKind == nil then
		local KKinds = {K.Damage,K.Health,K.Fabao,K.Skill,K.Sheild}
		local Random = WorldLua:RandomInt(1,#KKinds+1)
		SkillKind = KKinds[Random]
	end
	local KTName = "Tu tiên thuật pháp"

	local E = g_emElementKind
	local EKind = ElementKind
	if ElementKind == nil or EKind == E.Chaos then
		local EKinds = {E.None,E.Jin,E.Mu,E.Shui,E.Huo,E.Tu}
		EKind = EKinds[WorldLua:RandomInt(1,#EKinds+1)]
	end

	local Level = Level or WorldLua:RandomInt(1,13)
	local Rskill = FightMgr.SkillTemplate:RandomNewDef(Level,SkillKind,EKind,nil)

	local ETNames = { "Nguyên linh", "Thái thanh", "Đại nguyên", "Thiên quang", "Thần ẩn", "Huyền quang", "Vô cực" }	
	if Rskill.Element == E.Jin then
		ETNames = { "Kim sát", "Vạn kim", "Kim quang", "Huyền kim", "Toái kim", "Kim châm", "Diệu quang" }	
	elseif Rskill.Element == E.Mu then
		ETNames = { "Thiên mộc", "Bích linh", "Huyền nguyên", "Thông u", "Đan hà", "Tham thiên", "Kiêm gia" }
	elseif Rskill.Element == E.Shui then
		ETNames = { "Huyền băng", "Hắc thủy", "Thánh tuyền", "Huyền âm", "Bích ba", "Hạo miểu", "Huyền ba" }
	elseif Rskill.Element == E.Huo then
		ETNames = { "Đại nhật", "Huyền viêm", "Xích diễm", "Phần thiên", "Nhiên hồn", "Liệu nguyên", "Chước hồn" }
	elseif Rskill.Element == E.Tu then
		ETNames = { "Hậu đức", "Phược địa", "Thiên quâ", "Trạc hồn", "Huyền hoàng", "Thiên Bảo", "Vô lượng" }
	end

	local KTNames = {}
	local KTDesc = ""
	if Rskill.Kind == K.Damage then
		KTNames = { "Trảm tiên thuật", "Phá diệt chú", "Thứ hồn thuật" }
		KTDesc = "Thương tổn pháp thuật"
	elseif Rskill.Kind == K.Health then
		KTNames = { "Hồi linh chú", "Liệu dũ thuật", "Chỉ thương pháp", "Thiên dũ thuậ", "Dũ linh thuật" }
		KTDesc = "Trị liệu pháp thuật"
	elseif Rskill.Kind == K.Fabao then
		KTNames = { "Kiếm sát", "Phụ linh" }
		KTDesc = "Pháp bảo tăng cường pháp thuật"
	elseif Rskill.Kind == K.Skill then
		KTNames = { "Chiến pháp", "Chân pháp", "Linh chú" }
		KTDesc = "Thuật pháp tăng cường pháp thuật"
	elseif Rskill.Kind == K.Sheild then
		KTNames = { "Hộ thể chú", "Hộ thân pháp", "Nguyên cương thuật", "Huyết thuẫn", "Linh thuẫn" }
		KTDesc = "Hộ thuẫn tăng cường pháp thuật"
	end

	KTName = ETNames[WorldLua:RandomInt(1,#ETNames+1)]..KTNames[WorldLua:RandomInt(1,#KTNames+1)]		

	Rskill.DisplayName = KTName
	if DisplayName ~= nil then
		Rskill.DisplayName = DisplayName
	end 
	if SingTime ~= nil and tonumber(SingTime) then
		Rskill.SingTime = SingTime
	end
	if CD ~= nil and tonumber(CD) then
		Rskill.CD = CD
	end
	if Value ~= nil and tonumber(Value) then
		Rskill.Value = Value
	end
	if Value2 ~= nil and tonumber(Value2) then
		Rskill.Value2 = Value2
	end

	return Rskill,KTDesc
end

function GOWMAIN:AddEquptData(Item,Fuwen,Value,Value2,At,Hide)
	if Item == nil then
		return nil
	end
	local FuWenList = {
		{"NpcFight_BaseHitChance",				"addp",		0.5,	0	},
		{"NpcFight_BaseDodgeChance",			"addp",		0.5,	0	},
		{"NpcFight_FabaoPowerAddP",				"addp",		0.12,	1	},
		{"NpcFight_FabaoLingRecoverK",			"addv",		0.02,	0	},
		{"NpcFight_FabaoLingRecoverAddP",		"addv",		0.02,	1	},
		{"NpcFight_FabaoFlySpeedAddP",			"addp",		0.05,	1	},
		{"NpcFight_FabaoMaxLingAddP",			"addp",		0.1,	1	},
		{"NpcFight_FabaoRepelDistanceAddV",		"addv",		0.02,	0	},
		{"NpcFight_FabaoRepelResistanceAddV",	"addv",		0.02,	0	},
		{"NpcFight_FabaoTurnSpeedAddP",			"addp",		0.05,	0	},
		{"NpcFight_SpellPowerAddP",				"addp",		0.15,	1	},
		{"NpcFight_SpellLingCostAddP",			"addp",		-0.1,	0	},
		{"NpcFight_SpellCastTimeAddP",			"addp",		-0.05,	0	},
		{"NpcFight_ShieldResistanceToJin",		"addv",		0.03,	0	},
		{"NpcFight_ShieldResistanceToMu",		"addv",		0.03,	0	},
		{"NpcFight_ShieldResistanceToShui",		"addv",		0.03,	0	},
		{"NpcFight_ShieldResistanceToHuo",		"addv",		0.03,	0	},
		{"NpcFight_ShieldResistanceToTu",		"addv",		0.03,	0	},
		{"NpcFight_ShieldConversionRate",		"addv",		0.02,	0	},
		{"NpcFight_ShieldConversionRateAddP",	"addv",		0.05,	0	},
		{"ComfyTMin",							"addp",		-0.1,	0	},
		{"ComfyTMax",							"addp",		0.15,	0	},
		{"ToleranceTMin",						"addp",		-0.1,	0	},
		{"ToleranceTMax",						"addp",		0.15,	0	},
		{"BaseEmotionAddV",						"addv",		10,		0	},
		{"MindStateBaseValue",					"addv",		5,		0	},
		{"LingAbsorbSpeed",						"addp",		0.5,	1	},
		{"NpcLingMaxValue",						"addp",		0.5,	1	},
		{"GodPenaltyAddV",						"addv",		-5,		0	},
		{"AbilityLvAddV",						"addv",		-5,		0	},
		{"AgeCostSpeed",						"addp",		-0.05,	1	},
		{"GlobalEfficiency",					"addp",		0.5,	1	},
		{"NpcFight_SpellCoolDownAddP",			"addp",		-0.01,	0	},
		{"RecoveryPower",						"addp",		0.8,	0	},
		{"IntelligenceSkillEXPConstant",		"addp",		0.7,	0	},
		{"InspirationCoefficient",				"addp",		0.7,	0	},
		{"PotentialOfBasepracticeAddValue",		"addv",		0.7,	0	},
		{"MaxAccumulativeLingAddV",				"addv",		0.3,	0	},
		{"DeepPracticeSpeedSpecialCoefficient",	"addv",		0.5,	0	},
		{"AgeCostSpeed",						"addp",		-0.05,	0	},
		{"NpcFight_SneakValue",					"addv",		0.1,	0	},
		{"ExperiencePrestigeAddP",				"addv",		0.1,	0	},
		{"ExperienceFindSpeedAddV",				"addv",		0.1,	0	},
		{"NpcFight_ZhenKeyPointNum",			"addv",		0.05,	0	},
		{"NpcFight_ZhenEnginePower",			"addv",		0.05,	0	},
		{"GodCity_MaxResident",					"addv",		10,		0	},
		{"GodCity_MaxCoreBeliever",				"addv",		0.3,	0	},
		{"GodCity_PracticeEffect",				"addv",		0.1,	0	},
		{"AgeCostSpeed",						"addp",		-0.05,	0	},
		{"FabaoMake_SpeedAddV",					"addv",		0.1,	0	},
		{"FabaoMake_SuccessRateAddV",			"addv",		0.1,	0	},
		{"FabaoMake_LingInheritRateAddV",		"addv",		0.1,	0	},
		{"FabaoMake_TwelveRateChance",			"addv",		0.1,	0	},
		{"DanMake_Speed",						"addv",		0.02,	0	},
		{"DanMake_SpeedAddV",					"addv",		0.05,	0	},
		{"DanMake_SuccessRate",					"addv",		0.03,	0	},
		{"DanMake_SuccessRateAddV",				"addv",		0.05,	0	},
		{"DanMake_Yield",						"addv",		0.02,	0	},
		{"DanMake_YieldAddP",					"addv",		0.04,	0	}
	}
	local Fuwen = Fuwen
	if Fuwen ~= nil then
		for k,v in pairs(FuWenList) do
			if v[1] == Fuwen then
				Fuwen = v
			end
		end
	else
		Fuwen = FuWenList[WorldLua:RandomInt(1,#FuWenList+1)]
	end
	if Value ~= nil and tonumber(Value) then	
		Fuwen[3] = Fuwen[3]*Value
	end
	if Value2 ~= nil and tonumber(Value2) then	
		Fuwen[3] = Value2
	end
	local Hide = Hide
	if Hide == nil then
		Hide = false
	end
	local addv,addp,baddv,baddp = 0,0,0,0
	if Fuwen[2] == "addv" then
		addv = Fuwen[3]
		if At ~= nil and At >= 1 and Fuwen[4] > 0 then
			addv = 0
			baddv = Fuwen[3]
		end
	elseif Fuwen[2] == "addp" then
		addp = Fuwen[3]
		if At ~= nil and At >= 1 and Fuwen[4] > 0 then
			addp = 0
			baddp = Fuwen[3]
		end
	end

	Item:AddEquiptData(Fuwen[1],addv,addp,baddp,baddp,g_emNpcSpecailFlag.None,nil,Hide)
	return Fuwen[1]
end

function GOWMAIN:AddChaosStoneBuff(Item,Fuwen,Value)
	local item = Item
	if item == nil then
		return nil
	end
	local cslist = {
	{"GOW_Property_GodBuff_Hang","GOW_Modifier_GodBuff_Hang"},
	{"GOW_Property_GodBuff_Dao","GOW_Modifier_GodBuff_Dao"},
	{"GOW_Property_GodBuff_Bao","GOW_Modifier_GodBuff_Bao"},
	{"GOW_Property_GodBuff_Thuat","GOW_Modifier_GodBuff_Thuat"},
	{"GOW_Property_GodBuff_Linh","GOW_Modifier_GodBuff_Linh"}
	}
	local Random = WorldLua:RandomInt(1,#cslist+1)
	local fuwen = Fuwen or cslist[Random][1]
	local value = Value or WorldLua:RandomFloat(18,24)
	
	for k,v in pairs(cslist) do
		if v[1] == fuwen then
			item:AddEquiptData(v[1],value,0,0,0,g_emNpcSpecailFlag.None,v[2],false)
			return v[1]
		end
	end
end













