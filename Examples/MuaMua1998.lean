import NarrativeLab

namespace MuaMua1998
open NarrativeLab

/- Biến thể để thử logic. Thế giới chỉ có hai người có thể khóa cửa bằng chìa.
An và Bình đều có thể giữ chìa nếu tồn tại bản sao. Chỉ xét việc đổi người
giữ chiếc chìa dùng để khóa từ lúc khóa đến lúc kiểm tra túi. -/
inductive Person | an | binh deriving DecidableEq, Repr
inductive Viewer | reader | an deriving DecidableEq, Repr
inductive Clue | pocket | singleKey | noTransfer deriving DecidableEq, Repr

structure History where
  locker : Person
  duplicate : Bool
  changedHands : Bool
  deriving DecidableEq, Repr

def pool : List History :=
  [Person.an, .binh].flatMap fun p =>
    [false, true].flatMap fun d =>
      [false, true].map fun t => ⟨p, d, t⟩

def usedKeyWithAn (h : History) : Bool :=
  (h.locker == .an) != h.changedHands

/-- Có bản sao thì việc An có một chìa là khả dĩ.
Các manh mối ở đây đều là ràng buộc đã được xác thực trong mô hình. -/
def fits (h : History) : Clue → Bool
  | .pocket => usedKeyWithAn h || h.duplicate
  | .singleKey => !h.duplicate
  | .noTransfer => !h.changedHands

def compatible := survivors fits pool
def implicatesAn (cs : List Clue) : Bool :=
  forced (compatible cs) (fun h => h.locker == .an)

-- Lời An kể ở chương 1–3 chưa được coi là bằng chứng vật chất.
-- Chương 4 bổ sung xác nhận về túi áo, số chìa và khoảng thời gian không đổi tay.
-- Thử tách lúc độc giả xem tài liệu khỏi lúc An chịu đọc đủ tài liệu.
def evidence : List (Beat Viewer Clue) := [
  ⟨4, [.reader, .an], .pocket⟩,
  ⟨4, [.reader, .an], .singleKey⟩,
  ⟨4, [.reader], .noTransfer⟩,
  ⟨5, [.an], .noTransfer⟩]

def clues := seenBy evidence

theorem alternative : History.mk .binh false true ∈ compatible [.pocket, .singleKey] := by
  decide

theorem beforeReveal :
    History.mk .an false false ∈ compatible (clues .reader 3) ∧
    History.mk .binh true false ∈ compatible (clues .reader 3) := by decide

theorem reveal :
    compatible (clues .reader 4) = [⟨.an, false, false⟩] ∧
    implicatesAn (clues .an 4) = false ∧ implicatesAn (clues .an 5) = true := by decide

-- Kiểm tra cả trường hợp bỏ từng manh mối. Không manh mối nào thừa.
theorem necessary :
    implicatesAn [.pocket, .singleKey] = false ∧
    implicatesAn [.singleKey, .noTransfer] = false ∧
    implicatesAn [.pocket, .noTransfer] = false := by decide

-- Định lý cho mọi lịch sử thuộc kiểu này, độc lập với cách liệt kê pool.
theorem deduction (h : History) (p : fits h .pocket = true)
    (s : fits h .singleKey = true) (t : fits h .noTransfer = true) : h.locker = .an := by
  rcases h with ⟨who, copy, change⟩
  cases who <;> cases copy <;> cases change <;> simp_all [fits, usedKeyWithAn]

/- Cung nhân vật do tác giả chọn. An muốn giữ thể diện trước Lan và cũng muốn
Bình không bị đổ oan. Chấp nhận trách nhiệm không tự sinh ra hành động. -/
structure Mind where
  chapter : Nat := 4
  avoided : Bool := false
  accepts : Bool := false
  lanWillPublish : Bool := false
  signed : Bool := false
  deriving Repr, DecidableEq

def shame (m : Mind) := m.accepts && m.avoided
def concernForBinh (m : Mind) := m.accepts && m.lanWillPublish

inductive Choice
  | evade | readRest | ownMistake | seeDraft | signCorrection
  deriving Repr
inductive Problem
  | tooLateToEvade | alreadyRead | noEvidence | noConflict | alreadySigned
  deriving Repr, DecidableEq

def step (m : Mind) : Choice → Except Problem Mind
  | .evade =>
    if m.chapter == 4 then .ok {m with avoided := true} else .error .tooLateToEvade
  | .readRest =>
    if m.chapter == 4 then .ok {m with chapter := 5} else .error .alreadyRead
  | .ownMistake =>
    if implicatesAn (clues .an m.chapter) then .ok {m with accepts := true}
    else .error .noEvidence
  | .seeDraft => .ok {m with lanWillPublish := true}
  | .signCorrection =>
    if m.signed then .error .alreadySigned
    else if shame m && concernForBinh m then .ok {m with signed := true}
    else .error .noConflict

def bridge : Gap Mind := {
  start := {}
  goal := fun m => m.signed = true ∧ shame m = true
}

def arc : List Choice := [.evade, .readRest, .ownMistake, .seeDraft, .signCorrection]

theorem earned : Fills step bridge arc := by
  exact ⟨⟨5, true, true, true, true⟩, rfl, rfl, rfl⟩

theorem tooEarly :
    run step bridge.start [.evade, .ownMistake] = .error (2, .noEvidence) := by rfl

theorem noPressure :
    run step bridge.start [.evade, .readRest, .ownMistake, .signCorrection] =
      .error (4, .noConflict) := by rfl

-- Bất biến cục bộ cho mọi trạng thái, không chỉ cảnh mẫu.
theorem price (m n : Mind) (ok : step m .signCorrection = .ok n) :
    shame m = true ∧ concernForBinh m = true := by
  simp [step] at ok
  split at ok
  · contradiction
  · split at ok
    · rename_i h
      exact h
    · contradiction

end MuaMua1998
