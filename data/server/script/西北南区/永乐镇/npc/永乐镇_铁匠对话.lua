--西北南区 永乐镇 铁匠对话
Include("\\script\\global\\global_tiejiang.lua")

TIEJIANG_DIALOG = "<dec><npc>Muốn loại vũ khí nào? Cần loại nào sẽ có loại đó!"

function main(sel)
	tiejiang_village()
end;


function yes()
Sale(83);  			--弹出交易框
end;
