--description: 两湖区 巴陵县 药店老板对话（天王帮40级任务、新手任务小渔爹爹的病）
--author: yuanlan	
--date: 2003/4/26
-- Update: Dan_Deng(2003-08-10)
Include("\\script\\task\\newtask\\education\\jiaoyutasknpc.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")
function main(sel)
	UTask_tw = GetTask(3)
	UTask_world18 = GetTask(46)
	if (UTask_tw == 40*256+20) then						-- 天王40级任务
		Talk(5, "L40_tw_talk2", "Tại hạ là đệ tử Thiên Vương bang, có một đồng môn bị trúng nọc rắn Xích Liệm. Xin thần y cho thuốc giải!", "Rắn Xích Liệm à? Thật là nguy hiểm quá!..Ta có thể cứu, cái khó là phải tìm được dược liệu để phối thuốc!", "Không biết phải cần những dược liệu gì?", "Đây là bí quyết gia truyền, nhưng ngươi là đệ tử Thiên Vương nên ta nói cho nghe! Cần có <color=Red>da thằn lằn đỏ<color> và <color=Red>Lục Thủ Quy<color>. Tìm được hai thứ này thì đồng môn của ngươi sẽ được cứu", "Không biết có thể tìm hai thứ này ở đâu?")
	elseif(UTask_world18 == 1) then				-- 新手村小渔任务
		Talk(1,"","Hả?Bố của Tiểu Ngư bệnh à? Ngươi đến chậm rồi! Ta vừa bán viên Tỳ Bà hoàn cuối cùng cho đệ tử Thiên Vương. Hay là ngươi hỏi thử ông ta xem")
		Msg2Player("Chủ dược điếm cho biết Tỳ Bà hoàn đã bán hết. Bạn hãy đi hỏi thử đệ tử Thiên Vương Bang. ")
		AddNote("Tỳ Bà hoàn đã bán hết. Bạn hãy đi hỏi thử đệ tử Thiên Vương Bang. ")
	elseif (UTask_tw == 40*256+50) then
		Say("Nghe nói trong <color=Red>Phục Lưu động<color> có <color=Red>Thằn làn đỏ<color> và<color=Red>Lục Thủ Quy<color>, có người trên <color=Red>Thiên Vương đảo<color> đã nhìn thấy. Chỉ cần tìm được nó thì đồng môn sẽ được cứu", 2, "Ta mua ít thuốc trước đã/yes", "Ta phải lập tức đi tìm thuốc dẫn/no")
	else							-- 非任务状态
		Say("Bổn tiệm đều là thần dược! Có bệnh sẽ khỏi bệnh, không bệnh sẽ khỏe, giá cả phải chăng. Mua một ít chứ?", 3, "Giao dịch/yes", "Ta đến nhận nhiệm vụ Sơ nhập/yboss","Không giao dịch/no");
	end
end;

function L40_tw_talk2()
	Talk(2,"","Nghe nói trong <color=Red>Phục Lưu động<color> có <color=Red>Thằn làn đỏ<color> và<color=Red>Lục Thủ Quy<color>, có người trên <color=Red>Thiên Vương đảo<color> đã nhìn thấy", "Đa tạ Ngô thần y!")
	SetTask(3, 40*256+50)								-- 天王40级任务
	AddNote("Ngô thần y tại Ba Lăng huyện cho biết: muốn giải nọc rắn cần có da thằn lằn đỏ và Lục Thủ Quy")
	Msg2Player("Muốn trị được nọc của Độc xà, cần phải có da Thằn lằn đỏ và Lục Thủ Quy.")
end;

function yes()
	Sale(39);  			--弹出交易框
end;

function no()
end;
