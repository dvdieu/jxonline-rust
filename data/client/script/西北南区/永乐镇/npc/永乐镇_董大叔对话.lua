
function main(sel)
if (GetTask(169) == 52) then
Talk(2,"nv5xHS","Đổng Đại Thúc: Sơn Phỉ đáng ghét, ta nhất định phải thượng cáo quan phủ!")
elseif (GetTask(169) > 52) and (GetTask(169) < 58) then
Talk(1,"","Đổng Đại Thúc: Sơn Phỉ đáng ghét, ta nhất định phải thượng cáo quan phủ!")
elseif (GetTask(169) == 58) and (HaveCommonItem(6,1,3951)>0) then
Talk(2,"nv5xHS2","Đổng Đại Thúc: ôi, đây chính là vật phẩm đã bị cướp của chúng tôi, xin đa tạ, đa tạ!")
else
Say("Làm người được mấy lần say, nên lúc hồ đồ thì cứ hồ đồ!",0)
end
end;

function nv5xHS()  
	SetTask(169,53)
end; 

function nv5xHS2()  
	ConsumeEquiproomItem(1,6,1,3951,-1)
	SetTask(169,59)
end; 