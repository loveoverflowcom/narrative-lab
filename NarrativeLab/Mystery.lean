namespace NarrativeLab

/-- Các lịch sử còn phù hợp với toàn bộ chứng cứ đã tiếp nhận.
Danh sách đầu vào do tác giả chọn. Không tự suy ra tính đầy đủ của danh sách. -/
def survivors {History Clue : Type} (fits : History → Clue → Bool)
    (pool : List History) (seen : List Clue) : List History :=
  pool.filter fun h => seen.all (fits h)

/-- Tránh kết luận đúng rỗng khi không còn lịch sử nào. -/
def forced {History : Type} (pool : List History) (claim : History → Bool) : Bool :=
  !pool.isEmpty && pool.all claim

/-- Một cảnh có thể cung cấp thông tin khác nhau cho từng người. -/
structure Beat (Viewer Clue : Type) where
  chapter : Nat
  audience : List Viewer
  clue : Clue

def seenBy {Viewer Clue : Type} [DecidableEq Viewer]
    (beats : List (Beat Viewer Clue)) (who : Viewer) (through : Nat) : List Clue :=
  (beats.filter fun b => decide (b.chapter ≤ through) && b.audience.contains who).map (·.clue)

/-- Hai lời giải phải khác nhau về chính câu hỏi đang xét. -/
def ambiguous {H : Type} (pool : List H) (claim : H → Bool) : Bool :=
  pool.any claim && pool.any (fun h => !claim h)

/-- Trước nhịp n còn hai cách hiểu, đến n chỉ còn đáp án đã định.
Dùng cho chứng cứ tích lũy từ nhịp 1. Nhịp 0 là trạng thái ban đầu. -/
def resolvedAt {H : Type} (remaining : Nat → List H) (claim : H → Bool) (n : Nat) : Bool :=
  n != 0 && ambiguous (remaining (n - 1)) claim && forced (remaining n) claim

end NarrativeLab
