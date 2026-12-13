namespace NarrativeLab
/-- Chạy chính chuỗi lựa chọn đã viết, giữ bước đầu tiên bị từ chối. -/
def run {State Action Reason : Type} (step : State → Action → Except Reason State)
    (s : State) (actions : List Action) (index : Nat := 1) : Except (Nat × Reason) State :=
  match actions with
  | [] => .ok s
  | a :: more =>
    match step s a with
    | .error why => .error (index, why)
    | .ok next => run step next more (index + 1)

/-- Đề bài chưa giải là dữ liệu. Chỉ một phương án chạy được mới lấp được khoảng trống. -/
structure Gap (State : Type) where
  start : State
  goal : State → Prop

def Fills {State Action Reason : Type} (step : State → Action → Except Reason State)
    (gap : Gap State) (actions : List Action) : Prop :=
  ∃ last, run step gap.start actions = .ok last ∧ gap.goal last

end NarrativeLab
