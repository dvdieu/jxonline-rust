
Include ("\\script\\event\\springfestival08\\allbrother\\findnpctask.lua")
function main(sel)
if allbrother_0801_CheckIsDialog(198) == 1 then
		allbrother_0801_FindNpcTaskDialog(198)
		return 0;
	end
	
if (GetTask(169) == 53) then
Talk(3,"nv5xHS","Thư Nãi Nãi: nghe nói bọn Sơn Phỉ tấn công thôn làng có bản doanh tại động Kim Quang, đại hiệp xin hãy thương lòng, giúp chúng tôi đoạt lại tài vật!","Người chơi: các vị hương thân yên tâm, tại hạ nhất định sẽ giúp.")
elseif (GetTask(169) > 53) and (GetTask(169) < 59) then
Talk(1,"","Thư Nãi Nãi: đại hiệp, mọi đều trong mong nhờ ngài.")
elseif (GetTask(169) == 59) and (HaveCommonItem(6,1,3951)>0) then
Talk(2,"nv5xHS2","Thư Bà Bà: a, đây không phải là tài sản của ta sao, đa tạ, đa tạ!")
else
Say("Hai cái lão Lỗ và lão Cát đó quanh năm cứ đấu đá với nhua như trẻ con!",0)
end
end;

function nv5xHS()  
	SetTask(169,54)
	AddNote("đối thoại với thôn dân, quyết định đến thảo phạt bọn Sơn Phỉ tại Động Kim Quang (197/194), đoạt lại tài vật.") 
Msg2Player("đối thoại với thôn dân, quyết định đến thảo phạt bọn Sơn Phỉ tại Động Kim Quang (197/194), đoạt lại tài vật.") 
end; 

function nv5xHS2()  
	ConsumeEquiproomItem(1,6,1,3951,-1)
	SetTask(169,60)
	AddNote("mang tài vật trả lại cho các vị thôn lão") 
Msg2Player("mang tài vật trả lại cho các vị thôn lão") 
end; 