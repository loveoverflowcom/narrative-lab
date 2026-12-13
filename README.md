# Narrative Lab

Xây dàn ý bằng Lean 4 trước khi viết văn. Lưu các quy tắc dùng chung trong `NarrativeLab/`, để giả định và lựa chọn nghệ thuật riêng tại từng truyện.

## Đưa ý tưởng cho Codex, Claude Code hoặc Gemini CLI

Mở repo làm thư mục dự án và đưa ý tưởng, chẳng hạn “Một cô thợ ảnh nhận ra người cha mất tích trong tấm hình cưới khách vừa mang đến rửa. Giữ kết mở về lý do ông bỏ đi.” [AGENTS.md](AGENTS.md) hướng dẫn tác nhân tạo dàn ý theo cảnh trong `Notes.md`, mô hình Lean và các phép thử trong cùng thư mục truyện. Claude Code và Gemini CLI có tệp chỉ dẫn ở gốc repo trỏ về cùng quy trình.

## Viết truyện đầu tiên

```sh
cd /home/manhpd/Projects/narrative-lab
./lab new MuaHe1998 "Mùa hè 1998"
./lab run MuaHe1998
./lab check MuaHe1998
```

Dùng mã bắt đầu bằng chữ hoa A–Z, các ký tự sau gồm chữ Latin không dấu, số hoặc dấu gạch dưới. Tiêu đề trong ngoặc kép dùng được tiếng Việt. Lệnh tạo tự kiểm tra bản mẫu và từ chối ghi đè. Nếu đã có truyện, mở các tệp hiện có rồi dùng `check`.

| Tệp trong Stories/MuaHe1998 | Việc của tác giả |
| --- | --- |
| Notes.md | Ghi câu hỏi trung tâm, mục tiêu, các cảnh và những chỗ muốn để ngỏ |
| World.lean | Đặt nhân vật, sự thật, trạng thái, cảm xúc và lý do |
| Outline.lean | Định nghĩa điều kiện của hành động, hậu quả, chuỗi lựa chọn và đích đến |
| Checks.lean | Viết các điều phải còn đúng sau mỗi lần sửa truyện |

Mẫu kể chuyện một người phải đính chính dù vẫn xấu hổ. Hãy thử bỏ `.seeAccusation` khỏi `outline`. Lệnh `./lab run MuaHe1998` trả về lỗi ở bước 2 vì thiếu `friendAtRisk`. Lệnh `./lab check MuaHe1998` bác định lý về kết thúc. Khôi phục cảnh hoặc viết lại căn cứ nếu dụng ý đã thay đổi.

`run` chỉ biên dịch đến Outline để vẫn xem được diễn biến khi Checks đang lỗi. Giữ các tên `step`, `start`, `outline` và kiểu kết quả in được bằng `Repr`. Nếu thêm chương, import chúng vào Outline hoặc Checks để kiểm tra riêng truyện đó.

## Lệnh chung

- `./lab check` biên dịch toàn bộ thư viện, ví dụ, các truyện và kiểm thử. Lake tự tìm tệp Lean trong Stories.
- `./lab inspect` in các phương án còn lại, hành động bị bác và tiên đề của 11 định lý ví dụ. Kiểm tra danh sách tiên đề cho từng định lý quan trọng. Lean có thể biên dịch với cảnh báo khi dùng `sorry`.
- `./lab --help` xem danh sách lệnh.

## Thư viện

Dùng `import NarrativeLab` và `open NarrativeLab`. Mỗi phần có thể được import riêng, ví dụ `import NarrativeLab.Mystery`.

| Module | Khi nào dùng |
| --- | --- |
| [Timeline](NarrativeLab/Timeline.lean) | Kiểm tra hồi tưởng, cảnh báo trước và tri thức trong cảnh tách khỏi lời bình về sau |
| [Perspective](NarrativeLab/Perspective.lean) | Phân biệt sự thật, điều nhân vật tin, lời nói và ý định. `none` biểu thị chưa rõ |
| [Mystery](NarrativeLab/Mystery.lean) | Lọc giả thuyết theo manh mối, người tiếp nhận và thời điểm. `resolvedAt` kiểm tra lúc câu trả lời trở nên duy nhất theo một câu hỏi có hoặc không |
| [Psychology](NarrativeLab/Psychology.lean) | Ghi nhiều cảm xúc đồng thời và liệt kê lý do còn thiếu theo quy tắc của tác giả |
| [Planning](NarrativeLab/Planning.lean) | Chạy chuỗi hành động, giữ lỗi đầu tiên, khai báo mục tiêu bằng `Gap` và kiểm tra phương án bằng `Fills` |
| [Extensions](NarrativeLab/Extensions.lean) | `story_check` tạo định lý bằng `decide`. `story_expect` kiểm tra hai biểu thức bằng `rfl` |

Xem [kiểm thử](Tests/Contracts.lean) để lấy các mẫu ngắn. Ví dụ một lời kể thành thật nhưng sai sự thật, giả thuyết trùng nhau hoặc hai người tiếp nhận chứng cứ ở hai chương khác nhau.

## Đọc hai truyện mẫu

- [Lá thư](Examples/LaThu.lean) tách tin báo tử khỏi cái chết thật. Câu hỏi thăm của hàng xóm giữ được hai cách hiểu.
- [Mùa mưa năm 1998](Examples/MuaMua1998.lean) xét tám tình huống về chìa khóa. Bản thử giả định có chứng cứ chìa không đổi tay. Độc giả đủ căn cứ ở chương 4, An đọc đủ ở chương 5. Việc An đính chính khi lo Bình chịu oan là lựa chọn riêng của ví dụ.

Lean chỉ kiểm tra các giả định đã mã hóa. Chứng cứ ở đây chỉ tích lũy. Tác giả tự chọn tập giả thuyết, xác định nguồn nào đáng tin và lý giải tâm lý. Để theo dõi nhiều nhịp trong một chương, dùng số thứ tự nhịp thay cho số chương trong `Beat`.

## Môi trường

Cần Python 3.9+ và Lean 4.19.0 kèm Lake. Không có phụ thuộc Mathlib. Bản trên máy này có công cụ Linux cục bộ trong `.tools/lean-4.19.0-linux/bin`. Lệnh `./lab` ưu tiên thư mục đó, sau đó tìm Lake trên PATH. Khi chuyển mã sang máy khác, dùng Elan với `lean-toolchain`. Git bỏ qua `.tools/` và `.lake/`.

Để dùng lệnh Lean trực tiếp trong terminal của máy này, từ thư mục dự án chạy:

```sh
export PATH="$PWD/.tools/lean-4.19.0-linux/bin:$PATH"
lake build
```
