local Windows = GameMain:GetMod("Windows");
local tbWindow = Windows:CreateWindow("GOW_UI_Window_Storage")
local STORAGE = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Storage")
local tbEvent = GameMain:GetMod("_Event");
local savelist = savelist or {}

function tbWindow:OnInit()
	self.window.contentPane =  UIPackage.CreateObject("GOW", "GOW_UI_Window_Storage");
	self.window.closeButton = self:GetChild("frame"):GetChild("bnt_close");

	self.window:Center();
	local a = self.window.position;
	self.window:SetPosition(a.x+150,170,a.x+150);

	self.list1 = self:GetChild("list1")
	self.list2 = self:GetChild("list2")
	self.list1.onClickItem:Set(function() tbWindow:OnShowUpdate() end)

	self.checkbox1 = self:GetChild("frame"):GetChild("checkbox1");
	self.checkbox2 = self:GetChild("frame"):GetChild("checkbox2");
	self.checkbox1.onChanged:Set(function() savelist["DropFood"] = self.checkbox1.selected end)
	self.checkbox2.onChanged:Set(function() savelist["DropMaterial"] = self.checkbox2.selected end)

	self.s_slider = self:GetChild("n1"):GetChild("n1");
	self.s_bnt = self:GetChild("n1"):GetChild("bnt1");
	self:GetChild("n1").title = self:GetChild("n1").title;
	self.s_num = self:GetChild("n1"):GetChild("text");

	self.s_sliderR_bnt1 = self:GetChild("n2"):GetChild("bnt1");
	self.s_sliderR_bnt2 = self:GetChild("n2"):GetChild("bnt2");
	self.s_sliderR_tmax = self:GetChild("n2"):GetChild("textMax");
	self.s_sliderR_tmin = self:GetChild("n2"):GetChild("textMin");
	self.s_sliderR_bnt1.onTouchEnd:Set(function() tbWindow:OnShowUpdate() end)
	self.s_sliderR_bnt2.onTouchEnd:Set(function() tbWindow:OnShowUpdate() end)
	self.s_sliderR_bnt1.max = 12
	self.s_sliderR_bnt2.max = 12

	self.bntGC = self:GetChild("bnt_1")
	self.labelGC = self:GetChild("label1")
	self.bntGC_ok = self.labelGC:GetChild("bnt1");
	self.inputT = self.labelGC:GetChild("inputT");
	self.inputT.text = "Mời nhập GifCode"
	self.labelGC.visible = false
	self.bntGC_ok.onClick:Set(function() tbWindow:OnCheckInputT() end)
	self.bntGC.onClick:Set(function()
		if self.labelGC.visible then
			self.labelGC.visible = false
		else
			self.labelGC.visible = true
		end
	end)
end	

function tbWindow.ClickSelectItem(context)
end

function tbWindow.OnClick(context)
end

function tbWindow:OnShowUpdate()
	self.list2:RemoveChildren()
	if self.building ~= nil then
		self.bagcount = self.building.Bag.m_lisItems.Count
		local items = self.building.Bag.m_lisItems
		if items.Count > 0 then
			for i=0,items.Count-1 do
				local item = items[i]
				if tbWindow:SetList2(item) and tbWindow:FilterItemRate(item) then
					local L_Items = self.list2:AddItemFromPool()
					L_Items.title = item:GetName()
					Items_bnt1 = L_Items:GetChild("bnt1")
					Items_bnt1.icon = tbWindow:GetTexPath(item)
					Items_bnt1.title = item.Count
					
					
					if item.StuffDef ~= nil and item.StuffDef.Item.BeMaterial.ColorWhenBeMain ~= nil then
						local icon = Items_bnt1:GetChild("icon")
						icon.color = item.StuffDef.Item.BeMaterial.ColorWhenBeMain
					end

					CS.Wnd_TipPopPanel.Instance:AddBind(Items_bnt1, item, ThingMgr.NpcList[0], false);

					Items_bnt1.onClick:Set(function()
						self.s_num.visible = true
						tbWindow:SliderTable(item)
					end)

					Items_bnt2 = L_Items:GetChild("bnt2")
					Items_bnt2.visible = true
					if item.def.MaxStack == 1 then
						Items_bnt2.visible = false
					end
					if savelist["Auto"][item.def.Name] then
						Items_bnt2.selected = true
					end
					Items_bnt2.onChanged:Set(function()
						if savelist["Auto"][item.def.Name] == nil then
							savelist["Auto"][item.def.Name] = item.def.Name
						else
							savelist["Auto"][item.def.Name] = nil
						end
					end)
				end
			end
		end
	end
end

function tbWindow:OnShown()
	tbWindow.isShowing = true
	self.list1.selectedIndex = 0
	self.building = STORAGE:GetBuilding()

	self:GetChild("n1").title = ""
	self.s_num.text = "0"
	self.s_num.visible = false
	self.s_slider.value = 0	
	self.s_slider.touchable = false
	self.s_bnt.touchable = false
	self.s_bnt.grayed = true
	
	self.labelGC.visible = false
	self.inputT.text = "Mời nhập GifCode"
end

function tbWindow:OnUpdate(dt)
	self.s_num.text = string.format("%.0f",self.s_slider.value)	
	if tonumber(self.s_num.text) > 0 then
		self.s_bnt.touchable = true
		self.s_bnt.grayed = false
	else
		self.s_bnt.touchable = false
		self.s_bnt.grayed = true
	end
	self.s_sliderR_tmax.text = string.format("%.0f",math.max(self.s_sliderR_bnt1.value,self.s_sliderR_bnt2.value))	
	self.s_sliderR_tmin.text = string.format("%.0f",math.min(self.s_sliderR_bnt1.value,self.s_sliderR_bnt2.value))	
end

function tbWindow:OnHide()
	tbWindow.isShowing = false	
end

function tbWindow:SliderTable(item)
	local item = item
	self:GetChild("n1").title = item:GetName()
	self.s_slider.touchable = true
	self.s_slider.max = item.Count
	self.s_slider.value = 0
	if item.Count == 1 then
		self.s_slider.value = 1
	end
	self.s_bnt.onClick:Set(function()
		if tonumber(self.s_num.text) >= item.Count then
			STORAGE:StorageDropItem(tbWindow.building,item,tonumber(self.s_num.text))
			self:GetChild("n1").title = ""
			self.s_num.visible = false
			self.s_slider.value = 0
			self.s_slider.touchable = false
			tbWindow:OnShowUpdate()
			return nil
		else
			STORAGE:StorageDropItem(tbWindow.building,item,tonumber(self.s_num.text))
			tbWindow:SliderTable(item)
			tbWindow:OnShowUpdate()
		end
	end)
end

function tbWindow:FilterItemRate(item)
	local item = item
	local rateMax = tonumber(self.s_sliderR_tmax.text)
	local rateMin = tonumber(self.s_sliderR_tmin.text)
	if item.Rate >= rateMin and item.Rate <= rateMax then
		return true
	end
	return false
end

function tbWindow:SetList2(item)
	local GL = g_emItemLable
	local lables = {GL.Drug, GL.Dan, GL.Clothes, GL.FightFabao, GL.Trousers, GL.Weapon, GL.Esoterica}
	local lable = item.def.Item.Lable

	if self.list1.selectedIndex == 0 or (self.list1.selectedIndex == 1 and tbWindow:GetLabel_1(item)) or (self.list1.selectedIndex == 2 and tbWindow:GetLabel_2(item)) or (self.list1.selectedIndex == 3 and tbWindow:GetLabel_3(item)) or (self.list1.selectedIndex == 4 and tbWindow:GetLabel_4(item)) or (self.list1.selectedIndex == 5 and tbWindow:GetLabel_5(item)) or (self.list1.selectedIndex == 13 and tbWindow:GetLabel_13(item)) then
		return true
	elseif self.list1.selectedIndex > 5 and self.list1.selectedIndex < 13 and lable == lables[self.list1.selectedIndex-5] then
		return true
	end
end

function tbWindow:GetLabel_1(item) 
	local GL = g_emItemLable
	local lables = {};
	local lable = item.def.Item.Lable
	if string.find(item.def.Name,"Shop_") then
		return true
	end
	if string.find(item.def.Name,"Item_Forge_") then
		return true
	end
end

function tbWindow:GetLabel_2(item) 
	local GL = g_emItemLable
	local lables = {GL.Drug, GL.Dan, GL.FightFabao, GL.Weapon, GL.Clothes, GL.Trousers, GL.Spell, GL.SpellPaper, GL.Esoterica, GL.TreasureFabao, GL.Treasur, GL.Food, GL.Meat, GL.Ingredient, GL.WoodBlock, GL.RockBlock, GL.MetalBlock, GL.LeftoverMaterial, GL.Wood, GL.Rock, GL.Metal, GL.PlantProduct, GL.Cloth, GL.Leather, GL.Bone};
	local lable = item.def.Item.Lable
	for i=1,#lables do
		if lable == lables[i] then
			return false
		end
	end
	return true
end
function tbWindow:GetLabel_3(item) 
	local GL = g_emItemLable
	local lables = {GL.TreasureFabao, GL.Treasur};
	local lable = item.def.Item.Lable
	for i=1,#lables do
		if lable == lables[i] then
			return true
		end
	end
	return false
end
function tbWindow:GetLabel_4(item) 
	local GL = g_emItemLable
	local lables = {GL.Food, GL.Meat, GL.Ingredient};
	local lable = item.def.Item.Lable
	for i=1,#lables do
		if lable == lables[i] then
			return true
		end
	end
	return false
end
function tbWindow:GetLabel_5(item) 
	local GL = g_emItemLable
	local lables = {GL.WoodBlock, GL.RockBlock, GL.MetalBlock, GL.LeftoverMaterial, GL.Wood, GL.Rock, GL.Metal, GL.PlantProduct, GL.Cloth, GL.Leather, GL.Bone};
	local lable = item.def.Item.Lable
	for i=1,#lables do
		if lable == lables[i] then
			return true
		end
	end
	return false
end
function tbWindow:GetLabel_13(item) 
	local GL = g_emItemLable
	local lables = {GL.Spell, GL.SpellPaper};
	local lable = item.def.Item.Lable
	for i=1,#lables do
		if lable == lables[i] then
			return true
		end
	end
	return false
end

function tbWindow:GetTexPath(item)
	local TexPath = item.def.TexPath
	if item.Fabao and item.Fabao.OitemDef then
		 TexPath = item.Fabao.OitemDef.TexPath
	end
	return TexPath
end

function tbWindow:GetTextInput()
end

function tbWindow:OnCheckInputT()
	local inputT = self.inputT.text
	if savelist["Gifcode1"] == nil then
		savelist["Gifcode1"] = true
	end
	if savelist["Gifcode2"] == nil then
		savelist["Gifcode2"] = true
	end
	if savelist["Gifcode3"] == nil then
		savelist["Gifcode3"] = true
	end
	local can = false
	if inputT == "HonDonChiChu" or inputT == "Okhayko" or inputT == "Robot" then
		can = true
	else
		world:ShowMsgBox("GifCode không chính xác", "Thông báo")
	end
	if can then
		if inputT == "HonDonChiChu" then
			if savelist["Gifcode1"] then
				savelist["Gifcode1"] = false
				STORAGE:DropGC1List()
				Windows:CreateWindow("GOW_UI_Window_Forge_Note"):OnShowUpdate()
			else
				world:ShowMsgBox("Gifcode này đã từng được sử dụng", "Thông báo")
			end
		elseif inputT == "Okhayko" then
			if savelist["Gifcode2"] then
				savelist["Gifcode2"] = false
				STORAGE:DropGC2List()
				Windows:CreateWindow("GOW_UI_Window_Forge_Note"):OnShowUpdate()
			else
				world:ShowMsgBox("Gifcode này đã từng được sử dụng", "Thông báo")
			end
		elseif inputT == "Robot" then
			if savelist["Gifcode3"] then
				savelist["Gifcode3"] = false
				local flaglst = {
					g_emNpcSpecailFlag.FLAG_NOMAGIC,
					g_emNpcSpecailFlag.FLAG_NONEED,
					g_emNpcSpecailFlag.FLAG_NOCOMMUNICATE,
					g_emNpcSpecailFlag.FLAG_NOMOOD,
					g_emNpcSpecailFlag.FLAG_NOTNEGATIVE,
					g_emNpcSpecailFlag.FLAG_FREEPATH,
					g_emNpcSpecailFlag.FLAG_NOLING,
					g_emNpcSpecailFlag.FLAG_NOFIGHT,
					g_emNpcSpecailFlag.FLAG_NOSLEEP,
					g_emNpcSpecailFlag.FLAG_GODMODE
				}
				local robot = CS.XiaWorld.ThingMgr.Instance:AddPuppet(60,Map:GetRandomInLifeArea(4));
				robot:SetName("RoBot")
				robot:SetDesc("Cực phẩm khôi lỗi, nguồn gốc từ dị giới.")
				robot.Rate = 12
				robot:ChangeBeauty(48)
				robot:SetElementKind(g_emElementKind.None);
				robot.Author= "Hỗn Độn Chi Chủ"
				robot:AddNpcModPath("Mod/Npc/Male/Human/KuiLei-wu/KuiLei-wu.FBX")
				for i=1,#flaglst do
					robot:SetSpecialFlag(flaglst[i],1)
				end
				if robot.view ~= nil then
					robot.view.needUpdateMod = true;
				end
				world:ShowMsgBox("GifCode3 tặng một cực phẩm bất tử khôi lỗi", "GifCode")
			else
				world:ShowMsgBox("Gifcode này đã từng được sử dụng", "Thông báo")
			end
		end
	end
end

function STORAGE:OnInit()
	tbEvent:RegisterEvent(g_emEvent.DayChange, STORAGE.OnDayChange, "GOW_Lua_Storage");
	tbEvent:RegisterEvent(g_emEvent.BuildingAddTask, STORAGE.OnBuildingAddTask, "GOW_Lua_Storage")
	tbEvent:RegisterEvent(g_emEvent.JobEvent, STORAGE.OnJobEvent, "GOW_Lua_Storage")
end

function STORAGE:OnGetSaveData()
	local building = STORAGE:GetBuilding()
	if building ~= nil then
		if building.Bag.m_lisItems.Count > 0 then
			local items = building.Bag.m_lisItems
			savelist["ItemCount"] = {}
			for i=0,items.Count-1 do
				local item = items[i]
				if item.Count > item.def.MaxStack then
					table.insert(savelist["ItemCount"],{item.ID,item.Count})
				end
			end
		end
		if building.Key == 0 then
			building:SetPostion(1, true, true, false)
		end
	end
	return savelist
end

function STORAGE:OnLoadData(tbData)
	savelist = tbData or {}
end

function STORAGE:OnStep(dt)
	local building = self.it
	if building.Key ~= 0 then
		building:SetPostion(0, true, true, false)
	end
	savelist["BuildingID"] = building.ID
	savelist["Auto"] = savelist["Auto"] or {}
	savelist["DropFood"] = savelist["DropFood"] or true
	savelist["DropMaterial"] = savelist["DropMaterial"] or true
	
	if savelist["ItemCount"] ~= nil then
		for k,v in pairs(savelist["ItemCount"]) do
			local item = ThingMgr:FindThingByID(v[1])
			item:ChangeCount(v[2])
		end
		savelist["ItemCount"] = nil 
	end
end

function STORAGE:SetDropKey(key)
	savelist["DropKey"] = key
end

function STORAGE.OnDayChange()
	for _,itemname in pairs(savelist["Auto"]) do
		local itemlist = World.map.Things:FindItems(nil, 50, 999999, itemname, 0, nil, 0, 9999, nil, false, false)
		if itemlist then
			for _,item in pairs(itemlist) do
				STORAGE:Classify_SaveItems(item)
			end
		end
	end
	STORAGE:Classify_SaveItems(nil,true)
end

function STORAGE:Classify_SaveItems(item,can) 
	local building = STORAGE:GetBuilding()
	if building ~= nil then
		if item ~= nil and item.FreeCount == item.Count then
			if item.def.MaxStack == 1 then
				building.Bag:AddItem(item)
			else
				for k,v in pairs(building.Bag.m_lisItems) do
					if v.def.Name == item.def.Name and v.Rate == item.Rate then
						v:ChangeCount(item.Count+v.Count)
						item:SubCount(item.Count)
					end
				end
				if item.Count > 0 then
					building.Bag:AddItem(item)
				end
			end
		end
	end
	if tbWindow.IsShowing == true and can == true then
		tbWindow:OnShowUpdate()
	end
end

function STORAGE:DragItems(building)
	local building = STORAGE:GetBuilding()
	if building ~= nil then
		world:CastMagic(building,"Magic_DragItems")
		return true
	end
	return false
end

function STORAGE:GetBuilding()
	local building = ThingMgr:FindThingByID(savelist["BuildingID"])
	if building ~= nil then
		return building
	else
		savelist["BuildingID"] = 0
		return nil
	end
end

function STORAGE:FindItemInBuilding(name)
	local building = STORAGE:GetBuilding()
	if building ~= nil then
		local items = building.Bag.m_lisItems
		for k,v in pairs(items) do
			if v.def.Name == name then
				return v
			end
		end
	end
	return nil
end

function STORAGE:FindLableInBuilding(lable)
	local building = STORAGE:GetBuilding()
	local Items = {}
	if building ~= nil and lable ~= nil then
		local items = building.Bag.m_lisItems
		for k,v in pairs(items) do
			if v.def.Item.Lable == g_emItemLable[lable] then
				table.insert(Items,v)
			end
		end
	end
	return Items
end

function STORAGE:GetItemCountInBuilding(name)
	local building = STORAGE:GetBuilding()
	local count = 0
	if building ~= nil then
		local items = building.Bag.m_lisItems
		for k,v in pairs(items) do
			if v.def.Name == name then
				return v.Count
			end
		end
	end
	return count
end

function STORAGE:SubItemInBuilding(name, count)
	local building = STORAGE:GetBuilding()
	if building ~= nil then
		local items = building.Bag.m_lisItems
		for k,v in pairs(items) do
			if v == name or v.def.Name == name then
				if v.Count > count then
					v:SubCount(count)
					if tbWindow.isShowing then
						tbWindow:OnShowUpdate()
					end
					return true
				end
			end
		end
	end
	return false
end

function STORAGE:StorageDropItem(building,item,count,key)
	local building = building or STORAGE:GetBuilding()
	if building ~= nil then
		local key = key or savelist["DropKey"] or Map:GetRandomInLifeArea(4)
		local count = math.min(count,item.Count)
		if item.Count == 1 then
			building.Bag:DropItem(item,key)
		else
			for i=1,math.floor(count/item.def.MaxStack) do
				local scwupin = ItemRandomMachine.RandomItem(item.def.Name,nil,1,12,1,item.def.MaxStack)
				Map:DropItem(scwupin, key, true, true, false, true, 10, false)
				count = count - item.def.MaxStack
				scwupin:SetQuality(item:GetQuality())
				item:SubCount(scwupin.Count)
				if scwupin.Rate < item.Rate then
					local rt = item.Rate - scwupin.Rate
					scwupin:SoulCrystalYouPowerUp(0,1,rt)
				end
			end
			if count < item.Count then
				local scwupin = ItemRandomMachine.RandomItem(item.def.Name,nil,1,12,1,count)
				Map:DropItem(scwupin, key, true, true, false, true, 10, false)
				item:SubCount(scwupin.Count)
				scwupin:SetQuality(item:GetQuality())
				count = 0
				if scwupin.Rate < item.Rate then
					local rt = item.Rate - scwupin.Rate
					scwupin:SoulCrystalYouPowerUp(0,1,rt)
				end
			end
			if count == item.Count and count > 0 then
				building.Bag:DropItem(item,key)
			end
		end
		if tbWindow.IsShowing == true then
			tbWindow:OnShowUpdate()
		end
	end
end

function STORAGE:DropGC1List()
	local list = {
		{1,"Item_Forge_Stone_ThanThach_4"},
		{1,"Item_Forge_Stone_ThanThach_5"},
		{1,"Item_Forge_Stone_ThanThach_6"},
		{1,"Item_Forge_Stone_PhapBao_BiBao_1"}
	}
	local lst = {}
	for k,v in pairs(list) do
		local tname = ThingMgr:GetDef(g_emThingType.Item,v[2])
		table.insert(lst,{tname.ThingName,v[1]})
		GameMain:GetMod("_GOW_MAIN"):CreateItems_SaveInInventory(v[2],v[1])
	end
	local desc = "Hỗn Độn hỗ trợ vật phẩm:"
	for k,v in pairs(lst) do
		desc = desc.."\n"..v[1].."("..v[2]..")"
	end
	world:ShowMsgBox(desc.."\nVật phẩm đã được tự động lưu trữ\n(Kiểm tra tại: chế tạo / ghi chú)", "GifCode")
end

function STORAGE:DropGC2List()
	local list = {
		{7,"Item_Forge_Craft_BossCard"},
		{1,"Item_Forge_Mold_Weapon_Light"},
		{1,"Item_Forge_Mold_Clothes_1"},
		{1,"Item_Forge_Mold_BossCard"},
		{1,"Item_Forge_Craft_Equip_Flame_Blue_9"}
	}
	local lst = {}
	for k,v in pairs(list) do
		local tname = ThingMgr:GetDef(g_emThingType.Item,v[2])
		table.insert(lst,{tname.ThingName,v[1]})
		GameMain:GetMod("_GOW_MAIN"):CreateItems_SaveInInventory(v[2],v[1])
	end
	local desc = "Okhayko hỗ trợ vật phẩm:"
	for k,v in pairs(lst) do
		desc = desc.."\n"..v[1].."("..v[2]..")"
	end
	local itShit = ItemRandomMachine.RandomItem("Item_Shit",nil,1,12,1,1)
	STORAGE:Classify_SaveItems(itShit)
	STORAGE:SubItemInBuilding("Item_Shit", -9998)
	world:ShowMsgBox(desc.."\nCứt: +9999 cục\nVật phẩm đã được tự động lưu trữ\n(Kiểm tra tại: chế tạo / ghi chú)", "GifCode")
end

function STORAGE.OnBuildingAddTask(t,wokeBuilding,obj) 
	if savelist["DropMaterial"] == nil or savelist["DropMaterial"] == false then
		return nil
	end	
	local DropItem = function(name,count)
		local name = name
		local count = count
		local getmap = GameMain:GetMod("_GOW_MAIN"):GetItemCountInMap(name)
		if getmap < count then
			local getItem = STORAGE:FindItemInBuilding(name)
			local dropcount = count - getmap
			if getItem ~= nil then
				STORAGE:StorageDropItem(nil,getItem,dropcount,wokeBuilding.Key)
				local building = STORAGE:GetBuilding()
				WorldLua:FlyLineEffect(building.Key,wokeBuilding.Key,0.5,function(p)end, nil, nil, nil, "Effect/A/Prefabs/Projectiles/Arcane/ArcaneProjectileSmall")
			end
		end
	end	
	for _,makes in pairs(wokeBuilding.ProduceMachine.m_lisProduceList) do	
		local BeMadeItems = makes.thingDef.Item.BeMade.CostItems		
		if BeMadeItems ~= nil then											
			for _,need in pairs(BeMadeItems) do								
				DropItem(need.name,need.count)
			end
		end
	end	
end

function STORAGE.OnJobEvent(t,npc,obj) 
	local JobBase = obj[0]
	local Stage = obj[1]
	if savelist["DropFood"] == nil or savelist["DropFood"] == false then
		return nil
	end	
	local EatItem = function(items,name)
		local items = items
		local name = name or ""
		for k,item in pairs(items) do
			local needlevel = npc.Needs:GetNeedLevel(CS.XiaWorld.g_emNeedType.Food)
			local scwupin = nil 
			if name == "Item_Water" and item.def.Name == "Item_Water" then
				item:SubCount(1)
				scwupin = ThingMgr:AddItemThing(0, item.def.Name,nil)
			elseif name ~= "Item_Water" and item.def.Name ~= "Item_Water" and needlevel >= 2 then
				item:SubCount(1)
				scwupin = ThingMgr:AddItemThing(0, item.def.Name,nil)
			end
			if scwupin ~= nil then
				npc:EatItem(scwupin)
				local building = STORAGE:GetBuilding()
				WorldLua:FlyLineEffect(building.ViewPos,npc.ViewPos,0.5,function(p)end, nil, nil, nil, "Effect/A/Prefabs/Projectiles/Arcane/ArcaneProjectileSmall")
				npc.JobEngine:ClearJob()
				return nil 
			end
		end
	end	
	if npc.IsPlayerThing and Stage == 0 and JobBase and JobBase.jobdef then
		local items = STORAGE:FindLableInBuilding("Food")
		if JobBase.jobdef.Name == "JobEatFood" then
			EatItem(items)
		elseif JobBase.jobdef.Name == "JobDrinkWater" then
			EatItem(items,"Item_Water")
			local needlevel = npc.Needs:GetNeedLevel(CS.XiaWorld.g_emNeedType.Food)
			if needlevel >= 2 then
				EatItem(items)
			end
		end
	end	
end