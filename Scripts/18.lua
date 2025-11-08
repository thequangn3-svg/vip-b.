local Windows = GameMain:GetMod("Windows");
local tbWindow = Windows:CreateWindow("GOW_UI_Window_Door")
local DOOR = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Door")
local savelist = savelist or {}
local flag = nil
savelist["Option_Skill1_price"] = 500
savelist["Option_Skill2_price"] = 200


function tbWindow:OnInit()
	self.window.contentPane =  UIPackage.CreateObject("GOW", "GOW_UI_Window_Door");
	
	self.window:Center();
	local a = self.window.position;
	self.window:SetPosition(10,220,10)

	self.frame = self:GetChild("frame")

	self.bnt = self:GetChild("bnt")
	self.bnt.onClick:Set(function() tbWindow:OnShowWindow("Main") end)

	self.label_option = self:GetChild("label_option")
	self.label_skill = self.label_option:GetChild("label1")
	self.label_skill.visible = false

	self.label_option.onRollOver:Set(function()
		self.label_skill.visible = true
	end)	
	self.label_option.onRollOut:Set(function()
		self.label_skill.visible = false
	end)

	self.bnt_1 = self.label_skill:GetChild("bnt1")
	self.bnt_2 = self.label_skill:GetChild("bnt2")

	self.bnt_1.tooltips = "[align=center]Phục sinh, chữa trị hấp hối hoặc loại bỏ thương tổn cho bất kỳ đối tượng nào.\n[color=#FF6600]Tiêu hao KNB: "..savelist["Option_Skill1_price"].."[/color][/align]"
	self.bnt_2.tooltips = "[align=center]Triệu hồi ngẫu nhiên một Luân hồi giả gia nhập môn phái.\n[color=#FF6600]Tiêu hao KNB: "..savelist["Option_Skill2_price"].."[/color][/align]" 

	self.bnt_1.onClick:Set(function()
		local CoinCount = GameMain:GetMod("_GOW_MAIN"):AddKNBNum()
		if CoinCount >= savelist["Option_Skill1_price"] then
			flag = 1
			tbWindow:SetConfirmShow()
		else
			world:ShowMsgBox("Kim nguyên bảo không đủ, không thể tiến hành.", "Thông báo")
		end
	end)

	self.bnt_2.onClick:Set(function()
		local CoinCount = GameMain:GetMod("_GOW_MAIN"):AddKNBNum()
		if CoinCount >= savelist["Option_Skill2_price"] then
			 flag = 2
			tbWindow:SetConfirmShow()
		else
			world:ShowMsgBox("Kim nguyên bảo không đủ, không thể tiến hành.", "Thông báo")
		end
	end)

	self.label_confirm = self:GetChild("label_confirm")
	self.label_confirm.visible = false
	self.bnt_ok = self.label_confirm:GetChild("bnt_ok")
	self.bnt_no = self.label_confirm:GetChild("bnt_no")

	self.bnt_no.onClick:Set(function()
		flag = nil
		tbWindow:SetConfirmHide()
	end)

	self.bnt_ok.onClick:Set(function()
		if flag == 1 then
			tbWindow:SetConfirmHide()
			DOOR:CastMagicSkill1()
			flag = nil
		elseif flag == 2 then
			tbWindow:SetConfirmHide()
			DOOR:LHG_Random()
			GameMain:GetMod("_GOW_MAIN"):AddKNBNum(-savelist["Option_Skill2_price"])
			flag = nil
		end
	end)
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
			UI.window:SetPosition(250,10,250)
			UI:Show()
		end
	end
end

function tbWindow:SetConfirmShow()
	self.label_confirm.visible = true
	self.frame.touchable = false
	self.bnt.touchable = false
	self.label_option.touchable = false
	self.frame.grayed = true
	self.bnt.grayed = true
	self.label_option.grayed = true
	CS.XiaWorld.MainManager.Instance:Pause(true)
end

function tbWindow:SetConfirmHide()
	self.label_confirm.visible = false
	self.frame.touchable = true
	self.bnt.touchable = true
	self.label_option.touchable = true
	self.frame.grayed = false
	self.bnt.grayed = false
	self.label_option.grayed = false
	CS.XiaWorld.MainManager.Instance:Play(0,true)
end

function DOOR:OnInit()
end

function DOOR:OnSave()
	return savelist
end

function DOOR:OnLoad(t)
	savelist = t or {}
end

function DOOR:OnStep(dt)
end

function DOOR:CheckCastSkill1()
	GameMain:GetMod("_GOW_MAIN"):AddKNBNum(-savelist["Option_Skill1_price"])
end

function DOOR:CastMagicSkill1()
	if GameMain:GetMod('ThingHelper'):GetThing('GOW_Lua_Storage'):GetBuilding() == nil then
		ThingMgr:AddBuildingThing(0,"GOW_Building_Storage", World.map)
	end
	local building = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Storage"):GetBuilding()
	world:CastMagic(building,"GOW_Magic_Resurrection")
end

function DOOR:LHG_Random()
	local npc = nil
	local IDList = {}
	for k,v in pairs(NpcMgr:GetReincarnateIDs()) do
		IDList[k] = v
	end
	if IDList ~= {} then
		world:SetRandomSeed();
		local LHGName = ""
		local reincarnateDataByID = nil
		local rate = nil
		local can = true
		while can do
			rate = WorldLua:RandomInt(1,#IDList+1);
			reincarnateDataByID = NpcMgr:GetReincarnateDataByID(IDList[rate]);
			LHGName = ""..reincarnateDataByID.LastName..reincarnateDataByID.FristName..""
			xlua.private_accessible(CS.XiaWorld.NpcRandomMechine);
			if reincarnateDataByID.Race == "Human" or reincarnateDataByID.Race == nil then
				npc = CS.XiaWorld.NpcRandomMechine._RandomNpc("Human", reincarnateDataByID.Sex, 0, reincarnateDataByID.LastName, reincarnateDataByID.FristName, true, reincarnateDataByID)
			else
				npc = CS.XiaWorld.NpcRandomMechine._RandomNpc(reincarnateDataByID.Race, reincarnateDataByID.Sex, 0, reincarnateDataByID.LastName, reincarnateDataByID.FristName, true, reincarnateDataByID);
			end
			local loopBreak = true
			for k,v in pairs(Map.Things.m_lisNpcs) do
				if v:GetName() == npc:GetName() then
					loopBreak = false
				end
			end
			if loopBreak then
				can = false
			end
		end
		CS.XiaWorld.NpcMgr.Instance:AddNpc(npc,Map:RandomBronGrid(),Map,CS.XiaWorld.Fight.g_emFightCamp.Player);
		npc:ChangeRank(CS.XiaWorld.g_emNpcRank.Worker);
		world:ShowMsgBox("Thành công triệu hoán Luân Hồi Giả ---- [color=#FF6600]【 "..LHGName.." 】[/color]", "thông báo")
	else
		return nil
	end
end












