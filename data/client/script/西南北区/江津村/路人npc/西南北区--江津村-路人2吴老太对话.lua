----西南北区 江津村 路人2吴老太对话

Include("\\script\\task\\newtask\\branch\\zhengpai\\branch_zhengpaitasknpc.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")


function main(sel)
	Uworld1051 = nt_getTask(1051)
	if ( Uworld1051 ~= 0 ) then
		branch_wulaotai()
	else
		Say("Tuy ta không có con trai, nhưng đã có một đứa con gái ngoan hiền hiếu thuận, người ta đều nói bà nhà ta có phúc!",0)
	end
end;