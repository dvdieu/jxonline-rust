--中原南区 稻香村 茶店老板对话
Include ("\\script\\event\\springfestival08\\allbrother\\findnpctask.lua")
function main(sel)
	if allbrother_0801_CheckIsDialog(204) == 1 then
		allbrother_0801_FindNpcTaskDialog(204)
		return 0;
	end

Say("Uống trà làm cho thân thể khoẻ mạnh, khách quan muốn uống 1 ly không?",0)

end;
