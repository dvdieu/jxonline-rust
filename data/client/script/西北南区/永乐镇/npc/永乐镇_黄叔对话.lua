
function main(sel)
if (GetTask(169) == 51) then
Talk(2,"nv5xHS","Hoàng Thúc: ài... Tháng ngày càng khó khăn rồi.")
elseif (GetTask(169) > 51) and (GetTask(169) < 57) then
Talk(1,"","Hoàng Thúc: ài... Tháng ngày càng khó khăn rồi.")
elseif (GetTask(169) == 57) and (HaveCommonItem(6,1,3951)>0) then
Talk(2,"nv5xHS2","Hoàng Thúc: a, đây không phải là tài sản của ta sao, đa tạ, đa tạ!")
else
Say("Trấn của chúng ta nằm cạnh Hoa Sơn, thường có nhân sĩ võ lâm qua lại, muốn học võ công cũng không khó.",0)
end
end;

function nv5xHS()  
	SetTask(169,52)
end; 

function nv5xHS2()  
	ConsumeEquiproomItem(1,6,1,3951,-1)
	SetTask(169,58)
end; 