local Windows = GameMain:GetMod("Windows");
local tbWindow = Windows:CreateWindow("GOW_UI_Window_Forge_Note")


function tbWindow:OnInit()
	self.window.contentPane =  UIPackage.CreateObject("GOW", "GOW_UI_Window_Forge_Note");
	self.window.closeButton = self:GetChild("frame"):GetChild("bnt_close");
	
	self.window:Center();
	local a = self.window.position;
	self.window:SetPosition(a.x+100,170,a.x+100);

	self.list = self:GetChild("list1")
end

function tbWindow:OnShowUpdate()
	self.list:RemoveChildren()
	local building = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory"):GetBuilding()
	if building ~= nil then
		if building.Bag.m_lisItems.Count > 0 then
			local items = building.Bag.m_lisItems
			for k,v in pairs(items) do
				local box = self.list:AddItemFromPool()
				box.icon = tbWindow:GetTexPath(v)
				box.title = v.Count
				box.tooltips = "\n[align=center]"..v:GetName().."\nsố lượng: "..v.Count.."\n\n"..v:GetDesc().."[/align]\n"
			end
		end
	end	
end

function tbWindow:OnShown()
	tbWindow.isShowing = true
end

function tbWindow:OnUpdate(dt)
end

function tbWindow:OnHide()
	tbWindow.isShowing = false
end

function tbWindow:GetTexPath(item)
	local TexPath = item.def.TexPath
	if item.Fabao and item.Fabao.OitemDef then
		 TexPath = item.Fabao.OitemDef.TexPath
	end
	return TexPath
end













