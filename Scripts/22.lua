local Windows = GameMain:GetMod("Windows");
local tbWindow = Windows:CreateWindow("GOW_UI_Window_Forge_Menu")


function tbWindow:OnInit()
	self.window.contentPane =  UIPackage.CreateObject("GOW", "GOW_UI_Window_Forge_Menu");
	self.window.closeButton = self:GetChild("frame"):GetChild("bnt_close");
	
	self.window:Center();
	local a = self.window.position;
	self.window:SetPosition(a.x-140,57,a.x-140);

	self.frame = self:GetChild("frame")
	self.bnt_cuonghoa = self.frame:GetChild("bnt1")
	self.bnt_chetao = self.frame:GetChild("bnt2")
	self.bnt_luyendan = self.frame:GetChild("bnt3")
	self.bnt_ghichu = self.frame:GetChild("bnt4")

	self.bnt_cuonghoa.onClick:Set(function() tbWindow:OnShowWindow("Forge_Equip") end)
	self.bnt_chetao.onClick:Set(function() tbWindow:OnShowWindow("Forge_Craft") end)
	self.bnt_luyendan.onClick:Set(function() tbWindow:OnShowWindow("Forge_Dan") end)
	self.bnt_ghichu.onClick:Set(function() tbWindow:OnShowWindow("Forge_Note") end)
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













