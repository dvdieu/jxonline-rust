--两湖区 巴陵县 路人10沈九对话
--巴陵县新手任务：阿芳的嫁妆
--suyu
-- Update: Dan_Deng(2003-08-10)
--注意：越南只有一种元宝，相当于我们的银元宝，名称叫金元宝，千万注意，编号用 343

function main()
	UTask_world20 = GetTask(48)
	if (CheckStoreBoxState(1) == 0 and  UTask_world20 == 1) then			-- 符合买箱子的条件，允许购买附加储物箱
		Say("Ta có 1 rương thần kỳ, không những giữ được nhiều vật mà còn có thể khóa lại an toàn. Cả Trung Nguyên chỉ mình ta có. Có muốn xem thử không?   ",4,"Để ta xem thử /buy_addibox", "Hỏi thăm một chút/task_ring","Về việc rương mở rộng/box_help", "Không hứng thú /no")
	elseif (UTask_world20 == 1) then
		task_ring()
	elseif (CheckStoreBoxState(1) == 0) then
		Say("Ta có 1 rương thần kỳ, không những giữ được nhiều vật mà còn có thể khóa lại an toàn. Cả Trung Nguyên chỉ mình ta có. Có muốn xem thử không?   ",3,"Để ta xem thử /buy_addibox", "Về việc rương mở rộng/box_help", "Không hứng thú /no")
	else
		other_chat()
	end
end;

function task_ring()
	UTask_world20 = GetTask(48);
	if (UTask_world20 == 1) then
		Say("Muốn mua giùm cô nương ấy của hồi môn ư? Hàng hòa còn lại của ta không nhiều, chỉ còn lại đội bông tai vàng này là khá rẻ, chỉ có 200 lượng",2,"Mua/yes", "Tán gẫu/other_chat","Không mua/no")
	end
end

function other_chat()
	Talk(3,"", "Ta từ Tứ Xuyên đến, trên đường có rất nhiều thổ phỉ,thật là nguy hiểm!", "Thật không thể ngờ được ta có thể đến khu vực hồ Động Đình này mà không hề bị cướp! Ngươi thấy có lạ không?", "ta nghe người ta nói mới biết, ở đây không chịu sự quản lý của quan phủ, mà từ một phái tên Thiên Vương Bang gì đó, hèn gì ở đây thật yên bình!")
end

function yes()
	if(GetCash() >= 200)then
		Talk(1,"","Khuyên tai đã gói lại rồi! Xin giữ lấy!")
		Pay(200);
		AddEventItem(181);
		Msg2Player("Bạn được một đôi bông tai");
		AddNote("Bạn mua được một đôi bông tai ở chỗ thương nhân đem về giao cho A Phương")
--		SetTask(48, 2);
	else
		Talk(1,"","Khách quan chưa đủ tiền! Khi nào có đủ tiền hãy quay lại. ")
	end
end;

function buy_addibox()
		local szMsg = 
		{
				"Thẩm Cửu: Đây là chiếc rương được làm từ đá san hô xanh, có thể cho ngươi bỏ thêm vật phẩm, còn có thể khóa lại một cách an toàn.",	--1
				"Dùng 40 tiền đồng để mua./#buy_addibox_yes(40)",	--2
				"Dùng 20 tiền đồng để mua./#buy_addibox_yes(20)",	--3
				"Đắt quá! Lần sau sẽ mua! /no",			--4
		};
		
		local nDate = tonumber(GetLocalDate("%Y%m%d"));
		
		if (nDate >= 20080202 and nDate <= 20080302) then	--春节活动期间内
			Say(szMsg[1], 2, szMsg[3], szMsg[4]);
		else
			--tinhpn 20100803: Patch Request
			--Say(szMsg[1], 2, szMsg[2], szMsg[4]);
			Say(szMsg[1], 2, szMsg[3], szMsg[4]);
		end;
				
end

function buy_addibox_yes(nNedCount)
	if (nNedCount < 1 or nNedCount == nil) then
		print("Fail!!!!");
		return
	end;
	
	local nCount = CalcEquiproomItemCount(4, 417, 1, 1)
	
	if (nCount < nNedCount) then
		Talk(1,"","Khách quan chưa đủ tiền! Khi nào có đủ tiền hãy quay lại.")
		return 1;
	end
	ConsumeEquiproomItem(nNedCount, 4, 417, 1, 1)
	
	WriteGoldLog(date("%Y-%m-%d %H:%M:%S").." "..GetAccount()..", ["..GetName()..format("]: Tốn %d Tiền đồng, nhận được 1 rương mở rộng.",nNedCount),-2,0,0,0);
	OpenStoreBox(1)
	
	UseSilver(1, 2, nNedCount); -- 金元宝兑换为铜钱的消耗统计(直接消耗的元宝银票，与铜钱兑换等同处理)
	SaveNow(); -- 立即存盘
	  	
	Talk(1,"","Tốt quá! Đủ tiền rồi! Ta sẽ lập tức lắp đặt rương! Về sau khách quan chỉ cần đến nơi có rương chứa đồ của mình mở <color=yellow>rương mở rộng<color> là có thể dùng được. ")
	Msg2Player("Bạn đã mua chức năng mở rộng rương, không gian lưu trữ đã tăng lên! Mở rương ra bạn sẽ sử dụng được chức năng này. ")
end


function box_help()
	str=
	{
	"<#> Mỗi nhân vật chỉ mua được một chức năng mở rộng rương thôi. Nó sẽ theo bạn suốt, gồm có 60 ô, chức năng và nguyên lý sử dụng giống như rương ban đầu chỉ không thể cất giữ tiền bạc.",
	"<#> Sau khi mua chức năng mở rộng rương, bạn nhận được một mật mã dùng để bảo vệ các trang bị trên người cũng như trong rương.",
	"<#> Sau khi nhấn vào mật mã sẽ khóa lại, còn trong tình trạng thái khóa, trang bị trên người không được mặc lên cũng như cởi bỏ, nhưng nó sẽ không ảnh hưởng đến chức năng sẵn có (Như điểm số PK quá cao thì sẽ rớt các trang bị trên người) .",
	"<#> Việc thiết lập mật mã: nhấn vào giao diện rương chứa đồ nơi <color=yellow>thiết lập mật mã<color>, sẽ hiện ra một ô nhỏ, trên đó có từ 0-9 số để nhập vào.",
	"<#> Lần đầu tiên thiết lập mật mã ta nhấn vào hàng đó, còn nếu bạn đã thiết lập qua khi nhấn vào sẽ là chỉnh sửa mật mã.",
	"<#> Khi chỉnh sửa mật mã trước tiên ta nhập mật mã cũ vào sau đó nhấn hai lần mật mã mới, xác nhận chỉnh sửa thành công. Độ dài mật mã ít nhất một ký tự số dài nhất là 9 kí tự số.",
	};
	Talk(6,"",str[1],str[2], str[3], str[4], str[5], str[6]);
end
	
	
function no()
end;
