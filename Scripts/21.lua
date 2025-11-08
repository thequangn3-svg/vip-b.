local Windows = GameMain:GetMod("Windows");
local tbWindow = Windows:CreateWindow("GOW_UI_Window_Forge_Equip")
local ForgeEquip = GameMain:GetMod("GOW_Lua_Forge_Dan")
local savelist = savelist or {}
local flag1,flag2,flag3,flag4 = 1,0,false,false
savelist["Selected_Luck"] = {{1,""},{2,""},{3,""},{4,""}}
savelist["Selected_Equip"] = nil
savelist["Selected_Stone"] = nil


function tbWindow:OnInit()
	self.window.contentPane =  UIPackage.CreateObject("GOW", "GOW_UI_Window_Forge_Equip");
	self.window.closeButton = self:GetChild("frame"):GetChild("bnt_close");
	
	self.window:Center();
	local a = self.window.position;
	self.window:SetPosition(a.x+100,170,a.x+100);

	self.frame = self:GetChild("frame")
	self.inventory = self:GetChild("inventory")
	self.inventory.visible = false
	
	
	self.back = self:GetChild("inventory"):GetChild("bnt1")

	self.back.onClick:Set(function()
		self.inventory.visible = false
	end)

	self.list_luck = self.inventory:GetChild("list1")
	self.list_tab = self.inventory:GetChild("list2")
	self.list_equip = self.inventory:GetChild("list3")
	self.list_stone = self.inventory:GetChild("list4")

	self.list_equip.visible = true
	self.list_stone.visible = false
	self.list_luck.visible = true

	self.list_tab.onClickItem:Set(function()
		if flag1 == 1 then
			tbWindow:OnSetList_Equip()
		elseif flag1 == 2 then
			tbWindow:OnSetList_Stone()
		end
	end)

	self.bnt_ok = self.frame:GetChild("bnt_ok") 
	self.bnt_ok.onClick:Set(function() tbWindow:OnSetMain_OK() end)

	self.bnt_equip = self.frame:GetChild("bnt_equip")
	self.bnt_stone = self.frame:GetChild("bnt_stone")
	self.bnt_luck1 = self.frame:GetChild("bnt_luck1")
	self.bnt_luck2 = self.frame:GetChild("bnt_luck2")
	self.bnt_luck3 = self.frame:GetChild("bnt_luck3")
	self.bnt_luck4 = self.frame:GetChild("bnt_luck4")

	self.x_equip = self.frame:GetChild("x_equip")
	self.x_stone = self.frame:GetChild("x_stone")
	self.x_luck1 = self.frame:GetChild("x_luck1")
	self.x_luck2 = self.frame:GetChild("x_luck2")
	self.x_luck3 = self.frame:GetChild("x_luck3")
	self.x_luck4 = self.frame:GetChild("x_luck4")

	self.x_equip.visible = false
	self.x_stone.visible = false
	self.x_luck1.visible = false
	self.x_luck2.visible = false
	self.x_luck3.visible = false
	self.x_luck4.visible = false

	self.bnt_equip.onClick:Set(function()		
		self.inventory.visible = true
		self.list_tab.touchable = true
		self.list_tab.grayed = false
		self.list_equip.visible = true
		self.list_equip.touchable = true
		self.list_equip.grayed = false
		self.list_stone.visible = false
		self.list_luck.touchable = false
		self.list_luck.grayed = true
		flag1 = 1
		tbWindow:OnSetList_Equip()
	end)
	self.bnt_stone.onClick:Set(function()		
		self.inventory.visible = true
		self.list_tab.touchable = true
		self.list_tab.grayed = false
		self.list_stone.visible = true
		self.list_stone.touchable = true
		self.list_stone.grayed = false
		self.list_equip.visible = false
		self.list_luck.touchable = false
		self.list_luck.grayed = true
		flag1 = 2
		tbWindow:OnSetList_Stone()	
	end)

	self.bnt_luck1.onClick:Set(function()		
		self.inventory.visible = true
		self.list_tab.touchable = false
		self.list_tab.grayed = true
		self.list_equip.touchable = false
		self.list_equip.grayed = true
		self.list_stone.touchable = false
		self.list_stone.grayed = true
		flag2 = 1
		tbWindow:OnSetList_Luck()		
	end)
	self.bnt_luck2.onClick:Set(function()		
		self.inventory.visible = true
		self.list_tab.touchable = false
		self.list_tab.grayed = true
		self.list_equip.touchable = false
		self.list_equip.grayed = true
		self.list_stone.touchable = false
		self.list_stone.grayed = true
		flag2 = 2
		tbWindow:OnSetList_Luck()		
	end)
	self.bnt_luck3.onClick:Set(function()		
		self.inventory.visible = true
		self.list_tab.touchable = false
		self.list_tab.grayed = true
		self.list_equip.touchable = false
		self.list_equip.grayed = true
		self.list_stone.touchable = false
		self.list_stone.grayed = true
		flag2 = 3
		tbWindow:OnSetList_Luck()		
	end)
	self.bnt_luck4.onClick:Set(function()		
		self.inventory.visible = true
		self.list_tab.touchable = false
		self.list_tab.grayed = true
		self.list_equip.touchable = false
		self.list_equip.grayed = true
		self.list_stone.touchable = false
		self.list_stone.grayed = true
		flag2 = 4
		tbWindow:OnSetList_Luck()		
	end)
end

function tbWindow:OnShowUpdate()
	tbWindow:OnSetList_Luck()
end

function tbWindow:OnShown()
	tbWindow.isShowing = true
end

function tbWindow:OnUpdate(dt)
end

function tbWindow:OnHide()
	tbWindow.isShowing = false

	for k,v in pairs(savelist["Selected_Luck"]) do
		if v[2] ~= "" then
			GameMain:GetMod("_GOW_MAIN"):CreateItems_SaveInInventory(v[2],1)
		end
	end
	if savelist["Selected_Stone"] ~= nil then
		local item = savelist["Selected_Stone"]
		GameMain:GetMod("_GOW_MAIN"):CreateItems_SaveInInventory(item,1)
	end

	self.bnt_equip.icon = "ui://ai7vaoe7engikjm"
	self.bnt_stone.icon = "ui://ai7vaoe7engikjm"
	self.bnt_luck1.icon = "ui://ai7vaoe7engikjm"
	self.bnt_luck2.icon = "ui://ai7vaoe7engikjm"
	self.bnt_luck3.icon = "ui://ai7vaoe7engikjm"
	self.bnt_luck4.icon = "ui://ai7vaoe7engikjm"

	self.bnt_equip.tooltips = ""
	self.bnt_stone.tooltips = ""
	self.bnt_luck1.tooltips = ""
	self.bnt_luck2.tooltips = ""
	self.bnt_luck3.tooltips = ""
	self.bnt_luck4.tooltips = ""

	self.x_equip.visible = false
	self.x_stone.visible = false
	self.x_luck1.visible = false
	self.x_luck2.visible = false
	self.x_luck3.visible = false
	self.x_luck4.visible = false

	self.inventory.visible = false

	flag1,flag2,flag3,flag4 = 1,0,false,false
	savelist["Selected_Luck"] = {{1,""},{2,""},{3,""},{4,""}}
	savelist["Selected_Equip"] = nil
	savelist["Selected_Stone"] = nil
end

function tbWindow:SetList_Equip(item)
	local GL = g_emItemLable
	local lable = item.def.Item.Lable
	if self.list_tab.touchItem.title == "Pháp Bảo" and lable == GL.FightFabao then
		return true
	elseif self.list_tab.touchItem.title == "Vũ Khí" and lable == GL.Weapon then
		return true
	elseif self.list_tab.touchItem.title == "Áo Quần" and (lable == GL.Clothes or lable == GL.Trousers) then
		return true
	elseif self.list_tab.touchItem.title == "Công Cụ" and lable == GL.Tool then
		return true
	elseif self.list_tab.touchItem.title == "Phù Chú" and lable == GL.Spell then
		return true
	end
end

function tbWindow:SetList_Stone()
	local lstStone = {}
	local list = ForgeEquip:GetListStone()
	if self.list_tab.touchItem.title == "Pháp Bảo" then
		lstStone = list["PhapBao"]
	elseif self.list_tab.touchItem.title == "Vũ Khí" then
		lstStone = list["VuKhi"]
	elseif self.list_tab.touchItem.title == "Áo Quần" then
		lstStone = list["AoQuan"]
	elseif self.list_tab.touchItem.title == "Công Cụ" then
		lstStone = list["CongCu"]
	elseif self.list_tab.touchItem.title == "Phù Chú" then
		lstStone = list["PhuChu"]
	end

	local stoneForAll = ForgeEquip:GetListStoneForAll()
	for k,v in pairs(stoneForAll) do
		table.insert(lstStone,v)
	end

	return lstStone
end

function tbWindow:SetList_StoneAll(item)
	local item = item
	local list = ForgeEquip:GetListStoneForAll()
	for k,v in pairs(list) do
		if v == item then
			return true
		end
	end
	return false
end

function tbWindow:CheckSelected_Inventory(item)
	local item = item
	local GL = g_emItemLable
	local item1 = savelist["Selected_Equip"]
	local item2 = savelist["Selected_Stone"]

	if flag1 == 1 then
		if item2 ~= nil then
			local lable = item.def.Item.Lable
			if lable ~= GL.FightFabao and string.find(item2,"Item_Forge_Stone_PhapBao") then
				world:ShowMsgBox("Mời lựa chọn trang bị pháp bảo", "")
				return false
			elseif lable ~= GL.Weapon and string.find(item2,"Item_Forge_Stone_VuKhi") then
				world:ShowMsgBox("Mời lựa chọn trang bị vũ khí", "")
				return false
			elseif lable ~= GL.Clothes and lable ~= GL.Trousers and string.find(item2,"Item_Forge_Stone_AoQuan") then
				world:ShowMsgBox("Mời lựa chọn trang bị áo quần", "")
				return false
			elseif lable ~= GL.Tool and string.find(item2,"Item_Forge_Stone_CongCu") then
				world:ShowMsgBox("Mời lựa chọn trang bị công cụ", "")
				return false
			elseif lable ~= GL.Spell and string.find(item2,"Item_Forge_Stone_PhuChu") then
				world:ShowMsgBox("Mời lựa chọn trang bị phù chú", "")
				return false
			end
		end
	elseif flag1 == 2 then
		if item1 ~= nil then
			if tbWindow:SetList_StoneAll(item) == false then
				local lable_equip = item1.def.Item.Lable
				if lable_equip == GL.FightFabao and string.find(item,"Item_Forge_Stone_PhapBao") == nil then
					world:ShowMsgBox("Mời lựa chọn đá cường hóa thuộc nhóm pháp bảo", "")
					return false
				elseif lable_equip == GL.Weapon and string.find(item,"Item_Forge_Stone_VuKhi") == nil then
					world:ShowMsgBox("Mời lựa chọn đá cường hóa thuộc nhóm vũ khí", "")
					return false
				elseif (lable_equip == GL.Clothes or lable_equip == GL.Trousers) and string.find(item,"Item_Forge_Stone_AoQuan") == nil then
					world:ShowMsgBox("Mời lựa chọn đá cường hóa thuộc nhóm áo quần", "")
					return false
				elseif lable_equip == GL.Tool and string.find(item,"Item_Forge_Stone_CongCu") == nil then
					world:ShowMsgBox("Mời lựa chọn đá cường hóa thuộc nhóm công cụ", "")
					return false
				elseif lable_equip == GL.Spell and string.find(item,"Item_Forge_Stone_PhuChu") == nil then
					world:ShowMsgBox("Mời lựa chọn đá cường hóa thuộc nhóm phù chú", "")
					return false
				end
			end
		end
	end
	return true
end

function tbWindow:GetTexPath(item)
	local TexPath = item.def.TexPath
	if item.Fabao and item.Fabao.OitemDef then
		 TexPath = item.Fabao.OitemDef.TexPath
	end
	return TexPath
end

function tbWindow:OnSetList_Luck()
	for _,m in pairs(savelist["Selected_Luck"]) do
		if m[1] == flag2 then
			if m[2] == "" then
				self.list_luck.touchable = true
				self.list_luck.grayed = false
			else
				self.list_luck.touchable = false
				self.list_luck.grayed = true
			end
		end
	end

	local list = {"Item_Forge_Luck1","Item_Forge_Luck2","Item_Forge_Luck3","Item_Forge_Luck4"}
	if list ~= nil then
		self.list_luck:RemoveChildren()
		for k,v in pairs(list) do
			local bnt = self.list_luck:AddItemFromPool()
			local item = ThingMgr:GetDef(g_emThingType.Item, v)

			bnt.icon = item.TexPath
			bnt.tooltips = "\n[align=center]"..item.ThingName.."[/align]\n\n"..item.Desc.."\n"			

			local Count = 0
			local check = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):FindItemInBuilding(v)
			if check ~= nil then
				Count = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):GetItemCountInBuilding(v)
			end

			local color = ""
			if Count <= 0 then
				color = "[color=#FF0000]" 
				savelist["ForgeEquip_isOk_ItemLuck"..k] = false
			else
				color = "[color=#00FF00]" 
				savelist["ForgeEquip_isOk_ItemLuck"..k] = true
			end
			
			bnt.title = color..""..Count.."[/color]"

			bnt.onClick:Set(function()
				if savelist["ForgeEquip_isOk_ItemLuck"..k] then
					if flag2 <= 0 then
						world:ShowMsgBox("Trước mời lựa chọn vị trí đặt vật phẩm", "")
					else
						GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):SubItemInBuilding(v,1)						
						tbWindow:OnSetMain_Luck(v)
						tbWindow:OnSetList_Luck()						
					end
				else
					world:ShowMsgBox("Vật phẩm hiện chưa sở hữu", "")
				end
			end)
		end
	end
end

function tbWindow:OnSetList_Equip()
	self.list_equip:RemoveChildren()
	local building = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Storage"):GetBuilding()
	if building ~= nil and building.Bag.m_lisItems.Count > 0 then
		local items = building.Bag.m_lisItems
		for k,v in pairs(items) do
			local item = v
			if tbWindow:SetList_Equip(item) then
				local bnt = self.list_equip:AddItemFromPool()

				bnt.title = item:GetName()
				bnt.icon = tbWindow:GetTexPath(item)

				if item.StuffDef ~= nil and item.StuffDef.Item.BeMaterial.ColorWhenBeMain ~= nil then
					local icon = bnt:GetChild("icon")
					icon.color = item.StuffDef.Item.BeMaterial.ColorWhenBeMain
				end

				CS.Wnd_TipPopPanel.Instance:AddBind(bnt, item, ThingMgr.NpcList[0], false);

				bnt.onClick:Set(function()
					if tbWindow:CheckSelected_Inventory(item) then
						tbWindow:OnSetMain_Equip(item)
					end
				end)
			end
		end
	end
end

function tbWindow:OnSetList_Stone()
	self.list_stone:RemoveChildren()
	local items = tbWindow:SetList_Stone()

	for k,v in pairs(items) do
		local bnt = self.list_stone:AddItemFromPool()
		local item = ThingMgr:GetDef(g_emThingType.Item, v)

		bnt.title = item.ThingName
		bnt.icon = item.TexPath
		bnt.tooltips = "\n[align=center]"..item.ThingName.."[/align]\n\n"..item.Desc.."\n"

		local Count = 0
		local check = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):FindItemInBuilding(v)
		if check ~= nil then
			Count = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):GetItemCountInBuilding(v)
		end

		local color = ""
		if Count <= 0 then
			color = "[color=#FF0000]" 
			savelist["ForgeEquip_isOk_ItemStone"..k] = false
		else
			color = "[color=#00FF00]" 
			savelist["ForgeEquip_isOk_ItemStone"..k] = true
		end

		bnt:GetChild("text").text = color..""..Count.."[/color]"

		bnt.onClick:Set(function()
			if tbWindow:CheckSelected_Inventory(v) then
				local a = savelist["Selected_Stone"]
				if a ~= nil and a == v then
					world:ShowMsgBox("Vật phẩm đã được lựa chọn trước đó", "")
				else
					if savelist["ForgeEquip_isOk_ItemStone"..k] then				
						if a == nil then
							GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):SubItemInBuilding(v,1)					
							tbWindow:OnSetMain_Stone(v)
							tbWindow:OnSetList_Stone()
						elseif a ~= nil and a ~= v then
							GameMain:GetMod("_GOW_MAIN"):CreateItems_SaveInInventory(v,1)
							GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):SubItemInBuilding(v,1)					
							tbWindow:OnSetMain_Stone(v)
							tbWindow:OnSetList_Stone()
						end
					else
						world:ShowMsgBox("Vật phẩm hiện chưa sở hữu", "")
					end
				end
			end
		end)
	end
end

function tbWindow:OnSetMain_Luck(name)
	local name = name
	local item = ThingMgr:GetDef(g_emThingType.Item, name)

	local bnt_luck = self.bnt_luck1
	local bnt_x = self.x_luck1
	if flag2 == 2 then
		bnt_luck = self.bnt_luck2
		bnt_x = self.x_luck2
	elseif flag2 == 3 then
		bnt_luck = self.bnt_luck3
		bnt_x = self.x_luck3
	elseif flag2 == 4 then
		bnt_luck = self.bnt_luck4
		bnt_x = self.x_luck4
	end

	bnt_x.visible = true

	bnt_luck.icon = item.TexPath
	bnt_luck.tooltips = "\n[align=center]"..item.ThingName.."[/align]\n\n"..item.Desc.."\n"

	for k,v in pairs(savelist["Selected_Luck"]) do
		if v[1] == flag2 then
			v[2] = name
		end
	end

	bnt_x.onClick:Set(function()
		bnt_luck.icon = "ui://ai7vaoe7engikjm"
		bnt_luck.tooltips = ""
		bnt_x.visible = false
		GameMain:GetMod("_GOW_MAIN"):CreateItems_SaveInInventory(name,1)		
		for k,v in pairs(savelist["Selected_Luck"]) do
			if v[1] == flag2 then
				v[2] = ""
			end
		end
		tbWindow:OnSetList_Luck()
	end)
end

function tbWindow:OnSetMain_Equip(item)
	local item = item
	local bnt_equip = self.bnt_equip
	local bnt_x = self.x_equip

	bnt_equip.icon = tbWindow:GetTexPath(item)
	bnt_equip.tooltips = "\n[align=center]"..item:GetName().."[/align]\n\n"..item:GetDesc().."\n"

	savelist["Selected_Equip"] = item
	flag3 = true
	bnt_x.visible = true	

	bnt_x.onClick:Set(function()
		bnt_equip.icon = "ui://ai7vaoe7engikjm"
		bnt_equip.tooltips = ""
		bnt_x.visible = false
		flag3 = false
		savelist["Selected_Equip"] = nil
	end)	
end

function tbWindow:OnSetMain_Stone(name)
	local name = name
	local item = ThingMgr:GetDef(g_emThingType.Item, name)

	local bnt_stone = self.bnt_stone
	local bnt_x = self.x_stone

	bnt_stone.icon = item.TexPath
	bnt_stone.tooltips = "\n[align=center]"..item.ThingName.."[/align]\n\n"..item.Desc.."\n"

	savelist["Selected_Stone"] = name
	flag4 = true
	bnt_x.visible = true

	bnt_x.onClick:Set(function()
		bnt_stone.icon = "ui://ai7vaoe7engikjm"
		bnt_stone.tooltips = ""
		bnt_x.visible = false
		flag4 = false
		savelist["Selected_Stone"] = nil
		GameMain:GetMod("_GOW_MAIN"):CreateItems_SaveInInventory(name,1)
		tbWindow:OnSetList_Stone()
	end)
end

function tbWindow:OnSetMain_OK()
	if flag3 and flag4 then
		local item1 = savelist["Selected_Equip"]
		local item2 = savelist["Selected_Stone"]

		local reductionRate = 0
		local lstGodStone = ForgeEquip:ListItemGodStone()
		for k,v in pairs(lstGodStone) do
			if v == item2 then
				reductionRate = 14
			end
		end

		local lstPro = ForgeEquip:ListGodProperties()
		if item1.EquptData ~= nil and item1.EquptData.Count >= 0 then
			for i=0,item1.EquptData.Count-1 do
				local equptData = item1.EquptData[i]
				for _,m in pairs(lstPro) do
					if equptData.name == m[1] and item2 == m[2] then
						world:ShowMsgBox("Này Thần thạch đã được luyện hóa vào trang bị từ trước, không thể lại nữa luyện hóa.", "Không thể cường hóa")
						return nil
					end
				end
			end
		end
		
		local a = ForgeEquip:GetLottery(reductionRate)
		if a == 1 then
			ForgeEquip:OnSetItemProperties(item1,item2,true)
			world:ShowMsgBox("Cường hóa thành công, trang bị thuộc tính đã được tăng cường.", "Cường hóa thành công")
		elseif a == 2 then
			ForgeEquip:OnSetItemProperties(item1,item2,false)			
			world:ShowMsgBox("Cường hóa thất bại, trang bị thụ một chút tổn hại.\n(ngoại trừ đối với sử dụng Thần thạch, Bí bảo thạch, Ngũ hành thạch)", "Cường hóa thất bại")
		elseif a == 3 then
			item1:Destroy(true)			
			self.bnt_equip.icon = "ui://ai7vaoe7engikjm"
			self.bnt_equip.tooltips = ""
			self.x_equip.visible = false
			flag3 = false
			savelist["Selected_Equip"] = nil
			world:ShowMsgBox("Luyện hóa tới hậu kỳ vì thất khống hỏa lực dẫn đến bạo tạc, mọi thứ tan thành bụi phấn.", "Cường hóa thất bại")
		else
			world:ShowMsgBox("Cường hóa thất bại, trang bị không có gì thay đổi.", "Cường hóa thất bại")
		end

		self.inventory.visible = false
		self.x_stone.visible = false
		self.x_luck1.visible = false
		self.x_luck2.visible = false
		self.x_luck3.visible = false
		self.x_luck4.visible = false
		self.bnt_stone.icon = "ui://ai7vaoe7engikjm"
		self.bnt_luck1.icon = "ui://ai7vaoe7engikjm"
		self.bnt_luck2.icon = "ui://ai7vaoe7engikjm"
		self.bnt_luck3.icon = "ui://ai7vaoe7engikjm"
		self.bnt_luck4.icon = "ui://ai7vaoe7engikjm"
		self.bnt_stone.tooltips = ""
		self.bnt_luck1.tooltips = ""
		self.bnt_luck2.tooltips = ""
		self.bnt_luck3.tooltips = ""
		self.bnt_luck4.tooltips = ""
		flag1,flag2,flag4 = 1,0,false
		savelist["Selected_Luck"] = {{1,""},{2,""},{3,""},{4,""}}
		savelist["Selected_Stone"] = nil	
	else
		world:ShowMsgBox("Mời bổ sung đầy đủ các cấu kiện trang bị và đá thuộc tính", "Không thể cường hóa")
	end
end

function ForgeEquip:OnInit()
end

function ForgeEquip:OnSave()
	return savelist
end

function ForgeEquip:OnLoad(t)
	savelist = t or {}
end

function ForgeEquip:OnStep(dt)
end

function ForgeEquip:GetLottery(reductionRate)
	local reductionRate = reductionRate
	if reductionRate == nil then
		reductionRate = 0
	end
	local addrate = 0
	local a = savelist["Selected_Luck"]
	for k,v in pairs(a) do
		if v[2] == "Item_Forge_Luck1" then
			addrate = addrate + 1
		elseif v[2] == "Item_Forge_Luck2" then
			addrate = addrate + 2
		elseif v[2] == "Item_Forge_Luck3" then
			addrate = addrate + 3
		elseif v[2] == "Item_Forge_Luck4" then
			addrate = addrate + 4
		end
	end

	local rate1 = 24 + addrate - reductionRate
	local rate2 = math.floor((100 - rate1)*3/4)

	local Number = WorldLua:RandomInt(1,100)

	if Number <= rate1 then
		return 1
	elseif Number <= (rate1+rate2) then
		return 2
	elseif Number <= (rate1+rate2+1) then
		return 3
	else
		return 4
	end
end

function ForgeEquip:OnSetItemProperties(item1,item2name,bool)
	local item = item1
	local stone = item2name
	local bool = bool
	if bool == nil then
		bool = false
	end	

	local GL = g_emItemLable
	local lable = item.def.Item.Lable

	if lable == GL.FightFabao then
		local thunderCount = item.Fabao.GodCount
		item.Fabao:AddGodCount(-thunderCount)
		local name = nil
		local add = 0.01
		if stone == "Item_Forge_Stone_PhapBao_1" then
			name = "AttackPower"
		elseif stone == "Item_Forge_Stone_PhapBao_2" then
			name = "LingRecover"
		elseif stone == "Item_Forge_Stone_PhapBao_3" then
			name = "MaxLing"
		elseif stone == "Item_Forge_Stone_PhapBao_4" then
			name = "FlySpeed"
		elseif stone == "Item_Forge_Stone_PhapBao_5" then
			name = "RotSpeed"
		elseif stone == "Item_Forge_Stone_PhapBao_6" then
			name = "KnockBackAddition"
		elseif stone == "Item_Forge_Stone_PhapBao_7" then
			name = "KnockBackResistance"
		elseif stone == "Item_Forge_Stone_PhapBao_8" then
			name = "Scale"
		elseif stone == "Item_Forge_Stone_PhapBao_9" then
			name = "TailLenght"
		elseif stone == "Item_Forge_Stone_PhapBao_10" then
			name = "AttackRate"
		end

		if name ~= nil then
			if bool then
				item.Fabao:SetProperty(name ,item.Fabao:GetProperty(name)+(item.Fabao:GetProperty(name)*add))
			else
				item.Fabao:SetProperty(name ,item.Fabao:GetProperty(name)-(item.Fabao:GetProperty(name)*add*2))
			end
			item.Fabao:AddGodCount(thunderCount)
			return nil
		end

		if stone == "Item_Forge_Stone_PhapBao_11" then
			if bool then
				item.Fabao:AddGodCount(thunderCount+1)
			else
				if thunderCount > 2 then
					item.Fabao:AddGodCount(thunderCount-2)
				end
			end
			return nil
		end

		if stone == "Item_Forge_Stone_PhapBao_BiBao_1" and bool then
			GameMain:GetMod("_GOW_MAIN"):MiBaoAbility(item)
			item.Fabao:AddGodCount(thunderCount)
			return nil
		end
		if stone == "Item_Forge_Stone_PhapBao_BiBao_2" and bool then
			local ability = CS.XiaWorld.Fight.g_emFabaoSpecialAbility["CantAttack"]
			GameMain:GetMod("_GOW_MAIN"):MiBaoAbility(item,ability)
			item.Fabao:AddGodCount(thunderCount)
			return nil
		end

		if stone == "Item_Forge_Stone_PhapBao_ThanThach_1" and bool then
			GameMain:GetMod("_GOW_MAIN"):AddChaosStoneBuff(item,"GOW_Property_GodBuff_Bao")
			item.Fabao:AddGodCount(thunderCount)
			return nil
		elseif stone == "Item_Forge_Stone_PhapBao_ThanThach_2" and bool then
			GameMain:GetMod("_GOW_MAIN"):AddChaosStoneBuff(item,"GOW_Property_GodBuff_Thuat")
			item.Fabao:AddGodCount(thunderCount)
			return nil
		elseif stone == "Item_Forge_Stone_PhapBao_ThanThach_3" and bool then
			GameMain:GetMod("_GOW_MAIN"):AddChaosStoneBuff(item,"GOW_Property_GodBuff_Linh")
			item.Fabao:AddGodCount(thunderCount)
			return nil
		end
	end	

	if bool then
		if stone == "Item_Forge_Stone_PhamGiai" then
			item:SoulCrystalYouPowerUp(0,1,1)
		elseif stone == "Item_Forge_Stone_MyQuan" then
			item:ChangeBeauty(item.Beauty+1)
		elseif stone == "Item_Forge_Stone_PhamChat" then
			item:SetQuality(item:GetQuality()+0.01)
		elseif stone == "Item_Forge_Stone_TranVat" then
			item.FSItemState = 2

		elseif stone == "Item_Forge_Stone_NguHanh_Kim" then
			item:SetElementKind(g_emElementKind.Jin)
		elseif stone == "Item_Forge_Stone_NguHanh_Moc" then
			item:SetElementKind(g_emElementKind.Mu)
		elseif stone == "Item_Forge_Stone_NguHanh_Tho" then
			item:SetElementKind(g_emElementKind.Tu)
		elseif stone == "Item_Forge_Stone_NguHanh_Thuy" then
			item:SetElementKind(g_emElementKind.Shui)
		elseif stone == "Item_Forge_Stone_NguHanh_Hoa" then
			item:SetElementKind(g_emElementKind.Huo)
		elseif stone == "Item_Forge_Stone_NguHanh_Vo" then
			item:SetElementKind(g_emElementKind.None)
		elseif stone == "Item_Forge_Stone_NguHanh_HonDon" then
			item:SetElementKind(g_emElementKind.Chaos)


		elseif stone == "Item_Forge_Stone_ThanThach_4" then
			GameMain:GetMod("_GOW_MAIN"):AddChaosStoneBuff(item,"GOW_Property_GodBuff_Hang")
		elseif stone == "Item_Forge_Stone_ThanThach_5" then
			GameMain:GetMod("_GOW_MAIN"):AddChaosStoneBuff(item,"GOW_Property_GodBuff_Dao")
		elseif stone == "Item_Forge_Stone_ThanThach_6" then
			GameMain:GetMod("_GOW_MAIN"):AddEquptData(item)
		end
		return nil
	else
		if stone == "Item_Forge_Stone_PhamGiai" then
			item:SoulCrystalYouPowerUp(0,1,-1)
		elseif stone == "Item_Forge_Stone_MyQuan" then
			item:ChangeBeauty(item.Beauty-1)
		elseif stone == "Item_Forge_Stone_PhamChat" then
			item:SetQuality(item:GetQuality()-0.02)
		elseif stone == "Item_Forge_Stone_TranVat" then
			item.FSItemState = -1

		elseif stone == "Item_Forge_Stone_ThanThach_6" then
			GameMain:GetMod("_GOW_MAIN"):AddEquptData(item,nil,-1)
		end
		return nil
	end
end

function ForgeEquip:GetListStone()
	local list = {}
	list.PhapBao = {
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
		"Item_Forge_Stone_PhapBao_BiBao_1",
		"Item_Forge_Stone_PhapBao_BiBao_2",
		"Item_Forge_Stone_PhapBao_ThanThach_1",
		"Item_Forge_Stone_PhapBao_ThanThach_2",
		"Item_Forge_Stone_PhapBao_ThanThach_3"
	}
	list.VuKhi = {}
	list.AoQuan = {}
	list.CongCu = {}
	list.PhuChu = {}

	return list
end

function ForgeEquip:GetListStoneForAll()
	local list = {
		"Item_Forge_Stone_ThanThach_4",
		"Item_Forge_Stone_ThanThach_5",
		"Item_Forge_Stone_ThanThach_6",
		"Item_Forge_Stone_PhamGiai",
		"Item_Forge_Stone_MyQuan",
		"Item_Forge_Stone_PhamChat",
		"Item_Forge_Stone_TranVat",
		"Item_Forge_Stone_NguHanh_Kim",
		"Item_Forge_Stone_NguHanh_Moc",
		"Item_Forge_Stone_NguHanh_Tho",
		"Item_Forge_Stone_NguHanh_Thuy",
		"Item_Forge_Stone_NguHanh_Hoa",
		"Item_Forge_Stone_NguHanh_Vo",
		"Item_Forge_Stone_NguHanh_HonDon"
		
	}

	return list
end

function ForgeEquip:ListItemGodStone()
	local list = {
		"Item_Forge_Stone_PhapBao_ThanThach_1",
		"Item_Forge_Stone_PhapBao_ThanThach_2",
		"Item_Forge_Stone_PhapBao_ThanThach_3",
		"Item_Forge_Stone_ThanThach_4",
		"Item_Forge_Stone_ThanThach_5",
		"Item_Forge_Stone_ThanThach_6",
		"Item_Forge_Stone_PhapBao_BiBao_1"
	}
	return list
end

function ForgeEquip:ListGodProperties()
	local list = {
		{"GOW_Property_GodBuff_Hang","Item_Forge_Stone_ThanThach_4"},
		{"GOW_Property_GodBuff_Dao","Item_Forge_Stone_ThanThach_5"},
		{"GOW_Property_GodBuff_Bao","Item_Forge_Stone_PhapBao_ThanThach_1"},
		{"GOW_Property_GodBuff_Thuat","Item_Forge_Stone_PhapBao_ThanThach_2"},
		{"GOW_Property_GodBuff_Linh","Item_Forge_Stone_PhapBao_ThanThach_3"},
	}
	return list
end











