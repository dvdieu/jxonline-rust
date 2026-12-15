-- 龙泉村　路人　苏红袖
-- by：Dan_Deng(2003-09-16)
Include ("\\script\\event\\springfestival08\\allbrother\\findnpctask.lua")
function main()
	if allbrother_0801_CheckIsDialog(203) == 1 then
		allbrother_0801_FindNpcTaskDialog(203)
		return 0;
	end
	Talk(1,"","Ta lúc nhỏ thân thể gầy yếucha ta mời võ sư về dạy võ cho ta. Bây giò ta đã học thành võ công, không còn sợ bị ai khinh rẻ nữa")
end;
