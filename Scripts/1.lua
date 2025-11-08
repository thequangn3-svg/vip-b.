local INVENTORY = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Inventory")
local savelist = savelist or {}

function INVENTORY:OnInit()
end

function INVENTORY:OnGetSaveData()
	local building = INVENTORY:GetBuilding()
	if building ~= nil then
		if building.Bag.m_lisItems.Count > 0 then
			local items = building.Bag.m_lisItems
			savelist["ItemCount2"] = {}
			for i=0,items.Count-1 do
				local item = items[i]
				if item.Count > item.def.MaxStack then
					table.insert(savelist["ItemCount2"],{item.ID,item.Count})
				end
			end
		end
		if building.Key == 0 then
			building:SetPostion(1, true, true, false)
		end
	end
	return savelist
end

function INVENTORY:OnLoadData(tbData)
	savelist = tbData or {}
end

function INVENTORY:OnStep(dt)
	local building = self.it
	if building.Key ~= 0 then
		building:SetPostion(0, true, true, false)
	end
	savelist["BuildingID2"] = building.ID
	
	if savelist["ItemCount2"] ~= nil then
		for k,v in pairs(savelist["ItemCount2"]) do
			local item = ThingMgr:FindThingByID(v[1])
			item:ChangeCount(v[2])
		end
		savelist["ItemCount2"] = nil 
	end
end

function INVENTORY:AddItemInBuilding(item)
	local building = INVENTORY:GetBuilding()
	if building ~= nil then
		if item ~= nil and item.FreeCount == item.Count then
			if item.def.MaxStack == 1 then
				building.Bag:AddItem(item)
			else
				for k,v in pairs(building.Bag.m_lisItems) do
					if v.def.Name == item.def.Name and v.def.Rate == item.Rate then
						v:ChangeCount(item.Count+v.Count)
						item:SubCount(item.Count)
					end
				end
				if item.Count > 0 then
					building.Bag:AddItem(item)
				end
			end
		end
	end
end
function INVENTORY:GetBuilding()
	local building = ThingMgr:FindThingByID(savelist["BuildingID2"])
	if building ~= nil then
		return building
	else
		savelist["BuildingID2"] = 0
		return nil
	end
end

function INVENTORY:FindItemInBuilding(name)
	local building = INVENTORY:GetBuilding()
	if building ~= nil then
		local items = building.Bag.m_lisItems
		for k,v in pairs(items) do
			if v == name or v.def.Name == name then
				return v
			end
		end
	end
	return nil
end

function INVENTORY:FindLableInBuilding(lable)
	local building = INVENTORY:GetBuilding()
	local Items = {}
	if building ~= nil and lable ~= nil then
		local items = building.Bag.m_lisItems
		for k,v in pairs(items) do
			if v.def.Item.Lable == g_emItemLable[lable] then
				table.insert(Items,v)
			end
		end
	end
	return Items
end

function INVENTORY:GetItemCountInBuilding(name)
	local building = INVENTORY:GetBuilding()
	local count = 0
	if building ~= nil then
		local items = building.Bag.m_lisItems
		for k,v in pairs(items) do
			if v == name or v.def.Name == name then
				return v.Count
			end
		end
	end
	return count
end

function INVENTORY:SubItemInBuilding(name, count)
	local building = INVENTORY:GetBuilding()
	if building ~= nil then
		local items = building.Bag.m_lisItems
		for k,v in pairs(items) do
			if v == name or v.def.Name == name then
				if v.Count >= count then
					v:SubCount(count)
					return true
				end
			end
		end
	end
	return false
end