namespace NarrativeLab

inductive Intent | inform | mislead | conceal | speculate | unknown
  deriving DecidableEq, Repr

/-- Một phát biểu về một câu hỏi tại một thời điểm. none nghĩa là chưa rõ. -/
structure Testimony (Answer : Type) where
  actual : Option Answer := none
  belief : Option Answer := none
  says : Answer
  intent : Intent := .unknown
  deriving Repr

def Testimony.accurate {A : Type} [DecidableEq A] (t : Testimony A) : Option Bool :=
  t.actual.map (fun a => decide (a = t.says))

def Testimony.matchesBelief {A : Type} [DecidableEq A] (t : Testimony A) : Option Bool :=
  t.belief.map (fun a => decide (a = t.says))

end NarrativeLab
