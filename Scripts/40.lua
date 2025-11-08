local tbThing = GameMain:GetMod("ThingHelper"):GetThing("Lua_Items_KNB");
local savelist = savelist or {}
local costlist = {
	GOW_Item_KNB_1 = 0.1,
	GOW_Item_KNB_2 = 0.5,
	GOW_Item_KNB_3 = 1,
	GOW_Item_KNB_4 = 5,
	GOW_Item_KNB_5 = 10,
	GOW_Item_KNB_6 = 20,
	GOW_Item_KNB_7 = 50,
	GOW_Item_KNB_8 = 100}


function tbThing:OnInit()
end


function tbThing:OnGetSaveData()
	return savelist
end


function tbThing:OnLoadData(tbData)
	savelist = tbData or {}
end

function tbThing:OnStep(dt)
	local item = self.it
	savelist[item.ID.."time"] = savelist[item.ID.."time"] or 0
	savelist[item.ID.."time"] = savelist[item.ID.."time"]+dt
	if savelist[item.ID.."time"] >= 10 then
		savelist[item.ID.."time"] = 0
		if item.Count == item.FreeCount then
			local cost = costlist[item.def.Name]
			local count = item.Count
			item:SubCount(item.Count)
			if world:GetFlag(item,9260) >= 1 then
				GameMain:GetMod("_GOW_MAIN"):AddKNBNum(cost*count)
			end
			savelist[item.ID.."time"] = nil
		end
	end
end
























