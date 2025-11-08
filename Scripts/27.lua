local Windows = GameMain:GetMod("Windows");
local tbWindow = Windows:CreateWindow("GOW_UI_Window_Shop");
local SHOP = GameMain:GetMod("GOW_Lua_Shop")
local tbEvent = GameMain:GetMod("_Event");
local savelist = savelist or {}

function tbWindow:OnInit()
	self.window.contentPane = UIPackage.CreateObject("GOW", "GOW_UI_Window_Shop");
	self.window.closeButton = self:GetChild("frame"):GetChild("bnt_close");
	
	self.window:Center();
	local a = self.window.position;
	self.window:SetPosition(a.x+150,170,a.x+150);
	
	self.bntTab = self:GetChild("listtab") 
	self.list1 = self:GetChild("list1") 

	local ItemList1 = savelist["ItemList1"] or SHOP:GetItemList1()
	if ItemList1 ~= nil then
		self.bntTab:RemoveChildren()
		for i=1, #ItemList1 do
			local list = ItemList1[i]
			local tab = self.bntTab:AddItemFromPool()
			tab.title = list.From
			tab.onClick:Set(function() tbWindow:OnSetList1(i) end)
		end
	end

	self.bnt_special = self:GetChild("frame"):GetChild("bnt1");
	self.bnt_special.onClick:Set(function()
		if self.minishop.visible then
			self.minishop.visible = false
		else
			self.minishop.visible = true
		end
	end)

	self.minishop = self:GetChild("minishop")
	self.minishop.visible = false

	self.list2 = self:GetChild("minishop"):GetChild("list1")

end

function tbWindow:OnShowUpdate()
	if self.bntTab.selectedIndex <= 0 then
		self.bntTab.selectedIndex = 0
	end
	tbWindow:OnSetList1(self.bntTab.selectedIndex+1)
	tbWindow:OnSetList2()
end

function tbWindow:OnShown()
	tbWindow.isShowing = true
end

function tbWindow:OnUpdate(dt)
end

function tbWindow:OnHide()
	tbWindow.isShowing = false
end

function tbWindow:ViewDay()
	if savelist["ItemList2"] ~= nil then
		Day = savelist["ItemList2"].Day
	end
	return Day
end

function tbWindow:OnSetList1(num)
	local num = num
	local ItemList1 = savelist["ItemList1"] or SHOP:GetItemList1() 
	if ItemList1[num] ~= nil then
		self.list1:RemoveChildren()
		local ItemList = ItemList1[num]
		if ItemList.Items ~= nil and ItemList.Items ~= {} then
			local list = ItemList.Items
			for _,name in pairs(list) do
				local item = ThingMgr:GetDef(g_emThingType.Item, name)
				local boxItems = self.list1:AddItemFromPool()
				
				boxItems.icon = item.TexPath
				boxItems.title = string.format(item.ThingName)

				local boxItems_icon = boxItems:GetChild("icon")
				boxItems_icon.tooltips = "\n[align=center]"..item.ThingName.."[/align]\n\n"..item.Desc.."\n"
				if item.Color ~= nil then
					boxItems_icon.color = item.Color 
				end

				local boxItems_textCoin = boxItems:GetChild("text") 
				local boxItems_bntBuy = boxItems:GetChild("bnt1") 	
				if ItemList.BuyCoin then
					boxItems_textCoin.text = ""..ItemList.BuyCoin
					boxItems_bntBuy.tooltips = "Vật phẩm: "..item.ThingName.."\nĐơn giá (KNB): "..ItemList.BuyCoin
				end

				boxItems_bntBuy.onClick:Set(function()
					local IsOk = false					
					if IsOk == false then
						local coincount = GameMain:GetMod("_GOW_MAIN"):AddKNBNum()
						if ItemList.BuyCoin ~= nil and coincount >= ItemList.BuyCoin then
							GameMain:GetMod("_GOW_MAIN"):AddKNBNum(-ItemList.BuyCoin)
							tbWindow:OnShowUpdate()
							world:ShowMsgBox("thành công mua sắm:\nVật phẩm: "..item.ThingName.."\nĐơn giá (KNB): "..ItemList.BuyCoin.."\n\nVật phẩm đã được tự động lưu trữ\n(Kiểm tra tại: chế tạo / ghi chú)", "Mua sắm thành công")
							IsOk = true
						end
					end
					if IsOk == false then
						world:ShowMsgBox("Kim nguyên bảo không đủ, không thể tiến hành mua sắm.", "Mua sắm thất bại")
						return nil
					end
					tbWindow:OnShowUpdate()
					GameMain:GetMod("_GOW_MAIN"):CreateItems_SaveInInventory(name,1)
				end)
			end
		end
	end
end

function tbWindow:OnSetList2()
	if savelist["ItemList2"] == nil then
		SHOP.OnDayChange()
	end
	local ItemList = savelist["ItemList2"]
	if ItemList ~= nil and ItemList ~= {} then
		self.list2:RemoveChildren()
		local list = ItemList
		for k,v in pairs(list) do
			local item = ThingMgr:GetDef(g_emThingType.Item, v.Name)
			local boxItems = self.list2:AddItemFromPool()

			boxItems.icon = item.TexPath
			boxItems.title = string.format(item.ThingName)

			local boxItems_icon = boxItems:GetChild("icon")
			boxItems_icon.tooltips = "\n[align=center]"..item.ThingName.."[/align]\n\n"..item.Desc.."\n"
			if item.Color ~= nil then
				boxItems_icon.color = item.Color 
			end

			local boxItems_textCoin = boxItems:GetChild("text") 
			local boxItems_bntBuy = boxItems:GetChild("bnt1") 	
			if v.BuyCoin then
				boxItems_textCoin.text = ""..v.BuyCoin
				boxItems_bntBuy.tooltips = "Vật phẩm: "..item.ThingName.."\nĐơn giá (KNB): "..v.BuyCoin
			end

			if v.CanBuy then
				local coincount = GameMain:GetMod("_GOW_MAIN"):AddKNBNum()
				if coincount >= v.BuyCoin then
					boxItems_bntBuy.onClick:Set(function()
						savelist["ItemList2"][k].CanBuy = false
						GameMain:GetMod("_GOW_MAIN"):AddKNBNum(-v.BuyCoin)
						GameMain:GetMod("_GOW_MAIN"):CreateItems_SaveInInventory(v.Name,1)
						tbWindow:OnShowUpdate()
						world:ShowMsgBox("thành công mua sắm:\nVật phẩm: "..item.ThingName.."\nĐơn giá (KNB): "..v.BuyCoin.."\n\nVật phẩm đã được tự động lưu trữ\n(Kiểm tra tại: chế tạo / ghi chú)", "Mua sắm thành công")
					end)
				else
					boxItems_bntBuy.onClick:Set(function()
						world:ShowMsgBox("Kim nguyên bảo không đủ, không thể tiến hành mua sắm.", "Mua sắm thất bại")
					end)
				end
			else
				boxItems_bntBuy.grayed = true
				boxItems_bntBuy.touchable = false
			end
		end
	end
end

function SHOP:OnInit()
	tbEvent:RegisterEvent(g_emEvent.DayChange, SHOP.OnDayChange, "GOW_Lua_Shop")
	savelist["ItemList1"] = SHOP:GetItemList1()
	savelist["ItemList2"] = SHOP:GetItemList2()
end

function SHOP:OnSave()
	return savelist
end

function SHOP:OnLoad(t)
	savelist = t or {}
end

function SHOP:OnStep(dt)
end 

function SHOP.OnDayChange()
	savelist["ItemList2"] = savelist["ItemList2"] or {}
	if #savelist["ItemList2"] >= 1 then
		for i=#savelist["ItemList2"],1,-1 do
			local item = savelist["ItemList2"][i]
			if item.Day >= 1 then
				item.Day = item.Day - 1
			end
			if item.Day == 0 then
				table.remove(savelist["ItemList2"],i)
			end
		end
	end
	local count = #savelist["ItemList2"]
	if count <= 0 then
		SHOP:GetItemList2()
		SHOP:GetItemList2()
		MessageMgr:AddMessage(9262,nil,"Kỳ Trân Các - gian hàng đặc biệt đã được cập nhật, mau đi xem xét.", -1,0,0)
	elseif count <= 1 then
		SHOP:GetItemList2()
		MessageMgr:AddMessage(9262,nil,"Kỳ Trân Các - gian hàng đặc biệt đã được cập nhật, mau đi xem xét.", -1,0,0)
	end
end

function SHOP:GetItemList1()
	local ItemList = {}
	
	ItemList[1] = {
		From = "Truyền thuyết",
		BuyCoin = 20000,
		Items = {
			"Item_Forge_Stone_PhapBao_ThanThach_1",
			"Item_Forge_Stone_PhapBao_ThanThach_2",
			"Item_Forge_Stone_PhapBao_ThanThach_3",
			"Item_Forge_Stone_ThanThach_4",
			"Item_Forge_Stone_ThanThach_5",
			"Item_Forge_Stone_ThanThach_6",
			"Item_Forge_Stone_PhapBao_BiBao_1",
			"Item_Forge_Stone_PhapBao_BiBao_2"
		},
	}

	ItemList[2] = {
		From = "Trân Bảo",
		BuyCoin = 1500,
		Items = {
			"Item_Forge_Stone_PhapBao_1",
			"Item_Forge_Stone_PhapBao_2",
			"Item_Forge_Stone_PhapBao_3",
			"Item_Forge_Stone_PhapBao_4",
			"Item_Forge_Stone_PhapBao_5",
			"Item_Forge_Stone_PhapBao_6",
			"Item_Forge_Stone_PhapBao_7",
			"Item_Forge_Stone_PhapBao_8",
			"Item_Forge_Stone_PhapBao_9",
			"Item_Forge_Stone_PhapBao_10",
			"Item_Forge_Stone_PhapBao_11",
			"Item_Forge_Stone_PhamGiai",
			"Item_Forge_Stone_MyQuan",
			"Item_Forge_Stone_PhamChat",
			"Item_Forge_Stone_TranVat",
			"Item_Forge_Mold_BossCard",
			"Item_Forge_Craft_Equip_Flame_Blue_7",
			"Item_Forge_Craft_Equip_Flame_Blue_8",
			"Item_Forge_Craft_Equip_Flame_Blue_9",
			"Item_Forge_Craft_Equip_Flame_Purple_7",
			"Item_Forge_Craft_Equip_Flame_Purple_8",
			"Item_Forge_Craft_Equip_Flame_Purple_9"
		},
	}

	ItemList[3] = {
		From = "Tài Liệu",
		BuyCoin = 1200,
		Items = {
			"Item_Forge_Craft_Group_Weapon_1",
			"Item_Forge_Craft_Group_Weapon_2",
			"Item_Forge_Craft_Group_Weapon_3",

			"Item_Forge_Craft_Group_Skin_1",
			"Item_Forge_Craft_Group_Skin_2",
			"Item_Forge_Craft_Group_Skin_3",

			"Item_Forge_Craft_Group_Card_1",
			"Item_Forge_Craft_Group_Card_2",
			"Item_Forge_Craft_Group_Card_3"
		},
	}
	
	local weaF = "Item_Forge_Mold_Weapon_"
	ItemList[4] = {
		From = "Vũ khí",
		BuyCoin = 7000,
		Items = {weaF.."Light",weaF.."Dark",weaF.."Wind",weaF.."Thunder",weaF.."Water",weaF.."Soul"},
	}	

	local Trousers = "Item_Forge_Mold_Trousers_"
	ItemList[5] = {
		From = "Quần",
		BuyCoin = 5000,
		Items = {Trousers.."1",Trousers.."2",Trousers.."3",Trousers.."4",Trousers.."5",Trousers.."6",Trousers.."7",Trousers.."8",Trousers.."9",Trousers.."10"},
	}

	local Clothes = "Item_Forge_Mold_Clothes_"
	ItemList[6] = {
		From = "Áo",
		BuyCoin = 5000,
		Items = {Clothes.."1",Clothes.."2",Clothes.."3",Clothes.."4",Clothes.."5",Clothes.."6",Clothes.."7",Clothes.."8",Clothes.."9",Clothes.."10"},
	}

	ItemList[7] = {
		From = "Dược Vật",
		BuyCoin = 999,
		Items = {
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
		},
	}

	return ItemList
end

function SHOP:GetItemList2()
	local list = {
		{699, "Item_Forge_Stone_PhapBao_1"},
		{699, "Item_Forge_Stone_PhapBao_2"},
		{699, "Item_Forge_Stone_PhapBao_3"},
		{699, "Item_Forge_Stone_PhapBao_4"},
		{699, "Item_Forge_Stone_PhapBao_5"},
		{699, "Item_Forge_Stone_PhapBao_6"},
		{699, "Item_Forge_Stone_PhapBao_7"},
		{699, "Item_Forge_Stone_PhapBao_8"},
		{699, "Item_Forge_Stone_PhapBao_9"},
		{699, "Item_Forge_Stone_PhapBao_10"},
		{699, "Item_Forge_Stone_PhapBao_11"},
		{18000, "Item_Forge_Stone_PhapBao_BiBao_1"},
		{10000, "Item_Forge_Stone_PhapBao_BiBao_2"},

		{199, "Item_Forge_Luck1"},
		{299, "Item_Forge_Luck2"},
		{399, "Item_Forge_Luck3"},
		{699, "Item_Forge_Luck4"},

		{699, "Item_Forge_Stone_PhamGiai"},
		{699, "Item_Forge_Stone_MyQuan"},
		{699, "Item_Forge_Stone_PhamChat"},
		{699, "Item_Forge_Stone_TranVat"},
		
		{599, "Item_Forge_Dan_Drug_1"},
		{599, "Item_Forge_Dan_Drug_2"},
		{599, "Item_Forge_Dan_Drug_3"},
		{599, "Item_Forge_Dan_Drug_4"},
		{599, "Item_Forge_Dan_Drug_5"},
		{599, "Item_Forge_Dan_Drug_6"},
		{599, "Item_Forge_Dan_Drug_7"},
		{599, "Item_Forge_Dan_Drug_8"},
		{599, "Item_Forge_Dan_Drug_9"},
		{599, "Item_Forge_Dan_Drug_10"},
		{599, "Item_Forge_Dan_Drug_11"},
		{599, "Item_Forge_Dan_Drug_12"},
		{599, "Item_Forge_Dan_Drug_13"},
		{599, "Item_Forge_Dan_Drug_14"},
		{599, "Item_Forge_Dan_Drug_15"},
		{599, "Item_Forge_Dan_Drug_16"},
		{599, "Item_Forge_Dan_Drug_17"},
		{599, "Item_Forge_Dan_Drug_18"},
		{599, "Item_Forge_Dan_Drug_19"},
		{599, "Item_Forge_Dan_Drug_2-"},
		{599, "Item_Forge_Dan_Drug_21"},
		{599, "Item_Forge_Dan_Drug_22"},
		{599, "Item_Forge_Dan_Drug_23"},

		{1100, "Item_Forge_Mold_BossCard"},

		{999, "Item_Forge_Craft_Equip_Flame_Blue_1"},
		{999, "Item_Forge_Craft_Equip_Flame_Blue_2"},
		{999, "Item_Forge_Craft_Equip_Flame_Blue_3"},
		{999, "Item_Forge_Craft_Equip_Flame_Blue_4"},
		{999, "Item_Forge_Craft_Equip_Flame_Blue_5"},
		{999, "Item_Forge_Craft_Equip_Flame_Blue_6"},
		{999, "Item_Forge_Craft_Equip_Flame_Purple_1"},
		{999, "Item_Forge_Craft_Equip_Flame_Purple_2"},
		{999, "Item_Forge_Craft_Equip_Flame_Purple_3"},
		{999, "Item_Forge_Craft_Equip_Flame_Purple_4"},
		{999, "Item_Forge_Craft_Equip_Flame_Purple_5"},
		{999, "Item_Forge_Craft_Equip_Flame_Purple_6"}
	}

	local Item = list[WorldLua:RandomInt(1,#list+1)]
	local ItemList = {}
	ItemList.Day = WorldLua:RandomInt(2,4)
	ItemList.BuyCoin = tonumber(string.format("%.0f",Item[1]))
	ItemList.Name = Item[2]
	ItemList.CanBuy = true

	savelist["ItemList2"] = savelist["ItemList2"] or {}
	table.insert(savelist["ItemList2"],ItemList)
end
















