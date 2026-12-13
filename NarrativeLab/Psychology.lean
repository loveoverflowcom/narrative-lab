namespace NarrativeLab

/-- Nhân vật tự diễn giải biến cố theo giá trị riêng. Mỗi lý do có một
điều kiện do tác giả viết cho nhân vật đó. Một cảm xúc có thể có nhiều cách lý giải. -/
structure Motive (State Emotion Reason : Type) where
  emotion : Emotion
  because : List Reason
  holds : State → Reason → Bool

/-- Các căn cứ còn thiếu, hữu ích khi thử cắt một cảnh. -/
def Motive.missing {S E R : Type} (m : Motive S E R) (s : S) : List R :=
  m.because.filter (fun r => !m.holds s r)

def Motive.supported {S E R : Type} (m : Motive S E R) (s : S) : Bool :=
  !m.because.isEmpty && (m.missing s).isEmpty

def supportedEmotions {S E R : Type} [DecidableEq E]
    (rules : List (Motive S E R)) (s : S) : List E :=
  ((rules.filter (fun m => m.supported s)).map (·.emotion)).eraseDups

end NarrativeLab
