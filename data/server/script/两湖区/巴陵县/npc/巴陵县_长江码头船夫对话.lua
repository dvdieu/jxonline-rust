-- Ba Lăng Huyện - Bến thuyền Trường Giang
CurWharf = 5
Include("\\script\\global\\station.lua")

function main(sel)
    Say("Thuyền Phu: Ta có biệt hiệu là 'Lãng Lý Bạch Điều', ba đời đều sống dựa vào sông nước! Khách quan muốn đi thuyền đến đâu?",
        2,
        "Ngồi thuyền/WharfFun",
        "Không ngồi/OnCancel"
    )
end
