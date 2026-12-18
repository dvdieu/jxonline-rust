Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\dailogsys\\dailogsay.lua")

function main(sel)
	if (GetTask(169) == 31) then
		Say("Thuốc của bổn tiệm toàn là thứ thượng hạng, có bệnh trị bệnh, không bệnh cường thân, có muốn mua một ít không?", 3, "Ta có việc khác muốn tìm ông./nv30HS", "Giao dịch/yes", "Không giao dịch/no")
	elseif (GetTask(169) == 33) and (HaveCommonItem(6,1,3948)>0) then
		Say("Thuốc của bổn tiệm toàn là thứ thượng hạng, có bệnh trị bệnh, không bệnh cường thân, có muốn mua một ít không?", 3, "Ta có việc khác muốn tìm ông./nv30HS2", "Giao dịch/yes", "Không giao dịch/no")
	elseif (GetTask(169) == 34) then
		Say("Thuốc của bổn tiệm toàn là thứ thượng hạng, có bệnh trị bệnh, không bệnh cường thân, có muốn mua một ít không?", 3, "Ta có việc khác muốn tìm ông./nv30HS3", "Giao dịch/yes", "Không giao dịch/no")
	else
		Say("Thuốc của bổn tiệm toàn là thứ thượng hạng, có bệnh trị bệnh, không bệnh cường thân, có muốn mua một ít không?", 2, "Giao dịch/yes", "Không giao dịch/no")
	end
end

function nv30HS3()
	Talk(2, "", "Ông chủ dược điếm: Băng Tàm Ngọc Lộ Cao đại hiệp cần đây, thuốc này trị ngoại thương rất tốt. Nếu không đủ dùng, hãy quay lại tìm ta.")
	AddNote("Đại hiệp nhận được Băng Tàm Ngọc Lộ Cao.")
	Msg2Player("Đại hiệp nhận được Băng Tàm Ngọc Lộ Cao.")
	SetTask(169, 35)
	tbAwardTemplet:GiveAwardByList({tbProp = {6,1,3949,0,0,0}, nBindState=-2}, "test", 1)
end

function nv30HS2()
	Talk(2, "", "Ông chủ dược điếm: Thật tốt quá! Ta sẽ chế vị thuốc này ngay, đại hiệp đợi một lát là có thể lấy được.")
	AddNote("Đưa dược liệu cho Ông chủ dược điếm, lát sau quay lại nhận Băng Tàm Ngọc Lộ Cao.")
	Msg2Player("Đưa dược liệu cho Ông chủ dược điếm, lát sau quay lại nhận Băng Tàm Ngọc Lộ Cao.")
	SetTask(169, 34)
	DelCommonItem(6,1,3948)
end

function nv30HS()
	Say("Ông chủ dược điếm: Ngươi có việc gì, mau nói đi.", 1, "Ta muốn mua một ít Băng Tàm Ngọc Lộ Cao/ngoclocao1")
end

function ngoclocao1()
	Talk(4, "", "Ông chủ dược điếm: Vị đại hiệp này, thiếu hiệp đến không đúng lúc, Băng Tàm Ngọc Lộ Cao chế tạo không khó, nhưng giờ còn thiếu một nguyên liệu quan trọng là Băng Tàm Tuế. Cách đây mấy hôm đã bị đạo tặc cướp hết.", "Người chơi: Việc này không khó, đợi ta đi đoạt về.", "Ông chủ dược điếm: Thật vậy sao? Vậy thì phó thác cho thiếu hiệp!")
	AddNote("Dược liệu bị cướp, đại hiệp nhất định phải đến Kiếm Các Tây Bắc (119/243) đánh bại đạo tặc đoạt lại Băng Tàm Tuế.")
	Msg2Player("Dược liệu bị cướp, đại hiệp nhất định phải đến Kiếm Các Tây Bắc (119/243) đánh bại đạo tặc đoạt lại Băng Tàm Tuế.")
	SetTask(169, 32)
end

function yes()
	Sale(12)
end

function no()
end
