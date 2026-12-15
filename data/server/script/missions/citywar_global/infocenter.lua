-- Công Thành Chiến Tiếp Đầu Nhân

function main(sel)
    Say("Tiếp Đầu Nhân Công Thành Chiến: Trận Công Thành Chiến Thất Đại Thành Thị là nơi các bang hội tranh hùng xưng bá võ lâm! Thiếu hiệp muốn tìm hiểu điều gì?",
        2,
        "Tìm hiểu quy tắc Công Thành Chiến/cw_rules",
        "Tạm biệt/OnCancel"
    )
end

function cw_rules()
    Say("Tiếp Đầu Nhân: Các bang hội đạt yêu cầu có thể báo danh công thành tại Thất Đại Thành Thị (Biện Kinh, Tương Dương, Dương Châu, Thành Đô, Phượng Tường, Đại Lý, Lâm An). Hiện tại chiến trường đang trong thời gian hòa bình, hãy tích lũy thực lực chờ ngày khai chiến!", 0)
end

function OnCancel()
end
