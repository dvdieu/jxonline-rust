--西南北区 江津村 杂货店老板对话
Include("\\script\\task\\newtask\\education\\jiaoyutasknpc.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\global\\global_zahuodian.lua");

function main(sel)
	local buttons = store_sel_village_extend();
		Say("Hàng chất đầy trong tiểu điếm, Khách quan muốn mua gì nào? Hãy vào xem thử đi!",getn(buttons), buttons);
end;


function yes()
Sale(23);   			--弹出交易框
end;


function no()
end;






