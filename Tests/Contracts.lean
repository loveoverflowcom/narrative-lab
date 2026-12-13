import NarrativeLab
import Examples.MuaMua1998

namespace Contracts
open NarrativeLab

-- Một lời khai có thể thành thật nhưng sai. Không tự gán ý định lừa dối.
def memory : Testimony Nat := {actual := some 1, belief := some 2, says := 2}
story_check memoryError :
  memory.accurate = some false ∧ memory.matchesBelief = some true ∧ memory.intent = .unknown
story_check unknownTruth : ({memory with actual := none}).accurate = none

def recollection : Scene Nat := {
  event := 1998, anchor := 2008, mode := .flashback, toldAt := 2008, hindsight := [2003]
}

story_check laterComment : recollection.valid id = true
story_check impossibleKnowledge : ({recollection with inScene := [2003]}).valid id = false
story_check impossibleComment : ({recollection with hindsight := [2009]}).valid id = false

story_check noAnswer : forced ([] : List Bool) id = false
story_check sameAnswerTwice : ambiguous [true, true] id = false
open MuaMua1998
def remaining (who : Viewer) (n : Nat) := compatible (clues who n)
def anLocked (h : History) := h.locker == .an
story_check timing :
  resolvedAt (remaining .reader) anLocked 4 = true ∧
  resolvedAt (remaining .an) anLocked 4 = false ∧
  resolvedAt (remaining .an) anLocked 5 = true

story_expect firstError : run step bridge.start [.evade, .ownMistake, .readRest] =>
  .error (2, .noEvidence)

def concern : Motive Mind String String :=
  ⟨"Lo cho Bình", ["Đã nhận lỗi", "Lan sắp công bố"],
   fun m reason => if reason == "Đã nhận lỗi" then m.accepts else m.lanWillPublish⟩

story_check missingReason :
  concern.missing {accepts := true} = ["Lan sắp công bố"] ∧
  concern.supported {accepts := true} = false ∧
  ({concern with because := []}).supported {} = false

end Contracts
