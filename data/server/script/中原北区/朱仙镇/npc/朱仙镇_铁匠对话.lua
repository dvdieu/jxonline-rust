--中原北区 朱仙镇 铁匠对话
Include("\\script\\global\\global_tiejiang.lua")

TIEJIANG_DIALOG = "<dec><npc>Cần món vũ khí nào cứ nói ra, không có món nào ta không làm được!"

function main(sel)
	tiejiang_village()
end;


function yes()
Sale(86);  			--弹出交易框
end;
