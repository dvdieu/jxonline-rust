-- Lễ Quan (Nhận lễ phẩm & hỗ trợ tân thủ)

function main(sel)
    Say("Lễ Quan: Chào mừng thiếu hiệp đến với Võ Lâm Truyền Kỳ! Tại hạ phụ trách phát thưởng và hỗ trợ võ lâm đồng đạo, xin hỏi cần giúp gì?",
        3,
        "Nhận ngân lượng hỗ trợ (+50.000 lượng)/lq_silver",
        "Nhận kinh nghiệm rèn luyện (+10.000 EXP)/lq_exp",
        "Cáo từ/OnCancel"
    )
end

function lq_silver()
    Earn(50000)
    Msg2Player("Lễ Quan tặng bạn 50.000 lượng bạc!")
end

function lq_exp()
    AddOwnExp(10000)
    Msg2Player("Lễ Quan truyền thụ tâm pháp, nhận được 10.000 điểm kinh nghiệm!")
end

function OnCancel()
end
