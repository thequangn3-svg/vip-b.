local Windows = GameMain:GetMod("Windows");
local tbWindow = Windows:CreateWindow("GOW_UI_Window_Forge_Craft")
local ForgeCraft = GameMain:GetMod("GOW_Lua_Forge_Craft")
local savelist = savelist or {}
local flagCT = nil 
local lst3nlCT1,lst3nlCT2,lst3nlCT3 = false,false,false 
local selected_item1 = nil 
local selected_item2 = nil 
local nameColor = "[color=#000000]"
local descColor = "[color=#000000]"
local nameEquip = nil
local descEquip = nil
local flagColor = nil
local flagTableDesc_isOk = false



function tbWindow:OnInit()
	self.window.contentPane =  UIPackage.CreateObject("GOW", "GOW_UI_Window_Forge_Craft");
	self.window.closeButton = self:GetChild("frame"):GetChild("bnt_close");
	
	self.window:Center();
	local a = self.window.position;
	self.window:SetPosition(a.x+100,170,a.x+100);

	self.frame = self:GetChild("frame")
	self.CT1 = self:GetChild("CT1")
	self.CT2 = self:GetChild("CT2")
	self.CT3 = self:GetChild("CT3")
	self.label1 = self.CT1:GetChild("label") 
	self.label2 = self.CT2:GetChild("label") 
	self.label3 = self.CT3:GetChild("label") 
	self.bnt_select1 = self.CT1:GetChild("bnt_select") 
	self.bnt_select2 = self.CT2:GetChild("bnt_select") 
	self.bnt_select3 = self.CT3:GetChild("bnt_select") 
	self.table_items = self:GetChild("table_items") 
	self.table_desc = self:GetChild("table_desc") 	

	self.table_desc.visible = false
	self.bnt_select1.visible = false
	self.bnt_select2.visible = false
	self.bnt_select3.visible = false
	self.label1.grayed = true
	self.label2.grayed = true
	self.label3.grayed = true
	self.label1.touchable = false
	self.label2.touchable = false
	self.label3.touchable = false

	
	self.bntCraft_ok = self.frame:GetChild("bnt_ok") 
	self.bnt_x = self.frame:GetChild("bnt_x") 
	self.iconMain = self.frame:GetChild("iconMain") 
	self.icon1 = self.frame:GetChild("icon1") 
	self.icon2 = self.frame:GetChild("icon2") 
	self.icon3 = self.frame:GetChild("icon3") 
	self.icon4 = self.frame:GetChild("icon4") 
	self.icon5 = self.frame:GetChild("icon5") 
	self.bntCraft_ok.onClick:Set(function() tbWindow:MainCraftBntOk() end)
	self.bnt_x.visible = false
	self.bntCraft_ok.touchable = false
	self.bntCraft_ok.grayed = true

	

	self.bnt_select1.onClick:Set(function()
		self.label1.grayed = false
		self.label2.grayed = true
		self.label3.grayed = true
		self.label1.touchable = true
		self.label2.touchable = false
		self.label3.touchable = false
		self.inventory:RemoveChildren()
		self.CT2_bnt1.icon = "ui://ai7vaoe7engikjm"
		self.CT2_bnt2.icon = "ui://ai7vaoe7engikjm"
		self.CT3_bnt1.icon = "ui://ai7vaoe7engikjm"
		self.CT2_bnt1.tooltips = ""
		self.CT2_bnt2.tooltips = ""
		self.CT3_bnt1.tooltips = ""
		if flagCT ~= "CT1" then
			selected_item1 = nil
			selected_item2 = nil
			self.bnt_x.visible = false		
			self.iconMain.icon = "ui://ai7vaoe7engikjm"
			self.icon2.icon = "ui://ai7vaoe7engikjm"
			self.icon3.icon = "ui://ai7vaoe7engikjm"
			self.icon4.icon = "ui://ai7vaoe7engikjm"
			self.icon5.icon = "ui://ai7vaoe7engikjm"
			self.iconMain.tooltips = ""
			self.icon2.tooltips = ""
			self.icon3.tooltips = ""
			self.icon4.tooltips = ""
			self.icon5.tooltips = ""
			self.table_desc.visible = false
			self.nameColor.icon = "ui://ai7vaoe7r05mkli"
			self.descColor.icon = "ui://ai7vaoe7r05mkli"
			self.name.text = ""
			self.desc.text = ""
			self.table_desc.title = ""
			nameColor = "[color=#000000]"
			descColor = "[color=#000000]"
			nameEquip = nil
			descEquip = nil
			flagTableDesc_isOk = false
			flagCT = "CT1"
		end		
	end)

	self.bnt_select2.onClick:Set(function()
		self.label1.grayed = true
		self.label2.grayed = false
		self.label3.grayed = true
		self.label1.touchable = false
		self.label2.touchable = true
		self.label3.touchable = false
		self.inventory:RemoveChildren()
		self.CT1_bnt1.icon = "ui://ai7vaoe7engikjm"
		self.CT1_bnt2.icon = "ui://ai7vaoe7engikjm"
		self.CT3_bnt1.icon = "ui://ai7vaoe7engikjm"
		self.CT1_bnt1.tooltips = ""
		self.CT1_bnt2.tooltips = ""
		self.CT3_bnt1.tooltips = ""
		if flagCT ~= "CT2" then
			selected_item1 = nil
			selected_item2 = nil
			self.bnt_x.visible = false		
			self.iconMain.icon = "ui://ai7vaoe7engikjm"
			self.icon2.icon = "ui://ai7vaoe7engikjm"
			self.icon3.icon = "ui://ai7vaoe7engikjm"
			self.icon4.icon = "ui://ai7vaoe7engikjm"
			self.icon5.icon = "ui://ai7vaoe7engikjm"
			self.iconMain.tooltips = ""
			self.icon2.tooltips = ""
			self.icon3.tooltips = ""
			self.icon4.tooltips = ""
			self.icon5.tooltips = ""
			self.table_desc.visible = false
			self.nameColor.icon = "ui://ai7vaoe7r05mkli"
			self.descColor.icon = "ui://ai7vaoe7r05mkli"
			self.name.text = ""
			self.desc.text = ""
			self.table_desc.title = ""
			nameColor = "[color=#000000]"
			descColor = "[color=#000000]"
			nameEquip = nil
			descEquip = nil
			flagTableDesc_isOk = false
			flagCT = "CT2"
		end	
	end)

	self.bnt_select3.onClick:Set(function()
		self.table_desc.visible = false
		self.label1.grayed = true
		self.label2.grayed = true
		self.label3.grayed = false
		self.label1.touchable = false
		self.label2.touchable = false
		self.label3.touchable = true		
		self.inventory:RemoveChildren()
		self.CT1_bnt1.icon = "ui://ai7vaoe7engikjm"
		self.CT1_bnt2.icon = "ui://ai7vaoe7engikjm"
		self.CT2_bnt1.icon = "ui://ai7vaoe7engikjm"
		self.CT2_bnt2.icon = "ui://ai7vaoe7engikjm"
		self.CT1_bnt1.tooltips = ""
		self.CT1_bnt2.tooltips = ""
		self.CT2_bnt1.tooltips = ""
		self.CT2_bnt2.tooltips = ""
		if flagCT ~= "CT3" then
			selected_item1 = nil
			selected_item2 = nil
			self.bnt_x.visible = false		
			self.iconMain.icon = "ui://ai7vaoe7engikjm"
			self.icon2.icon = "ui://ai7vaoe7engikjm"
			self.icon3.icon = "ui://ai7vaoe7engikjm"
			self.icon4.icon = "ui://ai7vaoe7engikjm"
			self.icon5.icon = "ui://ai7vaoe7engikjm"
			self.iconMain.tooltips = ""
			self.icon2.tooltips = ""
			self.icon3.tooltips = ""
			self.icon4.tooltips = ""
			self.icon5.tooltips = ""
			self.table_desc.visible = false
			self.nameColor.icon = "ui://ai7vaoe7r05mkli"
			self.descColor.icon = "ui://ai7vaoe7r05mkli"
			self.name.text = ""
			self.desc.text = ""
			self.table_desc.title = ""
			nameColor = "[color=#000000]"
			descColor = "[color=#000000]"
			nameEquip = nil
			descEquip = nil
			flagTableDesc_isOk = false
			flagCT = "CT3"
		end	
	end)

	self.CT1.onRollOver:Set(function()
		self.bnt_select1.visible = true
		if flagCT == "CT2" then
			self.bnt_select2.visible = true
			self.bnt_select3.visible = false
		elseif flagCT == "CT3" then
			self.bnt_select2.visible = false
			self.bnt_select3.visible = true
		end
	end)
	self.CT2.onRollOver:Set(function()
		self.bnt_select2.visible = true
		if flagCT == "CT1" then
			self.bnt_select1.visible = true
			self.bnt_select3.visible = false
		elseif flagCT == "CT3" then
			self.bnt_select1.visible = false
			self.bnt_select3.visible = true
		end
	end)
	self.CT3.onRollOver:Set(function()
		self.bnt_select3.visible = true
		if flagCT == "CT1" then
			self.bnt_select1.visible = true
			self.bnt_select2.visible = false
		elseif flagCT == "CT2" then
			self.bnt_select1.visible = false
			self.bnt_select2.visible = true
		end
	end)

	self.CT1.onRollOut:Set(function() tbWindow:SetBntSelectedShow() end)
	self.CT2.onRollOut:Set(function() tbWindow:SetBntSelectedShow() end)
	self.CT3.onRollOut:Set(function() tbWindow:SetBntSelectedShow() end)

	--công thức
	self.label1.title = "Chế Tạo Thần Khí"
	self.label2.title = "Chế Tạo Trang Phục"
	self.label3.title = "Chế Tạo Loại Khác"

	self.CT1_ok = self.label1:GetChild("bnt_ok") 
	self.CT2_ok = self.label2:GetChild("bnt_ok")
	self.CT3_ok = self.label3:GetChild("bnt_ok")

	self.CT1_bnt1 = self.label1:GetChild("bnt1") 
	self.CT2_bnt1 = self.label2:GetChild("bnt1")
	self.CT3_bnt1 = self.label3:GetChild("bnt1")

	self.CT1_bnt2 = self.label1:GetChild("bnt2") 
	self.CT2_bnt2 = self.label2:GetChild("bnt2")
	self.CT3_bnt2 = self.label3:GetChild("bnt2")

	self.CT1_list = self.label1:GetChild("list1") 
	self.CT2_list = self.label2:GetChild("list1")
	self.CT3_list = self.label3:GetChild("list1")

	self.CT3_bnt2.grayed = true 
	self.CT3_bnt2.touchable = false

	self.inventory = self.table_items:GetChild("list1") 

	self.CT1_bnt1.onClick:Set(function() tbWindow:Set_Inventory(1) end) 
	self.CT1_bnt2.onClick:Set(function() tbWindow:Set_Inventory(2) end) 

	self.CT2_bnt1.onClick:Set(function() tbWindow:Set_Inventory(3) end) 
	self.CT2_bnt2.onClick:Set(function() tbWindow:Set_Inventory(4) end)

	self.CT3_bnt1.onClick:Set(function() tbWindow:Set_Inventory(5) end) 

	self.CT1_ok.onClick:Set(function() tbWindow:CheckCTForCraft() end)
	self.CT2_ok.onClick:Set(function() tbWindow:CheckCTForCraft() end)
	self.CT3_ok.onClick:Set(function() tbWindow:CheckCTForCraft() end)

	
	self.name = self.table_desc:GetChild("textInput1") 
	self.nameColor = self.table_desc:GetChild("label_color1") 
	self.nameColor_list = self.table_desc:GetChild("list_color1") 

	self.desc = self.table_desc:GetChild("textInput2") 
	self.descColor = self.table_desc:GetChild("label_color2") 
	self.descColor_list = self.table_desc:GetChild("list_color2") 

	self.tableDesc_ok = self.table_desc:GetChild("bnt_ok") 
	self.tableDesc_ok.onClick:Set(function()
		flagTableDesc_isOk = true
		tbWindow:OnGetTableDescText()
		if flagCT == "CT1" or flagCT == "CT2" then
			local lst = ForgeCraft:GetItemForCraft()
			local getItem = nil
			for k,v in pairs(lst) do
				if v[1] == selected_item1 then
					getItem = v[2]
				end
			end
			local item = ThingMgr:GetDef(g_emThingType.Item, getItem)
			local text1 = item.ThingName
			local text2 = item.Desc
			
			if nameEquip ~= nil then
				text1 = nameEquip
			end
			if descEquip ~= nil then
				text2 = descEquip
			end
			self.table_desc.title = nameColor..""..text1.."[/color]\n\n"..descColor..""..text2.."[/color]\n"			
		end
		world:ShowMsgBox("Hệ thống đã ghi nhớ dữ liệu nội dung thay đổi.\n(Nếu muốn trở về nội dung mặc định, mời loại bỏ(x) và xác nhận lại trang bị)", "Thông báo")
	end)

	self.nameColor.icon = "ui://ai7vaoe7r05mkli"
	self.descColor.icon = "ui://ai7vaoe7r05mkli"
	self.name.text = ""
	self.desc.text = ""
	self.table_desc.title = ""

	self.nameColor_list.onRollOver:Set(function() flagColor = "nameColor" end)
	self.descColor_list.onRollOver:Set(function() flagColor = "descColor" end)

	self.nameColor_list.onRollOut:Set(function() flagColor = nil end)
	self.descColor_list.onRollOut:Set(function() flagColor = nil end)

	self.nameColor_list.onClickItem:Set(function() tbWindow:OnGetTableDescColor() end)
	self.descColor_list.onClickItem:Set(function() tbWindow:OnGetTableDescColor() end)
end

function tbWindow:OnShowUpdate()
	tbWindow:Set_CT1_List()
	tbWindow:Set_CT2_List()
	tbWindow:Set_CT3_List()	
end

function tbWindow:OnShown()
	tbWindow.isShowing = true
	self.bnt_select1.visible = false
	self.bnt_select2.visible = false
	self.bnt_select3.visible = false
	self.label1.grayed = true
	self.label2.grayed = true
	self.label3.grayed = true
	self.label1.touchable = false
	self.label2.touchable = false
	self.label3.touchable = false
	self.inventory:RemoveChildren()
	self.CT1_bnt1.icon = "ui://ai7vaoe7engikjm"
	self.CT1_bnt2.icon = "ui://ai7vaoe7engikjm"
	self.CT2_bnt1.icon = "ui://ai7vaoe7engikjm"
	self.CT2_bnt2.icon = "ui://ai7vaoe7engikjm"
	self.CT3_bnt1.icon = "ui://ai7vaoe7engikjm"
	self.CT1_bnt1.tooltips = ""
	self.CT1_bnt2.tooltips = ""
	self.CT2_bnt1.tooltips = ""
	self.CT2_bnt2.tooltips = ""
	self.CT3_bnt1.tooltips = ""
	self.bntCraft_ok.touchable = false
	self.bntCraft_ok.grayed = true
end

function tbWindow:OnUpdate(dt)
end

function tbWindow:OnHide()
	tbWindow.isShowing = false
	self.table_desc.visible = false
	self.bnt_x.visible = false
	self.iconMain.icon = "ui://ai7vaoe7engikjm"
	self.icon1.icon = "ui://ai7vaoe7engikjm"
	self.icon2.icon = "ui://ai7vaoe7engikjm"
	self.icon3.icon = "ui://ai7vaoe7engikjm"
	self.icon4.icon = "ui://ai7vaoe7engikjm"
	self.icon5.icon = "ui://ai7vaoe7engikjm"
	self.iconMain.tooltips = ""
	self.icon1.tooltips = ""
	self.icon2.tooltips = ""
	self.icon3.tooltips = ""
	self.icon4.tooltips = ""
	self.icon5.tooltips = ""
	flagCT = nil
	lst3nlCT1,lst3nlCT2,lst3nlCT3 = false,false,false
	selected_item1 = nil
	selected_item2 = nil
	nameColor = "[color=#000000]"
	descColor = "[color=#000000]"
	nameEquip = nil
	descEquip = nil
	flagTableDesc_isOk = false

	self.nameColor.icon = "ui://ai7vaoe7r05mkli"
	self.descColor.icon = "ui://ai7vaoe7r05mkli"
	self.name.text = ""
	self.desc.text = ""
	self.table_desc.title = ""
end

function tbWindow:SetBntSelectedShow()
	if flagCT == "CT1" then
		self.bnt_select1.visible = true
		self.bnt_select2.visible = false
		self.bnt_select3.visible = false
	elseif flagCT == "CT2" then
		self.bnt_select1.visible = false
		self.bnt_select2.visible = true
		self.bnt_select3.visible = false
	elseif flagCT == "CT3" then
		self.bnt_select1.visible = false
		self.bnt_select2.visible = false
		self.bnt_select3.visible = true
	else
		self.bnt_select1.visible = false
		self.bnt_select2.visible = false
		self.bnt_select3.visible = false
	end
end

function tbWindow:Set_CT1_List()
	self.CT1_list:RemoveChildren()
	local list = savelist["CT1_ListItem"] or ForgeCraft:Get_CT1_ListItem()
	if list ~= nil then
		for k,v in pairs(list) do
			local box = self.CT1_list:AddItemFromPool()
			local item = ThingMgr:GetDef(g_emThingType.Item, v[2])

			local Count = 0
			local NeedCount = v[1]
			local check = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):FindItemInBuilding(v[2])
			if check ~= nil then
				Count = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):GetItemCountInBuilding(v[2])
			end

			local color = ""
			if Count < NeedCount then
				color = "[color=#FF0000]"
				lst3nlCT1 = false
			else
				color = "[color=#00FF00]"
				lst3nlCT1 = true
			end		

			box.icon = item.TexPath
			box.tooltips = "\n[align=center]"..item.ThingName.."\n"..color..""..Count.." / "..NeedCount.."[/color]\n\n"..item.Desc.."[/align]\n"
		end	
	end
end

function tbWindow:Set_CT2_List()
	self.CT2_list:RemoveChildren()
	local list = savelist["CT2_ListItem"] or ForgeCraft:Get_CT2_ListItem()
	if list ~= nil then
		for k,v in pairs(list) do
			local box = self.CT2_list:AddItemFromPool()
			local item = ThingMgr:GetDef(g_emThingType.Item, v[2])

			local Count = 0
			local NeedCount = v[1]
			local check = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):FindItemInBuilding(v[2])
			if check ~= nil then
				Count = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):GetItemCountInBuilding(v[2])
			end

			local color = ""
			if Count < NeedCount then
				color = "[color=#FF0000]" 
				lst3nlCT2 = false
			else
				color = "[color=#00FF00]" 
				lst3nlCT2 = true
			end		

			box.icon = item.TexPath
			box.tooltips = "\n[align=center]"..item.ThingName.."\n"..color..""..Count.." / "..NeedCount.."[/color]\n\n"..item.Desc.."[/align]\n"
		end
	end
end

function tbWindow:Set_CT3_List()
	self.CT3_list:RemoveChildren()
	local list = savelist["CT3_ListItem"] or ForgeCraft:Get_CT3_ListItem()
	if list ~= nil then
		for k,v in pairs(list) do
			local box = self.CT3_list:AddItemFromPool()
			local item = ThingMgr:GetDef(g_emThingType.Item, v[2])

			local Count = 0
			local NeedCount = v[1]
			local check = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):FindItemInBuilding(v[2])
			if check ~= nil then
				Count = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):GetItemCountInBuilding(v[2])
			end

			local color = ""
			if Count < NeedCount then
				color = "[color=#FF0000]"
				lst3nlCT3 = false
			else
				color = "[color=#00FF00]" 
				lst3nlCT3 = true
			end		

			box.icon = item.TexPath
			box.tooltips = "\n[align=center]"..item.ThingName.."\n"..color..""..Count.." / "..NeedCount.."[/color]\n\n"..item.Desc.."[/align]\n"
		end
	end
end

function tbWindow:GetTexPath(item)
	local TexPath = item.def.TexPath
	if item.Fabao and item.Fabao.OitemDef then
		 TexPath = item.Fabao.OitemDef.TexPath
	end
	return TexPath
end

function tbWindow:CheckCanCraft()
	tbWindow:OnShowUpdate()
	if flagCT == "CT1" then
		if selected_item1 ~= nil and selected_item2 ~= nil and lst3nlCT1 then
			return true
		end
	elseif flagCT == "CT2" then
		if selected_item1 ~= nil and selected_item2 ~= nil and lst3nlCT2 then
			return true
		end
	elseif flagCT == "CT3" then
		if selected_item1 ~= nil and lst3nlCT3 then
			return true
		end
	end
	return false
end

function tbWindow:Set_Inventory(num)
	self.inventory:RemoveChildren()
	local num = num
	local list = tbWindow:SetItemForInventory(num)
	if #list <= 0 then
		world:ShowMsgBox("Hiện chưa sở hữu vật phẩm nào thuộc đề mục này", "Thông báo")
		return nil
	end

	for k,v in pairs(list) do
		local box = self.inventory:AddItemFromPool()
		local item = v

		box.icon = tbWindow:GetTexPath(item)
		box.title = item.Count
		box.tooltips = "\n[align=center]"..item:GetName().."\nsố lượng: "..item.Count.."\n\n"..item:GetDesc().."[/align]\n"

		box.onClick:Set(function()
			if num == 1 then
				self.CT1_bnt1.icon = tbWindow:GetTexPath(item)
				self.CT1_bnt1.tooltips = "\n[align=center]"..item:GetName().."\n\n"..item:GetDesc().."[/align]\n"
				selected_item1 = item.def.Name
			elseif num == 2 then
				self.CT1_bnt2.icon = tbWindow:GetTexPath(item)
				self.CT1_bnt2.tooltips = "\n[align=center]"..item:GetName().."\n\n"..item:GetDesc().."[/align]\n"
				selected_item2 = item.def.Name
			elseif num == 3 then
				self.CT2_bnt1.icon = tbWindow:GetTexPath(item)
				self.CT2_bnt1.tooltips = "\n[align=center]"..item:GetName().."\n\n"..item:GetDesc().."[/align]\n"
				selected_item1 = item.def.Name
			elseif num == 4 then
				self.CT2_bnt2.icon = tbWindow:GetTexPath(item)
				self.CT2_bnt2.tooltips = "\n[align=center]"..item:GetName().."\n\n"..item:GetDesc().."[/align]\n"
				selected_item2 = item.def.Name
			elseif num == 5 then
				self.CT3_bnt1.icon = tbWindow:GetTexPath(item)
				self.CT3_bnt1.tooltips = "\n[align=center]"..item:GetName().."\n\n"..item:GetDesc().."[/align]\n"
				selected_item1 = item.def.Name
			end 
		end)
	end
end

function tbWindow:SetItemForInventory(num)
	local num = num
	local listItems = {}
	local building = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):GetBuilding()
	if building ~= nil then
		if building.Bag.m_lisItems.Count > 0 then
			local items = building.Bag.m_lisItems
			if num == 1 then
				for i=0,items.Count-1 do
					local item = items[i]
					if string.find(item.def.Name,"Item_Forge_Mold_Weapon_") then
						table.insert(listItems,item)
					end
				end
			elseif num == 2 then
				for i=0,items.Count-1 do
					local item = items[i]
					if string.find(item.def.Name,"Item_Forge_Craft_Equip_Flame_") then 
						table.insert(listItems,item)
					end
				end
			elseif num == 3 then
				for i=0,items.Count-1 do
					local item = items[i]
					if string.find(item.def.Name,"Item_Forge_Mold_Trousers_") or string.find(item.def.Name,"Item_Forge_Mold_Clothes_") then
						table.insert(listItems,item)
					end
				end
			elseif num == 4 then
				for i=0,items.Count-1 do
					local item = items[i]
					if string.find(item.def.Name,"Item_Forge_Craft_Equip_Flame_") then 
						table.insert(listItems,item)
					end
				end
			elseif num == 5 then
				for i=0,items.Count-1 do
					local item = items[i]
					if string.find(item.def.Name,"Item_Forge_Mold_BossCard") then
						table.insert(listItems,item)
					end
				end
			end
		end
	end
	return listItems
end

function tbWindow:CheckCTForCraft()
	if tbWindow:CheckCanCraft() then
		self.bnt_x.visible = true
		tbWindow:OnSetMainCraft()
		if flagCT ~= "CT3" then
			self.table_desc.visible = true
		end
		self.bntCraft_ok.touchable = true
		self.bntCraft_ok.grayed = false
	else
		world:ShowMsgBox("Các cấu kiện thành phần vẫn chưa được bổ sung đầy đủ", "Thông báo")
	end
end

function tbWindow:OnSetMainCraft()
	local iconM = self.iconMain 
	local icon1 = self.icon1 
	local icon2 = self.icon2 
	local icon3 = self.icon3 
	local icon4 = self.icon4 
	local icon5 = self.icon5 
	local bnt_x = self.bnt_x

	local lst1 = {}
	local lst2 = {}
	if flagCT == "CT1" then
		lst1 = ForgeCraft:Get_CT1_ListItem()
	elseif flagCT == "CT2" then
		lst1 = ForgeCraft:Get_CT2_ListItem()
	elseif flagCT == "CT3" then
		lst1 = ForgeCraft:Get_CT3_ListItem()
	end	
	for k,v in pairs(lst1) do
		table.insert(lst2,v[2])
	end

	local item1 = ThingMgr:GetDef(g_emThingType.Item, selected_item1)
	local item2 = ThingMgr:GetDef(g_emThingType.Item, lst2[1])
	local item3 = ThingMgr:GetDef(g_emThingType.Item, lst2[2])
	local item4 = ThingMgr:GetDef(g_emThingType.Item, lst2[3])
	local item5 = nil
	if selected_item2 ~= nil then
		item5 = ThingMgr:GetDef(g_emThingType.Item, selected_item2)
	end

	iconM.icon = item1.TexPath
	iconM.tooltips = "\n[align=center]"..item1.ThingName.."\n\n"..item1.Desc.."[/align]\n"

	icon2.icon = item2.TexPath
	icon2.tooltips = "\n[align=center]"..item2.ThingName.."\n\n"..item2.Desc.."[/align]\n"

	icon3.icon = item3.TexPath
	icon3.tooltips = "\n[align=center]"..item3.ThingName.."\n\n"..item3.Desc.."[/align]\n"

	icon4.icon = item4.TexPath
	icon4.tooltips = "\n[align=center]"..item4.ThingName.."\n\n"..item4.Desc.."[/align]\n"

	if item5 ~= nil then
		icon5.icon = item5.TexPath
		icon5.tooltips = "\n[align=center]"..item5.ThingName.."\n\n"..item5.Desc.."[/align]\n"
	end

	bnt_x.onClick:Set(function()
		bnt_x.visible = false		
		iconM.icon = "ui://ai7vaoe7engikjm"
		icon2.icon = "ui://ai7vaoe7engikjm"
		icon3.icon = "ui://ai7vaoe7engikjm"
		icon4.icon = "ui://ai7vaoe7engikjm"
		icon5.icon = "ui://ai7vaoe7engikjm"
		iconM.tooltips = ""
		icon2.tooltips = ""
		icon3.tooltips = ""
		icon4.tooltips = ""
		icon5.tooltips = ""
		self.table_desc.visible = false
		self.bntCraft_ok.touchable = false
		self.bntCraft_ok.grayed = true

		nameEquip = nil
		descEquip = nil
		nameColor = "[color=#000000]"
		descColor = "[color=#000000]"
		self.nameColor.icon = "ui://ai7vaoe7r05mkli"
		self.descColor.icon = "ui://ai7vaoe7r05mkli"
		self.name.text = ""
		self.desc.text = ""
		self.table_desc.title = ""
	end)
end

function tbWindow:MainCraftBntOk()
	if ForgeCraft:GetLottery() then
		local lst = ForgeCraft:GetItemForCraft()
		local item = nil
		for k,v in pairs(lst) do
			if selected_item1 == v[1] then
				item = v[2]
			end
		end

		if flagCT == "CT1" or flagCT == "CT2" then
			local newItem = ForgeCraft:Create_Item(item)
			
			if flagTableDesc_isOk then
				local defaultName = newItem:GetName()
				local defaultDesc = newItem:GetDesc()
				
				if nameEquip ~= nil then
					defaultName = nameEquip
				end
				if descEquip ~= nil then
					defaultDesc = descEquip
				end

				local Name = nameColor..""..defaultName.."[/color]"
				local Desc = descColor..""..defaultDesc.."[/color]"

				newItem:SetName(Name)
				newItem:SetDesc(Desc)
			end

			local lst2 = ForgeCraft:GetListFlameValue()
			local val = nil
			for _,m in pairs(lst2) do
				if selected_item2 == m[1] then
					val = m[2]
				end
			end
			GameMain:GetMod("_GOW_MAIN"):AddEquptData(newItem,nil,val) 

			local building = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Storage"):GetBuilding()
			building.Bag:AddItem(newItem)
			tbWindow:SetAfterCraft()
			world:ShowMsgBox("Thành công chế tạo, vật phẩm đã được gửi tới kho lưu trữ.", "Chế tạo thành công")
		elseif flagCT == "CT3" then
			GameMain:GetMod("_GOW_MAIN"):CreateItems_SaveInInventory(item,1)
			tbWindow:SetAfterCraft()
			world:ShowMsgBox("Thành công chế tạo, vật phẩm đã được lưu trữ\n(Kiểm tra tại: chế tạo / ghi chú)", "Chế tạo thành công")
		end
	else
		tbWindow:SetAfterCraft()
		world:ShowMsgBox("Tại hậu kỳ quá trình luyện chế vì thất khống hỏa lực dẫn đến bạo tạc, mọi thứ tan thành bụi phấn.", "Chế tạo thất bại")
	end
end

function tbWindow:SetAfterCraft()	
	local item1 = selected_item1
	local item2 = selected_item2
	local groupItem = {}
	if flagCT == "CT1" then
		groupItem = ForgeCraft:Get_CT1_ListItem()
	elseif flagCT == "CT2" then
		groupItem = ForgeCraft:Get_CT2_ListItem()
	elseif flagCT == "CT3" then
		groupItem = ForgeCraft:Get_CT3_ListItem()
	end

	GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):SubItemInBuilding(item1,1)
	if item2 ~= nil then
		GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):SubItemInBuilding(item2,1)
	end

	for k,v in pairs(groupItem) do
		GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):SubItemInBuilding(v[2],v[1])
	end

	self.bnt_select1.visible = false
	self.bnt_select2.visible = false
	self.bnt_select3.visible = false
	self.label1.grayed = true
	self.label2.grayed = true
	self.label3.grayed = true
	self.label1.touchable = false
	self.label2.touchable = false
	self.label3.touchable = false
	self.inventory:RemoveChildren()
	self.CT1_bnt1.icon = "ui://ai7vaoe7engikjm"
	self.CT1_bnt2.icon = "ui://ai7vaoe7engikjm"
	self.CT2_bnt1.icon = "ui://ai7vaoe7engikjm"
	self.CT2_bnt2.icon = "ui://ai7vaoe7engikjm"
	self.CT3_bnt1.icon = "ui://ai7vaoe7engikjm"
	self.CT1_bnt1.tooltips = ""
	self.CT1_bnt2.tooltips = ""
	self.CT2_bnt1.tooltips = ""
	self.CT2_bnt2.tooltips = ""
	self.CT3_bnt1.tooltips = ""
	self.bntCraft_ok.touchable = false
	self.bntCraft_ok.grayed = true

	self.table_desc.visible = false
	self.bnt_x.visible = false
	self.iconMain.icon = "ui://ai7vaoe7engikjm"
	self.icon1.icon = "ui://ai7vaoe7engikjm"
	self.icon2.icon = "ui://ai7vaoe7engikjm"
	self.icon3.icon = "ui://ai7vaoe7engikjm"
	self.icon4.icon = "ui://ai7vaoe7engikjm"
	self.icon5.icon = "ui://ai7vaoe7engikjm"
	self.iconMain.tooltips = ""
	self.icon1.tooltips = ""
	self.icon2.tooltips = ""
	self.icon3.tooltips = ""
	self.icon4.tooltips = ""
	self.icon5.tooltips = ""
	flagCT = nil
	lst3nlCT1,lst3nlCT2,lst3nlCT3 = false,false,false
	selected_item1 = nil
	selected_item2 = nil
	nameColor = "[color=#000000]"
	descColor = "[color=#000000]"
	nameEquip = nil
	descEquip = nil
	flagTableDesc_isOk = false

	self.nameColor.icon = "ui://ai7vaoe7r05mkli"
	self.descColor.icon = "ui://ai7vaoe7r05mkli"
	self.name.text = ""
	self.desc.text = ""
	self.table_desc.title = ""

	tbWindow:OnShowUpdate()
end	

function tbWindow:OnGetTableDescColor()
	local list = ForgeCraft:GetListColor()
	for k,v in pairs(list) do
		if flagColor == "nameColor" then
			if self.nameColor_list.touchItem.title == v[1] then
				self.nameColor.icon = v[4]
				nameColor = v[3]
			end
		elseif flagColor == "descColor" then
			if self.descColor_list.touchItem.title == v[1] then
				self.descColor.icon = v[4]
				descColor = v[3]
			end
		end
	end
end

function tbWindow:OnGetTableDescText()
	if string.len(self.name.text) >= 1 then
		nameEquip = self.name.text
	end
	if string.len(self.desc.text) >= 1 then
		descEquip = self.desc.text
	end
end

function ForgeCraft:OnInit()
	savelist["CT1_ListItem"] = ForgeCraft:Get_CT1_ListItem()
	savelist["CT2_ListItem"] = ForgeCraft:Get_CT2_ListItem()
	savelist["CT3_ListItem"] = ForgeCraft:Get_CT3_ListItem()
end

function ForgeCraft:OnSave()
	return savelist
end

function ForgeCraft:OnLoad(t)
	savelist = t or {}
end

function ForgeCraft:OnStep(dt)
end

function ForgeCraft:GetLottery() 
	local Number = WorldLua:RandomInt(1,100)
	local Rate = WorldLua:RandomInt(20,40)
	if Number <= Rate then
		return false
	else
		return true
	end
end

function ForgeCraft:Create_Item(item) 
	if item ~= nil then
		local newitem = ItemRandomMachine.RandomItem(item,nil,1,12,1,1)
		if tonumber(newitem:GetQuality()) >= 0 then
			newitem:SetQuality(WorldLua:RandomFloat(0.1,0.7))
		end
		newitem:ChangeBeauty(WorldLua:RandomFloat(1,12))
		newitem:SetName(newitem.def.ThingName)

		if item == "Item_Forge_Craft_Weapon_" then
			GameMain:GetMod("_GOW_MAIN"):AddEquptData(newItem,"NpcFight_BaseHitChance",WorldLua:RandomFloat(1,5))
			GameMain:GetMod("_GOW_MAIN"):AddEquptData(newItem,"NpcFight_BaseDodgeChance",WorldLua:RandomFloat(1,5))
		end
		return newitem
	end	
end

function ForgeCraft:Get_CT1_ListItem()
	local list = {
		{5, "Item_Forge_Craft_Group_Weapon_1"}, 
		{4, "Item_Forge_Craft_Group_Weapon_2"}, 
		{1, "Item_Forge_Craft_Group_Weapon_3"}  
	}
	return list
end

function ForgeCraft:Get_CT2_ListItem()
	local list = {
		{2, "Item_Forge_Craft_Group_Skin_1"}, 
		{3, "Item_Forge_Craft_Group_Skin_2"}, 
		{5, "Item_Forge_Craft_Group_Skin_3"} 
	}
	return list
end

function ForgeCraft:Get_CT3_ListItem()
	local list = {
		{6, "Item_Forge_Craft_Group_Card_1"}, 
		{2, "Item_Forge_Craft_Group_Card_2"}, 
		{2, "Item_Forge_Craft_Group_Card_3"}  
	}
	return list
end

function ForgeCraft:GetListColor()
	local list = {
		{"0", "FFFFFF", "[color=#FFFFFF]", "ui://ai7vaoe7r05mklh"}, 
		{"1", "000000", "[color=#000000]", "ui://ai7vaoe7r05mkli"}, 
		{"2", "FF0000", "[color=#FF0000]", "ui://ai7vaoe7r05mklj"},
		{"3", "00FF00", "[color=#00FF00]", "ui://ai7vaoe7r05mklk"},
		{"4", "0000FF", "[color=#0000FF]", "ui://ai7vaoe7r05mkll"},
		{"5", "FFFF00", "[color=#FFFF00]", "ui://ai7vaoe7r05mklm"},
		{"6", "00FFFF", "[color=#00FFFF]", "ui://ai7vaoe7r05mklg"},
		{"7", "FF00FF", "[color=#FF00FF]", "ui://ai7vaoe7r05mkln"},
		{"8", "FF6600", "[color=#FF6600]", "ui://ai7vaoe7r05mklo"},
		{"9", "663300", "[color=#663300]", "ui://ai7vaoe7r05mklp"}
	}

	return list
end

function ForgeCraft:GetListFlameValue()
	local list = {
		{"Item_Forge_Craft_Equip_Flame_Blue_1", 1},
		{"Item_Forge_Craft_Equip_Flame_Blue_2", 2},
		{"Item_Forge_Craft_Equip_Flame_Blue_3", 3},
		{"Item_Forge_Craft_Equip_Flame_Blue_4", 4},
		{"Item_Forge_Craft_Equip_Flame_Blue_5", 5},
		{"Item_Forge_Craft_Equip_Flame_Blue_6", 6},
		{"Item_Forge_Craft_Equip_Flame_Blue_7", 7},
		{"Item_Forge_Craft_Equip_Flame_Blue_8", 8},
		{"Item_Forge_Craft_Equip_Flame_Blue_9", 9},

		{"Item_Forge_Craft_Equip_Flame_Purple_1", -1},
		{"Item_Forge_Craft_Equip_Flame_Purple_2", -2},
		{"Item_Forge_Craft_Equip_Flame_Purple_3", -3},
		{"Item_Forge_Craft_Equip_Flame_Purple_4", -4},
		{"Item_Forge_Craft_Equip_Flame_Purple_5", -5},
		{"Item_Forge_Craft_Equip_Flame_Purple_6", -6},
		{"Item_Forge_Craft_Equip_Flame_Purple_7", -7},
		{"Item_Forge_Craft_Equip_Flame_Purple_8", -8},
		{"Item_Forge_Craft_Equip_Flame_Purple_9", -9}
	}

	return list
end

function ForgeCraft:GetItemForCraft()
	local list = {
		{"Item_Forge_Mold_Weapon_Light","Item_Forge_Craft_Weapon_Light"},		
		{"Item_Forge_Mold_Weapon_Dark","Item_Forge_Craft_Weapon_Dark"},
		{"Item_Forge_Mold_Weapon_Wind","Item_Forge_Craft_Weapon_Wind"},
		{"Item_Forge_Mold_Weapon_Thunder","Item_Forge_Craft_Weapon_Thunder"},
		{"Item_Forge_Mold_Weapon_Water","Item_Forge_Craft_Weapon_Water"},
		{"Item_Forge_Mold_Weapon_Soul","Item_Forge_Craft_Weapon_Soul"},

		{"Item_Forge_Mold_Trousers_1","Item_Forge_Craft_Trousers_1"},			
		{"Item_Forge_Mold_Trousers_2","Item_Forge_Craft_Trousers_2"},
		{"Item_Forge_Mold_Trousers_3","Item_Forge_Craft_Trousers_3"},
		{"Item_Forge_Mold_Trousers_4","Item_Forge_Craft_Trousers_4"},
		{"Item_Forge_Mold_Trousers_5","Item_Forge_Craft_Trousers_5"},
		{"Item_Forge_Mold_Trousers_6","Item_Forge_Craft_Trousers_6"},
		{"Item_Forge_Mold_Trousers_7","Item_Forge_Craft_Trousers_7"},
		{"Item_Forge_Mold_Trousers_8","Item_Forge_Craft_Trousers_8"},
		{"Item_Forge_Mold_Trousers_9","Item_Forge_Craft_Trousers_9"},
		{"Item_Forge_Mold_Trousers_10","Item_Forge_Craft_Trousers_10"},

		{"Item_Forge_Mold_Clothes_1","Item_Forge_Craft_Clothes_1"},				
		{"Item_Forge_Mold_Clothes_2","Item_Forge_Craft_Clothes_2"},
		{"Item_Forge_Mold_Clothes_3","Item_Forge_Craft_Clothes_3"},
		{"Item_Forge_Mold_Clothes_4","Item_Forge_Craft_Clothes_4"},
		{"Item_Forge_Mold_Clothes_5","Item_Forge_Craft_Clothes_5"},
		{"Item_Forge_Mold_Clothes_6","Item_Forge_Craft_Clothes_6"},
		{"Item_Forge_Mold_Clothes_7","Item_Forge_Craft_Clothes_7"},
		{"Item_Forge_Mold_Clothes_8","Item_Forge_Craft_Clothes_8"},
		{"Item_Forge_Mold_Clothes_9","Item_Forge_Craft_Clothes_9"},
		{"Item_Forge_Mold_Clothes_10","Item_Forge_Craft_Clothes_10"},

		{"Item_Forge_Mold_BossCard","Item_Forge_Craft_BossCard"} 			
	}
	return list
end












