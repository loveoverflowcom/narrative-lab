---
name: narrative-outline
description: Dùng trong Narrative Lab để biến ý tưởng thành dàn ý theo cảnh và mô hình Lean 4, hoặc sửa diễn biến và cung nhân vật của một truyện.
---

# Từ ý tưởng đến dàn ý

1. Đọc ý tưởng và phần truyện đã có. Giữ các dữ kiện tác giả chốt, ghi ngắn những quyết định tự chọn và bí mật cần để mở vào `Notes.md`. Với truyện mới, chọn mã đúng quy ước trong README và chạy `./lab new MaTruyen "Nhan đề"`. Với truyện đang viết, sửa trong thư mục hiện có.
2. Trong `Notes.md`, viết dàn ý đủ để tác giả triển khai thành văn. Mỗi cảnh cần một diễn biến cụ thể, điểm nhìn, điều nhân vật muốn lúc đó, sức ép buộc họ lựa chọn và hệ quả dẫn sang cảnh sau. Khi thứ tự kể lệch thời gian thực, ghi cả hai mốc. Chọn số cảnh theo độ dài và nhịp truyện.
3. Theo dõi cung của từng nhân vật chính qua hành vi. Ghi cách họ thường ứng phó lúc đầu, trải nghiệm làm cách ấy lung lay, rồi một quyết định có giá phải trả ở đoạn sau. Với kết mở hoặc nhân vật cố chấp, chỉ ra điều đã đổi trong hoàn cảnh và cái giá của việc giữ nguyên lựa chọn. Để cảm xúc trái chiều cùng tồn tại khi hợp với dụng ý.
4. Trong `World.lean`, thay dữ liệu ví dụ bằng thế giới của truyện. Chọn các dữ kiện thật sự chi phối hành động, như ai đã nhận tin, tin vào điều gì hoặc đang nợ ai. Dùng `Motive` với căn cứ có thể truy về cảnh cụ thể. Đặt tri thức và động cơ theo từng người khi chúng khác nhau.
5. Trong `Outline.lean`, ánh xạ những nhịp có tác động vào `Action`, ghi tên hành động tương ứng bên cạnh cảnh trong Notes. Viết `step` kiểm tra tiền điều kiện trên trạng thái trước hành động, cập nhật hệ quả hoặc trả lỗi cụ thể. Giữ `step`, `start`, `outline` và các kiểu in được bằng `Repr` để `./lab run` hoạt động. Nếu có hồi tưởng, phân biệt thứ tự chuyển trạng thái trong thế giới với thứ tự tiết lộ cho người đọc.
6. Chuyển những cam kết của dàn ý sang `Checks.lean` theo skill [narrative-check](../narrative-check/SKILL.md). Đối chiếu lại Notes sau khi sửa mô hình.
