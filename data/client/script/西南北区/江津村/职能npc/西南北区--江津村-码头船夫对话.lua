--西南北区 江津村 码头船夫对话
--suyu
--200306015
-- Update: Dan_Deng(2003-08-21) 降低出村等级要求为5级

CurWharf = 2;
Include("\\script\\global\\station.lua")
---------------------------------------------------------------
function main(sel)

--if (GetLevel() >= 5) then		--等级达到十级
--	Say("Mu鑞 ng錳 thuy襫 甶 �﹗ v藋?", 2, "Ng錳 thuy襫/WharfFun", "Kh玭g ng錳/OnCancel");
--else		
--	Talk(1,"","B猲 ngo礽 lo筺 l筩, xem ng�琲 tr鉯 g� kh玭g ch苩! Ra ngo礽 th玭 ta e kh玭g gi� ��頲 m筺g �﹗!")
--end

end;

---------------------------------------------------------------
function  OnCancel()
   Say("Không tiền không thể lên thuyền! ",0)
end;

---------------------------------------------------------------
