--天王帮帮助NPC

Include("\\script\\global\\map_helper.lua")
Include("\\script\\task\\newtask\\education\\dragonfive.lua")
npc_name = "Văn thư "

function main(sel)

UTask_tw = GetTask(3)

if (UTask_tw < 10*256) then						--未接天王帮入门任务，未入天王帮
	if (GetFaction() ~= "") then				--如果玩家已经属于另一门派
		Say("Có gì muốn tìm hiểu cứ hỏi ta!", 3, "Tìm hiểu quý bang/org", "Tìm hiểu các vị hảo hán/member", "Tìm hiểu bố cục nơi này/config")
		return
	else
		Say("Có gì muốn tìm hiểu cứ hỏi ta!", 4, "Tìm hiểu quý bang/org", "Tìm hiểu các vị hảo hán/member", "Tìm hiểu bố cục nơi này/config", "Làm sao để nhập môn?/task1")
		return	
	end
end;
	
if (UTask_tw == 70*256) then					--天王帮已经出师		
	Say("Thì ra là huynh đệ đồng môn! Không biết dạo này thế nào!?", 6, "Tiếp tục tìm hiểu Thiên Vương Bang /org", "Tiếp tục tìm hiểu các huynh đệ trước đây!/member", "Tìm hiểu lại bố cục nơi này/config", "Còn nhiệm vụ nào để làm nữa/task3","Tìm hiểu sở trường luyện công/map_help","Tìm hiểu võ nghệ bổn môn/skill_help")
	return
end;	

Say("Có gì muốn tìm hiểu cứ hỏi ta!", 7,"Đối thoại với Long Ngũ /Uworld1000_word","Tìm hiểu bổn bang/org", "Tìm hiểu đồng môn/member", "Tìm hiểu bố cục nơi này/config", "Tìm hiểu nhiệm vụ /task3","Tìm hiểu sở trường luyện công/map_help","Tìm hiểu võ nghệ bổn môn/skill_help")

end;

----------------------------------------------------------------------------------------------

function org()
Say("Muốn tìm hiểu phương diện nào?", 4, "Khởi nguyên môn phái/o1", "Vị trí địa lý /o2", "Địa vị giang hồ /o3", "Đặc sắc môn phái/o4")
end;


function member()
Say("Muốn tìm hiểu ai?", 14, "Bang chủ Dương Anh/m1", "Thiên Hộ pháp Lộ Vân Viễn/m2", "Địa Hộ pháp Hạ Thành/m3", "Tiền sứ Vương Tá /m4", "Tả sứ Cổ Bách/m5", "Hữu sứ Dương Hồ /m6", "Tôn Đạo Lĩnh/m7", "Môn đệ bán binh khí /m8", "Môn đệ bán trang bị /m9", "Môn đệ bán Dược phẩm/m10", "Thuyền phu bến phía đông/m11", "Thuyền phu bến phía nam/m12", "Thuyền phu bến phía tây/m13", "Thuyền phu bến phía bắc/m14")
end;


function config()
Say("Muốn tìm hiểu phương diện nào?", 6, "Các vùng lân cận/c1",  "Trung tâm đảo/c2", "Phía đông đảo/c3", "Phía nam đảo/c4", "Phía tây đảo/c5", "Phía bắc đảo/c6")
end;


function task1()
Say("Bổn môn chỉ thu nhận đệ tử hệ Kim. Muốn nhập môn học nghệ,chỉ cần thông qua hoàn thành nhiệm vụ nhập môn", 1, "Tìm hiểu cụ thể nhiệm vụ nhập môn/v1")
end;


function task2()
Say("<#> Ngươi đã xuất sư,không cần làm nhiệm vụ của bang phái nữa. Hiện đã "..UTask_tw.."<#>.", 0)
end;


function task3()

UTask_tw = GetTask(3)

if (UTask_tw < 10*256) then	
Say("<#> Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu. Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Ngươi đang thực hiện nhiệm vụ nhập môn. Hiện đã "..UTask_tw.."<#>.", 1, "Nhiệm vụ nhập môn/v1")
end;

if (UTask_tw == 10*256) then	
Say("<#> Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu. Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Ngươi hiện đã nhập môn,tiếp theo có thể nhận Nhiệm vụ Kê Huyết Thạch. Hiện đã "..UTask_tw.."<#>.", 1, "Nhiệm vụ Kê Huyết Thạch/v2")
end;

if (UTask_tw > 10*256) and (UTask_tw < 20*256) then	
Say("<#> Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu. Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Hiện ngươi đang tiến hành là Nhiệm vụ Kê Huyết Thạch. Hiện đã "..UTask_tw.."<#>.", 1, "Nhiệm vụ Kê Huyết Thạch/v2")
end;

if (UTask_tw == 20*256) then	
Say("<#> Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu. Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Tiếp theo có thể nhận Nhiệm vụ Bạch Thủy động. Hiện đã "..UTask_tw.."<#>.", 1, "Nhiệm vụ Bạch Thủy động/v3")
end;

if (UTask_tw > 20*256) and (UTask_tw < 30*256) then	
Say("<#> Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu. Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Hiện ngươi đang tiến hành là Nhiệm vụ Bạch Thủy động. Hiện đã "..UTask_tw.."<#>.", 1, "Nhiệm vụ Bạch Thủy động/v3")
end;

if (UTask_tw == 30*256) then	
Say("<#> Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu. Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Tiếp theo có thể nhận Nhiệm vụ Thiên Vương lệnh. Hiện đã "..UTask_tw.."<#>.", 1, "Nhiệm vụ Thiên Vương lệnh/v4")
end;

if (UTask_tw > 30*256) and (UTask_tw < 40*256) then	
Say("<#> Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu. Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Hiện ngươi đang tiến hành là Nhiệm vụ Thiên Vương lệnh. Hiện đã "..UTask_tw.."<#>.", 1, "Nhiệm vụ Thiên Vương lệnh/v4")
end;

if (UTask_tw == 40*256) then	
Say("<#> Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu. Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Tiếp theo có thể nhận Nhiệm vụ thuốc giải độc. Hiện đã "..UTask_tw.."<#>.", 1, "Nhiệm vụ thuốc giải độc/v5")
end;

if (UTask_tw > 40*256) and (UTask_tw < 50*256) then	
Say("<#> Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu. Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Hiện ngươi đang tiến hành là Nhiệm vụ thuốc giải độc. Hiện đã "..UTask_tw.."<#>.", 1, "Nhiệm vụ thuốc giải độc/v5")
end;

if (UTask_tw == 50*256) then	
Say("<#> Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu. Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Tiếp theo có thể nhận Nhiệm vụ Thủy quái. Hiện đã "..UTask_tw.."<#>.", 1, "Nhiệm vụ Thủy quái/v6")
end;

if (UTask_tw > 50*256) and (UTask_tw < 60*256) then	
Say("<#> Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu. Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Hiện ngươi đang tiến hành là Nhiệm vụ Thủy quái. Hiện đã "..UTask_tw.."<#>.", 1, "Nhiệm vụ Thủy quái/v6")
end;

if (UTask_tw == 60*256) then	
Say("<#> Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu. Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Tiếp theo có thể nhận Nhiệm vụ xuất sư. Hiện đã "..UTask_tw.."<#>.", 1, "Nhiệm vụ xuất sư /v7")
end;

if (UTask_tw > 60*256) and (UTask_tw < 70*256) then	
Say("<#> Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu. Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Hiện ngươi đang tiến hành là Nhiệm vụ xuất sư. Hiện đã "..UTask_tw.."<#>.", 1, "Nhiệm vụ xuất sư /v7")
end;

if (UTask_tw >= 70*256) and (UTask_tw < 80*256) then	
Say("<#> Muốn nhập môn học nghệ, trước tiên phải thông qua hoàn thành Nhiệm vụ nhập môn. Sau đó lần lượt hoàn thành 5 Nhiệm vụ của môn phái. Sẽ học được võ công, được phong Danh hiệu. Sau khi hoàn thành Nhiệm vụ xuất sư sẽ thành nghệ xuất sư. Hiện ngươi đang tiến hành là Nhiệm vụ Trùng phản sư môn. Hiện đã "..UTask_tw.."<#>.", 1, "Trùng phản sư môn/v8")
end;

end;

----------------------------------------------------------------------------------------------

function o1()
Say("Ngày trước Sở Vương Chung Tương khởi binh tại Động Đình hồ, kháng Kim chống Tống! Về sau Sở Vương bị sát hại,nghĩa quân tôn Dương Yêu làm thủ lĩnh,xưng là Đại Thánh Thiên Vương! Nghĩa quân phát triển thần tốc. Về sau bị Nhạc Phi tiêu diệt. Sau này con gái Dương yêu là Dương Anh trở lại nơi đây, chiêu tập nghĩa quân, nối tiếp nghiệp lớn!", 4, "Biết rồi/ok", "Vị trí địa lý /o2", "Địa vị giang hồ /o3", "Đặc sắc môn phái/o4")
end;

function o2()
Say("Thiên Vương đảo là một cô đảo thuộc khu vực Động Đình hồ, là căn cứ địa và cũng là Tổng đàn của nghĩa quân", 4, "Biết rồi/ok", "Khởi nguyên môn phái/o1", "Địa vị giang hồ /o3", "Đặc sắc môn phái/o4")
end;

function o3()
Say("Bổn bang bốn bề sông hồ. Có bi tráng, có hào hùng,bang chúng an cư lạc nghiệp! Kháng Kim chống Tống! Thiên hạ vang danh!", 4, "Biết rồi/ok", "Khởi nguyên môn phái/o1", "Vị trí địa lý /o2", "Đặc sắc môn phái/o4")
end;

function o4()
Say("Đệ tử bổn bang rất đoàn kết! Hào khí xung thiên! Xem trọng nghĩa khí! Ai ai cũng là Hảo hán!", 4, "Biết rồi/ok", "Khởi nguyên môn phái/o1", "Vị trí địa lý /o2", "Địa vị giang hồ /o3")
end;

--------------------------------

function m1()
Say("Vị trí: <color=blue>Tẩm cung<color>   Tọa độ: <color=blue>201,199<color>   Phụ trách: <color=blue>nhiệm vụ<color><enter>Tính tình cương ngạnh, chí công vô tư,võ nghệ cao cường, gan dạ hơn người, không kém gì tu mi nam tử!", 14, "Biết rồi/ok", "Thiên Hộ pháp Lộ Vân Viễn/m2", "Địa Hộ pháp Hạ Thành/m3", "Tiền sứ Vương Tá /m4", "Tả sứ Cổ Bách/m5", "Hữu sứ Dương Hồ /m6", "Tôn Đạo Lĩnh/m7", "Môn đệ bán binh khí /m8", "Môn đệ bán trang bị /m9", "Môn đệ bán Dược phẩm/m10", "Thuyền phu bến phía đông/m11", "Thuyền phu bến phía nam/m12", "Thuyền phu bến phía tây/m13", "Thuyền phu bến phía bắc/m14")
end;

function m2()
Say("Vị trí: <color=blue>Đại điện<color>   Tọa độ: <color=blue>200,199<color>   Phụ trách: <color=blue>nhiệm vụ<color><enter> Một người cực trọng nghĩa khí, rất trung thành với bang chủ Dương Anh, được đồng môn nể phục!", 14, "Biết rồi/ok", "Bang chủ Dương Anh/m1", "Địa Hộ pháp Hạ Thành/m3", "Tiền sứ Vương Tá /m4", "Tả sứ Cổ Bách/m5", "Hữu sứ Dương Hồ /m6", "Tôn Đạo Lĩnh/m7", "Môn đệ bán binh khí /m8", "Môn đệ bán trang bị /m9", "Môn đệ bán Dược phẩm/m10", "Thuyền phu bến phía đông/m11", "Thuyền phu bến phía nam/m12", "Thuyền phu bến phía tây/m13", "Thuyền phu bến phía bắc/m14")
end;

function m3()
Say("Vị trí: <color=blue>phía đông Hiệu lệnh đài<color>   Tọa độ: <color=blue>209,196<color>   Phụ trách: <color=blue>nhiệm vụ<color><enter> làm việc luôn cẩn thận, được đồng môn tin yêu.", 14, "Biết rồi/ok", "Bang chủ Dương Anh/m1", "Thiên Hộ pháp Lộ Vân Viễn/m2", "Tiền sứ Vương Tá /m4", "Tả sứ Cổ Bách/m5", "Hữu sứ Dương Hồ /m6", "Tôn Đạo Lĩnh/m7", "Môn đệ bán binh khí /m8", "Môn đệ bán trang bị /m9", "Môn đệ bán Dược phẩm/m10", "Thuyền phu bến phía đông/m11", "Thuyền phu bến phía nam/m12", "Thuyền phu bến phía tây/m13", "Thuyền phu bến phía bắc/m14")
end;

function m4()
Say("Vị trí: <color=blue>Tiền điện<color>   Tọa độ: <color=blue>200,199<color>   Phụ trách: <color=blue>nhiệm vụ<color><enter>Nhân xưng: 'Nghĩa Công minh'. Là người rất trọng nghĩa khí, quang minh lỗi lạc. Rất trung thành với bang chủ ", 14, "Biết rồi/ok", "Bang chủ Dương Anh/m1", "Thiên Hộ pháp Lộ Vân Viễn/m2", "Địa Hộ pháp Hạ Thành/m3", "Tả sứ Cổ Bách/m5", "Hữu sứ Dương Hồ /m6", "Tôn Đạo Lĩnh/m7", "Môn đệ bán binh khí /m8", "Môn đệ bán trang bị /m9", "Môn đệ bán Dược phẩm/m10", "Thuyền phu bến phía đông/m11", "Thuyền phu bến phía nam/m12", "Thuyền phu bến phía tây/m13", "Thuyền phu bến phía bắc/m14")
end;

function m5()
Say("Vị trí: <color=blue>tây Biên điện<color>   Tọa độ: <color=blue>202,193<color>   Phụ trách: <color=blue>nhiệm vụ<color><enter>Nhân xưng 'Bát Diện Thần'. Tính tình nóng nảy, cực kỳ háo thắng!", 14, "Biết rồi/ok", "Bang chủ Dương Anh/m1", "Thiên Hộ pháp Lộ Vân Viễn/m2", "Địa Hộ pháp Hạ Thành/m3", "Tiền sứ Vương Tá /m4", "Hữu sứ Dương Hồ /m6", "Tôn Đạo Lĩnh/m7", "Môn đệ bán binh khí /m8", "Môn đệ bán trang bị /m9", "Môn đệ bán Dược phẩm/m10", "Thuyền phu bến phía đông/m11", "Thuyền phu bến phía nam/m12", "Thuyền phu bến phía tây/m13", "Thuyền phu bến phía bắc/m14")
end;

function m6()
Say("Vị trí: <color=blue>đông Biên điện<color>   Tọa độ: <color=blue>218,198<color>   Phụ trách: <color=blue>nhiệm vụ<color><enter>Nhân xưng: 'Cửu Khiếu Linh Hồ', anh hùng tuấn kiệt, thông minh hơn người!", 14, "Biết rồi/ok", "Bang chủ Dương Anh/m1", "Thiên Hộ pháp Lộ Vân Viễn/m2", "Địa Hộ pháp Hạ Thành/m3", "Tiền sứ Vương Tá /m4", "Tả sứ Cổ Bách/m5", "Tôn Đạo Lĩnh/m7", "Môn đệ bán binh khí /m8", "Môn đệ bán trang bị /m9", "Môn đệ bán Dược phẩm/m10", "Thuyền phu bến phía đông/m11", "Thuyền phu bến phía nam/m12", "Thuyền phu bến phía tây/m13", "Thuyền phu bến phía bắc/m14")
end;

function m7()
Say("Vị trí: <color=blue>Lối vào Thủy trại<color>   Tọa độ: <color=blue>191,210<color>   Phụ trách: <color=blue>nhiệm vụ<color><enter>là người nóng nảy nhưng rất trung nghĩa", 14, "Biết rồi/ok", "Bang chủ Dương Anh/m1", "Thiên Hộ pháp Lộ Vân Viễn/m2", "Địa Hộ pháp Hạ Thành/m3", "Tiền sứ Vương Tá /m4", "Tả sứ Cổ Bách/m5", "Hữu sứ Dương Hồ /m6", "Môn đệ bán binh khí /m8", "Môn đệ bán trang bị /m9", "Môn đệ bán Dược phẩm/m10", "Thuyền phu bến phía đông/m11", "Thuyền phu bến phía nam/m12", "Thuyền phu bến phía tây/m13", "Thuyền phu bến phía bắc/m14")
end;

function m8()
Say("Vị trí: <color=blue>Quãng trường Hiệu lệnh đài<color>   Tọa độ: <color=blue>207,193<color>   Phụ trách: <color=blue>Giao dịch binh khí<color>", 14, "Biết rồi/ok", "Bang chủ Dương Anh/m1", "Thiên Hộ pháp Lộ Vân Viễn/m2", "Địa Hộ pháp Hạ Thành/m3", "Tiền sứ Vương Tá /m4", "Tả sứ Cổ Bách/m5", "Hữu sứ Dương Hồ /m6", "Tôn Đạo Lĩnh/m7", "Môn đệ bán trang bị /m9", "Môn đệ bán Dược phẩm/m10", "Thuyền phu bến phía đông/m11", "Thuyền phu bến phía nam/m12", "Thuyền phu bến phía tây/m13", "Thuyền phu bến phía bắc/m14")
end;

function m9()
Say("Vị trí: <color=blue>Quãng trường Hiệu lệnh đài<color>   Tọa độ: <color=blue>205,194<color>   Phụ trách: <color=blue>Giao dịch trang bị<color>", 14, "Biết rồi/ok", "Bang chủ Dương Anh/m1", "Thiên Hộ pháp Lộ Vân Viễn/m2", "Địa Hộ pháp Hạ Thành/m3", "Tiền sứ Vương Tá /m4", "Tả sứ Cổ Bách/m5", "Hữu sứ Dương Hồ /m6", "Tôn Đạo Lĩnh/m7", "Môn đệ bán binh khí /m8", "Môn đệ bán Dược phẩm/m10", "Thuyền phu bến phía đông/m11", "Thuyền phu bến phía nam/m12", "Thuyền phu bến phía tây/m13", "Thuyền phu bến phía bắc/m14")
end;

function m10()
Say("Vị trí: <color=blue>Quãng trường Hiệu lệnh đài<color>   Tọa độ: <color=blue>212,195<color>   Phụ trách: <color=blue>Giao dịch Dược phẩm<color>", 14, "Biết rồi/ok", "Bang chủ Dương Anh/m1", "Thiên Hộ pháp Lộ Vân Viễn/m2", "Địa Hộ pháp Hạ Thành/m3", "Tiền sứ Vương Tá /m4", "Tả sứ Cổ Bách/m5", "Hữu sứ Dương Hồ /m6", "Tôn Đạo Lĩnh/m7", "Môn đệ bán binh khí /m8", "Môn đệ bán trang bị /m9", "Thuyền phu bến phía đông/m11", "Thuyền phu bến phía nam/m12", "Thuyền phu bến phía tây/m13", "Thuyền phu bến phía bắc/m14")
end;

function m11()
Say("Vị trí: <color=blue>bến tàu phía đông<color>   Tọa độ: <color=blue>218,210<color>   Phụ trách: <color=blue>giao thông<color>", 14, "Biết rồi/ok", "Bang chủ Dương Anh/m1", "Thiên Hộ pháp Lộ Vân Viễn/m2", "Địa Hộ pháp Hạ Thành/m3", "Tiền sứ Vương Tá /m4", "Tả sứ Cổ Bách/m5", "Hữu sứ Dương Hồ /m6", "Tôn Đạo Lĩnh/m7", "Môn đệ bán binh khí /m8", "Môn đệ bán trang bị /m9", "Môn đệ bán Dược phẩm/m10", "Thuyền phu bến phía nam/m12", "Thuyền phu bến phía tây/m13", "Thuyền phu bến phía bắc/m14")
end;

function m12()
Say("Vị trí: <color=blue>bến tàu phía nam<color>   Tọa độ: <color=blue>176,216<color>   Phụ trách: <color=blue>giao thông<color>", 14, "Biết rồi/ok", "Bang chủ Dương Anh/m1", "Thiên Hộ pháp Lộ Vân Viễn/m2", "Địa Hộ pháp Hạ Thành/m3", "Tiền sứ Vương Tá /m4", "Tả sứ Cổ Bách/m5", "Hữu sứ Dương Hồ /m6", "Tôn Đạo Lĩnh/m7", "Môn đệ bán binh khí /m8", "Môn đệ bán trang bị /m9", "Môn đệ bán Dược phẩm/m10", "Thuyền phu bến phía đông/m11", "Thuyền phu bến phía tây/m13", "Thuyền phu bến phía bắc/m14")
end;

function m13()
Say("Vị trí: <color=blue>bến tàu phía tây<color>   Tọa độ: <color=blue>183,189<color>   Phụ trách: <color=blue>giao thông<color>", 14, "Biết rồi/ok", "Bang chủ Dương Anh/m1", "Thiên Hộ pháp Lộ Vân Viễn/m2", "Địa Hộ pháp Hạ Thành/m3", "Tiền sứ Vương Tá /m4", "Tả sứ Cổ Bách/m5", "Hữu sứ Dương Hồ /m6", "Tôn Đạo Lĩnh/m7", "Môn đệ bán binh khí /m8", "Môn đệ bán trang bị /m9", "Môn đệ bán Dược phẩm/m10", "Thuyền phu bến phía đông/m11", "Thuyền phu bến phía nam/m12", "Thuyền phu bến phía bắc/m14")
end;

function m14()
Say("Vị trí: <color=blue>bến tàu phía bắc<color>   Tọa độ: <color=blue>241,181<color>   Phụ trách: <color=blue>giao thông<color>", 14, "Biết rồi/ok", "Bang chủ Dương Anh/m1", "Thiên Hộ pháp Lộ Vân Viễn/m2", "Địa Hộ pháp Hạ Thành/m3", "Tiền sứ Vương Tá /m4", "Tả sứ Cổ Bách/m5", "Hữu sứ Dương Hồ /m6", "Tôn Đạo Lĩnh/m7", "Môn đệ bán binh khí /m8", "Môn đệ bán trang bị /m9", "Môn đệ bán Dược phẩm/m10", "Thuyền phu bến phía đông/m11", "Thuyền phu bến phía nam/m12", "Thuyền phu bến phía tây/m13")
end;

--------------------------------

function c1()
Say("Không có đường nối đất liền. Ngồi thuyền có thể đến Ba Lăng huyện", 6, "Biết rồi/ok", "Trung tâm đảo/c2", "Phía đông đảo/c3", "Phía nam đảo/c4", "Phía tây đảo/c5", "Phía bắc đảo/c6")
end;

function c2()
Say("Tổng đàn thứ tự có: Tiền điện (201,198) ; Hiệu lệnh đài (210,194) ; Đại điện (214,192) ; Tẩm cung (223,196) ", 6, "Biết rồi/ok", "Các vùng lân cận/c1", "Phía đông đảo/c3", "Phía nam đảo/c4", "Phía tây đảo/c5", "Phía bắc đảo/c6")
end;

function c3()
Say("Có bến tàu và đáy Động Đình hồ (216,205) .", 6, "Biết rồi/ok", "Các vùng lân cận/c1", "Trung tâm đảo/c2", "Phía nam đảo/c4", "Phía tây đảo/c5", "Phía bắc đảo/c6")
end;

function c4()
Say("Có bến tàu và Thủy trại", 6, "Biết rồi/ok", "Các vùng lân cận/c1", "Trung tâm đảo/c2", "Phía đông đảo/c3", "Phía tây đảo/c5", "Phía bắc đảo/c6")
end;

function c5()
Say("Có bến tàu.", 6, "Biết rồi/ok", "Các vùng lân cận/c1", "Trung tâm đảo/c2", "Phía đông đảo/c3", "Phía nam đảo/c4", "Phía bắc đảo/c6")
end;

function c6()
Say("Có bến tàu và Thiên Vương đảo sơn động (226,186)?.", 6, "Biết rồi/ok", "Các vùng lân cận/c1", "Trung tâm đảo/c2", "Phía đông đảo/c3", "Phía nam đảo/c4", "Phía tây đảo/c5")
end;

--------------------------------

function v1()							
Talk(6, "", "Thông qua hoàn thành nhiệm vụ này, ngươi có thể gia nhập Thiên Vương Bang, trở thành <color=blue>Thị Vệ<color>, học được võ công <color=blue>Kinh Lôi Trảm, Hồi Phong Lạc Nhạn, Trảm Long Quyết<color>.<enter>Tiếp nhận nhiệm vụ, cần phải đạt điều kiện sau: Ngũ hành thuộc tính: hệ Kim, đắng cấp đạt đến 10, không làm nhiệm vụ nhập môn của bất kỳ môn phái nào","Bước 1: Đến <color=blue>lối vào Thủy trại phí Nam<color> gặp <color=blue>Tôn Đạo Lĩnh<color>. Tiếp nhận nhiệm vụ, di9 <color=blue>Ba Lăng huyện<color> mua rượu <color=red>Bồng Lai Xuân<color>.", "Bước 2: Đến <color=blue>Tửu quán ở Ba Lăng huyện<color> tiếp nhận nhiệm vụ đi tìm 3 loại dược liệu để cất rượu, gồm: <color=red>Linh Chi, Huyền Sâm, Hà Thủ Ô<color>.", "Bước 3: Đến <color=blue>phía đông Vũ Lăng sơn<color> tìm <color=red>Linh Chi, Huyền Sâm. Hà Thủ Ô<color>.", "Bước 4: Mang dược liệu trở lại <color=blue>Tửu quán<color> biết được cần phải đợi <color=blue>1 giờ<color>. 1 giờ sau quay lại để lấy rượu <color=red>Bồng Lai Xuân<color>.", "Bước 5: Trở về <color=blue>Thiên Vương đảo<color>, giao <color=red>Bồng Lai Xuân<color> cho <color=blue>Tôn Đạo Lĩnh<color>, nhiệm vụ hoàn thành. Nếu 'Bồng Lai Xuân' bị mất, phải thực hiện lại từ đầu")
end;


function v2()
Talk(4, "", "Sau khi hoàn thành nhiệm vụ này, ngươi được phong là <color=blue>Thị Vệ trưởng<color>, học được võ công <color=blue>Thiên Vương Chùy pháp#Thiên Vương Thương pháp#Thiên Vương Đao pháp<color>.<enter>Tiếp nhận nhiệm vụ này cần phải là đệ tử trên cấp 10","Bước 1: Đến <color=blue>Tiền điện<color> gặp <color=blue>Vương Tá<color>. Tiếp nhận nhiệm vụ, đến <color=blue>Thiên Vương đảo Sơn động<color> tìm <color=red>3 viên Kê Huyết Thạch<color>.", "Bước 2: Đến <color=blue>Thiên Vương đảo Sơn động<color> đánh 3 con <color=blue>Kim Miêu Vương, Xá Lị tinh, Đại Hoán Hùng<color> sẽ có thể lấy được <color=red>Kê Huyết Thạch<color>.", "Bước 3: Trở về <color=blue>Tiền điện<color> giao <color=red>3 viên Kê Huyết Thạch<color> cho <color=blue>Vương Tá<color>, nhiệm vụ hoàn thành. ")
end;


function v3()
Talk(4, "", "Sau khi hoàn thành nhiệm vụ này, ngươi được phong là <color=blue>Thủ Trại Hãn Tướng<color>, học được võ công <color=blue>Tĩnh Tâm Quyết<color>.<enter>Tiếp nhận nhiệm vụ cần phải là đệ tử cấp 20 và đã hoàn thành nhiệm vụ Kê Huyết Thạch.","Bước 1: Đến <color=blue>đông Biên điện<color> gặp <color=blue>Dương Hồ<color>. Tiếp nhận nhiệm vụ, đến <color=blue>Bạch Thủy động<color> đánh thổ phỉ ", "Bước 2: Đến <color=blue>Bạch Thủy động<color>, lần lượt đánh bại <color=blue>3 tên Thổ Phỉ đầu mục<color>, nhận được <color=red>1 lá cờ Gấm<color>.", "Bước 3: Trở về <color=blue>Thiên Vương đảo<color> giao <color=red>cờ Gấm<color> cho <color=blue>Dương Hồ<color>, nhiệm vụ hoàn thành. Nếu cờ Gấm mất đi, cần phải thực hiện nhiệm vụ lại từ đầu!")
end;


function v4()
Talk(4, "", "Sau khi hoàn thành nhiệm vụ này, ngươi được phong là <color=blue>Chưởng Đà Đầu lĩnh<color>, học được võ công <color=blue>Bát Phong Trảm, Dương Quan Tam Điệp, Hàng Vân Quyết<color>.<enter>Tiếp nhận nhiệm vụ cần phải là đệ tử cấp 30 và đã hoàn thành Nhiệm vụ Bạch Thủy động.","Bước 1: Đến <color=blue>tây Biên điện<color> gặp <color=blue>Cổ Bách<color>. Tiếp nhận nhiệm vụ, đến <color=blue>Yến Tử động<color> tìm <color=red>Thiên Vương lệnh<color>.", "Bước 2: Đến <color=blue>Yến Tử động<color> đánh bại tên đầu lĩnh <color=blue>Báo Tử Đầu<color> sẽ lấy được <color=red>Thiên Vương lệnh<color>.", "Bước 3: Trở về <color=blue>Thiên Vương đảo<color> giao <color=red>Thiên Vương lệnh<color> cho <color=blue>Cổ Bách<color>, nhiệm vụ hoàn thành. Nếu Thiên Vương lệnh mất đi, cần phải thực hiện nhiệm vụ lại từ đầu!")
end;


function v5()
Talk(7, "", "Sau khi hoàn thành nhiệm vụ này, ngươi được phong là <color=blue>Thủy Đạo Thống Lĩnh<color>, học được võ công <color=blue>Đoạn Hồn Thích<color>.<enter>Tiếp nhận nhiệm vụ cần phải là đệ tử cấp 40 và đã hoàn thành Nhiệm vụ Thiên Vương lệnh.","Bước 1: Đến <color=blue>Đại điện<color> gặp <color=blue>Lộ Vân Viễn<color>. Tiếp nhận nhiệm vụ, đến <color=blue>Ba Lăng huyện<color> tìm <color=blue>Ngô Thần y<color> xin thuốc giải nọc rắn", "Bước 2: Đi <color=blue>Ba Lăng huyện<color> tìm <color=blue>Ngô Thần y (199,200)<color>. Tiếp nhận nhiệm vụ, đi tìm 2 loại Dược liệu: <color=red>Da thằn lằn<color> và <color=red>chân Lục Thủ Quy<color>.", "Bước 3: Đi <color=blue>Phục Lưu động<color>, đánh bại <color=blue>Thằn làn đỏ<color> có thể lấy được <color=red>Da Thằn lằn<color>.", "Về lại <color=blue>Thủy trại<color> tìm <color=blue> Ngư ông (179,210)<color>, biết được cần phải có trùng đỏ mới lấy được chan rùa xanh. Hãy di tìm <color=blue>Thủy Sinh<color>,đứa bé yêu cầu dùng trứng gà đổi lấy trùng đỏ. Lại tìm <color=blue>Hà Tẩu (190,213)<color>, tiếp nhận nhiệm vụ đến <color=blue>Ba Lăng huyện<color> mua <color=red> hạt sen <color>.","Mang hạt sen về cho Hà Tẩu, nhận được <color=red>3 quả trứng gà<color>, mang trứng gà giao cho <color=blue>Thủy Sinh (184,212)<color>, nhận được <color=red>5 con trùng đỏ<color>,mang trùn về cho <color=blue>Ngư ông (179,210)<color>,nhận được <color=red>Lục Thủ Quy<color>.", "Bước 4: Trở về <color=blue>Đại điện<color>, giao 2 Dược liệu cho <color=blue>Lộ Vân Viễn<color>, nhiệm vụ hoàn thành. ")
end;


function v6()
Talk(4, "", "Sau khi hoàn thành nhiệm vụ này, ngươi được phong là <color=blue>Hộ đảo Tướng quân<color>, học được võ công <color=blue>Kim Chung Tráo<color>.<enter>Tiếp nhận nhiệm vụ cần phải là đệ tử cấp 50 và đã hoàn thành Nhiệm vụ thuốc giải độc.","Bước 1: Đến <color=blue>phía đông Hiệu lệnh đài<color> gặp <color=blue>Hạ Thành<color>. Tiếp nhận nhiệm vụ, xuống đáy Động Đình hồ điều tra Thủy quái", "Bước 2: Đi xuống <color=blue>đáy Động Đình hồ<color>, xuống <color=blue>tầng 2<color> tìm thấy <color=blue>Thủy quái<color>,đánh bại Thủy quái sẽ lấy được <color=red>Ngũ Sắc thạch<color>.", "Bước 3: Trở về <color=blue>Thiên Vương Bang <color> giao <color=red>Ngũ Sắc thạch<color> cho <color=blue>Hạ Thành<color>, nhiệm vụ hoàn thành. Nếu Ngũ Sắc Thạch mất đi, cần phải thực hiện nhiệm vụ lại từ đầu!")
end;


function v7()
Talk(5, "", "Sau khi hoàn thành nhiệm vụ này, ngươi được phong là <color=blue>Trấn Bang Nguyên soái<color>, thuận lợi xuất sư.<enter>Tiếp nhận nhiệm vụ cần phải là đệ tử cấp 50 và đã hoàn thành Nhiệm vụ Thủy quái.","Bước 1: Đến <color=blue>Tẩm cung<color> gặp <color=blue>Bang chủ Dương Anh<color>. Tiếp nhận nhiệm vụ, đến <color=blue>Thanh Loa đảo <color> lấy lại <color=red>Thiên Vương Di Thư<color>.", "Bước 2: Ngồi thuyền đến <color=blue>Thanh Loa đảo <color>, đánh bại <color=blue>Cóc tinh, cá sấu tinh<color> hoặc <color=blue>Thằn lằn tinh<color> sẽ lấy được 1 chiếc <color=red>Chìa khóa<color>. Đến phái bắc hồ mở <color=blue>Bảo rương (205,186)<color>,phát hiện Thiên Vương Di Thư đã bị bọn người Kim lấy đi!", "Bước 3: Đi vào <color=blue>Thanh Loa đảo Sơn động<color>, đánh bại tên thủ lĩnh <color=blue>Đồ Nhân<color>, lấy lại <color=red>Thiên Vương Di Thư<color>.", "Bước 4: Trở về <color=blue>Tẩm cung<color> giao <color=red>Thiên Vương Di Thư<color> cho <color=blue>Bang chủ Dương Anh<color>, nhiệm vụ hoàn thành. Nếu Thiên Vương Di Thư mất đi,cần phải thực hiện nhiệm vụ lại từ đầu!")
end;

function v8()
Talk(3,"","Thông qua Trùng phản sư môn, ngươi được phong là <color=blue>Kình Thiên Nguyên Soái<color>, học được tuyệt học trấn phái <color=blue>Thiên Vương Chiến ý, võ công: Vô Tâm Trảm, Huyết Chiến Bát Phương, Thừa Long Quyết<color>.","Bước 1: Sau khi đạt đến cấp 60, đến <color=blue>Tẩm cung<color> gặp <color=blue>Bang chủ Dương Anh<color>, xin được trùng phản Thiên Vương Bang.","Bước 2: Tặng cho môn phái <color=red>50000 ngân lượng<color> trùng phản Thiên Vương Bang.")
end;

--------------------------------

function ok()
end;
