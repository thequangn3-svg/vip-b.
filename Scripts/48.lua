local YOULIB = GameMain:GetMod("LibraryEsoteri");
local time = 0;
local flag = 0;


function YOULIB:OnStep(dt)
	if flag == 0 then
		time = time + dt;
		if time >= 10 then
			flag = 1;
			CS.CangJingGeMgr.Instance.WaitMemorySize=-500000
		end
	end
end