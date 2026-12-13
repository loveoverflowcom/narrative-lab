import NarrativeLab

namespace Stories.__ID__
open NarrativeLab

-- Ví dụ "Lời đính chính". Thay các kiểu và căn cứ bằng thiết lập của truyện.
inductive Feeling | shame | concern deriving Repr, DecidableEq
inductive Reason | admitted | hidTruth | friendAtRisk deriving Repr, DecidableEq

structure State where
  admitted : Bool := false
  hidTruth : Bool := true
  friendAtRisk : Bool := false
  corrected : Bool := false
  deriving Repr, DecidableEq

def holds (s : State) : Reason → Bool
  | .admitted => s.admitted
  | .hidTruth => s.hidTruth
  | .friendAtRisk => s.friendAtRisk

def shame : Motive State Feeling Reason := ⟨.shame, [.admitted, .hidTruth], holds⟩
def concern : Motive State Feeling Reason := ⟨.concern, [.admitted, .friendAtRisk], holds⟩

end Stories.__ID__
