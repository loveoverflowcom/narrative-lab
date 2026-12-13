import Stories.__ID__.World

namespace Stories.__ID__
open NarrativeLab

inductive Action | admit | seeAccusation | correct deriving Repr
inductive Problem | needsReasons (missing : List Reason) | alreadyCorrected deriving Repr

def step (s : State) : Action → Except Problem State
  | .admit => .ok {s with admitted := true}
  | .seeAccusation => .ok {s with friendAtRisk := true}
  | .correct =>
    if s.corrected then .error .alreadyCorrected
    else if concern.supported s then .ok {s with corrected := true}
    else .error (.needsReasons (concern.missing s))

def start : State := {}
def outline : List Action := [.admit, .seeAccusation, .correct]
def ending : Gap State := {
  start := start
  goal := fun s => s.corrected = true ∧ shame.supported s = true
}

end Stories.__ID__
