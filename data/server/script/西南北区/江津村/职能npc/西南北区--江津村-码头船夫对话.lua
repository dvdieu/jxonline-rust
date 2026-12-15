-- Giang Tân Thôn - Bến thuyền
CurWharf = 2
Include("\\script\\global\\station.lua")

function main(sel)
    Say("Thuyền Phu: Sóng êm gió lặng, khách quan muốn ngồi thuyền đi đâu vậy?",
        2,
        "Ngồi thuyền/WharfFun",
        "Không ngồi/OnCancel"
    )
end
