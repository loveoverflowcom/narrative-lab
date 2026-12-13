import Examples.MuaMua1998
import Examples.LaThu
open MuaMua1998 NarrativeLab

#eval compatible [.pocket, .singleKey]
#eval compatible (clues .reader 4)
#eval run step bridge.start arc
#eval run step bridge.start [.evade, .ownMistake]
#eval run step bridge.start [.evade, .readRest, .ownMistake, .signCorrection]

#print axioms alternative
#print axioms beforeReveal
#print axioms reveal
#print axioms necessary
#print axioms deduction
#print axioms earned
#print axioms tooEarly
#print axioms noPressure
#print axioms price
#print axioms LaThu.stillOpen
#print axioms LaThu.closed
