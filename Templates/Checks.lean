import Stories.__ID__.Outline

namespace Stories.__ID__
open NarrativeLab

-- Điều gì phải còn đúng sau khi sửa dàn ý?
theorem reachesEnding : Fills step ending outline := by
  exact ⟨{admitted := true, friendAtRisk := true, corrected := true}, rfl, rfl, rfl⟩

-- Nếu bỏ cảnh thứ hai, hành động cuối thiếu căn cứ nào?
story_expect missingPressure : run step start [.admit, .correct] =>
  .error (2, .needsReasons [.friendAtRisk])

story_check mixedFeelings :
  supportedEmotions [shame, concern] {admitted := true, friendAtRisk := true} =
    [.shame, .concern]

end Stories.__ID__
