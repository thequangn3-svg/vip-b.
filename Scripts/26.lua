local Windows = GameMain:GetMod("Windows");
local tbWindow = Windows:CreateWindow("GOW_UI_Window_Quest")
local QUESS = GameMain:GetMod("GOW_Lua_Quest")
local tbEvent = GameMain:GetMod("_Event");
local savelist = savelist or {}


function tbWindow:OnInit()
	self.window.contentPane =  UIPackage.CreateObject("GOW", "GOW_UI_Window_Quest");
	self.window.closeButton = self:GetChild("frame"):GetChild("bnt_close");
	
	self.window:Center();
	local a = self.window.position;
	self.window:SetPosition(a.x+100,150,a.x+100);	

	self.list1 = self:GetChild("list1")

	self.box = self:GetChild("box")
	self.box_bnt1 = self.box:GetChild("bnt_1") 						
	self.box_bnt2 = self.box:GetChild("bnt_2") 						
	self.box_list2 = self.box:GetChild("n5"):GetChild("list2") 	
	self.box_list3 = self.box:GetChild("list3") 					
	self.box_desc = self.box:GetChild("text") 						

	self.box.onRollOver:Set(function()
		local Quest = savelist["TaskList"][self.clickindex]
		if Quest ~= nil and Quest.Type == "need" and Quest.State then
			self.box:GetChild("n5").visible = true
			tbWindow:OnShowQuest()
		end
	end)
	self.box.onRollOut:Set(function()
		local Quest = savelist["TaskList"][self.clickindex]
		if Quest ~= nil and Quest.Type == "need" then
			self.box:GetChild("n5").visible = false
			tbWindow:OnShowQuest()
		end
	end)

	self.box_bnt2.visible = false
	self.box:GetChild("n5").visible = false
	
	self.box_bnt1.onClick:Set(function() tbWindow:Bnt_Take() end)	
	self.box_bnt2.onClick:Set(function() tbWindow:Bnt_Pay() end)

	self.clickindex = 1
end

function tbWindow.ClickSelectItem(context)
end

function tbWindow.OnClick(context)
end

function tbWindow:OnShowUpdate()
	if savelist["TaskList"] == nil or #savelist["TaskList"] == 0 then
		QUESS.OnDayChange()
	end
	self.list1:RemoveChildren()
	
	for k,Quest in pairs(savelist["TaskList"]) do
		local questBnt = self.list1:AddItemFromPool()
		questBnt.title = Quest.ThingName or ""
		questBnt.onClick:Set(function() 
			tbWindow:OnShowQuest(k)
			self.clickindex = k
		end)
		local n30 = questBnt:GetChild("n30")
		if Quest.State == true then 
			n30.visible = true
			local n31 = questBnt:GetChild("n31")
			if Quest.IsOk == true then 
				n31.visible = true
			end
		end 
		local n32 = questBnt:GetChild("n32")
		if Quest.State == nil then 
			n32.visible = true
		end
	end
	tbWindow:OnShowQuest(self.clickindex)
end

function tbWindow:OnShown()
	tbWindow.isShowing = true
	self.clickindex = self.clickindex or 1
end

function tbWindow:OnUpdate(dt)
end

function tbWindow:OnHide()
	tbWindow.isShowing = false
end

--giao diện chi tiết nv
function tbWindow:OnShowQuest(num)
	local num = num or self.clickindex
	local Quest = savelist["TaskList"][num]
	if num > #savelist["TaskList"] then
		num = 1
	end
	if Quest ~= nil then
		if savelist["TaskList"] ~= nil then
			self.box.title = savelist["TaskList"][num].ThingName
			local questdesc = savelist["TaskList"][num].Desc
			self.box_desc.text = questdesc.."\n\n[color=#FF6600]Số lần thực hiện nhiệm vụ: "..Quest.MinCount.."\nSố ngày duy trì nhiệm vụ: "..savelist["TaskList"][num].Duration.."\nNhiệm vụ trả thưởng KNB: "..math.floor(Quest.Coin).."[/color]"
		end
		
		self.box_bnt1.visible = true
		self.box_bnt2.visible = false
		if Quest.State == true then			
			self.box_bnt1.visible = false
			self.box_bnt2.visible = true
		end
		if Quest.State == nil then			
			self.box_bnt1.visible = false
			self.box_bnt2.visible = false
		end
		self.box_list3:RemoveChildren() 	
		for i=1,Quest.Star do
			local questBnt = self.box_list3:AddItemFromPool()
		end
			
		if self.box_list2.visible == true then
			self.box_list2:RemoveChildren()
			local AddInList_Items = function(itemList)
				local list = itemList or {}
				for k,item in pairs(list) do
					local questBnt = self.box_list2:AddItemFromPool()
					questBnt.title = item:GetName()
					questBnt:GetChild("text").text = item.Count
					questBnt.icon = tbWindow:GetTexPath(item)					
					if item.StuffDef ~= nil and item.StuffDef.Item.BeMaterial.ColorWhenBeMain ~= nil then
						local icon = questBnt:GetChild("icon")
						icon.color = item.StuffDef.Item.BeMaterial.ColorWhenBeMain
					end
					questBnt.apexIndex = item.ID
					CS.Wnd_TipPopPanel.Instance:AddBind(questBnt, item, ThingMgr.NpcList[0], false)
				end
			end
			local itemList = {}
			local building = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Storage"):GetBuilding()
			if building ~= nil and building.Bag.m_lisItems.Count >= 1 then
				itemList = building.Bag.m_lisItems
			end
			if Quest.Name == "Thu thập vật tư" then
				itemList = tbWindow:ItemsQuest_Filter(itemList,Quest)
				AddInList_Items(itemList)
			elseif Quest.Name == "Mua sắm vật phẩm" then
				itemList = tbWindow:ItemsQuest_Filter(itemList,Quest)
				AddInList_Items(itemList)
			elseif Quest.Name == "Mua sắm phẩm giai" then
				itemList = tbWindow:ItemsQuest_Filter(itemList,Quest)
				AddInList_Items(itemList)
			elseif Quest.Name == "Mua sắm pháp bảo" then
				itemList = tbWindow:ItemsQuest_Filter(itemList,Quest)
				AddInList_Items(itemList)
			end
		end
	end
end

function tbWindow:Bnt_Take()
	local Quest = savelist["TaskList"][self.clickindex]
	if Quest ~= nil and Quest.State == false then
		Quest.State = true
		if Quest.Type == "kill" then
			tbWindow:AddEnemyInMap(Quest)
		elseif Quest.Type == "need" then
			tbWindow:OnShowUpdate()
			tbWindow:OnShowQuest(self.clickindex)
		elseif Quest.Type == "secrets" then
			MapStoryMgr:AddSecret(tonumber(Quest.Lable))
			tbWindow:OnShowUpdate()
			tbWindow:OnShowQuest(self.clickindex)
		end
	end
end

function tbWindow:Bnt_Pay()
	local Quest = savelist["TaskList"][self.clickindex]	
	local Quest_Pay = function()
		if Quest.MaxCount > -1 and Quest.MinCount > 0 then
			Quest.MinCount = Quest.MinCount-1 
			if Quest.MinCount == 0 then		
				Quest.State = nil
			end
		else
			Quest.State = nil
		end
		local Number = WorldLua:RandomInt(1,Quest.Star+1)
		GameMain:GetMod("_GOW_MAIN"):AddKNBNum(Quest.Coin,true)
		GameMain:GetMod("_GOW_MAIN"):AddRankExperienceNum(Number)
		world:ShowMsgBox( "[color=#FF6600][align=center]Nhiệm Vụ Trả Thưởng[/align]\n[KNB]: "..Quest.Coin.."\n[Exp]: "..Number.."[/color]", "Bàn giao nhiệm vụ thành công" )
		tbWindow:OnShowUpdate()
		tbWindow:OnShowQuest(self.clickindex)
	end
	if Quest.IsOk == false then	
		if Quest.Type == "need" then
			local count = 0
			local itemlist = {}
			local needcount = Quest.Cost
			if Quest.Name == "Mua sắm phẩm giai" or Quest.Name == "Mua sắm pháp bảo" then
				needcount = 1
			end
			for i=0, self.box_list2.numItems - 1 do
				local bnticon = self.box_list2:GetChildAt(i)
				if bnticon ~= nil and bnticon.selected == true then
					local item = ThingMgr:FindThingByID(bnticon.apexIndex)
					if item ~= nil and item.FreeCount >= 1 then
						count = count + item.FreeCount
						table.insert(itemlist,item)
					end
				end
			end
			if (count == 0 or count < needcount) then
				CS.Wnd_Message.Show(nil, 2,function (s)
					if s == "1" then
						local building = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Storage"):GetBuilding()
						if building ~= nil and building.Bag.m_lisItems.Count >= 1 then
							itemlist = building.Bag.m_lisItems
						end
						itemlist = tbWindow:ItemsQuest_Filter(itemlist,Quest,true)
						local OK = tbWindow:ItemSubCountInList(needcount,itemlist,true)
						if OK == true then
							Quest.State = false
							Quest_Pay()
						else
							world:ShowMsgBox( "Kho trữ vật hiện vật phẩm không đủ số lượng yêu cầu.\nNếu vật phẩm đang tồn trữ ở nơi khác, mời bổ sung vào kho.", "Bàn giao nhiệm vụ thất bại")
						end
					end
				end, true, "Bàn giao nhiệm vụ", 0, 0, "Chưa lựa chọn vật phẩm hoặc vật phẩm số lượng không đủ.\nNếu vật phẩm đang tồn trữ ở nơi khác, mời bổ sung vào kho." )
			else
				CS.Wnd_Message.Show(nil, 2,function (s)
					if s == "1" then
						tbWindow:ItemSubCountInList(needcount,itemlist,false)
						Quest.State = false
						Quest_Pay()
					end
				end, true, "Bàn giao nhiệm vụ", 0, 0, "Xác định đem vật phẩm đã lựa chọn tới hoàn thành nhiệm vụ?\nNếu lựa chọn vật phẩm nhiều hơn số lượng yêu cầu cũng chỉ khấu trừ đúng số lượng theo yêu cầu nhiệm vụ")
			end
		elseif Quest.Type == "secrets" then
			world:ShowMsgBox( "Nhiệm vụ bí văn còn chưa hoàn thành.", "Bàn giao nhiệm vụ thất bại")
		end
		
	elseif Quest.IsOk == true then
		Quest.State = false
		self.box_list2.visible = false
		Quest_Pay()
		return nil
	end
end

function tbWindow:GetTexPath(item)
	local TexPath = item.def.TexPath
	if item.Fabao and item.Fabao.OitemDef then
		 TexPath = item.Fabao.OitemDef.TexPath
	end
	return TexPath
end

function tbWindow:ItemsQuest_Filter(itemList,Quest)
	local itemList = itemList or {}
	local list = {}
	local Quest = Quest
	for k,item in pairs(itemList) do
		local canin = false
		if item.def.Name ~= "Item_Water"  then
			if Quest.Name == "Thu thập vật tư" and Quest.Lable == item.def.Name then
				canin = true
			elseif Quest.Name == "Mua sắm vật phẩm" and g_emItemLable[Quest.Lable] == item.def.Item.Lable then
				canin = true
			elseif Quest.Name == "Mua sắm phẩm giai" and item[Quest.Lable] >= Quest.Cost then
				canin = true
			elseif Quest.Name == "Mua sắm pháp bảo" and item.Fabao and item.Fabao:GetProperty(Quest.Lable) >= Quest.Cost then
				canin = true
			end
			if canin == true then
				table.insert(list,item)
			end
		end
	end
	return list
end

function tbWindow:ItemSubCountInList(count,itemlist,bool)
	local needcount = count or 0
	local itemlist = itemlist or {}	
	local SubItem = function(itemlist)
		for k,item in pairs(itemlist) do
			if needcount >= item.FreeCount then
				needcount = needcount-item.FreeCount
				item:SubCount(item.FreeCount)
			else
				item:SubCount(needcount)
				needcount = 0
			end
			if needcount == 0 then
				break
			end
		end
	end	
	if bool == false then
		SubItem(itemlist)
	elseif bool == true then
		local count = 0
		for k,item in pairs(itemlist) do
			count = count+item.Count
			if count >= needcount then
				SubItem(itemlist)
				return true
			end
		end
		return nil
	end
end

function tbWindow:AddEnemyInMap(Quest)
	local Quest = Quest
	if Quest ~= nil then
		tbWindow:Hide()
		local num = 1+math.floor(world.DayCount/50)
		if Quest.Name == "Điên cuồng dã thú" or Quest.Name == "Điên cuồng lưu phỉ" then
			tbEvent:RegisterEvent(g_emEvent.AddEnemies, tbWindow.OnAddEnemies, Quest.Lable)
			for i=1, Quest.Cost do
				World.map:AddEnemyAtSide(Quest.Lable, g_emThingDir.None, num,CS.XiaWorld.g_emNpcRichLable.Poorest, 1, 99999, 0, 0)
			end
			tbEvent:UnRegisterEvent(g_emEvent.AddEnemies, Quest.Lable)
		elseif Quest.Name == "Yêu thú buông xuống" then
			local enpc = NpcMgr:CreateEliteEnemy(Quest.Lable, Map:GetRandomInLifeArea(4), World.map, num, num, Quest.Cost)
			tbWindow:Set_JYAnimal(enpc,Quest.Cost)
		end
		Quest.IsOk = true
	end
end	

function tbWindow:Set_JYAnimal(enpc,num)
	local enpc = enpc
	local sxlist = {ling = 5000 , fabao = 3 , spell = 3 , Shield1 = 2 , Shield2 = 2}
	for k,npc in pairs(Map.Things.m_lisNpcs) do
		if npc.Camp == g_emFightCamp.Player and npc.IsDisciple and npc.Race.RaceType == g_emNpcRaceType.Wisdom then
			sxlist["ling"] = (sxlist["ling"]+npc:GetProperty("NpcLingMaxValue"))/2
			sxlist["fabao"] = (sxlist["fabao"] + npc:GetProperty("NpcFight_FabaoPowerAddP"))/2
			sxlist["spell"] = (sxlist["spell"] + npc:GetProperty("NpcFight_SpellPowerAddP"))/2
			sxlist["Shield1"] = (sxlist["Shield1"] + npc:GetProperty("NpcFight_ShieldConversionRateAddP"))/2
			sxlist["Shield2"] = (sxlist["Shield2"] + npc:GetProperty("NpcFight_ShieldConversionRate"))/2
		end
	end
	if enpc ~= nil then
		local cuongdo = num or 1
		enpc.LuaHelper:ModifierProperty("ToleranceTMin",-999)
		enpc.LuaHelper:ModifierProperty("ToleranceTMax",999)	
		enpc.LuaHelper:ModifierProperty("ComfyTMin",-999)
		enpc.LuaHelper:ModifierProperty("ComfyTMax",999)
		enpc.LuaHelper:ModifierProperty("MaxAge",9999)
		enpc.LuaHelper:ModifierProperty("NpcFight_BaseHitChance",1)
		enpc.LuaHelper:ModifierProperty("NpcFight_BaseDodgeChance",0.5)
		
		local resist = math.min( 0.2 + cuongdo * 0.05 , 0.95)	
		enpc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToJin",resist);
		enpc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToMu",resist);
		enpc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToShui",resist);
		enpc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToHuo",resist);
		enpc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToTu",resist);
		
			
		local name = { "Táo bạo", "Hung tàn", "Hung lịch", "Thị huyết", "Nhập ma", "Phát cuồng", "Thô bạo" }
		
		local egongji = enpc:GetProperty("YaoShou_BaseAttack")				
		local ling = enpc:GetProperty("YaoShou_BaseLing")
		
		enpc.LuaHelper:ModifierProperty("YaoShou_BaseLing",sxlist["ling"]*(1+cuongdo/5)-ling)
		enpc.LuaHelper:ModifierProperty("YaoShou_BaseAttack",egongji*cuongdo)
		enpc:SetName(name[WorldLua:RandomInt(1,#name+1)].." Yêu thú < "..enpc:GetName().." >")

		enpc.LuaHelper:ModifierProperty("NpcFight_FabaoPowerAddP",sxlist["fabao"]*(1+cuongdo/10))
		enpc.LuaHelper:ModifierProperty("NpcFight_SpellPowerAddP",sxlist["spell"]*(1+cuongdo/10))
		enpc.LuaHelper:ModifierProperty("NpcFight_ShieldConversionRateAddP",0,sxlist["Shield1"]*(1+cuongdo/10))
		enpc.LuaHelper:ModifierProperty("NpcFight_ShieldConversionRate",sxlist["Shield2"]*(1+cuongdo/10))
		
		enpc:AddLing(enpc:GetProperty("YaoShou_BaseLing")-enpc.LingV)

		enpc:AddModifier("Modifier_Animal_Crazy",cuongdo)
		enpc:AddModifier("Modifier_Spells_CounterAttack",resist)
		enpc:AddModifier("Modifier_Fabao_Prison",resist)

		enpc.EliteEnemyStayInMap = true
		tbWindow:SetSpecialFlag(enpc)
	end
end

function tbWindow.OnAddEnemies(data, thing, objs)
	local enemylist = objs[0]
	for k, Quest in pairs(savelist["TaskList"]) do
		if Quest.Lable == data then
			local index = 1
			for i, enpc in pairs(enemylist) do
				if enpc.Race.Name == data then
					if enpc.Race.Name == "Human" then
						enpc:SetName("Cướp bóc lưu phỉ")
					else
						enpc:SetName("Phát cuồng "..enpc.Race.DisplayName)
					end
					index = index+1
					tbWindow:SetSpecialFlag(enpc)
				end
			end
		end
	end
end

function tbWindow:SetSpecialFlag(enpc)
	enpc:SetSpecialFlag(g_emNpcSpecailFlag.FLAG_NOTRUNAWAY,1) 
	enpc:SetSpecialFlag(g_emNpcSpecailFlag.FLAG_NOSLEEP,1) 	
	enpc:SetSpecialFlag(g_emNpcSpecailFlag.FALG_LINGXIZHOU,1)
	enpc:SetSpecialFlag(g_emNpcSpecailFlag.FLAG_CANTBEMAGIC,1)
	enpc:SetSpecialFlag(g_emNpcSpecailFlag.FLAG_NONEED,1)
	enpc.FightBody.AttackWait = 1;
	enpc.FightBody.AttackTime = 999999
	world:SetFlag(enpc,9260,9999)
end

function tbWindow.OnNpcDeath(data, npc, objs)
	local npc = npc
	if world:GetFlag(npc,9260) == 9999 then
		if not npc.IsDisciple then
			for i=1,WorldLua:RandomInt(1,5) do
				local item = npc.LuaHelper:DropAwardItem("GOW_Item_KNB_1",1,nil,0,1)[0]
				world:SetFlag(item,9260,1)
			end
			return nil
		end
		local race = npc.Race.RaceType
		if race == g_emNpcRaceType.Wisdom then
			QUESS:WisdomDropItems(npc)
		elseif race == g_emNpcRaceType.Animal then
			QUESS:AnimalDropItems(npc)
		end
	end
end

function QUESS.OnDayChange()
	savelist["TaskList"] = savelist["TaskList"] or {}
	if #savelist["TaskList"] >= 1 then
		for i=#savelist["TaskList"],1,-1 do
			local Quest = savelist["TaskList"][i]
			if Quest.Duration >= 1 then
				Quest.Duration = Quest.Duration - 1
			end
			if Quest.State == nil or Quest.Duration == 0 then
				table.remove(savelist["TaskList"],i)
			end
		end
	end
	local ForCount = 20 + GameMain:GetMod("_GOW_MAIN"):AddRankLevelNum()
	for i=1,ForCount do
		local QuestCount = math.max(1,#savelist["TaskList"])
		if WorldLua:CheckRate(1/QuestCount) then
			QUESS:QuestList()
			MessageMgr:AddMessage(9262,nil,"Nhiệm vụ bảng tuyên bố nhiệm vụ mới, mau đi xem xét", -1,0,0)
		end
	end	
end

function QUESS:OnInit()
	tbEvent:RegisterEvent(g_emEvent.DayChange, QUESS.OnDayChange, "GOW_Lua_Quest")
	tbEvent:RegisterEvent(g_emEvent.NpcDeath, tbWindow.OnNpcDeath,"GOW_Lua_Quest")
	tbEvent:RegisterEvent(g_emEvent.NpcDeath, tbWindow.OnNpcDeath,"GOW_Lua_Quest")
end

function QUESS:OnSave()
	return savelist
end

function QUESS:OnLoad(t)
	savelist = t or {}
end

function QUESS:OnStep(dt)
end 

function QUESS:QuestList(index,maxcount,num1,bool)
	local list_material = 
	{
		{"Item_Wood",				WorldLua:RandomInt(70,100)	},
		{"Item_BrownRock",			WorldLua:RandomInt(60,70)	},
		{"Item_GrayRock",			WorldLua:RandomInt(60,70)	},
		{"Item_IronRock",			WorldLua:RandomInt(40,60)	},
		{"Item_Marble",				WorldLua:RandomInt(30,50)	},
		{"Item_CopperRock",			WorldLua:RandomInt(30,50)	},
		{"Item_SilverRock",			WorldLua:RandomInt(30,50)	},
		{"Item_LingWood",			WorldLua:RandomInt(15,20)	},
		{"Item_Jade",				WorldLua:RandomInt(15,20)	},
		{"Item_JadeEssence",		WorldLua:RandomInt(15,20)	},
		{"Item_StoneEssence",		WorldLua:RandomInt(15,20)	},
		{"Item_HardWood",			WorldLua:RandomInt(15,20)	},
		{"Item_SkyStone",			WorldLua:RandomInt(4,8)		},
		{"Item_DarksteelRock",		1		},
		{"Item_ParasolWood",		1		},
		{"Item_ExtremeJade",		1		},
		{"Item_StarEssence",		1		},
	}
	
	local list_equip = 
	{
		{"FightFabao",	WorldLua:RandomInt(2,4)	},
		{"Weapon",		WorldLua:RandomInt(3,6)	},
		{"Clothes",		WorldLua:RandomInt(4,8)	},
		{"Trousers",	WorldLua:RandomInt(4,8)	},
		{"Food",		WorldLua:RandomInt(50,80)},
	}

	local list_fabao = 
	{
		{"AttackPower",WorldLua:RandomFloat(14, 21)},
		{"LingRecover",WorldLua:RandomFloat(12, 19)},
		{"MaxLing",WorldLua:RandomFloat(33, 44)},
	}
	
	local list_animal = 
	{
		{"Rabbit",		WorldLua:RandomInt(5,8)	},
		{"Chicken",		WorldLua:RandomInt(5,8)	},
		{"Turtle",		WorldLua:RandomInt(5,8)	},
		{"Frog",		WorldLua:RandomInt(5,8)	},
		{"Snake",		WorldLua:RandomInt(4,7)	},
		{"Wolf",		WorldLua:RandomInt(4,7)	},
		{"Boar",		WorldLua:RandomInt(3,6)	},
		{"Bear",		WorldLua:RandomInt(3,6)	},
	}
	
	local list_JYanimal = {"JYBear","JYBoar","JYCat","JYCattle","JYChicken","JYFrog","JYRabbit","JYSnake","JYTiger","JYTurtle","JYWolf"}

	local list_rate = {{"Rate"}}

	
	
	local Material = list_material[WorldLua:RandomInt(1,#list_material+1)]	
	local Equip = list_equip[WorldLua:RandomInt(1,#list_equip+1)]			
	local Rate = list_rate[WorldLua:RandomInt(1,#list_rate+1)]				
	local Fabao = list_fabao[WorldLua:RandomInt(1,#list_fabao+1)]				
	local Animal = list_animal[WorldLua:RandomInt(1,#list_animal+1)]		
	local JYAnimal = list_JYanimal[WorldLua:RandomInt(1,#list_JYanimal+1)]	
	
	local Secret1 = tostring(WorldLua:RandomInt(926100, 926123))			
	local Secret2 = tostring(WorldLua:RandomInt(926123, 926148))			
	local Secret3 = tostring(WorldLua:RandomInt(926148, 926171))			
	
	
	local Random1 = WorldLua:RandomInt(3,6)		
	local Random2 = WorldLua:RandomInt(1,4)		
	
	
	local list_quest = {
		{5,		"Thu thập vật tư",				Material[1],	Material[2],				Random1,	Random1,	"need",		WorldLua:RandomFloat(3,4),		nil,nil,nil,nil,nil},
		{4,		"Mua sắm vật phẩm",				Equip[1],		Equip[2],					Random2,	Random2,	"need",		WorldLua:RandomFloat(3,4),		nil,nil,nil,nil,nil},
		{3,		"Mua sắm phẩm giai",			Rate[1],		1,							Random1,	Random1,	"need",		WorldLua:RandomFloat(3,4),		nil,nil,nil,nil,nil},
		{3,		"Mua sắm pháp bảo",				Fabao[1],		Fabao[2],					1,			1,			"need",		WorldLua:RandomFloat(3,4),		nil,nil,nil,nil,nil},
		{3,		"Điên cuồng dã thú",			Animal[1],		1,							1,			1,			"kill",		WorldLua:RandomFloat(2,4),		nil,nil,nil,nil,nil},
		{2,		"Điên cuồng lưu phỉ",			"Human",		1,							1,			1,			"kill",		WorldLua:RandomFloat(4,7),		nil,nil,nil,nil,nil},
		{1,		"Yêu thú buông xuống",			JYAnimal,		WorldLua:RandomFloat(1,3),	1,			1,			"kill",		WorldLua:RandomFloat(11,16),	nil,nil,nil,nil,nil},
		{3,		"Thiên hạ bí văn",				Secret1,		0,							1,			1,			"secrets",	WorldLua:RandomFloat(2.2,2.8),	nil,nil,nil,nil,nil},
		{3,		"Thiên hạ bí văn",				Secret2,		0,							1,			1,			"secrets",	WorldLua:RandomFloat(2.2,2.8),	nil,nil,nil,nil,nil},
		{3,		"Thiên hạ bí văn",				Secret3,		0,							1,			1,			"secrets",	WorldLua:RandomFloat(2.2,2.8),	nil,nil,nil,nil,nil},
		}
	
	local index = index or Lib:CountRateTable(list_quest, 1)	
	local Quests = list_quest[index]				
		
	local Quest = {}								
	Quest.Name = Quests[2]							
	Quest.Lable = Quests[3]							
	Quest.MaxCount = maxcount or Quests[5]			
	Quest.MinCount = Quests[6]						
	Quest.Type = Quests[7]							
	Quest.Star = num1 or WorldLua:RandomInt(1,8)	
	Quest.Duration = WorldLua:RandomInt(2,5)		
	Quest.Cost = math.ceil(Quests[4]*Quest.Star)	
	Quest.Coin = math.ceil(Quests[8]*Quest.Star)	
	Quest.State = bool or false						
	Quest.IsOk = bool or false						
		
	Quest = QUESS:GetDesc(Quest)					

	if Quest.Desc ~= nil then
		if savelist["TaskList"] == nil then
			savelist["TaskList"] = {}
		end
		table.insert(savelist["TaskList"],Quest)
	end
		
	if tbWindow.IsShowing then
		tbWindow:OnShowUpdate()
	end
	return Quest
end 

function QUESS:GetDesc(Quest)
	local Quest = Quest
	if Quest ~= nil then
		if Quest.Name == "Thu thập vật tư" then
			local itemdef = ThingMgr:GetDef(g_emThingType.Item, Quest.Lable)
			Quest.ThingName = "Thu mua "..itemdef.ThingName
			Quest.Desc = "Bởi vì thiên tài phường gần nhất nhận được một đại sinh ý cần đại lượng nhu cầu ["..itemdef.ThingName.. "], hiện hướng các đại tu tiên môn phái thu thập vật tư.\n[color=#0000FF]Nhu cầu trên mỗi đợt thu mua:\n"..itemdef.ThingName.. " x "..Quest.Cost.."[/color]"
		elseif Quest.Name == "Mua sắm vật phẩm" then
			local Lable = "FightFabao"
			Quest.ThingName = "Thu mua pháp bảo"
			Quest.Desc = "Ngày gần đây Linh Bảo Các nhận được ngoại vực đặt hàng đại lượng pháp bảo, liền hướng các đại tu tiên môn phái tiến hành thu gom.\n[color=#0000FF]Nhu cầu vật phẩm:\nPháp bảo x "..Quest.Cost.."[/color]"
			if Quest.Lable == "Weapon" then
				Quest.ThingName = "Thu mua vũ khí"
				Quest.Desc = "Bởi vì thiên hạ yên ổn, luyện võ tu tiên nhân sĩ càng nhiều. Thế gian võ quán đệ tử phồn thịnh, binh khí vũ khí cung không đủ cầu.\n[color=#0000FF]Nhu cầu vật phẩm:\nVũ khí x "..Quest.Cost.."[/color]"
			elseif Quest.Lable == "Clothes" then
				Quest.ThingName = "Thu mua áo"
				Quest.Desc = "Bởi vì ngày gần đây thiên tai nhân họa, nạn dân đại lượng gia tăng, nhu cầu đại lượng quần áo cứu tế nạn dân, đặc biệt hướng Tu Tiên giới cầu mua.\n[color=#0000FF]Nhu cầu vật phẩm:\nÁo x "..Quest.Cost.."[/color]"
			elseif Quest.Lable == "Trousers" then
				Quest.ThingName = "Thu mua quần"
				Quest.Desc = "Bởi vì ngày gần đây thiên tai nhân họa, nạn dân đại lượng gia tăng, nhu cầu đại lượng quần áo cứu tế nạn dân, đặc biệt hướng Tu Tiên giới cầu mua.\n[color=#0000FF]Nhu cầu vật phẩm:\nQuần x "..Quest.Cost.."[/color]"
			elseif Quest.Lable == "Food" then
				Quest.ThingName = "Thu mua đồ ăn"
				Quest.Desc = "Bởi vì ngày gần đây thiên tai nhân họa, làm cho đại lượng nạn dân ăn không đủ no, hướng thiên hạ môn phái cầu lấy viện trợ.\n[color=#0000FF]Nhu cầu vật phẩm:\nĐồ ăn x "..Quest.Cost.."[/color]"
			end
		elseif Quest.Name == "Mua sắm phẩm giai" then
			local list = {Rate = "phẩm giai", Beauty = "mỹ quan" }
			Quest.Cost = Quest.Star+WorldLua:RandomInt(5,8)
			if list[Quest.Lable] == "phẩm giai" and Quest.Cost > 12 then
				Quest.Cost = 12
			end
			Quest.ThingName = "Thu mua vật phẩm"
			Quest.Desc = "Thiên tài phường nhận được một đại sinh ý, nhu cầu đại lượng vật phẩm có "..list[Quest.Lable].. " không thấp hơn "..math.ceil(Quest.Cost).."\n[color=#0000FF]Nhu cầu vật phẩm:\n"..list[Quest.Lable].. ": "..math.ceil(Quest.Cost).." (hoặc cao hơn)[/color]"
		elseif Quest.Name == "Thu mua pháp bảo" then
			local list = {AttackPower = "uy lực công kích",LingRecover = "tốc độ hồi linh",MaxLing = "linh khí tối đa" }
			Quest.ThingName = "Thu mua pháp bảo"
			Quest.Desc = "Có một nặc danh tán tu hy vọng cầu mua một kiện pháp bảo, nhu cầu pháp bảo có "..list[Quest.Lable].." không thấp hơn "..math.ceil(Quest.Cost).."\n[color=#0000FF]Nhu cầu vật phẩm:\n"..list[Quest.Lable].."： "..math.ceil(Quest.Cost).." (hoặc cao hơn)[/color]"
		elseif Quest.Name == "Thiên hạ bí văn" then
			local secretdef = MapStoryMgr:GetSecretDef(Quest.Lable)
			if secretdef then
				Quest.Cost = Quest.Cost
				Quest.ThingName = secretdef.Name
				Quest.Desc = secretdef.Desc
				Quest.Duration = math.floor(secretdef.Duration)
				local placedef = PlacesMgr:GetPlaceDef(secretdef.Place)
				if secretdef.Place then
					Quest.Desc = secretdef.Desc.."\n[color=#0000FF]Thăm dò địa điểm: "..placedef.DisplayName.."[/color]"
				end
			end
		elseif Quest.Name == "Điên cuồng dã thú" then
			local Racedef = NpcMgr:GetRaceDef(Quest.Lable)
			local name = { "Táo bạo", "Hung tàn", "Hung lịch", "Thị huyết", "Nhập ma", "Phát cuồng", "Thô bạo", "Điên cuồng" }
			Quest.ThingName = name[WorldLua:RandomInt(1,#name+1)].." "..Racedef.DisplayName
			Quest.Desc = "Phụ cận thôn xóm không biết vì sao khiến cho đại lượng dã thú "..Racedef.DisplayName.." tàn phá. Có hay không nguyện ý trợ giúp bọn họ đánh chết dã thú. Tiếp thu nhiệm vụ về sau dã thú sẽ chuyển mục tiêu hướng ngươi môn phái, đánh chết dã thú có tỷ lệ rơi ra KNB.\n[color=#0000FF]Dã thú đột kích: "..Quest.Cost.." đợt công kích[/color]"
		elseif Quest.Name == "Điên cuồng lưu phỉ" then
			local name = { "Táo bạo", "Hung tàn", "Hung lịch", "Thị huyết", "Nhập ma", "Phát cuồng", "Thô bạo", "Điên cuồng" }
			Quest.ThingName = name[WorldLua:RandomInt(1,#name+1)].." lưu phỉ"
			Quest.Desc = "Ngày gần đây lưu phỉ khắp nơi cướp bóc, bản tính bất lương. Có hay không nguyện ý hấp dẫn bọn chúng tiến đến bản phái, vì thiên hạ trừ hại? Nghe nói này đám đạo tặc trời sinh tính tham lam, góp nhặt được không ít hảo bảo bối.\n[color=#0000FF]Địch nhân tập kích: "..Quest.Cost.." đợt công kích[/color]"
		elseif Quest.Name == "Yêu thú buông xuống" then
			local Racedef = NpcMgr:GetRaceDef(Quest.Lable)
			local name = { "Táo bạo", "Hung tàn", "Hung lịch", "Thị huyết", "Nhập ma", "Phát cuồng", "Thô bạo", "Điên cuồng" }
			Quest.ThingName = name[WorldLua:RandomInt(1,#name+1)].." yêu thú"
			Quest.Desc = "Ngày gần đây yêu thú "..Racedef.DisplayName.." ly khai núi sâu đại trạch, tại thế gian sinh hạ đủ loại tai họa, bốn phía tàn sát thiên hạ chúng sinh. Này yêu quái yêu lực phi phàm, có hay không nguyện ý hấp dẫn yêu thú hướng sang bản phái, bố trận trừ yêu?\n[color=#0000FF]Yêu thú cường độ: "..string.format( "%.1f",Quest.Cost).."[/color]"
		end
	end
	return Quest
end

function QUESS:GetQuestTable(place)
	local place = place
	if savelist["TaskList"] ~= nil and place then
		for k,Quest in pairs(savelist["TaskList"]) do
			if tonumber(Quest.Lable) and tonumber(Quest.Lable) > 0 then
				local secretdef = MapStoryMgr:GetSecretDef(tonumber(Quest.Lable))
				if secretdef and secretdef.Place == place and Quest.IsOk == false then
					Quest.IsOk = true
					local Qname = Quest.ThingName or ""
					MessageMgr:AddMessage(9262,nil, "Nhiệm vụ: "..Qname.." hoàn thành, mau đi trả nhiệm vụ", -1,0, 0)
					if tbWindow.IsShowing then
						tbWindow:OnShowUpdate()
					end
					return true
				end
			end
		end
	end
	return nil
end

function QUESS:AnimalDropItems(npc)
	local canhgioi = npc.PropertyMgr.Practice.LogicStage
	QUESS:EnemyDropKNB(npc,canhgioi)
	if WorldLua:CheckRate(0.1) then
		local itemname = QUESS:EnemyDeathDropItem()
		local item = ThingMgr:GetDef(g_emThingType.Item, itemname)
		GameMain:GetMod("_GOW_MAIN"):CreateItems_SaveInInventory(itemname,1)
		MessageMgr:AddMessage(9264,nil,"Thu được vật phẩm: "..item.ThingName.."\nVật phẩm đã được tự động lưu trữ\n(Kiểm tra tại: chế tạo / ghi chú)", -1,0,0)
	end
end

function QUESS:WisdomDropItems(npc)
	local canhgioi = npc.PropertyMgr.Practice.LogicStage
	QUESS:EnemyDropKNB(npc,canhgioi)
	if WorldLua:CheckRate(0.1) then
		local itemname = QUESS:EnemyDeathDropItem()
		local item = ThingMgr:GetDef(g_emThingType.Item, itemname)
		GameMain:GetMod("_GOW_MAIN"):CreateItems_SaveInInventory(itemname,1)
		MessageMgr:AddMessage(9264,nil,"Thu được vật phẩm: "..item.ThingName.."\nVật phẩm đã được tự động lưu trữ\n(Kiểm tra tại; chế tạo / ghi chú)", -1,0,0)
	end
end

function QUESS:EnemyDropKNB(npc,num)
	local TX = "GOW_Item_KNB_"
	local lists = {
		{TX.."1", WorldLua:RandomInt(1,5)},
		{TX.."1", WorldLua:RandomInt(3,7)},
		{TX.."1", WorldLua:RandomInt(5,9)},
		
		{TX.."1", WorldLua:RandomInt(5,10)},
		{TX.."1", WorldLua:RandomInt(7,12)},
		{TX.."1", WorldLua:RandomInt(9,14)},
		
		{TX.."1", WorldLua:RandomInt(9,18)},
		{TX.."1", WorldLua:RandomInt(11,20)},
		{TX.."1", WorldLua:RandomInt(13,22)},
		
		{TX.."1", WorldLua:RandomInt(13,26)},
		{TX.."1", WorldLua:RandomInt(15,28)},
		{TX.."1", WorldLua:RandomInt(17,30)},
		
	}
	local list = lists[num]
	if list ~= nil then
		local item = list[1]
		local cost = list[2]
		for i=1,cost do
			local item = npc.LuaHelper:DropAwardItem(item,1,nil,0,1)[0]
			world:SetFlag(item,9260,1)
		end
	end
end

function QUESS:EnemyDeathDropItem()
	local list = {
		"Item_Forge_Craft_Group_Card_1",
		"Item_Forge_Craft_Group_Card_2",
		"Item_Forge_Craft_Group_Card_3",
		"Item_Forge_Craft_Group_Skin_1",
		"Item_Forge_Craft_Group_Skin_2",
		"Item_Forge_Craft_Group_Skin_3",
		"Item_Forge_Craft_Group_Weapon_1",
		"Item_Forge_Craft_Group_Weapon_2",
		"Item_Forge_Craft_Group_Weapon_3",
		"Item_Forge_Craft_Equip_Flame_Blue_1",
		"Item_Forge_Craft_Equip_Flame_Blue_2",
		"Item_Forge_Craft_Equip_Flame_Purple_1",
		"Item_Forge_Craft_Equip_Flame_Purple_2",
		"Item_Forge_Mold_BossCard",

		"Item_Forge_Luck1",
		"Item_Forge_Luck2",

		"Item_Forge_Stone_ThanThach_6",

		"Item_Forge_Dan_Drug_1",
		"Item_Forge_Dan_Drug_2",
		"Item_Forge_Dan_Drug_3",
		"Item_Forge_Dan_Drug_4",
		"Item_Forge_Dan_Drug_5",
		"Item_Forge_Dan_Drug_6",
		"Item_Forge_Dan_Drug_7",
		"Item_Forge_Dan_Drug_8",
		"Item_Forge_Dan_Drug_9",
		"Item_Forge_Dan_Drug_10",
		"Item_Forge_Dan_Drug_11",
		"Item_Forge_Dan_Drug_12",
		"Item_Forge_Dan_Drug_13",
		"Item_Forge_Dan_Drug_14",
		"Item_Forge_Dan_Drug_15",
		"Item_Forge_Dan_Drug_16",
		"Item_Forge_Dan_Drug_17",
		"Item_Forge_Dan_Drug_18",
		"Item_Forge_Dan_Drug_19",
		"Item_Forge_Dan_Drug_20",
		"Item_Forge_Dan_Drug_21",
		"Item_Forge_Dan_Drug_22",
		"Item_Forge_Dan_Drug_23"
	}
	return list[WorldLua:RandomInt(1,#list+1)]
end










