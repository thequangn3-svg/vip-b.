local Windows = GameMain:GetMod("Windows");
local tbWindow = Windows:CreateWindow("GOW_UI_Window_Forge_Dan")
local ForgeDan = GameMain:GetMod("GOW_Lua_Forge_Dan")
local savelist = savelist or {}
local flag = false


function tbWindow:OnInit()
	self.window.contentPane =  UIPackage.CreateObject("GOW", "GOW_UI_Window_Forge_Dan");
	self.window.closeButton = self:GetChild("frame"):GetChild("bnt_close");
	
	self.window:Center();
	local a = self.window.position;
	self.window:SetPosition(a.x+100,170,a.x+100);

	self.frame1 = self:GetChild("frame")
	self.frame2 = self:GetChild("frame2")
	self.frame2.visible = false

	self.f1_bnt2 = self.frame1:GetChild("bnt2") 

	self.f1_bnt1 = self.frame1:GetChild("bnt1") 
	self.f1_bnt1.onClick:Set(function()
		if self.frame2.visible then
			self.frame2.visible = false
		else
			self.frame2.visible = true
		end		
	end)

	self.f2_bnt1 = self.frame2:GetChild("bnt1") 
	self.f2_bnt1.onClick:Set(function()
		tbWindow:OnShowUpdate()
	end)
	
	self.f2_list = self.frame2:GetChild("list1") 

	self.label = self.frame1:GetChild("label")
	self.label_Dan = self.label:GetChild("icon1")
	self.label_NL1 = self.label:GetChild("icon2")
	self.label_NL2 = self.label:GetChild("icon3")
	self.label_NL3 = self.label:GetChild("icon4")
	self.label_NL4 = self.label:GetChild("icon5")	

	self.f1_bnt2.onClick:Set(function()
		if flag == false then
			world:ShowMsgBox("Mời trước lựa chọn đan phương", "Không thể luyện đan")
		end
	end)
end

function tbWindow:OnShowUpdate()
	tbWindow:OnSetListCT()	
end

function tbWindow:OnShown()
	tbWindow.isShowing = true
end

function tbWindow:OnUpdate(dt)
end

function tbWindow:OnHide()
	tbWindow.isShowing = false
	flag = false
	self.label_Dan.icon = "ui://ai7vaoe7engikjm"
	self.label_NL1.icon = "ui://ai7vaoe7engikjm"
	self.label_NL2.icon = "ui://ai7vaoe7engikjm"
	self.label_NL3.icon = "ui://ai7vaoe7engikjm"
	self.label_NL4.icon = "ui://ai7vaoe7engikjm"
	self.label_Dan.tooltips = ""
	self.label_NL1.tooltips = ""
	self.label_NL2.tooltips = ""
	self.label_NL3.tooltips = ""
	self.label_NL4.tooltips = ""
end

function tbWindow:OnSetListCT()
	local list = savelist["CTList_Dan"] or ForgeDan:GetCT()
	if list ~= nil then
		self.f2_list:RemoveChildren()
		for i=1,#list do
			local CT = self.f2_list:AddItemFromPool()
			local lst = list[i]

			local Dan = ThingMgr:GetDef(g_emThingType.Item, lst.Dan)
			local Dan_Bnt = CT:GetChild("bnt1")
			local Dan_Bnt_icon = Dan_Bnt:GetChild("icon")

			CT.title = Dan.ThingName

			Dan_Bnt.icon = Dan.TexPath			
			Dan_Bnt_icon.tooltips = "\n[align=center]"..Dan.ThingName.."\n\n"..Dan.Desc.."[/align]\n"
			if Dan.Color ~= nil then
				Dan_Bnt_icon.color = Dan.Color 
			end

			local lstNL = lst.NL
			CT:GetChild("list1"):RemoveChildren()
			for k,v in pairs(lstNL) do
				local BoxNL = CT:GetChild("list1"):AddItemFromPool()

				local item = ThingMgr:GetDef(g_emThingType.Item, v.name)
				local NeedCount = v.needcount
				local Count = 0

				local check = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):FindItemInBuilding(v.name)
				if check ~= nil then
					Count = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):GetItemCountInBuilding(v.name)
				end

				local color = ""
				if Count < NeedCount then
					savelist["isOke_Dan"..i] = false
					color = "[color=#FF0000]" --red
				else
					savelist["isOke_Dan"..i] = true
					color = "[color=#00FF00]" --green
				end
				
				BoxNL.title = color..""..Count.." / "..NeedCount.."[/color]"
				BoxNL.icon = item.TexPath			
				BoxNL.tooltips = "\n[align=center]"..item.ThingName.."\n"..color..""..Count.." / "..NeedCount.."[/color]\n\n"..item.Desc.."[/align]\n"
				if item.Color ~= nil then
					BoxNL.color = item.Color 
				end
			end

			Dan_Bnt.onClick:Set(function()
				if savelist["isOke_Dan"..i] then
					tbWindow:OnSetDan_Main(i)
				else
					world:ShowMsgBox("Không đủ số lượng nguyên liệu yêu cầu", "Không thể luyện đan")
				end
			end)
		end
	end
end

function tbWindow:OnSetDan_Main(num)
	local num = num
	local list = savelist["CTList_Dan"] or ForgeDan:GetCT()
	if list ~= nil then		
		local CT = list[num]
		local Dan = ThingMgr:GetDef(g_emThingType.Item, CT.Dan)
		self.label_Dan.icon = Dan.TexPath
		self.label_Dan.tooltips = "\n[align=center]"..Dan.ThingName.."\n\n"..Dan.Desc.."[/align]\n"

		local fl1 = true
		local fl2 = true
		local fl3 = true
		local fl4 = true

		local lst = CT.NL
		for k,v in pairs(lst) do
			local NL = ThingMgr:GetDef(g_emThingType.Item, v.name)
			if fl1 and fl2 and fl3 and fl4 then
				fl1 = false
				self.label_NL1.icon = NL.TexPath
				self.label_NL1.tooltips = "\n[align=center]"..NL.ThingName.."\n\n"..NL.Desc.."[/align]\n"
			elseif fl1 == false and fl2 and fl3 and fl4 then
				fl2 = false
				self.label_NL2.icon = NL.TexPath
				self.label_NL2.tooltips = "\n[align=center]"..NL.ThingName.."\n\n"..NL.Desc.."[/align]\n"
			elseif fl1 == false and fl2 == false and fl3 and fl4 then
				fl3 = false
				self.label_NL3.icon = NL.TexPath
				self.label_NL3.tooltips = "\n[align=center]"..NL.ThingName.."\n\n"..NL.Desc.."[/align]\n"
			elseif fl1 == false and fl2 == false and fl3 == false and fl4 then
				fl4 = false
				self.label_NL4.icon = NL.TexPath
				self.label_NL4.tooltips = "\n[align=center]"..NL.ThingName.."\n\n"..NL.Desc.."[/align]\n"
			end
		end

		flag = true
		self.f1_bnt2.onClick:Set(function()
			if flag then
				tbWindow:OnShowUpdate()
				if savelist["isOke_Dan"..num] then
					if ForgeDan:GetLottery() then
						for _,m in pairs(lst) do
							local item = ThingMgr:GetDef(g_emThingType.Item, m.name)
							GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):SubItemInBuilding(m.name,m.needcount)
						end
						GameMain:GetMod("_GOW_MAIN"):CreateItems_SaveInStorage(CT.Dan)
						tbWindow:OnShowUpdate()
						world:ShowMsgBox("Thành công luyện chế ["..Dan.ThingName.."]\nVật phẩm đã được gửi tới kho", "Luyện đan thành công")
						flag = false
						self.label_Dan.icon = "ui://ai7vaoe7engikjm"
						self.label_NL1.icon = "ui://ai7vaoe7engikjm"
						self.label_NL2.icon = "ui://ai7vaoe7engikjm"
						self.label_NL3.icon = "ui://ai7vaoe7engikjm"
						self.label_NL4.icon = "ui://ai7vaoe7engikjm"
						self.label_Dan.tooltips = ""
						self.label_NL1.tooltips = ""
						self.label_NL2.tooltips = ""
						self.label_NL3.tooltips = ""
						self.label_NL4.tooltips = ""
					else
						world:ShowMsgBox("Tại hậu kỳ quá trình luyện chế vì thất khống hỏa lực dẫn đến bạo tạc, mọi thứ tan thành bụi phấn.", "Luyện đan thất bại")
					end
				else
					world:ShowMsgBox("Không đủ số lượng nguyên liệu yêu cầu", "Không thể luyện đan")
				end
			else
				world:ShowMsgBox("Mời trước lựa chọn đan phương", "Không thể luyện đan")
			end
		end)
	end
end

function ForgeDan:OnInit()
	savelist["CTList_Dan"] = ForgeDan:GetCT()
end

function ForgeDan:OnSave()
	return savelist
end

function ForgeDan:OnLoad(t)
	savelist = t or {}
end

function ForgeDan:OnStep(dt)
end

function ForgeDan:GetLottery() 
	local Number = WorldLua:RandomInt(1,100)
	local Rate = WorldLua:RandomInt(30,50)
	if Number <= Rate then
		return false
	else
		return true
	end
end

function ForgeDan:GetCT()
	local DanList = {}

	DanList[1] = {
		Dan = "GOW_Item_Forge_Dan_1",
		NL = {
		{needcount = 1, name = "Item_Forge_Dan_Drug_1"}, 
		{needcount = 1, name = "Item_Forge_Dan_Drug_2"}, 
		{needcount = 1, name = "Item_Forge_Dan_Drug_3"}, 
		{needcount = 1, name = "Item_Forge_Dan_Drug_4"}}
	}

	DanList[2] = {
		Dan = "GOW_Item_Forge_Dan_2",
		NL = {
		{needcount = 2, name = "Item_Forge_Dan_Drug_5"}, 
		{needcount = 3, name = "Item_Forge_Dan_Drug_6"}, 
		{needcount = 3, name = "Item_Forge_Dan_Drug_7"}, 
		{needcount = 7, name = "Item_Forge_Dan_Drug_8"}}
	}

	DanList[3] = {
		Dan = "GOW_Item_Forge_Dan_3",
		NL = {
		{needcount = 4, name = "Item_Forge_Dan_Drug_9"}, 
		{needcount = 4, name = "Item_Forge_Dan_Drug_10"}, 
		{needcount = 4, name = "Item_Forge_Dan_Drug_11"}, 
		{needcount = 3, name = "Item_Forge_Dan_Drug_12"}}
	}

	DanList[4] = {
		Dan = "GOW_Item_Forge_Dan_4",
		NL = {
		{needcount = 8, name = "Item_Forge_Dan_Drug_13"}, 
		{needcount = 2, name = "Item_Forge_Dan_Drug_14"}, 
		{needcount = 2, name = "Item_Forge_Dan_Drug_15"}, 
		{needcount = 3, name = "Item_Forge_Dan_Drug_16"}}
	}

	DanList[5] = {
		Dan = "GOW_Item_Forge_Dan_5",
		NL = {
		{needcount = 1, name = "Item_Forge_Dan_Drug_17"}, 
		{needcount = 1, name = "Item_Forge_Dan_Drug_18"}, 
		{needcount = 4, name = "Item_Forge_Dan_Drug_19"}, 
		{needcount = 9, name = "Item_Forge_Dan_Drug_20"}}
	}

	DanList[6] = {
		Dan = "GOW_Item_Forge_Dan_6",
		NL = {
		{needcount = 3, name = "Item_Forge_Dan_Drug_21"}, 
		{needcount = 4, name = "Item_Forge_Dan_Drug_22"}, 
		{needcount = 7, name = "Item_Forge_Dan_Drug_23"}, 
		{needcount = 1, name = "Item_Forge_Dan_Drug_1"}}
	}

	DanList[7] = {
		Dan = "GOW_Item_Forge_Dan_7",
		NL = {
		{needcount = 2, name = "Item_Forge_Dan_Drug_2"}, 
		{needcount = 5, name = "Item_Forge_Dan_Drug_3"}, 
		{needcount = 5, name = "Item_Forge_Dan_Drug_4"}, 
		{needcount = 3, name = "Item_Forge_Dan_Drug_5"}}
	}

	DanList[8] = {
		Dan = "GOW_Item_Forge_Dan_8",
		NL = {
		{needcount = 7, name = "Item_Forge_Dan_Drug_6"}, 
		{needcount = 5, name = "Item_Forge_Dan_Drug_7"}, 
		{needcount = 1, name = "Item_Forge_Dan_Drug_8"}, 
		{needcount = 2, name = "Item_Forge_Dan_Drug_9"}}
	}

	DanList[9] = {
		Dan = "GOW_Item_Forge_Dan_9",
		NL = {
		{needcount = 6, name = "Item_Forge_Dan_Drug_10"}, 
		{needcount = 6, name = "Item_Forge_Dan_Drug_11"}, 
		{needcount = 5, name = "Item_Forge_Dan_Drug_12"}, 
		{needcount = 3, name = "Item_Forge_Dan_Drug_13"}}
	}

	DanList[10] = {
		Dan = "GOW_Item_Forge_Dan_10",
		NL = {
		{needcount = 3, name = "Item_Forge_Dan_Drug_14"}, 
		{needcount = 2, name = "Item_Forge_Dan_Drug_15"}, 
		{needcount = 8, name = "Item_Forge_Dan_Drug_16"}, 
		{needcount = 7, name = "Item_Forge_Dan_Drug_17"}}
	}

	DanList[11] = {
		Dan = "GOW_Item_Forge_Dan_11",
		NL = {
		{needcount = 2, name = "Item_Forge_Dan_Drug_18"}, 
		{needcount = 5, name = "Item_Forge_Dan_Drug_19"}, 
		{needcount = 8, name = "Item_Forge_Dan_Drug_20"}, 
		{needcount = 5, name = "Item_Forge_Dan_Drug_21"}}
	}

	DanList[12] = {
		Dan = "GOW_Item_Forge_Dan_12",
		NL = {
		{needcount = 4, name = "Item_Forge_Dan_Drug_22"}, 
		{needcount = 2, name = "Item_Forge_Dan_Drug_23"}, 
		{needcount = 4, name = "Item_Forge_Dan_Drug_15"}, 
		{needcount = 10, name = "Item_Forge_Dan_Drug_16"}}
	}

	DanList[13] = {
		Dan = "GOW_Item_Forge_Dan_13",
		NL = {
		{needcount = 3, name = "Item_Forge_Dan_Drug_13"}, 
		{needcount = 3, name = "Item_Forge_Dan_Drug_1"}, 
		{needcount = 7, name = "Item_Forge_Dan_Drug_15"}, 
		{needcount = 7, name = "Item_Forge_Dan_Drug_9"}}
	}

	DanList[14] = {
		Dan = "GOW_Item_Forge_Dan_14",
		NL = {
		{needcount = 6, name = "Item_Forge_Dan_Drug_7"}, 
		{needcount = 8, name = "Item_Forge_Dan_Drug_19"}, 
		{needcount = 9, name = "Item_Forge_Dan_Drug_15"}, 
		{needcount = 7, name = "Item_Forge_Dan_Drug_2"}}
	}

	DanList[15] = {
		Dan = "GOW_Item_Forge_Dan_15",
		NL = {
		{needcount = 10, name = "Item_Forge_Dan_Drug_23"}, 
		{needcount = 6, name = "Item_Forge_Dan_Drug_3"}, 
		{needcount = 8, name = "Item_Forge_Dan_Drug_8"}, 
		{needcount = 6, name = "Item_Forge_Dan_Drug_13"}}
	}

	return DanList
end

function ForgeDan:GetDrug()
	local list = {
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

	return list
end












