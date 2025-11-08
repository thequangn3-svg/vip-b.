local Windows = GameMain:GetMod("Windows");
local tbWindow = Windows:CreateWindow("GOW_UI_Window_Boss")
local BOSS = GameMain:GetMod("GOW_Lua_Boss")
local tbEvent = GameMain:GetMod("_Event");
local savelist = savelist or {}
local flag1,flag2 = false,0 
local flag_miniBoss = false 
local selected_miniboss = nil 


function tbWindow:OnInit()
	self.window.contentPane =  UIPackage.CreateObject("GOW", "GOW_UI_Window_Boss");
	self.window.closeButton = self:GetChild("frame"):GetChild("bnt_close");
	
	self.window:Center();
	local a = self.window.position;
	self.window:SetPosition(a.x+50,300,a.x+50);

	self.frame = self:GetChild("frame")
	self.labelCall = self:GetChild("labelCall")
	self.labelconfirm = self:GetChild("confirm")
	self.lablelist = self:GetChild("lablelist") 
	self.list1 = self.lablelist:GetChild("list1") 
	self.labelconfirm.visible = false

	self.callboss_bnt1 = self.labelCall:GetChild("bnt_1")
	self.callboss_bnt2 = self.labelCall:GetChild("bnt_2")
	self.callboss_bnt3 = self.labelCall:GetChild("bnt_3")

	self.confirm_bnt1 = self.labelconfirm:GetChild("bnt1") 
	self.confirm_bnt2 = self.labelconfirm:GetChild("bnt2") 


	self.callboss_bnt1.onClick:Set(function()
		tbWindow:OnShowUpdate()
		if flag1 then
			flag2 = 1
			tbWindow:ShowLabelConfirm()
		else
			world:ShowMsgBox("Bùa chú triệu hồi không đủ số lượng yêu cầu", "Thông báo")
		end
	end)
	self.callboss_bnt2.onClick:Set(function()
		tbWindow:OnShowUpdate()
		if flag1 then
			flag2 = 2
			tbWindow:ShowLabelConfirm()
		else
			world:ShowMsgBox("Bùa chú triệu hồi không đủ số lượng yêu cầu", "Thông báo")
		end
	end)
	self.callboss_bnt3.onClick:Set(function()
		tbWindow:OnShowUpdate()
		if flag1 then
			flag2 = 3
			tbWindow:ShowLabelConfirm()
		else
			world:ShowMsgBox("Bùa chú triệu hồi không đủ số lượng yêu cầu", "Thông báo")
		end
	end)


	self.confirm_bnt2.onClick:Set(function() 
		flag2 = 0
		selected_miniboss = nil
		tbWindow:HideLabelConfirm()
	end)
	self.confirm_bnt1.onClick:Set(function() 
		if selected_miniboss == nil then
			GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):SubItemInBuilding("Item_Forge_Craft_BossCard",savelist["Boss_Price"])
			if flag2 == 1 then
				self.window:Hide()
				BOSS:CallBoss("Boss_Long")
			elseif flag2 == 2 then
				self.window:Hide()
				BOSS:CallBoss("Boss_Feng")
			elseif flag2 == 3 then
				self.window:Hide()
				BOSS:CallBoss("Boss_Zhulong")
			end	
		else	
			self.window:Hide()
			world:EnterUILuaMode("GOW_Lua_MiniBoss_SetPos",nil)
		end
	end)
end

function tbWindow:OnShowUpdate()
	local item = ThingMgr:GetDef(g_emThingType.Item, "Item_Forge_Craft_BossCard")
	local Count = 0
	
	local check = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):FindItemInBuilding("Item_Forge_Craft_BossCard")
	if check ~= nil then
		Count = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):GetItemCountInBuilding("Item_Forge_Craft_BossCard")
	end

	savelist["Boss_Price"] = 12 
	savelist["MiniBoss_Price"] = 7 
	local price1 = savelist["Boss_Price"]
	local price2 = savelist["MiniBoss_Price"]

	local color1 = ""
	if Count < price1 then
		color1 = "[color=#FF0000]" 
		flag1 = false
	else
		color1 = "[color=#00FF00]" 
		flag1 = true
	end

	local color2 = ""
	if Count < price2 then
		color2 = "[color=#FF0000]" 
		flag_miniBoss = false
	else
		color2 = "[color=#00FF00]" 
		flag_miniBoss = true
	end

	self.callboss_bnt1.tooltips = "\n[align=center]Triệu hoán Thượng cổ hung thú Giao Long\nYêu cầu: "..item.ThingName.."\n"..color1..""..Count.." / "..price1.."[/color][/align]\n"
	self.callboss_bnt2.tooltips = "\n[align=center]Triệu hoán Thượng cổ hung thú Hung Phượng\nYêu cầu: "..item.ThingName.."\n"..color1..""..Count.." / "..price1.."[/color][/align]\n"
	self.callboss_bnt3.tooltips = "\n[align=center]Triệu hoán Thượng cổ hung thú Chúc Long\nYêu cầu: "..item.ThingName.."\n"..color1..""..Count.." / "..price1.."[/color][/align]\n"

	local desc = "Đại hung thú mục tiêu chỉ là chiến thắng mà không phải đoạt nhân mạng. Chúng có sức mạnh tương quan dựa trên tổng thể sức mạnh tất cả mục tiêu đối địch cùng thần thông thượng thừa. Sau chiến thắng, chúng sẽ bỏ đi, vì thế hãy cố gắng giết chúng, đoạt lấy bảo vật."
	local lst = BOSS:GetlistMiniBoss()
	self.list1:RemoveChildren()
	for i=1,#lst do
		local box = self.list1:AddItemFromPool()
		box.icon = lst[i][2]
		bnt = box:GetChild("bnt1")
		bnt.tooltips = "\n[align=center]Triệu hoán đại hung thú ["..lst[i][3].."]\nYêu cầu: "..item.ThingName.."\n"..color2..""..Count.." / "..price2.."[/color]\n"..desc.."[/align]\n"

		bnt.onClick:Set(function()
			if flag_miniBoss then
				selected_miniboss = lst[i][1] 
				tbWindow:ShowLabelConfirm()
			else
				world:ShowMsgBox("Bùa chú triệu hồi không đủ số lượng yêu cầu", "Thông báo")
			end
		end)
	end
end

function tbWindow:OnShown()
	tbWindow.isShowing = true
	flag2 = 0
	selected_miniboss = nil
	tbWindow:HideLabelConfirm()
end

function tbWindow:OnUpdate(dt)
end

function tbWindow:OnHide()
	tbWindow.isShowing = false
	
end

function tbWindow:ShowLabelConfirm()
	self.labelconfirm.visible = true
	self.frame.touchable = false
	self.labelCall.touchable = false
	self.lablelist.touchable = false
	self.frame.grayed = true
	self.labelCall.grayed = true
	self.lablelist.grayed = true
end

function tbWindow:HideLabelConfirm()
	self.labelconfirm.visible = false
	self.frame.touchable = true
	self.labelCall.touchable = true
	self.lablelist.touchable = true
	self.frame.grayed = false
	self.labelCall.grayed = false
	self.lablelist.grayed = false
end

function BOSS:OnInit()
	tbEvent:RegisterEvent(g_emEvent.NpcDeath, BOSS.OnNpcDeath, "GOW_Lua_Boss");	
	tbEvent:RegisterEvent(g_emEvent.EquipUpdate, BOSS.OnEquipUpdate, "GOW_Lua_Boss")
end

function BOSS.OnNpcDeath(t,npc,obj)
	local npc = npc
	if world:GetFlag(npc,9259) == 9999 then
		BOSS:MiniBossDropItems(npc)
		savelist["MiniBoss_War"] = false

		local mpath = BOSS:GetListModPath()
		local robot = CS.XiaWorld.ThingMgr.Instance:AddPuppet(10*(1+savelist["MiniBoss_CuongDo"]/2),npc.Key);
		robot:SetName("Cực phẩm khôi lỗi")
		robot:SetDesc("Bởi chiến thắng thành tích, hệ thống gửi tặng một công cụ nhân khôi lỗi.")
		robot.Rate = 12
		robot:ChangeBeauty(48)
		local elem = {g_emElementKind.Jin, g_emElementKind.Mu, g_emElementKind.Shui, g_emElementKind.Huo, g_emElementKind.Tu}
		robot:SetElementKind(elem[WorldLua:RandomInt(1,#elem+1)]);
		robot.Author= "Kỳ trân các - khôi lỗi đại sư"
		robot:SetAutoDestroy(150*(1+savelist["MiniBoss_CuongDo"]/5))
		robot:AddNpcModPath(mpath)
		if robot.view ~= nil then
			robot.view.needUpdateMod = true;
		end
	end
end

function BOSS.OnEquipUpdate(t,npc,obj)
end

function BOSS:OnSave()
	return savelist
end

function BOSS:OnLoad(t)
	savelist = t or {}
end

function BOSS:OnStep(dt)
end

function BOSS:CheckWarProgress() 
	for k,v in pairs(Map.Things.m_lisNpcs) do
		if v.Camp == g_emFightCamp.Enemy and v.IsEliteEnemy  and string.find(v.Race.Name,"Race_MiniBoss_") and v.IsDeath == false then
			return false
		end
	end
	return true
end

function BOSS:CallMiniBoss(key) 
	GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):SubItemInBuilding("Item_Forge_Craft_BossCard",savelist["MiniBoss_Price"])
	if key == nil then
		key = Map:GetRandomInLifeArea(4)
	end
	if selected_miniboss == nil then
		return nil
	end
	local jyAnimal = selected_miniboss 

	local enpc = NpcMgr:CreateEliteEnemy(jyAnimal , key, World.map, 0,-1,-1);
	enpc.LuaHelper:ModifierProperty("ToleranceTMin",-999)
	enpc.LuaHelper:ModifierProperty("ToleranceTMax",999)	
	enpc.LuaHelper:ModifierProperty("ComfyTMin",-999)
	enpc.LuaHelper:ModifierProperty("ComfyTMax",999)
	enpc.LuaHelper:ModifierProperty("MaxAge",9999)
	enpc.LuaHelper:ModifierProperty("NpcFight_BaseHitChance",1)
	enpc.LuaHelper:ModifierProperty("NpcFight_BaseDodgeChance",0.7)
	enpc:SetName("Yêu Linh < "..enpc:GetName().." >")

	savelist["MiniBoss_War"] = true
	savelist["MiniBoss_CuongDo"] = WorldLua:RandomInt(8,20)
	BOSS:OnSetMiniBoss(enpc)
	enpc:AddModifier("GOW_Modifier_MiniBoss_spawn",1,false, 1,1000) 
end

function BOSS:OnSetMiniBoss(enpc)
	world:SetRandomSeed();
	local sxlist = {}	
	sxlist["ling"] = 1000
	sxlist["canhgioi"] = 2
	sxlist["fabao"] = 2
	sxlist["spell"] = 2
	sxlist["fabaonum"] = 2
	sxlist["fabaoling"] = 2
	sxlist["shield1"] = 2
	sxlist["shield2"] = 2	
			
	for k,v in pairs(Map.Things.m_lisNpcs) do
		if v.Camp == g_emFightCamp.Player and v.IsDisciple and v.Race.RaceType == g_emNpcRaceType.Wisdom then
			local nQ = v:GetProperty("NpcLingMaxValue")						
			local nW = v.PropertyMgr.Practice.LogicStage				
			local nE = v:GetProperty("NpcFight_FabaoPowerAddP")				
			local nR = v:GetProperty("NpcFight_SpellPowerAddP")				
			local nT = v:GetProperty("NpcFight_FabaoNum")					
			local nY = v:GetProperty("NpcFight_FabaoMaxLingAddP")			
			local nU = v:GetProperty("NpcFight_ShieldConversionRateAddP")	
			local nI = v:GetProperty("NpcFight_ShieldConversionRate")		
			sxlist["ling"] = (sxlist["ling"] + nQ)/2
			sxlist["canhgioi"] = (sxlist["canhgioi"] + nW)/2
			sxlist["fabao"] = (sxlist["fabao"] + nE)/2
			sxlist["spell"] = (sxlist["spell"] + nR)/2
			sxlist["fabaonum"] = (sxlist["fabaonum"] + nT)/2
			sxlist["fabaoling"] = (sxlist["fabaoling"] + nY)/2
			sxlist["shield1"] = (sxlist["shield1"] + nU)/2
			sxlist["shield2"] = (sxlist["shield2"] + nI)/2
		end
	end
	if enpc ~= nil then
		local cuongdo = savelist["MiniBoss_CuongDo"]
		local canhgioi = enpc.PropertyMgr.Practice.LogicStage
		local resist = math.min( 0.2 + cuongdo * 0.075 , 0.95)		
		enpc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToJin",resist);
		enpc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToMu",resist);
		enpc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToShui",resist);
		enpc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToHuo",resist);
		enpc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToTu",resist);
					
		local eling = enpc:GetProperty("YaoShou_BaseLing")						
		local egongji = enpc:GetProperty("YaoShou_BaseAttack")					
		local efabao = enpc:GetProperty("NpcFight_FabaoPowerAddP")				
		local espell = enpc:GetProperty("NpcFight_SpellPowerAddP")				
		local eshield1 = enpc:GetProperty("NpcFight_ShieldConversionRateAddP")	
		local eshield2 = enpc:GetProperty("NpcFight_ShieldConversionRate")		
			
		enpc.LuaHelper:ModifierProperty("YaoShou_BaseLing",sxlist["ling"]*(1.5+cuongdo/10))
		enpc.LuaHelper:ModifierProperty("YaoShou_BaseAttack",egongji*cuongdo)
		enpc.LuaHelper:ModifierProperty("NpcFight_FabaoPowerAddP",sxlist["fabao"]*(1+cuongdo/10))
		enpc.LuaHelper:ModifierProperty("NpcFight_SpellPowerAddP",sxlist["spell"]*(1+cuongdo/10))
		enpc.LuaHelper:ModifierProperty("NpcFight_ShieldConversionRateAddP",0,sxlist["shield1"]*(1+cuongdo/10))
		enpc.LuaHelper:ModifierProperty("NpcFight_ShieldConversionRate",sxlist["shield2"]*(1+cuongdo/10))
			
		enpc:AddLing(enpc:GetProperty("YaoShou_BaseLing")-enpc.LingV)
		world:SetFlag(enpc,9259,9999)
	end
end

function BOSS:CallBoss(boss)
	local map = World.map
	local boss_desc =
	{
		Boss_Long = XT("Giao Long đột kích"),
		Boss_Feng = XT("Hung Phượng đột kích"),
		Boss_Zhulong = XT("Chúc Long đột kích")
	}
	MessageMgr:AddMessage(9261, nil, boss_desc[boss], -1, 0, 0)
	map:CallBoss(boss, map:RandomBronGrid(), false)
	--rewward
	GameMain:GetMod("_GOW_MAIN"):AddKNBNum(300)
	GameMain:GetMod("_GOW_MAIN"):AddRankExperienceNum(50)
	world:ShowMsgBox("Bởi thưởng thức sự cam đảm cùng ủng hộ sĩ khí, hệ thống đặc biệt gửi tặng 300 KNB cùng 50 điểm kinh nghiệm xếp hạng.", "Thông báo")
end

function BOSS:MiniBossDropItems(npc)
	local list = BOSS:DropItemList()
	if npc ~= nil then
		local canhgioi = npc.PropertyMgr.Practice.LogicStage
		GameMain:GetMod("GOW_Lua_Quest"):EnemyDropKNB(npc,canhgioi)

		local lst = {}
		for k,v in pairs(list) do
			local tname = ThingMgr:GetDef(g_emThingType.Item,v[2])
			if WorldLua:CheckRate(v[1]) and tname then
				local count = 0
				if v[3] <= 0 then
					count = math.abs(v[3])
				else
					count = v[3]
				end
				table.insert(lst,{tname.ThingName,count})
				GameMain:GetMod("_GOW_MAIN"):CreateItems_SaveInInventory(v[2],count)
			end
		end
		if #lst > 0 then
			local desc = "Thành công tiêu diệt Yêu linh, thu chiến lợi phẩm:"
			for k,v in pairs(lst) do
				desc = desc.."\n"..v[1].."("..v[2]..")"
			end
			world:ShowMsgBox(desc.."\nVật phẩm đã được tự động lưu trữ\n(Kiểm tra tại: chế tạo / ghi chú)", "Thông báo")
		end
	end
end

function BOSS:GetlistMiniBoss() 
	local list = {
		{"Race_MiniBoss_JYBear","ui://ai7vaoe7wblpkml","Yêu hùng"}, 		
		{"Race_MiniBoss_JYBoar","ui://ai7vaoe7wblpkmm","Yêu trư"}, 		
		{"Race_MiniBoss_JYCat","ui://ai7vaoe7wblpkmn","Yêu miêu"},  		
		{"Race_MiniBoss_JYCattle","ui://ai7vaoe7wblpkmo","Yêu ngưu"},	 	
		{"Race_MiniBoss_JYChicken","ui://ai7vaoe7wblpkmp","Yêu kê"}, 		
		{"Race_MiniBoss_JYFrog","ui://ai7vaoe7wblpkmq","Yêu oa"},  		
		{"Race_MiniBoss_JYRabbit","ui://ai7vaoe7wblpkmr","Yêu thỏ"},  	
		{"Race_MiniBoss_JYSnake","ui://ai7vaoe7wblpkms","Yêu xà"},  		
		{"Race_MiniBoss_JYTiger","ui://ai7vaoe7wblpkmt","Yêu hổ"},  		
		{"Race_MiniBoss_JYTurtle","ui://ai7vaoe7wblpkmu","Yêu quy"},  	
		{"Race_MiniBoss_JYWolf","ui://ai7vaoe7wblpkmv","Yêu lang"}  		
	}
	return list
end

function BOSS:DropItemList()
	local lst1 = {
		"Item_Forge_Stone_PhapBao_ThanThach_1",
		"Item_Forge_Stone_PhapBao_ThanThach_2",
		"Item_Forge_Stone_PhapBao_ThanThach_3",
		"Item_Forge_Stone_ThanThach_4",
		"Item_Forge_Stone_ThanThach_5",
		"Item_Forge_Stone_ThanThach_6",
		"Item_Forge_Stone_PhapBao_BiBao_1",
		"Item_Forge_Stone_PhapBao_BiBao_2"
	}
	local lst2 = {"Light","Dark","Wind","Thunder","Water","Soul"}
	local truyenthuyet = lst1[WorldLua:RandomInt(1,#lst1+1)]
	local stone = "Item_Forge_Stone_PhapBao_"..WorldLua:RandomInt(1,12)
	local drug = "Item_Forge_Dan_Drug_"..WorldLua:RandomInt(1,24)
	local weapon = "Item_Forge_Mold_Weapon_"..lst2[WorldLua:RandomInt(1,#lst2+1)]
	local clothes = "Item_Forge_Mold_Clothes_"..WorldLua:RandomInt(1,11)
	local trousers = "Item_Forge_Mold_Trousers_"..WorldLua:RandomInt(1,11)
	local matWeapon = "Item_Forge_Craft_Group_Weapon_"..WorldLua:RandomInt(1,4)
	local matSkin = "Item_Forge_Craft_Group_Skin_"..WorldLua:RandomInt(1,4)
	local matCard = "Item_Forge_Craft_Group_Card_"..WorldLua:RandomInt(1,4)

	local droplist = {
		{ 0.001 , truyenthuyet , -1},
		{ 0.01 , stone , WorldLua:RandomInt(1,3)},
		{ 0.01 , stone , WorldLua:RandomInt(1,3)},
		{ 0.01 , stone , WorldLua:RandomInt(1,3)},
		{ 0.07 , weapon , -1},
		{ 0.07 , clothes , -1},
		{ 0.07 , trousers , -1},
		{ 0.3 , matWeapon , WorldLua:RandomInt(1,4)},
		{ 0.3 , matWeapon , WorldLua:RandomInt(1,4)},
		{ 0.3 , matSkin , WorldLua:RandomInt(1,4)},
		{ 0.3 , matSkin , WorldLua:RandomInt(1,4)},
		{ 0.3 , matCard , WorldLua:RandomInt(1,4)},
		{ 0.4 , matCard , WorldLua:RandomInt(1,4)},
		{ 0.5 , matCard , WorldLua:RandomInt(1,4)},
		{ 0.1 , drug , WorldLua:RandomInt(1,3)},
		{ 0.2 , drug , WorldLua:RandomInt(1,3)},
		{ 0.3 , drug , WorldLua:RandomInt(1,3)},
		{ 0.4 , drug , WorldLua:RandomInt(1,3)},
		{ 0.5 , drug , WorldLua:RandomInt(1,3)}
	}
	return droplist
end


function BOSS:GetListModPath()
	local list = {
		"Mod/Npc/Male/Human/Human/Human.FBX",
		"Mod/Npc/Male/Human/GY/GY.FBX",
		"Mod/Npc/Male/Human/HY/HY.FBX",
		"Mod/Npc/Male/Human/KuiLei-wu/KuiLei-wu.FBX",
		"Mod/Npc/Male/Human/LiBai/LiBai.FBX",
		"Mod/Npc/Male/Human/LvBu/LvBu.FBX",
		"Mod/Npc/Male/Human/SWK/SWK.FBX",
		"Mod/Npc/Male/Human/DuocLao/DuocLao.FBX",
		"Mod/Npc/Male/Human/HuyetMa/HuyetMa.FBX",
		"Mod/Npc/Male/Human/MaThan/MaThan.FBX",
		"Mod/Npc/Male/Human/UMinh/UMinh.FBX",
		"Mod/Npc/Male/Human/Mutant/Mutant.FBX",

		"Mod/Npc/Male/Anime/M1/M1.FBX",
		"Mod/Npc/Male/Anime/M2/M2.FBX",
		"Mod/Npc/Male/Anime/M3/M3.FBX",
		"Mod/Npc/Male/Anime/M4/M4.FBX",

		"Mod/Npc/Female/Human/BY/BY.FBX",
		"Mod/Npc/Female/Human/DC/DC.FBX",
		"Mod/Npc/Female/Human/LXQ/LXQ.FBX",
		"Mod/Npc/Female/Human/YJ/YJ.FBX",
		"Mod/Npc/Female/Human/ZX/ZX.FBX",
		"Mod/Npc/Female/Human/MyDoToa/MyDoToa.FBX",
		"Mod/Npc/Female/Human/TieuYTien/TieuYTien.FBX",
		"Mod/Npc/Female/Human/VanVan/VanVan.FBX",

		"Mod/Npc/Female/Anime/F1/F1.FBX",
		"Mod/Npc/Female/Anime/F2/F2.FBX"
	}

	return list[WorldLua:RandomInt(1,#list+1)]
end












