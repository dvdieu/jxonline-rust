--两湖区 巴陵县 铁匠对话
--update:zhaowenyi(2005-02-20)增加紫色及黄金装备铸造

Include("\\script\\global\\global_tiejiang.lua")

TIEJIANG_DIALOG = "<dec><npc>Việc buôn bán ở đây rất thuận lợi, đến ngay cả các huynh đệ của Thiên Vương Bang thường đến đây nhờ ta chế tạo binh khí."

function main(sel)
	tiejiang_village()
end;


function yes()
Sale(37);  			--弹出交易框
end;
