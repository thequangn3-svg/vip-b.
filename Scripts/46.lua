local Windows = GameMain:GetMod("Windows");
local tbWindow = Windows:CreateWindow("GOW_UI_Window_Lottery_Card")
local CARD = GameMain:GetMod("GOW_Lua_Lottery_Card")
local tbEvent = GameMain:GetMod("_Event");
local savelist = savelist or {}


function tbWindow:OnInit()
	self.window.contentPane =  UIPackage.CreateObject("GOW", "GOW_UI_Window_Lottery_Card");
	self.window.closeButton = self:GetChild("frame"):GetChild("bnt_close");
	
	self.window:Center();
	local a = self.window.position;
	self.window:SetPosition(a.x+100,170,a.x+100);

	self.frame = self:GetChild("frame")
	self.list1 = self:GetChild("list1") 
	self.bnt_start = self:GetChild("bnt1") 

	self.list1.touchable = false
	self.list1.grayed = true

	self.bnt_start.tooltips = "Yêu cầu: 100KNB\nGiá khởi điểm để bắt đầu lật thẻ là 100KNB\nSau mỗi lượt stack giá sẽ tăng thêm 50KNB\nSau mỗi mốc stack 10-15-20, sẽ xuất hiện thêm các vật phẩm quý hiếm\nStack sẽ reset về 0 nếu vượt quá 20 hoặc sang ngày mới."
	self.bnt_start.onClick:Set(function()
		local coincount = GameMain:GetMod("_GOW_MAIN"):AddKNBNum()
		local price = savelist["Lottery_Card_Price"]
		if coincount >= price then
			self.list1.touchable = true
			self.list1.grayed = false
			tbWindow:OnShowUpdate()
		else
			self.list1.touchable = false
			self.list1.grayed = true
			tbWindow:OnShowUpdate()
			world:ShowMsgBox("Để bắt đầu, dự trữ kim nguyên bảo không thể thấp hơn "..price, "Thông báo")
		end
	end)
end

function tbWindow:OnShowUpdate()
	self.list1:RemoveChildren()
	savelist["Lottery_Card_Stack"] = savelist["Lottery_Card_Stack"] or 0
	savelist["Lottery_Card_Price"] = savelist["Lottery_Card_Price"] or 100
	self.frame.title = "Stack x "..savelist["Lottery_Card_Stack"]
	for i=1,8 do
		local box = self.list1:AddItemFromPool()
		box.onClick:Set(function()
			tbWindow:OnSetListResult(i)
			if savelist["Lottery_Card_Stack"] < 20 then
				savelist["Lottery_Card_Stack"] = savelist["Lottery_Card_Stack"] + 1
			else
				savelist["Lottery_Card_Stack"] = 0
			end
			GameMain:GetMod("_GOW_MAIN"):AddKNBNum(-savelist["Lottery_Card_Price"])
			savelist["Lottery_Card_Price"] = savelist["Lottery_Card_Stack"]*50 + 100
			self.frame.title = "Stack x "..savelist["Lottery_Card_Stack"] 
			self.bnt_start.tooltips = "Yêu cầu: "..savelist["Lottery_Card_Price"].."KNB\nGiá khởi điểm để bắt đầu lật thẻ là 100KNB\nSau mỗi lượt stack giá sẽ tăng thêm 50KNB\nSau mỗi mốc stack 10-15-20, sẽ xuất hiện thêm các vật phẩm quý hiếm\nStack sẽ reset về 0 nếu vượt quá 20 hoặc sang ngày mới."
		end)
	end	
end

function tbWindow:OnShown()
	tbWindow.isShowing = true
	self.list1.touchable = false
	self.list1.grayed = true
end

function tbWindow:OnUpdate(dt)
end

function tbWindow:OnHide()
	tbWindow.isShowing = false
end

function tbWindow:OnSetListResult(num)
	local num = num
	self.list1:RemoveChildren()
	local lstIndex, lstItems = CARD:GetListItems()
	for i=1,8 do
		local box = self.list1:AddItemFromPool()	
		box_n1 = box:GetChild("n1") 
		box_isdefault = box:GetChild("isdefault") 
		box_anim1 = box:GetChild("anim1") 

		box_n1.visible = false
		box_isdefault.visible = false
		box_anim1.visible = false
		if i == num then
			box_anim1.visible = true
		end

		local list = lstItems[lstIndex[i]]
		if list.Item ~= nil then
			local itemdef = ThingMgr:GetDef(g_emThingType.Item,list.Item)
			box.icon = itemdef.TexPath
			box.tooltips = "\n[align=center]"..itemdef.ThingName.."\n\n"..itemdef.Desc.."[/align]\n"
			if i == num then
				GameMain:GetMod("_GOW_MAIN"):CreateItems_SaveInInventory(list.Item,1)
				MessageMgr:AddMessage(9263,nil,"Game win:\n"..itemdef.ThingName.."(1)", -1,0,0)
				world:ShowMsgBox("Game win:\n"..itemdef.ThingName.."(1)\n\nVật phẩm đã được tự động lưu trữ\n(Kiểm tra tại: chế tạo / ghi chú)", "Thông báo")
			end	
		elseif list.KNB ~= nil then
			box.icon = "ui://ai7vaoe7f035khc" 
			box.tooltips = "\n[align=center]Kim Nguyên Bảo\nSố lượng: "..list.KNB.."[/align]\n"	
			if i == num then
				GameMain:GetMod("_GOW_MAIN"):AddKNBNum(list.KNB)
				MessageMgr:AddMessage(9263,nil,"Game win:\nKNB: +"..list.KNB, -1,0,0)
				world:ShowMsgBox("Game win:\nKNB: +"..list.KNB, "Thông báo")
			end
		else
			box.icon = "ui://ai7vaoe7engikjn" 
		end
	end
end

function CARD:OnInit()
	tbEvent:RegisterEvent(g_emEvent.DayChange, CARD.OnDayChange, "GOW_Lua_Lottery_Card")
end

function CARD:OnSave()
	return savelist
end

function CARD:OnLoad(t)
	savelist = t or {}
end

function CARD:OnStep(dt)
end

function CARD.OnDayChange()
	savelist["Lottery_Card_Stack"] = 0
	MessageMgr:AddMessage(9262,nil,"MiniGame lật thẻ stack đã được reset về 0", -1,0,0)
end

function CARD:GetListItems()
	local lstIndex = {}
	local falg = true
	while falg do
		local nR = WorldLua:RandomInt(1,9)
		local can = true
		if #lstIndex < 1 then
			table.insert(lstIndex,nR)
		elseif #lstIndex >= 1 and #lstIndex < 8 then
			for i=1,#lstIndex do
				if nR == lstIndex[i] then
					can = false
				end
			end
			if can then
				table.insert(lstIndex,nR)
			end
		else
			falg = false
		end
	end

	local lstItems = {}
	local stack = savelist["Lottery_Card_Stack"] or 0
	if stack < 10 then
		lstItems = {
			{Item = CARD:ItemList1(), KNB = nil},
			{Item = CARD:ItemList1(), KNB = nil},
			{Item = CARD:ItemList1(), KNB = nil},
			{Item = nil, KNB = WorldLua:RandomInt(1,100)},
			{Item = nil, KNB = WorldLua:RandomInt(1,100)},
			{Item = nil, KNB = WorldLua:RandomInt(1,100)},
			{Item = nil, KNB = nil},
			{Item = nil, KNB = nil}
		}
	elseif stack < 15 then
		lstItems = {
			{Item = CARD:ItemList1(), KNB = nil},
			{Item = CARD:ItemList1(), KNB = nil},
			{Item = CARD:ItemList2(), KNB = nil},
			{Item = nil, KNB = WorldLua:RandomInt(1,100)},
			{Item = nil, KNB = WorldLua:RandomInt(1,100)},
			{Item = nil, KNB = WorldLua:RandomInt(1,100)},
			{Item = nil, KNB = nil},
			{Item = nil, KNB = nil}
		}
	elseif stack < 20 then
		lstItems = {
			{Item = CARD:ItemList1(), KNB = nil},
			{Item = CARD:ItemList2(), KNB = nil},
			{Item = CARD:ItemList3(), KNB = nil},
			{Item = nil, KNB = WorldLua:RandomInt(1,100)},
			{Item = nil, KNB = WorldLua:RandomInt(1,100)},
			{Item = nil, KNB = WorldLua:RandomInt(1,100)},
			{Item = nil, KNB = nil},
			{Item = nil, KNB = nil}
		}
	else
		lstItems = {
			{Item = CARD:ItemList2(), KNB = nil},
			{Item = CARD:ItemList3(), KNB = nil},
			{Item = CARD:ItemList4(), KNB = nil},
			{Item = nil, KNB = WorldLua:RandomInt(1,100)},
			{Item = nil, KNB = WorldLua:RandomInt(1,100)},
			{Item = nil, KNB = WorldLua:RandomInt(1,100)},
			{Item = nil, KNB = nil},
			{Item = nil, KNB = nil}
		}
	end

	return lstIndex, lstItems	
end

function CARD:ItemList1()
	local drug = "Item_Forge_Dan_Drug_"..WorldLua:RandomInt(1,24)
	local matWeapon = "Item_Forge_Craft_Group_Weapon_"..WorldLua:RandomInt(1,4)
	local matSkin = "Item_Forge_Craft_Group_Skin_"..WorldLua:RandomInt(1,4)
	local matCard = "Item_Forge_Craft_Group_Card_"..WorldLua:RandomInt(1,4)
	local luck = "Item_Forge_Luck"..WorldLua:RandomInt(1,4)

	local list = {drug,matWeapon,matSkin,matCard,luck}
	local nR = WorldLua:RandomInt(1,#list+1)
	return list[nR]
end

function CARD:ItemList2()
	local lst1 = {"PhapBao_"..WorldLua:RandomInt(1,12), "PhamGiai", "MyQuan","PhamChat", "TranVat"}
	local list = {
		"Item_Forge_Stone_"..lst1[WorldLua:RandomInt(1,#lst1+1)],
		"Item_Forge_Mold_BossCard",
		"Item_Forge_Craft_Equip_Flame_Blue_"..WorldLua:RandomInt(1,7),
		"Item_Forge_Craft_Equip_Flame_Purple_"..WorldLua:RandomInt(1,7),
		"Item_Forge_Luck4"
	}
	local nR = WorldLua:RandomInt(1,#list+1)
	return list[nR]
end

function CARD:ItemList3()
	local lst1 = {"Light","Dark","Wind","Thunder","Water","Soul"}
	local list = {
		"Item_Forge_Mold_Weapon_"..lst1[WorldLua:RandomInt(1,#lst1+1)],
		"Item_Forge_Mold_Clothes_"..WorldLua:RandomInt(1,11),
		"Item_Forge_Mold_Trousers_"..WorldLua:RandomInt(1,11),
		"Item_Forge_Craft_Equip_Flame_Blue_"..WorldLua:RandomInt(7,10),
		"Item_Forge_Craft_Equip_Flame_Purple_"..WorldLua:RandomInt(7,10),
	}
	local nR = WorldLua:RandomInt(1,#list+1)
	return list[nR]
end

function CARD:ItemList4()
	local list = {
		"Item_Forge_Stone_PhapBao_ThanThach_"..WorldLua:RandomInt(1,4),
		"Item_Forge_Stone_ThanThach_"..WorldLua:RandomInt(4,7),
		"Item_Forge_Stone_PhapBao_BiBao_"..WorldLua:RandomInt(1,3),
	}
	local nR = WorldLua:RandomInt(1,#list+1)
	return list[nR]
end













