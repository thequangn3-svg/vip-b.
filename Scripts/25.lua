local Windows = GameMain:GetMod("Windows");
local tbWindow = Windows:CreateWindow("GOW_UI_Window_Main")


function tbWindow:OnInit()
	self.window.contentPane =  UIPackage.CreateObject("GOW", "GOW_UI_Window_Main");
	
	self.window:Center();
	local a = self.window.position;
	self.window:SetPosition(250,10,250)

	self.progressExp = self:GetChild("frame"):GetChild("progressExp")
	self.bnt_menu = self:GetChild("bnt_menu")
	self.list_menu = self:GetChild("list_menu")

	self.bnt_drag = self:GetChild("bnt_drag")
	self.bnt_drop = self:GetChild("bnt_drop")

	self.bnt_quest = self:GetChild("list_menu"):GetChild("bnt_Quest")
	self.bnt_forge = self:GetChild("list_menu"):GetChild("bnt_Forge")
	self.bnt_shop = self:GetChild("list_menu"):GetChild("bnt_Shop")
	self.bnt_boss = self:GetChild("list_menu"):GetChild("bnt_Boss")
	self.bnt_Lottery = self:GetChild("list_menu"):GetChild("bnt_Lottery")
	self.bnt_storage = self:GetChild("list_menu"):GetChild("bnt_Storage")

	tbWindow:SetKNBDesc()

	self.bnt_menu.onClick:Set(function()
		if self.list_menu.visible == true then
			self.list_menu.visible = false
		elseif self.list_menu.visible == false then
			self.list_menu.visible = true
		end
	end)

	self.bnt_drag.onClick:Set(function() GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Storage"):DragItems() end)
	self.bnt_drop.onClick:Set(function() world:EnterUILuaMode("GOW_UI_SetPos") end)

	self.bnt_quest.onClick:Set(function() tbWindow:OnShowWindow("Quest") end)
	self.bnt_forge.onClick:Set(function() tbWindow:OnShowWindow("Forge_Menu") end)
	self.bnt_shop.onClick:Set(function() tbWindow:OnShowWindow("Shop") end)
	self.bnt_boss.onClick:Set(function() tbWindow:OnShowWindow("Boss") end)
	self.bnt_Lottery.onClick:Set(function() tbWindow:OnShowWindow("Lottery_Menu") end)
	self.bnt_storage.onClick:Set(function() tbWindow:OnShowWindow("Storage") end)
end

function tbWindow:OnShowUpdate()	
end

function tbWindow:OnShown()
	tbWindow.isShowing = true
end

function tbWindow:OnUpdate(dt)
	tbWindow:SetKNBDesc()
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

function tbWindow:SetKNBDesc()	
	local cost = GameMain:GetMod("_GOW_MAIN"):AddKNBNum()
	if cost < 100000 then
		cost = math.floor(cost)
	elseif cost < 1000000 then
		cost = string.format("%.2f",cost/1000).." K"
	elseif cost < 1000000000 then
		cost = string.format("%.2f",cost/1000000).." M"
	else
		cost = string.format("%.2f",cost/1000000000).." B"
	end
	local value,desc = GameMain:GetMod("_GOW_MAIN"):OnGetRankLevelDesc()
	self:GetChild("rank").title = ""..GameMain:GetMod("_GOW_MAIN"):AddRankLevelNum()
	self:GetChild("rank").tooltips = desc
	self:GetChild("frame").title = cost
	self.progressExp.value = value
end













