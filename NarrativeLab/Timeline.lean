namespace NarrativeLab

inductive Mode | present | flashback | flashforward deriving Repr, DecidableEq

/-- Dùng cùng đơn vị thời gian cho sự kiện, mốc tham chiếu và lúc kể.
Ví dụ cùng một ngày có thể chia thành nhiều nhịp đánh số liên tiếp. -/
structure Scene (Event : Type) where
  event : Event
  anchor : Nat
  mode : Mode
  inScene : List Event := []
  hindsight : List Event := []
  toldAt : Nat
  deriving Repr

/-- Phân biệt tri thức có thể dùng tại cảnh và lời bình của người kể sau này.
Đây là kiểm tra niên đại. Việc nhân vật có thực sự biết còn cần nguồn tin. -/
def Scene.valid {E : Type} (s : Scene E) (time : E → Nat) : Bool :=
  let atEvent := time s.event
  let direction := match s.mode with
    | .present => atEvent == s.anchor
    | .flashback => decide (atEvent < s.anchor)
    | .flashforward => decide (atEvent > s.anchor)
  direction && s.inScene.all (fun e => decide (time e ≤ atEvent)) &&
    s.hindsight.all (fun e => decide (time e ≤ s.toldAt))

end NarrativeLab
