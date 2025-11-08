local Windows = GameMain:GetMod("Windows");
local tbWindow = Windows:CreateWindow("GOW_UI_Window_Lottery_BBK")
local falg_selected, falg_betPrice = nil, nil 


function tbWindow:OnInit()
	self.window.contentPane =  UIPackage.CreateObject("GOW", "GOW_UI_Window_Lottery_BBK");
	self.window.closeButton = self:GetChild("frame"):GetChild("bnt_close");
	
	self.window:Center();
	local a = self.window.position;
	self.window:SetPosition(a.x+100,170,a.x+100);

	self.frame = self:GetChild("frame")
	self.label_Select = self:GetChild("label_Select") 
	self.label_BetPrice = self:GetChild("label_BetPrice") 
	self.label_win = self:GetChild("label_win")
	self.label_lose = self:GetChild("label_lose")
	self.bnt_start = self:GetChild("bnt1") 

	self.anim1 = self.frame:GetChild("anim1") 
	self.anim2 = self.frame:GetChild("anim2") 

	self.InputT = self.label_BetPrice:GetChild("InputT") 
	self.bnt_ok = self.label_BetPrice:GetChild("bnt_ok") 

	self.bnt0 = self.label_Select:GetChild("bnt2") 
	self.bnt1 = self.label_Select:GetChild("bnt1") 
	self.bnt2 = self.label_Select:GetChild("bnt3") 

	self.frame.title = "" 
	self.InputT.text = "Mời nhập giá cược"

	self.label_win.visible = false
	self.label_lose.visible = false

	self.label_BetPrice.visible = false

	self.anim1.playing = true
	self.anim2.playing = true

	self.bnt0.onClick:Set(function()
		self.anim2.playing = false
		self.anim2.frame = 0
		falg_selected = 0
		tbWindow:_Set1()
	end)
	self.bnt1.onClick:Set(function()
		self.anim2.playing = false
		self.anim2.frame = 1
		falg_selected = 1
		tbWindow:_Set1()
	end)
	self.bnt2.onClick:Set(function()
		self.anim2.playing = false
		self.anim2.frame = 2
		falg_selected = 2
		tbWindow:_Set1()
	end)

	self.bnt_ok.onClick:Set(function() tbWindow:OnGetInputBetPrice() end)

	self.bnt_start.onClick:Set(function()
		if falg_selected ~= nil and falg_betPrice ~= nil then
			if tbWindow:OnCheckBetPrice() then
				self.label_win.visible = false
				self.label_lose.visible = false
				tbWindow:OnGetResult()
			else
				self.label_win.visible = false
				self.label_lose.visible = false
				self.label_BetPrice.visible = true
				world:ShowMsgBox("Giá cược vượt quá số Kim nguyên bảo hiện có", "Thông báo")
			end
		else
			self.label_win.visible = false
			self.label_lose.visible = false
			world:ShowMsgBox("Trước hãy chọn lấy một phương thức Búa_Bao_Kéo, sau đó nhập và xác nhận giá cược.", "Thông báo")
		end
	end)
end

function tbWindow:OnShowUpdate()
end

function tbWindow:OnShown()
	tbWindow.isShowing = true
	self.anim1.playing = true
	self.anim2.playing = true
	self.frame.title = ""
	self.InputT.text = "Mời nhập giá cược"
	self.label_BetPrice.visible = false
	self.label_win.visible = false
	self.label_lose.visible = false
	falg_selected = nil
	falg_betPrice = nil
end

function tbWindow:OnUpdate(dt)
end

function tbWindow:OnHide()
	tbWindow.isShowing = false
	self.anim1.playing = false
	self.anim2.playing = false
end

function tbWindow:_Set1()
	self.frame.title = ""
	self.InputT.text = "Mời nhập giá cược"
	self.anim1.playing = true
	self.label_win.visible = false
	self.label_lose.visible = false
	self.label_BetPrice.visible = true
	falg_betPrice = nil
end

function tbWindow:OnGetInputBetPrice()
	local coincount = GameMain:GetMod("_GOW_MAIN"):AddKNBNum()
	local inputVal = self.InputT.text
	if string.len(inputVal) > 0 and tonumber(inputVal) and tonumber(inputVal) > 0 then
		if coincount >= tonumber(inputVal) then
			falg_betPrice = tonumber(inputVal)
			self.frame.title = inputVal
		else
			world:ShowMsgBox("Giá cược vượt quá số Kim nguyên bảo hiện có", "Thông báo")
		end
	else
		world:ShowMsgBox("Giá cược không hợp lệ\nGiá cược phải lớn hơn 0, là dãy chữ số liên tiếp.", "Thông báo")
	end
end

function tbWindow:OnCheckBetPrice()
	local coincount = GameMain:GetMod("_GOW_MAIN"):AddKNBNum()
	if falg_betPrice ~= nil and falg_betPrice <= coincount then
		return true
	else
		return false
	end
end

function tbWindow:OnGetResult()
	self.InputT.text = "Mời nhập giá cược"
	self.label_BetPrice.visible = true
	local result = tbWindow:OnSetResult()
	if result then
		self.label_win.visible = true
		GameMain:GetMod("_GOW_MAIN"):AddKNBNum(falg_betPrice)
		MessageMgr:AddMessage(9263,nil,"You win:\nKNB: +"..falg_betPrice, -1,0,0)
		world:ShowMsgBox("You win:\nKNB: +"..falg_betPrice, "Thông báo")
	elseif result == false then
		self.label_lose.visible = true
		GameMain:GetMod("_GOW_MAIN"):AddKNBNum(-falg_betPrice)
		MessageMgr:AddMessage(9263,nil,"You lose:\nKNB: -"..falg_betPrice, -1,0,0)
		world:ShowMsgBox("You lose:\nKNB: -"..falg_betPrice, "Thông báo")
	else
		world:ShowMsgBox("Huề nhau rồi, chơi lại nào!!!", "Thông báo")
	end
end

function tbWindow:OnSetResult()
	local nR = WorldLua:RandomInt(1,4)
	if nR < 2 then
		self.anim1.playing = false
		self.anim1.frame = 0
		if falg_selected == 0 then
			return nil
		elseif falg_selected == 1 then
			return false
		elseif falg_selected == 2 then
			return true
		end
	elseif nR < 3 then
		self.anim1.playing = false
		self.anim1.frame = 1
		if falg_selected == 0 then
			return true
		elseif falg_selected == 1 then
			return nil
		elseif falg_selected == 2 then
			return false
		end
	else
		self.anim1.playing = false
		self.anim1.frame = 2
		if falg_selected == 0 then
			return false
		elseif falg_selected == 1 then
			return true
		elseif falg_selected == 2 then
			return nil
		end
	end
end













