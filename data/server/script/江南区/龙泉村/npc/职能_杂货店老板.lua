--龙泉村 职能 杂货店老板
--龙泉村新手任务：后爹好不好、阳春白雪羹
-- By: Dan_Deng(2003-09-03)
Include("\\script\\task\\newtask\\education\\jiaoyutasknpc.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\global\\itemhead.lua")
Include("\\script\\global\\global_zahuodian.lua");


function main(sel)
	UTask_world18 = GetTask(18)
	if (UTask_world18 == 0) then 		--“后爹好不好”任务启动
		Talk(4,"W18_get","ầy! Thật là không may mắn!","Ông lại gặp phải chuyện phiền phức nữa ư?","Nói thật xấu hổ! Năm rồi ta cưới một người vợ! Cô ta là người tái giá, dẫn theo một đứa con. ầy! Ta thật không hiểu là đứa bé nó muốn gì. Nhưng biết là nó rất ghét ta ","Có lẽ tại vì ông quá mặc cảm thôi! Cứ hỏi thẳng ngay đứa bé xem nó muốn gì có tốt hơn không ")
	elseif (UTask_world18 == 6) then		-- “后爹好不好”任务完成
		Talk(1,"W18_prise","Ta đã hỏi qua đứa nhỏ đó rồi! Nó tuyệt đối không hề ghét ông đâu! Ông cứ yên tâm đi!")
	elseif (GetTask(20) == 5) and (HaveItem(231) == 0) then		-- “阳春白雪羹”任务进行中并且没有此道具
		if (UTask_world18 == 10) then			-- 已完成“后爹好不好”任务
			Talk(1,"","Dương Xuân Linh Chi? Loại linh chi này hiện nay rất ít thấy. Nhưng mà ở đây ta vẫn còn một ít. Ngươi giúp cho ta một chuyện này thì ta sẽ tặng hết số Linh Chi đó cho ngươi ")
			AddEventItem(231)
			AddNote("Được ông chủ tạp hóa tặng cho Dương Xuân Linh Chi")
			Msg2Player("Được ông chủ tạp hóa tặng cho Dương Xuân Linh Chi")
		else
			local buttons = store_sel_village_extend();
			tinsert(buttons, 1, "Mua Dương Xuân Linh Chi/W20_buy");
			Say("Dương Xuân Linh Chi? Loại linh chi này hiện nay rất ít thấy. Nhưng mà ở đây ta vẫn còn một ít. Chỉ cần có 500 lạng bạc",getn(buttons),buttons);
		end
	else
		local buttons = store_sel_village_extend();
		Say("Ta trước đây vốn là một thương nhân, kết giao rất nhiều bằng hữu. Sau đó xảy ra đại loạn, đến đâu cũng thấy chiến tranh. Nên ta đành an định nơi này vậy",getn(buttons),buttons)
	end
end;

function W18_get()
	local buttons = store_sel_village_extend();
	tinsert(buttons, 1, "Thôi vậy để ta giúp ông hỏi cho/W18_get_yes");
	Say("Nhưng mà.Nhưng mà ta vẫn là người thất bại! Có một đứa trẻ thôi mà cũng không thể lấy lòng được nó ",getn(buttons),buttons)
end

function W18_get_yes()
	SetTask(18,3)
	Talk(1,"","Vậy thì tốt quá! Ta sẽ ở đây đợi tin vui của ngươi nhé!")
	AddNote("Nhận nhiệm vụ: giúp ông chủ đi hỏi tâm ý của Khổng Hiểu")
	Msg2Player("Nhận nhiệm vụ: giúp ông chủ đi hỏi tâm ý của Khổng Hiểu")
end

function W18_prise()
	Talk(1,"","Vậy thì tốt quá! Ta thật cảm rất cảm ơn ngươi!ở đây có chút lòng thành! Mong người nhận cho")
	SetTask(18,10)
	AddNote("Nói lại suy nghĩ của Khổng Hiểu với ông chủ tạp hóa, hoàn thành nhiệm vụ.")
	Msg2Player("Nói lại suy nghĩ của Khổng Hiểu với ông chủ tạp hóa, hoàn thành nhiệm vụ.")
	p1,p2,p3,p4,p5,p6 = RndItemProp(6,10)
	if(GetSex() == 0) then
		AddItem(0, 2, 6, 1, random(0,4), GetLucky(), p1,p2,p3,p4,p5,p6)
		Msg2Player("Được một áo vải thô.")
	else
		AddItem(0, 2, 13, 1, random(0,4), GetLucky(), p1,p2,p3,p4,p5,p6)
		Msg2Player("Được một Bách Điệt quần.")
	end
	AddRepute(5)
	Msg2Player("Danh vọng của bạn tăng thêm 5 điểm")
end

function W20_buy()
	if (GetCash() >= 500) then
		Pay(500)
		AddEventItem(231)
		AddNote("Mua được Dương Xuân Linh Chi.")
		Msg2Player("Mua được Dương Xuân Linh Chi.")
		Talk(2,"","Thứ Linh Chi này thật là quý ","Một phần tiền thì một phần hàng. Ngươi không thiệt thòi đâu!")
	else
		Talk(1,"","Bán thật là mắc! Ta đâu có nhiều tiền như vậy")
	end
end

function yes()
	Sale(29)
end;

function no()
end;
