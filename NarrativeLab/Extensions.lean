/-- Khóa một điều kiện tính được thành định lý có tên. -/
macro "story_check " name:ident " : " claim:term : command =>
  `(theorem $name : $claim := by decide)

/-- Khóa kết quả cụ thể của một chuỗi cảnh, kể cả lỗi được dự đoán. -/
macro "story_expect " name:ident " : " result:term " => " expected:term : command =>
  `(theorem $name : ($result) = ($expected) := by rfl)
