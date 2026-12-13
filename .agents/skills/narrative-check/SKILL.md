---
name: narrative-check
description: Kiểm chứng dàn ý Lean trong Narrative Lab khi cần rà nhân quả, căn cứ cảm xúc, bước ngoặt nhân vật hoặc tác động của việc cắt và đảo cảnh.
---

# Kiểm chứng theo cảnh

Đọc bốn tệp của truyện cùng nhau. Chọn những cam kết mà nếu sai sẽ làm thay đổi cách đọc hoặc kết thúc. Viết định lý có tên trong `Checks.lean`, import Outline của chính truyện. Dùng các giá trị của dàn ý thật trong phép thử.

- **Logic.** Chạy chuỗi cảnh và chứng minh đích đến bằng `Fills step ending outline` với một trạng thái cuối cụ thể. Nếu truyện phụ thuộc vào thời điểm biết tin, kiểm tra cả mốc thời gian và nguồn tiếp nhận của đúng người. Tham khảo `Examples/MuaMua1998.lean` khi cần mô hình hóa manh mối.
- **Cảm xúc.** Tại cảnh quyết định, kiểm tra `Motive.supported`, `Motive.missing` hoặc `supportedEmotions` trên trạng thái do các hành động trước tạo ra. Ghi ở Notes vì sao trải nghiệm đó có sức nặng riêng với nhân vật.
- **Phát triển nhân vật.** Đặt lựa chọn then chốt vào hai thời điểm. Chứng minh điều gì ngăn nhân vật chọn sớm, cảnh nào thay đổi điều kiện và hành động sau đó gây hệ quả gì. Nếu nhân vật chủ ý lặp lại sai lầm, kiểm tra hệ quả mới của hành động lặp lại.
- **Thử cắt cảnh.** Tạo một biến thể bỏ hoặc đảo cảnh gây sức ép. Với `story_expect`, khóa lỗi đầu tiên và lý do mong đợi (chỉ số của `run` bắt đầu từ 1). Dùng `story_check` cho mệnh đề quyết định được. Giữ biến thể riêng để có thể chạy lại cùng bản chính.

Chạy `./lab run MaTruyen` và đọc giá trị trả về vì một giá trị `.error` vẫn có thể được in thành công. Chạy `./lab check MaTruyen` rồi `./lab check` sau khi hoàn thiện. Khi có lỗi, đối chiếu cảnh gây lỗi với dụng ý trước khi sửa luật hoặc thứ tự. Đọc cảnh báo Lean và hoàn tất chứng minh, tránh `sorry` và tiên đề thay thế. Báo riêng điều mô hình xác nhận được và phần tác giả còn cần đánh giá, chẳng hạn sức thuyết phục của một sự tha thứ.
