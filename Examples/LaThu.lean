import NarrativeLab

namespace LaThu
open NarrativeLab

/-- Một lịch sử gồm trạng thái thật, tin báo và trải nghiệm của An.
Đây là các khả năng biên tập đang xét, chưa phải mọi cách giải thích. -/
structure History where
  motherAlive : Bool
  deathReported : Bool
  anSeesImage : Bool
  deriving DecidableEq, Repr

def vision : History := ⟨false, true, true⟩
def falseReport : History := ⟨true, true, false⟩
def other : History := ⟨false, true, false⟩
def pool := [vision, falseReport, other]

inductive Clue
  | deathNotice | porch | neighborAsks | verifiedMeeting
  deriving Repr

def fits (h : History) : Clue → Bool
  | .deathNotice => h.deathReported
  | .porch => h.anSeesImage || h.motherAlive
  | .neighborAsks => true -- Hỏi thăm tự nó không xác nhận mẹ còn sống.
  | .verifiedMeeting => h.motherAlive -- Quy ước tác giả đã xác minh đúng người ở hiện tại.

def afterPorch : List Clue := [.deathNotice, .porch, .neighborAsks]

theorem stillOpen :
    vision ≠ falseReport ∧
    survivors fits pool afterPorch = [vision, falseReport] := by decide

theorem closed :
    survivors fits pool (afterPorch ++ [.verifiedMeeting]) = [falseReport] := by decide

end LaThu
