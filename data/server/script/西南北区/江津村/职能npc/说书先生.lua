--西南北区 江津村 说书先生罗晓音

function main(sel)

Say("Lưu lạc giang hồ cả nửa đời, cuối cùng chỉ là một kẻ bần hàn mà thôi!", 2, "Nghe một đoạn sách /yes", "Không nghe /no");

end;


function yes()
	i=random(0,2);
	if(i == 0)then
		PlayMusic("\\Music\\Music901.mp3")
	elseif(i == 1)then
		PlayMusic("\\Music\\Music902.mp3")
	else
		PlayMusic("\\Music\\Music903.mp3")
	end;
end;


function no()
end;
