local DECLARE = GameMain:GetMod("GOW_Lua_Quest_Declare")
local tbEvent = GameMain:GetMod("_Event");
local savelist = savelist or {}


function DECLARE:OnSave()
	local save = savelist
	return save
end


function DECLARE:OnLoad(t)
	savelist = t or {}
end

function DECLARE:OnInit()
end

function DECLARE:OnEnter()	
end
 
function DECLARE:OnStep(dt)
end 

function DECLARE:CheckQuest(story,npc)
	if story then
		local IsOk = GameMain:GetMod("GOW_Lua_Quest"):GetQuestTable(story.Place)
		if IsOk then
			if WorldLua:CheckRate(0.5) then
				local list = {"GOW_Story_Quest1","GOW_Story_Quest2","GOW_Story_Quest3","GOW_Story_Quest4","GOW_Story_Quest5","GOW_Story_Quest6","GOW_Story_Quest7","GOW_Story_Quest8","GOW_Story_Quest9","GOW_Story_Quest10","GOW_Story_Quest11","GOW_WorldMap_Place"}
				local random = WorldLua:RandomInt(1,#list+1)
				for i=1,#list do
					if i == random then
						me:TriggerStory(list[i])
						if list[i] == "GOW_WorldMap_Place" then
							world:ShowMsgBox( Name.." xúc động một thượng cổ truyền tống trận, bị cưỡng ép truyền tống. Mở mắt ra không ngờ bản thân đang đứng đệ nhất thập đại tuyệt địa - Thái sơ bí cảnh.", "Thượng cổ truyền tống trận" )						
						end					
					end
				end
			end
		else
			world:ShowMsgBox( "Nhiệm vụ tuyên bố thời gian quá lâu, nhiệm vụ đã mất hiệu lực.", "Nhiệm vụ thất bại" )
		end
	end
end

function DECLARE:GOW_Story_Quest1()
	local npc = me.npcObj
	local Name = npc:GetName()
	if WorldLua:CheckRate(0.5) then
		if DECLARE:DropItems(DECLARE:ItemList2()) then
			world:ShowMsgBox(Name.." bằng áp đảo cảnh giới cưỡng ép soát đồ trên người kẻ đó, vậy mà tuôn ra không ít thứ tốt.","Thông báo")
		else
			world:ShowMsgBox(Name.." bằng áp đảo cảnh giới cưỡng ép soát đồ trên người kẻ đó, vậy mà tìm không ra thứ gì có thể xài được.","Thông báo")
		end
	else
		DECLARE:GetDamage(me,6)
		DECLARE:GetEnmey(npc)
		world:ShowMsgBox(Name.." không ngờ gặp phải giả trư ăn thịt hổ, bị đánh cho trọng thương phải chạy trốn. Kẻ đó còn lên tiếng đe đọa kéo người đến trả thù.","Thông báo")
	end
end

function DECLARE:GOW_Story_Quest2()
	local npc = me.npcObj
	local Name = npc:GetName()
	if WorldLua:CheckRate(0.5) then
		world:SetRandomSeed();
		xlua.private_accessible(CS.XiaWorld.NpcRandomMechine);
		local fnpc = CS.XiaWorld.NpcRandomMechine.RandomNpc("Human");
		NpcMgr:AddNpc(fnpc,Map:RandomBronGrid(), Map, CS.XiaWorld.Fight.g_emFightCamp.Player);
		fnpc:ChangeRank(CS.XiaWorld.g_emNpcRank.Worker);
		fnpc.PropertyMgr:AddFeature("GOW_888");
		fnpc:AddTitle("【Hỗn độn chi thể】",0,CS.XiaWorld.g_emNpcTitleType.Normal,4)
		world:ShowMsgBox(fnpc:GetName().." tựa như gặp thần tiên hết mực thành kính xin gia nhập bản phái. Xét thấy cũng có tư chất, "..Name.." liền đồng ý.","Thông báo")
		npc:LeaveMapExplore();
	else
		world:ShowMsgBox(Name.." sau một hồi kết trò chuyện liền xin cáo từ rời đi.","Thông báo")
	end
end

function DECLARE:GOW_Story_Quest3()
	local npc = me.npcObj
	local Name = npc:GetName()
	if WorldLua:CheckRate(0.5) then
		local nR = WorldLua:RandomInt(1,5)
		local drug = "Item_Forge_Dan_Drug_"..WorldLua:RandomInt(1,24)
		local tname = ThingMgr:GetDef(g_emThingType.Item,drug)
		GameMain:GetMod("_GOW_MAIN"):CreateItems_SaveInInventory(drug,nR)
		MessageMgr:AddMessage(9266,nil,"Thu được vật phẩm:\n"..tname.ThingName.." ("..nR..")\nVật phẩm đã được tự động lưu trữ\n(Kiểm tra tại; chế tạo / ghi chú)", -1,0,0)
		world:ShowMsgBox(Name.." lặng lẽ ẩn thân trộm dược, thành công trộm được một chút dược vật.","Thông báo")
	else
		DECLARE:GetDamage(me,6)
		world:ShowMsgBox(Name.." còn chưa kịp nhổ lấy một gốc dược thảo, liền bị phát hiện đuổi giết, thân mang trọng thương mà về.","Thông báo")
	end
end

function DECLARE:GOW_WorldMap_Place(num)
	local npc = me.npcObj
	local Name = npc:GetName()
	local num = num
	if num == 1 then
		if WorldLua:CheckRate(0.5) then
			if DECLARE:DropItems(DECLARE:ItemList2()) then
				world:ShowMsgBox(Name.." cẩn thận dò xét, may mắn thu hoạch được không ít đồ tốt.","Thông báo")
			else
				world:ShowMsgBox(Name.." cảm thấy nơi nơi cấm chế cường đại mà kinh sợ, không dám do dự liền rời đi.","Thông báo")
			end
		else
			DECLARE:GetDamage(me,8)
			world:ShowMsgBox(Name.." xúc phạm phải cấm chế công kích, thụ thương mà rời đi.","Thông báo")
		end
	elseif num == 2 then
		local cg = npc.PropertyMgr.Practice.LogicStage
		if cg < 9 then
			if WorldLua:CheckRate(0.5) then
				if DECLARE:DropItems(DECLARE:ItemList1()) then
					world:ShowMsgBox(Name.." cẩn thận dò xét, may mắn thu hoạch được không ít đồ tốt.","Thông báo")
				else
					world:ShowMsgBox(Name.." cảm thấy nơi nơi cấm chế cường đại mà kinh sợ, không dám do dự liền rời đi.","Thông báo")
				end
			else
				npc:DestroySelf()
				wworld:ShowMsgBox("Thân hãm tuyệt cảnh sát trận, "..Name.." hao mòn cùng cực, cực độ tuyệt vọng, bởi cảnh giới quá thấp mà buông tha lấy chống cự để cho ngàn vạn kiếm khí oanh thân hóa phấn mà vẫn lạc.","Thông báo")
			end
		else
			if WorldLua:CheckRate(0.5) then
				if DECLARE:DropItems(DECLARE:ItemList1()) then
					world:ShowMsgBox(Name.." cẩn thận dò xét, may mắn thu hoạch được không ít đồ tốt.","Thông báo")
				else
					world:ShowMsgBox(Name.." cảm thấy nơi nơi cấm chế cường đại mà kinh sợ, không dám do dự liền rời đi.","Thông báo")
				end
			else
				DECLARE:GetDamage(me,8)
				me:AddDamageRandomPart(5,"Fabao_CutOff",1);
				wworld:ShowMsgBox("Thân hãm tuyệt cảnh sát trận, "..Name.." dựa vào cảnh giới cao thâm mà thoát kiếp, nhưng không tránh khỏi thụ thương nghiêm trọng.","Thông báo")
			end
		end
	end
end

function DECLARE:GetEnmey(npc)
	local npc = npc
	local Name = npc:GetName()
	npc:LeaveMapExplore();
	npc:LeaveFlying();
	world:ShowMsgBox(Name.." bị kẻ thù đuổi tới môn phái.\nKẻ thù sắp tập kích.","Thông báo")
	DECLARE:SetEnemy()
end

function DECLARE:SetEnemy()
	local goldling = 200000
	local enemy = CS.XiaWorld.NpcRandomMechine.RandomNpc("Human");
	enemy.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoNum",WorldLua:RandomInt(1,7));
	NpcMgr:AddNpc(enemy,Map:RandomBronGrid(),Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy);
	ThingMgr:EquptNpc(enemy,12,CS.XiaWorld.g_emNpcRichLable.Richest,false,false, 4 , goldling );
	enemy:AddTitle("【Kẻ báo thù】",0,CS.XiaWorld.g_emNpcTitleType.Normal,4)
	enemy.PropertyMgr.Practice.GodCount = 1
	enemy.PropertyMgr.Practice:MakeGold(goldling * 0.1)
	enemy.PropertyMgr:AddModifier("Gong_Thunder3")
	enemy.PropertyMgr:AddModifier("Modifier_SpNpc_BaseFightPropertie")
	enemy:AddLing(99999999);
	enemy.FightBody.AutoNext = true;
	enemy.FightBody.IsAttacker = true;
	enemy.FightBody.AttackWait = 50;
	enemy.FightBody.AttackTime = 10000;
	enemy.TargetMode = 2;
	enemy.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker;
end

function DECLARE:GetDamage(me,num)
	local me = me	
	local i = WorldLua:RandomInt(1,num)
	while (i>0) do
		me:AddDamgeFromCache(story.DamageCache,4)
		i = i-1
	end
	me:AddDamage("BloodFeed","TheWholeBody", 4)
end

function DECLARE:DropItems(list)
	local list = list
	local lst = {}
	for k,v in pairs(list) do
		local tname = ThingMgr:GetDef(g_emThingType.Item,v[2])
		if WorldLua:CheckRate(v[1]) and tname then
			local count = 0
			if v[3] <= 0 then
				count = math.abs(v[3])
			else
				count = v[3]
			end
			table.insert(lst,{tname.ThingName,count})
			GameMain:GetMod("_GOW_MAIN"):CreateItems_SaveInInventory(v[2],count)
		end
	end
	if #lst > 0 then
		local desc = "Thu được vật phẩm:"
		for k,v in pairs(lst) do
			desc = desc.."\n"..v[1].."("..v[2]..")"
		end
		MessageMgr:AddMessage(9266,nil,desc.."\nVật phẩm đã được tự động lưu trữ\n(Kiểm tra tại: chế tạo / ghi chú)", -1,0,0)
		return true
	else
		return false
	end
end

function DECLARE:ItemList1()
	local lst1 = {
		"Item_Forge_Stone_PhapBao_ThanThach_1",
		"Item_Forge_Stone_PhapBao_ThanThach_2",
		"Item_Forge_Stone_PhapBao_ThanThach_3",
		"Item_Forge_Stone_ThanThach_4",
		"Item_Forge_Stone_ThanThach_5",
		"Item_Forge_Stone_ThanThach_6",
		"Item_Forge_Stone_PhapBao_BiBao_1",
		"Item_Forge_Stone_PhapBao_BiBao_2"
	}
	local lst2 = {"Light","Dark","Wind","Thunder","Water","Soul"}
	local truyenthuyet = lst1[WorldLua:RandomInt(1,#lst1+1)]
	local stone = "Item_Forge_Stone_PhapBao_"..WorldLua:RandomInt(1,12)
	local drug = "Item_Forge_Dan_Drug_"..WorldLua:RandomInt(1,24)
	local weapon = "Item_Forge_Mold_Weapon_"..lst2[WorldLua:RandomInt(1,#lst2+1)]
	local clothes = "Item_Forge_Mold_Clothes_"..WorldLua:RandomInt(1,11)
	local trousers = "Item_Forge_Mold_Trousers_"..WorldLua:RandomInt(1,11)
	local matWeapon = "Item_Forge_Craft_Group_Weapon_"..WorldLua:RandomInt(1,4)
	local matSkin = "Item_Forge_Craft_Group_Skin_"..WorldLua:RandomInt(1,4)
	local matCard = "Item_Forge_Craft_Group_Card_"..WorldLua:RandomInt(1,4)
	local luck = "Item_Forge_Luck"..WorldLua:RandomInt(1,5)

	local droplist = {
		{ 0.001 , truyenthuyet , -1},
		{ 0.05 , stone , -1},
		{ 0.05 , weapon , -1},
		{ 0.05 , clothes , -1},
		{ 0.05 , trousers , -1},
		{ 0.05 , "Item_Forge_Mold_BossCard", -1},
		{ 0.2 , luck , WorldLua:RandomInt(1,3)},
		{ 0.2 , matWeapon , WorldLua:RandomInt(1,5)},
		{ 0.2 , matSkin , WorldLua:RandomInt(1,5)},
		{ 0.2 , matCard , WorldLua:RandomInt(1,5)},
		{ 0.2 , drug , WorldLua:RandomInt(1,5)}
	}
	return droplist
end

function DECLARE:ItemList2()
	local drug = "Item_Forge_Dan_Drug_"..WorldLua:RandomInt(1,24)
	local matWeapon = "Item_Forge_Craft_Group_Weapon_"..WorldLua:RandomInt(1,4)
	local matSkin = "Item_Forge_Craft_Group_Skin_"..WorldLua:RandomInt(1,4)
	local matCard = "Item_Forge_Craft_Group_Card_"..WorldLua:RandomInt(1,4)
	local luck = "Item_Forge_Luck"..WorldLua:RandomInt(1,3)

	local droplist = {
		{ 0.3 , matWeapon , WorldLua:RandomInt(1,3)},
		{ 0.3 , matSkin , WorldLua:RandomInt(1,3)},
		{ 0.3 , matCard , WorldLua:RandomInt(1,3)},
		{ 0.5 , drug , WorldLua:RandomInt(1,3)},
		{ 0.3 , luck , WorldLua:RandomInt(1,3)}
	}
	return droplist
end