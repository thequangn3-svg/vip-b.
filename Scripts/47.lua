local Windows = GameMain:GetMod("Windows");
local tbWindow = Windows:CreateWindow("GOW_UI_Window_Lottery_Menu")


function tbWindow:OnInit()
	self.window.contentPane =  UIPackage.CreateObject("GOW", "GOW_UI_Window_Lottery_Menu");
	self.window.closeButton = self:GetChild("frame"):GetChild("bnt_close");
	
	self.window:Center();
	local a = self.window.position;
	self.window:SetPosition(a.x-140,57,a.x-140);

	self.frame = self:GetChild("frame")
	self.bnt_1 = self.frame:GetChild("bnt_1")
	self.bnt_2 = self.frame:GetChild("bnt_2")
	self.bnt_3 = self.frame:GetChild("bnt_3")

	self.bnt_1.onClick:Set(function() tbWindow:OnShowWindow("Lottery_BBK") end)
	self.bnt_2.onClick:Set(function() tbWindow:OnShowWindow("Lottery_Card") end)
	self.bnt_3.onClick:Set(function() tbWindow:OnShowWindow("Lottery") end)
end

function tbWindow:OnShowUpdate()	
end

function tbWindow:OnShown()
	tbWindow.isShowing = true
end

function tbWindow:OnUpdate(dt)
end

function tbWindow:OnHide()
	tbWindow.isShowing = false
end	

function tbWindow:OnShowWindow(name)
	local name = name
	if name ~= nil then
		local UI = Windows:CreateWindow("GOW_UI_Window_"..name)
		if UI.isShowing then
			UI:Hide()
		else		
			UI:Show()
		end
	end
end













