--中原北区 朱仙镇to宋金战场
--TrapID：中原北区 57
-- Update: Dan_Deng(2003-08-21) 降低出村等级要求为5级
Include("\\script\\battles\\battlehead.lua")

function main(sel)
	if ( GetLevel() < 40 ) then
		Talk( 1, "", "Chiến trường Tống Kim gian khổ khốc liệt, ngươi chưa đạt đến cấp 40 hãy về luyện thêm rồi hãy tính." );
	elseif ( GetLevel() >= 40 and GetLevel() < 80 ) then
		NewWorld( 323, 1570, 3085);
		SetFightState(0);
		Msg2Player( "Đến nơi báo danh Chiến Trường Tống Kim Sơ Cấp" );
	elseif ( GetLevel() >= 80 and GetLevel() < 120 ) then
		NewWorld( 324, 1570, 3085);
		SetFightState(0);
		Msg2Player( "Đến nơi báo danh Chiến Trường Tống Kim Trung Cấp" );
	else
		NewWorld( 325, 1570, 3085);
		SetFightState(0);
		Msg2Player( "Đến nơi báo danh Chiến Trường Tống Kim Cao Cấp" );
	end
end
