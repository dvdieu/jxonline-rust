--两湖区 巴陵县 路人7方可为对话
Include ("\\script\\event\\springfestival08\\allbrother\\findnpctask.lua")
function main(sel)
	if allbrother_0801_CheckIsDialog(200) == 1 then
		allbrother_0801_FindNpcTaskDialog(200)
		return 0;
	end

i = random(0,2)

if (i == 0) then
Say("Ba Lăng huyện của chúng ta là một vùng đất nhỏ, nhưng cuộc sống của mọi người rất an bình. ",0)
return
end;

if (i == 1) then
Say("Thiên Vương Bang chính là cứu cánh của chúng ta, nếu không có họ thế thiên hành đạo, chúng ta hẳn đã bị bọn tham quan nhũng nhiễu rồi!",0)
return
end;

if (i == 2) then
Say("Trong mắt của bách tính, Thiên Vương Bang đều là những vị anh hùng hảo hán! Thanh thiếu niên trong huyện đều mong muốn gia nhập Thiên Vương bang!",0)
end;

end;

