--中原北区 朱仙镇 药店老板对话
Include("\\script\\task\\newtask\\education\\jiaoyutasknpc.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")
function main(sel)
Say("Khách quan muốn mua gì?", 3, "Giao dịch/yes","Ta đến nhận nhiệm vụ Sơ nhập/yboss", "Không giao dịch/no");
end;


function yes()
Sale(88);  		--弹出交易框
end;


function no()
end;

