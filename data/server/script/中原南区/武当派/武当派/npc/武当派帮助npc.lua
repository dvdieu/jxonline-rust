--武当派帮助NPC

Include("\\script\\global\\map_helper.lua")
Include("\\script\\task\\newtask\\education\\dragonfive.lua")
npc_name = "Chưởng Thư "

function main(sel)

UTask_wd = GetTask(5)

if (UTask_wd == 30*256+50) and (HaveMagic(165) ~= -1) and (GetCamp() == 4) then		-- 学会了“无我无剑”并正常出师但变量值为30级任务超时的，进行容错。
	SetTask(5,70*256)
	Say("Tình hình nhiệm vụ của ngươi có một chút sai lầm, ta đã giúp ngươi sửa chữa!",1,"Cám ơn!/no")
	return
end

if (UTask_wd < 10*256) then						--未接武当派入门任务，未入武当派
	if (GetFaction() ~= "") then				--如果玩家已经属于另一门派
		Say("Bần đạo có thể giúp được gì?", 3, "Tìm hiểu quý phái/org", "Tìm hiểu các vị  đại hiệp/member", "Tìm hiểu bố cục nơi này/config")
		return
	else
		Say("Bần đạo có thể giúp được gì?", 4, "Tìm hiểu quý phái/org", "Tìm hiểu các vị  đại hiệp/member", "Tìm hiểu bố cục nơi này/config", "Làm sao để nhập môn?/task1")
		return
	end
end;
	
if (UTask_wd == 70*256) then					--武当派已经出师		
	Say("Thì ra là đồng môn trước đây, Bần đạo có thể giúp được gì?", 6, "Tiếp tục tìm hiểu  phái Võ Đang /org", "Tìm hiểu lại đồng môn trước kia/member", "Tìm hiểu lại bố cục nơi này/config", "Còn nhiệm vụ nào để làm nữa/task3","Tìm hiểu sở trường luyện công/map_help","Tìm hiểu võ nghệ bổn môn/skill_help")
	return
end;

Say("Bần đạo có thể giúp được gì?", 7,"Đối thoại với Long Ngũ /Uworld1000_word", "Tìm hiểu bổn phái/org", "Tìm hiểu đồng môn/member", "Tìm hiểu bố cục nơi này/config", "Tìm hiểu nhiệm vụ /task3","Tìm hiểu sở trường luyện công/map_help","Tìm hiểu võ nghệ bổn môn/skill_help")

end;

----------------------------------------------------------------------------------------------

function org()
Say("Muốn tìm hiểu phương diện nào?", 4, "Khởi nguyên môn phái/o1", "Vị trí địa lý /o2", "Địa vị giang hồ /o3", "Đặc sắc môn phái/o4")
end;


function member()
Say("Muốn tìm hiểu ai?", 10, "Chưởng môn Đạo Nhất Chân Nhân/m1", "Diệp Tiếp Mỹ /m2", "Từ Đại Nhạc/m3", "Chu Vân Tuyền/m4", "Đơn Tư Nam/m5", "Diêu Thạch Môn/m6", "Tiểu đạo sĩ Thanh Phong/m7", "Hoa Hoành/m8", "Ngọc Thụ /m9", "Tiểu đạo sĩ Minh Nguyệt/m10")
end;


function config()
Say("Muốn tìm hiểu phương diện nào?", 4, "Các vùng lân cận/c1",  "Trước núi/c2", "Kiến trúc chính/c3", "Sau núi/c4")
end;


function task1()
Say("Bổn môn chỉ nhận đệ tử hệ Thổ, nam nữ đều được. Muốn nhập môn học nghệ, cần hoàn thành nhiệm vụ nhập môn.", 1, "Tìm hiểu cụ thể nhiệm vụ nhập môn/v1")
end;


function task2()
Say("<#> Ngươi đã xuất sư, không cần làm nhiệm vụ của bang phái nữa. Hiện đã "..UTask_wd.."<#>.", 0)
end;


function task3()

UTask_wd = GetTask(5)

if (UTask_wd < 10*256) then
Say("<#> Chưởng Thư: Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu.Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Ngươi đang thực hiện nhiệm vụ nhập môn. Hiện đã "..UTask_wd.."<#>, nhiệm vụ đang tiến hành là:", 1, "Nhiệm vụ nhập môn/v1")
end;

if (UTask_wd == 10*256) then
Say("<#> Chưởng Thư: Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu.Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Ngươi đang thực hiện nhiệm vụ nhập môn. Hiện đã "..UTask_wd.."<#>, giờ đã nhập môn, tiếp theo có thể tiến hành:", 1, "Nhiệm vụ Đạo Đức Kinh/v2")
end;

if (UTask_wd > 10*256) and (UTask_wd < 20*256) then	
Say("<#> Chưởng Thư: Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu.Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Ngươi đang thực hiện nhiệm vụ nhập môn. Hiện đã "..UTask_wd.."<#>, nhiệm vụ đang tiến hành là:", 1, "Nhiệm vụ Đạo Đức Kinh/v2")
end;

if (UTask_wd == 20*256) then	
Say("<#> Chưởng Thư: Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu.Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Ngươi đang thực hiện nhiệm vụ nhập môn. Hiện đã "..UTask_wd.."<#>, tiếp theo có thể tiến hành:", 1, "Nhiệm vụ Đạo Bào/v3")
end;

if (UTask_wd > 20*256) and (UTask_wd < 30*256) then	
Say("<#> Chưởng Thư: Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu.Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Ngươi đang thực hiện nhiệm vụ nhập môn. Hiện đã "..UTask_wd.."<#>, nhiệm vụ đang tiến hành là:", 1, "Nhiệm vụ Đạo Bào/v3")
end;

if (UTask_wd == 30*256) then
Say("<#> Chưởng Thư: Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu.Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Ngươi đang thực hiện nhiệm vụ nhập môn. Hiện đã "..UTask_wd.."<#>, tiếp theo có thể tiến hành:", 1, "Nhiệm vụ Họa mi thảo/v4")
end;

if (UTask_wd > 30*256) and (UTask_wd < 40*256) then	
Say("<#> Chưởng Thư: Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu.Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Ngươi đang thực hiện nhiệm vụ nhập môn. Hiện đã "..UTask_wd.."<#>, nhiệm vụ đang tiến hành là:", 1, "Nhiệm vụ Họa mi thảo/v4")
end;

if (UTask_wd == 40*256) then
Say("<#> Chưởng Thư: Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu.Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Ngươi đang thực hiện nhiệm vụ nhập môn. Hiện đã "..UTask_wd.."<#>, tiếp theo có thể tiến hành:", 1, "Nhiệm vụ Nhuận Nương/v5")
end;

if (UTask_wd > 40*256) and (UTask_wd < 50*256) then	
Say("<#> Chưởng Thư: Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu.Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Ngươi đang thực hiện nhiệm vụ nhập môn. Hiện đã "..UTask_wd.."<#>, nhiệm vụ đang tiến hành là:", 1, "Nhiệm vụ Nhuận Nương/v5")
end;

if (UTask_wd == 50*256) then	
Say("<#> Chưởng Thư: Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu.Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Ngươi đang thực hiện nhiệm vụ nhập môn. Hiện đã "..UTask_wd.."<#>, tiếp theo có thể tiến hành:", 1, "Nhiệm vụ hành thiện/v6")
end;

if (UTask_wd > 50*256) and (UTask_wd < 60*256) then	
Say("<#> Chưởng Thư: Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu.Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Ngươi đang thực hiện nhiệm vụ nhập môn. Hiện đã "..UTask_wd.."<#>, nhiệm vụ đang tiến hành là:", 1, "Nhiệm vụ hành thiện/v6")
end;

if (UTask_wd == 60*256) then	
Say("<#> Chưởng Thư: Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu.Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Ngươi đang thực hiện nhiệm vụ nhập môn. Hiện đã "..UTask_wd.."<#>, tiếp theo có thể tiến hành:", 1, "Nhiệm vụ xuất sư /v7")
end;

if (UTask_wd > 60*256) and (UTask_wd < 70*256) then	
Say("<#> Chưởng Thư: Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu.Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Ngươi đang thực hiện nhiệm vụ nhập môn. Hiện đã "..UTask_wd.."<#>, nhiệm vụ đang tiến hành là:", 1, "Nhiệm vụ xuất sư /v7")
end;

if (UTask_wd >= 70*256) and (UTask_wd < 80*256) then	
Say("<#> Chưởng Thư: Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu.Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Ngươi đang thực hiện nhiệm vụ nhập môn. Hiện đã "..UTask_wd.."<#>, nhiệm vụ đang tiến hành là:", 1, "Trùng phản sư môn/v8")
end;

end;

----------------------------------------------------------------------------------------------

function o1()
Say("Bổn phái tin quyền đạo giáo 'Huyền thiên chấn võ đại đế'. Lịch sử bổn phái có từ rất lâu, được người đời gọi là nội gia chí tông", 4, "Biết rồi/ok", "Vị trí địa lý /o2", "Địa vị giang hồ /o3", "Đặc sắc môn phái/o4")
end;

function o2()
Say("Võ Đang sơn có tên là núi Thái Hòa, nằm ở nội cảnh Hồ Bắc, thế núi trùng điệp hùng vĩ, trải dài ngàn dặm. Võ Đang sơn cao sâu, hiểm trở, người lên đó sẽ có cảm giác xuất thế mặc niệm.", 4, "Biết rồi/ok", "Khởi nguyên môn phái/o1", "Địa vị giang hồ /o3", "Đặc sắc môn phái/o4")
end;

function o3()
Say("Bổn phái là thánh địa đạo giáo võ lâm, cùng Thiếu Lâm tự phật giáo tề danh, thiên hạ võ học, trong giang hồ có câu 'Bắc tôn Thiếu Lâmn Nam sùng Võ Đang'.", 4, "Biết rồi/ok", "Khởi nguyên môn phái/o1", "Vị trí địa lý /o2", "Đặc sắc môn phái/o4")
end;

function o4()
Say("Đệ tử bổn phái làm điều hiệp nghĩa vang danh thiên hạ, đối xử giữa các đồng môn thì đầy tình nghĩa. Võ nghệ bổn phái chú trọng đến tu luyện võ công, lấy tịnh chế động, lấy nhu khắc cương, lấy vô hình thắng hữu hình", 4, "Biết rồi/ok", "Khởi nguyên môn phái/o1", "Vị trí địa lý /o2", "Địa vị giang hồ /o3")
end;

--------------------------------

function m1()
Say("Vị trí: <color=blue>Tử Tiêu đại điện<color>   Tọa độ: <color=blue>200,198<color>   phụ trách <color=blue>nhiệm vụ<color><enter> đắc đạo cao nhân, có trái tim đôn hậu, yêu quý những người trong giang hồ trọng nghĩa khí.Luôn tràn đầy sự lạc quan", 10, "Biết rồi/ok", "Diệp Tiếp Mỹ /m2", "Từ Đại Nhạc/m3", "Chu Vân Tuyền/m4", "Đơn Tư Nam/m5", "Diêu Thạch Môn/m6", "Tiểu đạo sĩ Thanh Phong/m7", "Hoa Hoành/m8", "Ngọc Thụ /m9", "Tiểu đạo sĩ Minh Nguyệt/m10")
end;

function m2()
Say("Vị trí: <color=blue>hồ Thanh Thủy<color>   Tọa độ: <color=blue>213,190<color>   phụ trách <color=blue>nhiệm vụ<color><enter> Võ Đang đại hiệp! Luôn khiêm tốn, có chí cầu tiến", 10, "Biết rồi/ok", "Chưởng môn Đạo Nhất Chân Nhân/m1", "Từ Đại Nhạc/m3", "Chu Vân Tuyền/m4", "Đơn Tư Nam/m5", "Diêu Thạch Môn/m6", "Tiểu đạo sĩ Thanh Phong/m7", "Hoa Hoành/m8", "Ngọc Thụ /m9", "Tiểu đạo sĩ Minh Nguyệt/m10")
end;

function m3()
Say("Vị trí: <color=blue>Thập Phương Điện<color>   Tọa độ: <color=blue>200,199<color>   phụ trách <color=blue>nhiệm vụ<color><enter>Võ Đang đại hiệp! Rất hiếu động! Si mê võ học!", 10, "Biết rồi/ok", "Chưởng môn Đạo Nhất Chân Nhân/m1", "Diệp Tiếp Mỹ /m2", "Chu Vân Tuyền/m4", "Đơn Tư Nam/m5", "Diêu Thạch Môn/m6", "Tiểu đạo sĩ Thanh Phong/m7", "Hoa Hoành/m8", "Ngọc Thụ /m9", "Tiểu đạo sĩ Minh Nguyệt/m10")
end;

function m4()
Say("Vị trí: <color=blue>phía Đông hồ Thanh Thủy<color>   Tọa độ: <color=blue>219,192<color>   phụ trách <color=blue>nhiệm vụ<color><enter>Võ Đang đại hiệp! Tính tình cẩn thận,xem xét vấn đề chu toàn,bất cứ chuyện nhỏ nào cũng không qua mắt ông", 10, "Biết rồi/ok", "Chưởng môn Đạo Nhất Chân Nhân/m1", "Diệp Tiếp Mỹ /m2", "Từ Đại Nhạc/m3", "Đơn Tư Nam/m5", "Diêu Thạch Môn/m6", "Tiểu đạo sĩ Thanh Phong/m7", "Hoa Hoành/m8", "Ngọc Thụ /m9", "Tiểu đạo sĩ Minh Nguyệt/m10")
end;

function m5()
Say("Vị trí: <color=blue>Long Hổ điện<color>   Tọa độ: <color=blue>200,199<color>   phụ trách <color=blue>nhiệm vụ<color><enter>Võ Đang đại hiệp! Tuổi trẻ anh hùng, chí tình chí nghĩa, văn võ song toàn.", 10, "Biết rồi/ok", "Chưởng môn Đạo Nhất Chân Nhân/m1", "Diệp Tiếp Mỹ /m2", "Từ Đại Nhạc/m3", "Chu Vân Tuyền/m4", "Diêu Thạch Môn/m6", "Tiểu đạo sĩ Thanh Phong/m7", "Hoa Hoành/m8", "Ngọc Thụ /m9", "Tiểu đạo sĩ Minh Nguyệt/m10")
end;

function m6()
Say("Vị trí: <color=blue>Phụ Mẫu điện<color>   Tọa độ: <color=blue>200,199<color>   phụ trách <color=blue>nhiệm vụ<color><enter>Võ Đang đại hiệp! Tình tình thuần lương, đôi lúc như trẻ con", 10, "Biết rồi/ok", "Chưởng môn Đạo Nhất Chân Nhân/m1", "Diệp Tiếp Mỹ /m2", "Từ Đại Nhạc/m3", "Chu Vân Tuyền/m4", "Đơn Tư Nam/m5", "Tiểu đạo sĩ Thanh Phong/m7", "Hoa Hoành/m8", "Ngọc Thụ /m9", "Tiểu đạo sĩ Minh Nguyệt/m10")
end;

function m7()
Say("Vị trí: <color=blue>giếng Ma Châm<color>   Tọa độ: <color=blue>196,212<color>   phụ trách <color=blue>nhiệm vụ<color><enter>Võ Đang thị đồng, thuần lương khả ái.", 10, "Biết rồi/ok", "Chưởng môn Đạo Nhất Chân Nhân/m1", "Diệp Tiếp Mỹ /m2", "Từ Đại Nhạc/m3", "Chu Vân Tuyền/m4", "Đơn Tư Nam/m5", "Diêu Thạch Môn/m6", "Hoa Hoành/m8", "Ngọc Thụ /m9", "Tiểu đạo sĩ Minh Nguyệt/m10")
end;

function m8()
Say("Vị trí: <color=blue>Quãng trường<color>   Tọa độ: <color=blue>210,195<color>   phụ trách <color=blue>Giao dịch binh khí<color>", 10, "Biết rồi/ok", "Chưởng môn Đạo Nhất Chân Nhân/m1", "Diệp Tiếp Mỹ /m2", "Từ Đại Nhạc/m3", "Chu Vân Tuyền/m4", "Đơn Tư Nam/m5", "Diêu Thạch Môn/m6", "Tiểu đạo sĩ Thanh Phong/m7", "Ngọc Thụ /m9", "Tiểu đạo sĩ Minh Nguyệt/m10")
end;

function m9()
Say("Vị trí: <color=blue>Quãng trường<color>   Tọa độ: <color=blue>207,194<color>   phụ trách <color=blue>Giao dịch trang bị<color>", 10, "Biết rồi/ok", "Chưởng môn Đạo Nhất Chân Nhân/m1", "Diệp Tiếp Mỹ /m2", "Từ Đại Nhạc/m3", "Chu Vân Tuyền/m4", "Đơn Tư Nam/m5", "Diêu Thạch Môn/m6", "Tiểu đạo sĩ Thanh Phong/m7", "Hoa Hoành/m8", "Tiểu đạo sĩ Minh Nguyệt/m10")
end;

function m10()
Say("Vị trí: <color=blue>Quãng trường<color>   Tọa độ: <color=blue>209,197<color>   phụ trách <color=blue>Giao dịch dược phẩm<color>", 10, "Biết rồi/ok", "Chưởng môn Đạo Nhất Chân Nhân/m1", "Diệp Tiếp Mỹ /m2", "Từ Đại Nhạc/m3", "Chu Vân Tuyền/m4", "Đơn Tư Nam/m5", "Diêu Thạch Môn/m6", "Tiểu đạo sĩ Thanh Phong/m7", "Hoa Hoành/m8", "Ngọc Thụ /m9")
end;

--------------------------------

function c1()
Say("Phía Đông có thể đi đến Tương Dương.", 4, "Biết rồi/ok", "Trước núi/c2", "Kiến trúc chính/c3", "Sau núi/c4")
end;

function c2()
Say("Phía Đông đường lên núi có Ma Châm giếng (196,212) và hồ Vũ Tích (198,211) .", 4, "Biết rồi/ok", "Các vùng lân cận/c1", "Kiến trúc chính/c3", "Sau núi/c4")
end;

function c3()
Say("Có Thập Phương điện (203,198) , Phụ Mẫu điện (203,194) , Long Hổ điện (213,196) , Tử Tiêu đại điện (212,193) ", 4, "Biết rồi/ok", "Các vùng lân cận/c1", "Trước núi/c2", "Sau núi/c4")
end;

function c4()
Say("Hậu sơn có Hỏa Lang động (240,187) và Thái Tử Nham (232,183) .", 4, "Biết rồi/ok", "Các vùng lân cận/c1", "Trước núi/c2", "Kiến trúc chính/c3")
end;

--------------------------------

function v1()							
Talk(3, "", "Thông qua hoàn thành nhiệm vụ này, ngươi có thể gia nhập Võ Đang phái, trở thành <color=blue>Đạo đồng<color>, học được võ công <color=blue>Nộ Lôi Chỉ, Thương Hải Minh nguyệt<color>.<enter>Tiếp nhận nhiệm vụ phải đủ các điều kiện sau: Thuộc tính ngũ hành hệ Thổ, đẳng cấp trên 10","Bước 1: Đến <color=blue>Ma Châm giếng<color> gặp <color=blue>tiểu đạo sĩ Thanh Phong <color>, tiếp nhận nhiệm vụ, xuống <color=blue>Đáy giếng<color> tìm <color=red>thùng gỗ<color>.", "Bước 2: Xuống <color=blue>Đáy giếng<color>, đánh bại <color=blue>Đại Thảo Mãng, Cá sấu to<color> hoặc <color=blue>Cóc to<color>, lấy được <color=red>Thùng gỗ<color>.", "Bước 3: Đưa <color=red>thùng gỗ<color> cho <color=blue>tiểu đạo sĩ Thanh Phong <color>, hoàn thành nhiệm vụ.")
end;


function v2()
Talk(4, "", "Thông qua hoàn thành nhiệm vụ này, ngươi được phong là <color=blue>Nhàn Tản đạo nhân<color>, học được võ công <color=blue>Võ Đang Kiếm pháp,Võ Đang Quyền Pháp<color>.<enter>Tiếp nhận nhiệm vụ này phải là đệ tử trên cấp 10","Bước 1: Đến <color=blue>Tử Tiêu đại điện<color> gặp <color=blue>Đạo Nhất Chân Nhân<color>, tiếp nhận nhiệm vụ, đến chỗ <color=blue>Diệp Tiếp Mỹ<color> học <color=blue>'Đạo Đức Kinh'<color>.", "Bước 2: Tại Tử Tiêu đại điện <color=blue>phía Tây hồ Thanh Thủy<color> gặp <color=blue>Diệp Tiếp Mỹ<color> học <color=blue>'Đạo Đức Kinh'<color>.", "Bước 3: Trở về <color=blue>Tử Tiêu đại điện<color>, trả lời đúng câu hỏi của <color=blue>Đạo Nhất Chân Nhân<color>, hoàn thành nhiệm vụ.")
end;


function v3()
Talk(8, "", "Thông qua hoàn thành nhiệm vụ này, ngươi được phong là <color=blue>Thanh Tu đạo nhân<color>, học được võ công <color=blue>Thất Tinh trận<color>.<enter> Tiếp nhiệm vụ này đẳng cấp phải trên 20 và đã hoàn thành nhiệm vụ đạo Đức Kinh.","Bước 1: Đến <color=blue>Phụ Mẫu điện<color> gặp <color=blue> Đào Thạch Môn<color>, tiếp nhận nhiệm vụ, vào <color=blue>Hỏa Lang động<color> tìm <color=red>Thiên Tàm Đạo Bào<color>.", "Bước 2: Đến <color=blue>Hỏa Lang động<color>, đánh bại <color=blue>Sói đỏ<color>, lấy được <color=red>Thiên Tàm Đạo Bào<color>bị rách.", "Bước 3: Trở về <color=blue>Phụ Mẫu điện<color>tìm <color=blue> Đào Thạch Môn<color>, tiếp nhận nhiệm vụ, đến <color=blue>Tương Dương<color> tìm <color=blue>chủ tiệm tạp hóa<color> nghĩ cách.", "Bước 4: Đến <color=blue>Tương Dương<color> tìm <color=blue>chủ tiệm tạp hóa (203,203)<color>, biết được con của bà ta bị <color=blue>Sói hoang<color> trong <color=blue>Hỏa Lang động<color> tha mất.", "Bước 5: Vào<color=blue>Hỏa Lang động<color>, đánh bại <color=blue>Sói hoang<color>, cứu đứa bé, lấy được đầu <color=red>Thiên Tàm<color>.", "Bước 6: Trở về <color=blue>Tương Dương tiệm tạp hóa<color>, lấy được <color=red>Thiên Tàm Đạo Bào<color> đã sửa xong.", "Bước 7: Về <color=blue>Phụ Mẫu điện<color>, giao <color=red>Thiên Tàm Đạo Bào<color> đã sửa xong cho <color=blue> Đào Thạch Môn<color>, hoàn thành nhiệm vụ. Nếu Thiên Tàm Đạo Bào bị mất, phải thực hiện nhiệm vụ lại từ đầu.")
end;


function v4()
Talk(4, "", "Thông qua hoàn thành nhiệm vụ này, ngươi được phong là <color=blue>Tuần Sơn đạo nhân<color>, học được võ công <color=blue>Kiếm Phi Kinh Thiên, Bác Cấp Nhi Phục<color>.<enter>Tiếp nhận nhiệm vụ này đẳng cấp phải trên 30 và đã hoàn thành nhiệm vụ Thiên Tàm Đạo Bào.","Bước 1: Đến <color=blue>Thập Phương điện<color> gặp <color=blue>Từ Đại Nhạc<color>, tiếp nhận nhiệm vụ, trong vòng <color=blue>72 giờ<color> đến <color=blue>Phục Ngưu sơn Đông<color> lấy <color=red>5 cây Họa Mi thảo<color>.", "Bước 2: Đến <color=blue>Phục Ngưu sơn Đông <color>, đánh bại <color=blue>Đại Hỏa hồ, Đại Tuyết lang<color> hoặc <color=blue>Đại Thanh Lang<color>, lấy được <color=red>Họa Mi thảo<color>.", "Bước 3: Về <color=blue>Thập Phương điện<color>, giao <color=red>5 cây Họa Mi thảo<color> cho <color=blue>Từ Đại Nhạc<color>, nếu thời hạn quy định chưa đến, nhiệm vụ hoàn thành. Nếu quá thời gian, phải làm lại nhiệm vụ ")
end;


function v5()
Talk(5, "", "Thông qua hoàn thành nhiệm vụ này, ngươi được phong là <color=blue>Nhập Quan đạo Nhân<color>, học được võ công <color=blue>Thế Vân Tung<color>.<enter>Nhận nhiệm vụ này phải là đệ tử từ cấp 40 và đã hoàn thành nhiệm vụ Họa Mi thảo","Bước 1: Đến <color=blue>phía Đông hồ Thanh Thủy<color> gặp <color=blue>Chu Vân Tuyền<color>, tiếp nhận nhiệm vụ, đến <color=blue>Kê Quán động<color> giao <color=red>thư của Chưởng môn<color> cho <color=blue>Nhuận Nương<color>.", "Bước 2: Đến <color=blue>Kê Quán động<color> gặp <color=blue>Nhuận Nương (202,184)<color>, đánh bại 5 con <color=blue>Bạch Ngọc Hổ<color>, sau đó tiếp nhận nhiệm vụ, vào sơn động tìm thư của <color=red>Nhuận Nương<color>.", "Bước 3: Đánh bại <color=blue>Nhuận Nương Gia Hổ<color> hoặc <color=blue>Nhuận Nương Gia Báo<color>, lấy được thư trả lời của <color=red>Nhuận Nương<color>.", "Bước 4: Về <color=blue>Tử Tiêu đại điện<color>, giao thư của <color=red>Nhuận Nương<color> cho <color=blue>Đạo Nhất Chân Nhân<color>, hoàn thành nhiệm vụ. Nếu làm mất thư thư của Nhuận Nương, phải thực hiện nhiệm vụ lại từ đầu.")
end;


function v6()
Talk(6, "", "Thông qua hoàn thành nhiệm vụ này, ngươi được phong là <color=blue>Chưởng Kinh đạo nhân<color>, học được võ công<color=blue>Tọa Vọng Vô Ngã<color>. <enter>nhận nhiệm vụ này đẳng cấp phải trên 50,đồng thời phải hoàn thành nhiệm vụ Nhuận Nương.","Bước 1: Đến <color=blue>Long Hổ điện<color> gặp <color=blue>Đơn Tư Nam<color>, tiếp nhận nhiệm vụ, đến <color=blue>Thiên Tâm động<color> vì dân trừ hại.", "Bước 2: Đến <color=blue>Thiên Tâm động<color>, đánh bại thổ phỉ đầu mục <color=blue>Thiết Các<color>, lấy được <color=blue>10000 lượng<color>.", "Bước 3: Về <color=blue>Long Hổ điện<color>, tiếp nhận nhiệm vụ, đem toàn bộ ngân lượng tặng cho <color=blue>chị dâu Đặng gia<color> ở <color=blue>Tương Dương<color>. ", "Bước 4: Đến <color=blue>Tương Dương<color> gặp <color=blue>chị dâu Đặng gia (205,204)<color>, tặng 10000 lượng", "Bước 5: Về <color=blue>Long Hổ điện<color>, gặp <color=blue>Đơn Tư Nam<color> phục mệnh, hoàn thành nhiệm vụ.")
end;


function v7()
Talk(10, "", "Thông qua hoàn thành nhiệm vụ này, ngươi được phong là <color=blue>Huyền Võ Thần Thị<color>, thuận lợi xuất sư.<enter>Tiếp nhận nhiệm vụ này đẳng cấp phải trên cấp 50 và đã hoàn thành nhiệm vụ Nhật Hành Nhất Thiện.","Bước 1: Đến <color=blue>Tử Tiêu đại điện<color> gặp <color=blue>Đạo Nhất Chân Nhân<color>, tiếp nhận nhiệm vụ, đến <color=blue>Thái Tử Nham<color> tìm <color=blue>3 Bảo rương<color>, lấy bảo vật trong rương.", "Bước 2: Đến <color=blue>Thái Tử Nham<color> tìm 3 Bảo rương: nhấn chuột vào <color=blue>Bảo rương 1 (237,181)<color>, tiếp nhận nhiệm vụ, đến <color=blue>Tương Dương<color> gặp <color=blue>Chủ dược điếm<color> tìm cách ngăn chặn sự lan tràn của bệnh dịch", "Nhấn vào <color=blue>Bảo rương 2 (237,179)<color>, tiếp nhận nhiệm vụ, Đến <color=blue>Tương Dương<color> tìm <color=blue>Thợ rèn<color> nghĩ cách giải quyết vấn đề chống quan binh nhà Kim.", "Nhấn vào <color=blue>Bảo rương 3 (233,177)<color>, tiếp nhận nhiệm vụ, diệt trừ <color=blue>Tương Dương Thủ tướng<color>.", "Bước 3: Đến <color=blue>Tương Dương<color> tìm <color=blue>Chủ dược điếm (201,202)<color>, tiếp nhận nhiệm vụ, đến <color=blue>Phục Ngưu sơn Đông<color> tìm 5 loại dược liệu: <color=red>Hợp hoan, Huyền Sâm, Đương quy, Phòng Kỷ, Chu Sa<color>. ", "Đến <color=blue>Tương Dương<color> gặp <color=blue>thợ rèn (193,201)<color>, tiếp nhận nhiệm vụ, đến <color=blue>Tây Nam Tương Dương<color> tìm 3 loại khoáng thạch: <color=red>Xích Đồng khoáng, Từ Thiết khoáng, Lượng Ngân khoáng<color>.", "Đến <color=blue>Tương Dương<color> đối thoại với <color=blue>Vệ binh Nha môn<color> biết được <color=blue>Tương Dương Thủ Tướng<color> trốn ở <color=blue>Mật đạo Nha môn<color>, vào mật đạo, đánh bại Thủ tướng, hoàn thành nhiệm vụ.", "Bước 4: Về <color=blue>Thái Tử Nham<color>, nhấn vào <color=blue>3 cái Bảo rương <color>, lấy được <color=red>'Ngọc Thanh Chân Kinh', 'Thượng Thanh Chân Kinh', 'Thái Thanh Chân Kinh'<color>.", "Bước 5: Trở về <color=blue>Tử Tiêu đại điện<color>, giao 3 quyển chân kinh cho <color=blue>Đạo Nhất Chân Nhân<color>, hoàn thành nhiệm vụ.")
end;

function v8()
Talk(3,"","Sau khi trùng phản sư môn, ngươi được phong là <color=blue>Huyền Võ Chân Quân<color>, học được tuyệt học trấn phái<color=blue>Thái Cực Thần Công, Vô Ngã Vô Kiếm, Tam Hoàn Thao Nguyệt<color>.","Bước 1: Sau khi đẳng cấp đạt đến 60, đến <color=blue>Tử Tiêu Đại điện<color> gặp <color=blue>Đạo Nhất Chân Nhân<color>, xin trùng phản Võ Đang Phái.","Bước 2: Giao nộp <color=red>50000 ngân lượng<color>, trùng phản Võ Đang Phái.")
end;

--------------------------------

function ok()
end;
