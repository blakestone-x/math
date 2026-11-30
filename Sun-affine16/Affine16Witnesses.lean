import Affine16Core
import Mathlib.Tactic.IntervalCases

/-! Explicit circles for every nonidentity representative. -/

namespace Affine16

theorem rep_good_0 : GoodCircle (decode (repMatrix 0)) := by
  apply cycleCheck_sound (c := 5295010634625381840)
  decide

theorem rep_good_1 : GoodCircle (decode (repMatrix 1)) := by
  apply cycleCheck_sound (c := 3190766867915908560)
  decide

theorem rep_good_2 : GoodCircle (decode (repMatrix 2)) := by
  apply cycleCheck_sound (c := 14519465727820604880)
  decide

theorem rep_good_3 : GoodCircle (decode (repMatrix 3)) := by
  apply cycleCheck_sound (c := 14489745232870468560)
  decide

theorem rep_good_4 : GoodCircle (decode (repMatrix 4)) := by
  apply cycleCheck_sound (c := 17966015843253316560)
  decide

theorem rep_good_5 : GoodCircle (decode (repMatrix 5)) := by
  apply cycleCheck_sound (c := 1811544072083897040)
  decide

theorem rep_good_6 : GoodCircle (decode (repMatrix 6)) := by
  apply cycleCheck_sound (c := 17670872121144146640)
  decide

theorem rep_good_7 : GoodCircle (decode (repMatrix 7)) := by
  apply cycleCheck_sound (c := 8439684791242288080)
  decide

theorem rep_good_8 : GoodCircle (decode (repMatrix 8)) := by
  apply cycleCheck_sound (c := 3240713233784878800)
  decide

theorem rep_good_9 : GoodCircle (decode (repMatrix 9)) := by
  apply cycleCheck_sound (c := 7940616867576158160)
  decide

theorem rep_good_10 : GoodCircle (decode (repMatrix 10)) := by
  apply cycleCheck_sound (c := 7727831181997087440)
  decide

theorem rep_good_11 : GoodCircle (decode (repMatrix 11)) := by
  apply cycleCheck_sound (c := 16239895922335984080)
  decide

theorem rep_good_12 : GoodCircle (decode (repMatrix 12)) := by
  apply cycleCheck_sound (c := 6812593628505216720)
  decide

theorem rep_good_13 : GoodCircle (decode (repMatrix 13)) := by
  apply cycleCheck_sound (c := 8546862550880529360)
  decide

theorem rep_good_14 : GoodCircle (decode (repMatrix 14)) := by
  apply cycleCheck_sound (c := 5213416757069814480)
  decide

theorem rep_good_15 : GoodCircle (decode (repMatrix 15)) := by
  apply cycleCheck_sound (c := 13938141857235552720)
  decide

theorem rep_good_16 : GoodCircle (decode (repMatrix 16)) := by
  apply cycleCheck_sound (c := 14058987270327925200)
  decide

theorem rep_good_17 : GoodCircle (decode (repMatrix 17)) := by
  apply cycleCheck_sound (c := 3428678046422907600)
  decide

theorem rep_good_18 : GoodCircle (decode (repMatrix 18)) := by
  apply cycleCheck_sound (c := 9003120472127478480)
  decide

theorem rep_good_19 : GoodCircle (decode (repMatrix 19)) := by
  apply cycleCheck_sound (c := 17790680640788083920)
  decide

theorem rep_good_20 : GoodCircle (decode (repMatrix 20)) := by
  apply cycleCheck_sound (c := 2651338057339995600)
  decide

theorem rep_good_21 : GoodCircle (decode (repMatrix 21)) := by
  apply cycleCheck_sound (c := 7438157546608178640)
  decide

theorem rep_good_22 : GoodCircle (decode (repMatrix 22)) := by
  apply cycleCheck_sound (c := 6599088688544057040)
  decide

theorem rep_good_23 : GoodCircle (decode (repMatrix 23)) := by
  apply cycleCheck_sound (c := 5499760454186478480)
  decide

theorem rep_good_24 : GoodCircle (decode (repMatrix 24)) := by
  apply cycleCheck_sound (c := 16391559967698171600)
  decide

theorem rep_good_25 : GoodCircle (decode (repMatrix 25)) := by
  apply cycleCheck_sound (c := 11618829060282824400)
  decide

theorem rep_good_26 : GoodCircle (decode (repMatrix 26)) := by
  apply cycleCheck_sound (c := 12183630616789694160)
  decide

theorem rep_good_27 : GoodCircle (decode (repMatrix 27)) := by
  apply cycleCheck_sound (c := 14064489291990144720)
  decide

theorem rep_good_28 : GoodCircle (decode (repMatrix 28)) := by
  apply cycleCheck_sound (c := 1578461433904417680)
  decide

theorem rep_good_29 : GoodCircle (decode (repMatrix 29)) := by
  apply cycleCheck_sound (c := 4983480613886085840)
  decide

theorem rep_good_30 : GoodCircle (decode (repMatrix 30)) := by
  apply cycleCheck_sound (c := 11432320867723949520)
  decide

theorem rep_good_31 : GoodCircle (decode (repMatrix 31)) := by
  apply cycleCheck_sound (c := 18151286798876810640)
  decide

theorem rep_good_32 : GoodCircle (decode (repMatrix 32)) := by
  apply cycleCheck_sound (c := 6017351996490230640)
  decide

theorem rep_good (i : ℕ) (hi : i < 33) : GoodCircle (decode (repMatrix i)) := by
  interval_cases i
  · exact rep_good_0
  · exact rep_good_1
  · exact rep_good_2
  · exact rep_good_3
  · exact rep_good_4
  · exact rep_good_5
  · exact rep_good_6
  · exact rep_good_7
  · exact rep_good_8
  · exact rep_good_9
  · exact rep_good_10
  · exact rep_good_11
  · exact rep_good_12
  · exact rep_good_13
  · exact rep_good_14
  · exact rep_good_15
  · exact rep_good_16
  · exact rep_good_17
  · exact rep_good_18
  · exact rep_good_19
  · exact rep_good_20
  · exact rep_good_21
  · exact rep_good_22
  · exact rep_good_23
  · exact rep_good_24
  · exact rep_good_25
  · exact rep_good_26
  · exact rep_good_27
  · exact rep_good_28
  · exact rep_good_29
  · exact rep_good_30
  · exact rep_good_31
  · exact rep_good_32

end Affine16

#print axioms Affine16.rep_good
