local Windows = GameMain:GetMod("Windows");
local tbWindow = Windows:CreateWindow("GOW_UI_Window_Lottery")
local LOTTERY = GameMain:GetMod("GOW_Lua_Lottery")
local tbEvent = GameMain:GetMod("_Event");
local savelist = savelist or {}


function tbWindow:OnInit()
	self.window.contentPane =  UIPackage.CreateObject("GOW", "GOW_UI_Window_Lottery");
	self.window.closeButton = self:GetChild("frame"):GetChild("bnt_close");
	
	self.window:Center();
	local a = self.window.position;
	self.window:SetPosition(a.x+100,170,a.x+100);

	self.lottery = self:GetChild("lottery")
	self.treasure = self:GetChild("treasure")
	self.note = self:GetChild("note")
	self.bnt1 = self:GetChild("bnt1")
	self.bnt2 = self:GetChild("bnt2")

	self.lottery.visible = true
	self.treasure.visible = true
	self.note.visible = false
	self.bnt1.visible = true
	self.bnt2.visible = false

	self.bnt1.onClick:Set(function() 
		self.note.visible = true
		self.bnt1.visible = false
		self.bnt2.visible = true
	end)
	self.bnt2.onClick:Set(function() 
		self.note.visible = false
		self.bnt1.visible = true
		self.bnt2.visible = false
	end)

	
	self.ltt_result = self.lottery:GetChild("t2")
	self.ltt_input1 = self.lottery:GetChild("t4")
	self.ltt_input2 = self.lottery:GetChild("t5")
	self.ltt_bntBuy = self.lottery:GetChild("bnt_buy")

	self.ltt_input1.text = ""
	self.ltt_input2.text = "50"

	self.ltt_bntBuy.tooltips = "Tỷ lệ trả thưởng 1x80"
	self.ltt_bntBuy.onClick:Set(function()
		if tbWindow:CheckLotteryNum() then
			if tbWindow:CheckLotteryPrice() then
				local coincount = GameMain:GetMod("_GOW_MAIN"):AddKNBNum()
				if coincount >= tonumber(self.ltt_input2.text) then
					local lst = {self.ltt_input1.text,tonumber(self.ltt_input2.text)}
					table.insert(savelist["Lottery_NumAndPrice_Today"],lst)
					GameMain:GetMod("_GOW_MAIN"):AddKNBNum(-tonumber(self.ltt_input2.text))
					world:ShowMsgBox("Mua vé số thành công\nDãy số: "..self.ltt_input1.text.."\nĐơn giá: "..self.ltt_input2.text.." KNB", "Thông báo")
					self.ltt_input1.text = ""
					self.ltt_input2.text = "50"					
				else				
					world:ShowMsgBox("Kim nguyên bảo không đủ, không thể hoàn tất mua vé số.\nDãy số đã chọn: "..self.ltt_input1.text.."\nĐơn giá đã chọn: "..self.ltt_input2.text.." KNB\nKNB hiện có: "..coincount.." KNB", "Thông báo")
					self.ltt_input1.text = ""
					self.ltt_input2.text = "50"
				end
			else
				self.ltt_input2.text = "50"
			end
		else
			self.ltt_input1.text = ""
		end
	end)


	self.note_result = self.note:GetChild("t2") 
	self.note_numWin = self.note:GetChild("t4_1")
	self.note_numOld = self.note:GetChild("t5_1")
	self.note_numNew = self.note:GetChild("t6_1")	

	
	self.trs_list = self.treasure:GetChild("list1")
end

function tbWindow:OnShowUpdate()
	self.trs_list:RemoveChildren()
	for i=1,4 do
		local box = self.trs_list:AddItemFromPool()
		local tNum = box:GetChild("t1")
		local bnt_buy = box:GetChild("bnt_buy")
		local bnt_open = box:GetChild("bnt_open")

		if savelist["Lottery_Treasure_Card_"..i] == nil then
			savelist["Lottery_Treasure_Card_"..i] = 0
		end

		box.title = tostring(i*100)

		tNum.text = "x"..savelist["Lottery_Treasure_Card_"..i]

		bnt_buy.onClick:Set(function()
			local coincount = GameMain:GetMod("_GOW_MAIN"):AddKNBNum()
			if coincount >= tonumber(box.title) then
				GameMain:GetMod("_GOW_MAIN"):AddKNBNum(-tonumber(box.title))
				savelist["Lottery_Treasure_Card_"..i] = savelist["Lottery_Treasure_Card_"..i] + 1
				world:ShowMsgBox("Thành công mua hộp báu\nSố hộp báu: +1\nTổng số hộp báu: "..savelist["Lottery_Treasure_Card_"..i], "Thông báo")
				tbWindow:OnShowUpdate()
			else
				world:ShowMsgBox("Kim nguyên bảo không đủ, không thể hoàn thành giao dịch.", "Thông báo")
			end
		end)

		bnt_open.onClick:Set(function()
			if savelist["Lottery_Treasure_Card_"..i] > 0 then
				savelist["Lottery_Treasure_Card_"..i] = savelist["Lottery_Treasure_Card_"..i] - 1
				LOTTERY:OpenTreasure(i)
				tbWindow:OnShowUpdate()
			else
				world:ShowMsgBox("Kỳ bảo các không cung cấp dịch vụ thử trừu bảo, vậy nên trước mời mua lấy một vài hộp báu. Không sợ hết hàng, chỉ sợ hết tiền.", "Thông báo")
			end
		end)
	end
end

function tbWindow:OnShown()
	tbWindow.isShowing = true
	self.lottery.visible = true
	self.treasure.visible = true
	self.note.visible = false
	self.bnt1.visible = true
	self.bnt2.visible = false
end

function tbWindow:OnUpdate(dt)
	if savelist["Lottery_Result"] ~= nil then
		self.ltt_result.text = savelist["Lottery_Result"]
		self.note_result.text = savelist["Lottery_Result"]
	end
	if savelist["Lottery_Result"] == nil then
		LOTTERY.OnDayChange()
	end
	tbWindow:OnShowLotteryInNote()
end

function tbWindow:OnHide()
	tbWindow.isShowing = false
	self.ltt_input1.text = ""
	self.ltt_input2.text = "50"
end

function tbWindow:CheckLotteryNum()
	local inputVal = self.ltt_input1.text
	if string.len(inputVal) == 3 and tonumber(inputVal) then
		return true
	else
		world:ShowMsgBox("Dãy số không hợp lệ\nDãy số vé số phải là một dãy số có 3 chữ số liên tiếp", "Thông báo")
		return false
	end
end	

function tbWindow:CheckLotteryPrice()
	local inputVal = self.ltt_input2.text
	if string.len(inputVal) >= 1 and tonumber(inputVal) and tonumber(inputVal) > 0 then
		return true
	else
		world:ShowMsgBox("Đơn giá không hợp lệ\nVé số cần có một đơn giá lớn hơn 0, là dãy chữ số liên tiếp.", "Thông báo")
		return false
	end
end

function tbWindow:OnShowLotteryInNote()
	local t1 = ""
	local t2 = ""
	local t3 = ""

	if #savelist["Lottery_NumAndPrice_Win"] > 0 then
		for k,v in pairs(savelist["Lottery_NumAndPrice_Win"]) do
			t1 = t1..""..v.."\n"
		end
		self.note_numWin.text = t1
	else
		self.note_numWin.text = "No"
	end

	if #savelist["Lottery_NumAndPrice_Yesterday"] > 0 then
		for x,y in pairs(savelist["Lottery_NumAndPrice_Yesterday"]) do
			t2 = t2..""..y[1].."\n"
		end
		self.note_numOld.text = t2
	else
		self.note_numOld.text = "No"
	end

	if #savelist["Lottery_NumAndPrice_Today"] > 0 then
		for m,n in pairs(savelist["Lottery_NumAndPrice_Today"]) do
			t3 = t3..""..n[1].."\n"
		end
		self.note_numNew.text = t3
	else
		self.note_numNew.text = "No"
	end
end



function LOTTERY:OnInit()
	tbEvent:RegisterEvent(g_emEvent.DayChange, LOTTERY.OnDayChange, "GOW_Lua_Lottery")
	savelist["Lottery_Result"] = savelist["Lottery_Result"] or nil 								
	savelist["Lottery_NumAndPrice_Win"] = savelist["Lottery_NumAndPrice_Win"] or {} 		
	savelist["Lottery_NumAndPrice_Today"] = savelist["Lottery_NumAndPrice_Today"] or {} 		
	savelist["Lottery_NumAndPrice_Yesterday"] = savelist["Lottery_NumAndPrice_Yesterday"] or {} 
end

function LOTTERY:OnSave()
	return savelist
end

function LOTTERY:OnLoad(t)
	savelist = t or {}
end

function LOTTERY:OnStep(dt)
end

function LOTTERY.OnDayChange()
	savelist["Lottery_Result"] = tostring(WorldLua:RandomInt(100000000,999999999))
	savelist["Lottery_NumAndPrice_Yesterday"] = {}
	savelist["Lottery_NumAndPrice_Today"] = savelist["Lottery_NumAndPrice_Today"] or {}
	savelist["Lottery_NumAndPrice_Yesterday"] = savelist["Lottery_NumAndPrice_Today"]
	savelist["Lottery_NumAndPrice_Today"] = {}
	savelist["Lottery_NumAndPrice_Win"] = {}

	local isResult = savelist["Lottery_Result"]
	local list = savelist["Lottery_NumAndPrice_Yesterday"]
	if #list <=0 then
		MessageMgr:AddMessage(9263,nil,"Vietlott đã có kết quả quay số", -1,0,0)
		return nil
	end

	local count = 0
	for k,v in pairs(list) do
		if string.find(isResult,v[1]) then
			table.insert(savelist["Lottery_NumAndPrice_Win"],v[1])
			GameMain:GetMod("_GOW_MAIN"):AddKNBNum(v[2]*80)
			count = count + (v[2]*80)
		end
	end

	if #savelist["Lottery_NumAndPrice_Win"] <= 0 then
		world:ShowMsgBox("Xổ số Vietlott đã có kết quả quay số.\nChúng tôi rất hân hạnh thông báo vé số mà đạo hữu đã mua toàn bộ đều xịt.", "Xổ số Vietlott")
	else
		local x1 = #list
		local x2 = #savelist["Lottery_NumAndPrice_Win"]
		world:ShowMsgBox("Xổ số Vietlott đã có kết quả quay số.\nChúng tôi rất tiếc phải thông báo rằng trong "..x1.." vé số đạo hữu đã mua chỉ có "..x2.." vé số trúng giải.\nTrả thưởng: "..count.." KNB", "Xổ số Vietlott")
	end
end

function LOTTERY:Lottery_WinAndLose()
	local isResult = savelist["Lottery_Result"]
	local list = savelist["Lottery_NumAndPrice_Yesterday"]
	if #list <=0 or isResult == nil then
		return nil
	end

	savelist["Lottery_NumAndPrice_Win"] = {}
	for k,v in pairs(list) do
		if string.find(isResult,v[1]) then
			table.insert(savelist["Lottery_NumAndPrice_Win"],v[1])
			GameMain:GetMod("_GOW_MAIN"):AddKNBNum(v[2])
		end
	end
	world:ShowMsgBox("Đơn giá không hợp lệ\nVé số cần có một đơn giá lớn hơn 0, là dãy chữ số liên tiếp.", "Thông báo")
end

function LOTTERY:OpenTreasure(num)
	local num = num
	local list = {}
	local rate1 = 0
	local rate2 = 50 - rate1
	local KNB = WorldLua:RandomInt(1,num*50)
	local val = WorldLua:RandomInt(1,100)

	if num == 1 then
		list = LOTTERY:GetListItem1()
		rate1 = 8
	elseif num == 2 then
		list = LOTTERY:GetListItem2()
		rate1 = 6
	elseif num == 3 then
		list = LOTTERY:GetListItem3()
		rate1 = 4
	elseif num == 4 then
		list = LOTTERY:GetListItem4()
		rate1 = 2
	end

	if val <= rate1 then
		local nR = WorldLua:RandomInt(1,#list+1)
		local name = nil
		for k,v in pairs(list) do
			if nR == k then
				GameMain:GetMod("_GOW_MAIN"):CreateItems_SaveInInventory(v,1)
				name = v
			end
		end
		local item = ThingMgr:GetDef(g_emThingType.Item, name)
		world:ShowMsgBox("vậy mà trừu ra bảo, thật tốt số mệnh à!\nThu được vật phẩm:\n"..item.ThingName.."\nVật phẩm đã được tự động lưu trữ\n(Kiểm tra tại: chế tạo / ghi chú)", "Thông báo")
	elseif val <= (rate1 + rate2) then
		GameMain:GetMod("_GOW_MAIN"):AddKNBNum(KNB)
		world:ShowMsgBox("Vậy mà trừu không tới bảo, thu chút kim nguyên bảo thôi cũng gọi là vớt vát, bù thêm chút tiền là lại được đập hộp rồi.\nMở được "..KNB.." kim nguyên bảo", "Thông báo")
	else
		world:ShowMsgBox("Mở ra vậy mà toàn bụi phấn cùng tàn tạ loạn vật, đúng là số cức chó mà.", "Thông báo")
	end
end

function LOTTERY:GetListItem4()
	local list = {
		"Item_Forge_Stone_PhapBao_ThanThach_1",
		"Item_Forge_Stone_PhapBao_ThanThach_2",
		"Item_Forge_Stone_PhapBao_ThanThach_3",
		"Item_Forge_Stone_ThanThach_4",
		"Item_Forge_Stone_ThanThach_5",
		"Item_Forge_Stone_ThanThach_6",
		"Item_Forge_Stone_PhapBao_BiBao_1",
		"Item_Forge_Stone_PhapBao_BiBao_2"
	}

	return list
end

function LOTTERY:GetListItem3()
	local list = {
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
		"Item_Forge_Craft_Equip_Flame_Blue_7",
		"Item_Forge_Craft_Equip_Flame_Blue_8",
		"Item_Forge_Craft_Equip_Flame_Blue_9",
		"Item_Forge_Craft_Equip_Flame_Purple_7",
		"Item_Forge_Craft_Equip_Flame_Purple_8",
		"Item_Forge_Craft_Equip_Flame_Purple_9",
		"Item_Forge_Luck3",
		"Item_Forge_Luck4"
	}

	return list
end

function LOTTERY:GetListItem2()
	local list = {
		"Item_Forge_Craft_Group_Weapon_1",
		"Item_Forge_Craft_Group_Weapon_2",
		"Item_Forge_Craft_Group_Weapon_3",
		"Item_Forge_Craft_Group_Skin_1",
		"Item_Forge_Craft_Group_Skin_2",
		"Item_Forge_Craft_Group_Skin_3",
		"Item_Forge_Craft_Group_Card_1",
		"Item_Forge_Craft_Group_Card_2",
		"Item_Forge_Craft_Group_Card_3",
		"Item_Forge_Craft_Equip_Flame_Blue_1",
		"Item_Forge_Craft_Equip_Flame_Blue_2",
		"Item_Forge_Craft_Equip_Flame_Blue_3",
		"Item_Forge_Craft_Equip_Flame_Blue_4",
		"Item_Forge_Craft_Equip_Flame_Blue_5",
		"Item_Forge_Craft_Equip_Flame_Blue_6",
		"Item_Forge_Craft_Equip_Flame_Purple_1",
		"Item_Forge_Craft_Equip_Flame_Purple_2",
		"Item_Forge_Craft_Equip_Flame_Purple_3",
		"Item_Forge_Craft_Equip_Flame_Purple_4",
		"Item_Forge_Craft_Equip_Flame_Purple_5",
		"Item_Forge_Craft_Equip_Flame_Purple_6",
		"Item_Forge_Mold_BossCard",
		"Item_Forge_Luck2"
	}

	return list
end

function LOTTERY:GetListItem1()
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
		"Item_Forge_Dan_Drug_23",		
		"Item_Forge_Luck1"
	}

	return list
end














