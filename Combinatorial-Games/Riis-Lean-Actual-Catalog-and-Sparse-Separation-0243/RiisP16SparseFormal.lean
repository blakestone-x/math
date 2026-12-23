import Mathlib
/-! Exact rational separation for differences of two sums of at most two
    powers at beta=16/15, used for the two- and three-one tails. All 55x55
    rational interval checks are proved by kernel reduction, using explicit
    nearest-power brackets. -/
open Finset
namespace RiisP16Sparse
set_option maxRecDepth 100000
set_option maxHeartbeats 2000000
def D : Int := 16^109
def Q (j : Nat) : Int := 15^j*16^(109-j)
noncomputable def q : Real := 15/16
noncomputable def c : Real := 1/500000
def J : List (List Nat) := [[2,3,4,5,6,7,8,9,10,11,13,14,15,16,17,18,20,21,22,23,25,26,27,29,30,32,33,35,37,38,40,42,44,46,49,51,54,58,62,67,74,85,0,0,0,0,0,0,0,0,0,0,0,0,0],
[3,4,5,6,7,9,10,11,12,14,15,16,18,19,20,22,23,25,27,28,30,32,34,37,39,42,45,48,52,58,65,80,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[4,5,6,8,9,10,12,13,14,16,17,19,21,22,24,26,28,30,33,35,38,42,46,51,58,70,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[5,6,8,9,10,12,13,15,17,18,20,22,24,26,29,31,34,38,42,47,54,65,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[6,7,9,10,12,14,15,17,19,21,23,26,28,31,35,39,44,51,62,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[7,9,10,12,14,15,17,19,22,24,27,30,34,38,43,51,67,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[8,10,12,13,15,17,20,22,25,28,31,36,41,49,63,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[9,11,13,15,17,19,22,25,28,32,37,44,54,97,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[10,12,14,17,19,22,25,28,33,38,46,60,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[11,14,16,18,21,24,28,32,38,46,63,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[13,15,17,20,23,27,31,37,46,63,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[14,16,19,22,26,30,36,44,60,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[15,18,21,24,28,34,41,54,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[16,19,22,26,31,38,49,97,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[17,20,24,29,35,43,63,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[18,22,26,31,39,51,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[20,23,28,34,44,67,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[21,25,30,38,51,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[22,27,33,42,62,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[23,28,35,47,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[25,30,38,54,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[26,32,42,65,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[27,34,46,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[29,37,51,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[30,39,58,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[32,42,70,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[33,45,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[35,48,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[37,52,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[38,58,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[40,65,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[42,80,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[44,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[46,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[49,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[51,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[54,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[58,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[62,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[67,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[74,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[85,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]]
def jAt (a b : Nat) : Nat := (J.getD (a-1) []).getD (b-1) 0
def checkPair (a b : Nat) : Bool :=
  let r := Q a+Q b-D
  let j := jAt a b
  decide (500000*(-r)>D ∨ (j < 109 ∧ 500000*(r-Q (j+1))>D ∧ 500000*(Q j-r)>D))
def checkRow (a : Nat) : Bool := (List.range 55).all (fun b=>checkPair a (b+1))
theorem row_1 : checkRow 1=true := by decide
theorem row_2 : checkRow 2=true := by decide
theorem row_3 : checkRow 3=true := by decide
theorem row_4 : checkRow 4=true := by decide
theorem row_5 : checkRow 5=true := by decide
theorem row_6 : checkRow 6=true := by decide
theorem row_7 : checkRow 7=true := by decide
theorem row_8 : checkRow 8=true := by decide
theorem row_9 : checkRow 9=true := by decide
theorem row_10 : checkRow 10=true := by decide
theorem row_11 : checkRow 11=true := by decide
theorem row_12 : checkRow 12=true := by decide
theorem row_13 : checkRow 13=true := by decide
theorem row_14 : checkRow 14=true := by decide
theorem row_15 : checkRow 15=true := by decide
theorem row_16 : checkRow 16=true := by decide
theorem row_17 : checkRow 17=true := by decide
theorem row_18 : checkRow 18=true := by decide
theorem row_19 : checkRow 19=true := by decide
theorem row_20 : checkRow 20=true := by decide
theorem row_21 : checkRow 21=true := by decide
theorem row_22 : checkRow 22=true := by decide
theorem row_23 : checkRow 23=true := by decide
theorem row_24 : checkRow 24=true := by decide
theorem row_25 : checkRow 25=true := by decide
theorem row_26 : checkRow 26=true := by decide
theorem row_27 : checkRow 27=true := by decide
theorem row_28 : checkRow 28=true := by decide
theorem row_29 : checkRow 29=true := by decide
theorem row_30 : checkRow 30=true := by decide
theorem row_31 : checkRow 31=true := by decide
theorem row_32 : checkRow 32=true := by decide
theorem row_33 : checkRow 33=true := by decide
theorem row_34 : checkRow 34=true := by decide
theorem row_35 : checkRow 35=true := by decide
theorem row_36 : checkRow 36=true := by decide
theorem row_37 : checkRow 37=true := by decide
theorem row_38 : checkRow 38=true := by decide
theorem row_39 : checkRow 39=true := by decide
theorem row_40 : checkRow 40=true := by decide
theorem row_41 : checkRow 41=true := by decide
theorem row_42 : checkRow 42=true := by decide
theorem row_43 : checkRow 43=true := by decide
theorem row_44 : checkRow 44=true := by decide
theorem row_45 : checkRow 45=true := by decide
theorem row_46 : checkRow 46=true := by decide
theorem row_47 : checkRow 47=true := by decide
theorem row_48 : checkRow 48=true := by decide
theorem row_49 : checkRow 49=true := by decide
theorem row_50 : checkRow 50=true := by decide
theorem row_51 : checkRow 51=true := by decide
theorem row_52 : checkRow 52=true := by decide
theorem row_53 : checkRow 53=true := by decide
theorem row_54 : checkRow 54=true := by decide
theorem row_55 : checkRow 55=true := by decide
theorem row_all (a : Nat) (ha : 1 ≤ a) (hA : a ≤ 55) : checkRow a=true := by
  interval_cases a
  · exact row_1
  · exact row_2
  · exact row_3
  · exact row_4
  · exact row_5
  · exact row_6
  · exact row_7
  · exact row_8
  · exact row_9
  · exact row_10
  · exact row_11
  · exact row_12
  · exact row_13
  · exact row_14
  · exact row_15
  · exact row_16
  · exact row_17
  · exact row_18
  · exact row_19
  · exact row_20
  · exact row_21
  · exact row_22
  · exact row_23
  · exact row_24
  · exact row_25
  · exact row_26
  · exact row_27
  · exact row_28
  · exact row_29
  · exact row_30
  · exact row_31
  · exact row_32
  · exact row_33
  · exact row_34
  · exact row_35
  · exact row_36
  · exact row_37
  · exact row_38
  · exact row_39
  · exact row_40
  · exact row_41
  · exact row_42
  · exact row_43
  · exact row_44
  · exact row_45
  · exact row_46
  · exact row_47
  · exact row_48
  · exact row_49
  · exact row_50
  · exact row_51
  · exact row_52
  · exact row_53
  · exact row_54
  · exact row_55

theorem pair_checked (a b : Nat) (ha : 1 ≤ a) (hA : a ≤ 55) (hb : 1 ≤ b) (hB : b ≤ 55) :
    checkPair a b=true := by
  have H := List.all_eq_true.mp (row_all a ha hA)
  simpa [Nat.sub_add_cancel hb] using H (b-1) (List.mem_range.mpr (by omega))

theorem Q_cast (j : Nat) (hj : j ≤ 109) : (Q j:Real)=(D:Real)*q^j := by
  unfold Q D q
  push_cast
  have HH : (177450860423732151013018507785157357019931972824052260810910693159335763699560039874558361990664932998233037501529828597054346100736:Real)=16^(109-j)*16^j := by
    rw [←pow_add,Nat.sub_add_cancel hj]
    norm_num
  rw [div_pow,HH]
  field_simp
  ring

theorem pair_bracket (a b : Nat) (ha : 1 ≤ a) (hA : a ≤ 55) (hb : 1 ≤ b) (hB : b ≤ 55) :
    q^a+q^b-1 < -c ∨ ∃ j ≤ 108, q^(j+1)+c < q^a+q^b-1 ∧ q^a+q^b-1 < q^j-c := by
  have H := pair_checked a b ha hA hb hB
  unfold checkPair at H
  simp only [decide_eq_true_eq] at H
  have hD : 0 < (D:Real) := by norm_num [D]
  rcases H with H|⟨Hj,Hlo,Hhi⟩
  · left
    have E : (D:Real) < 500000*(-((Q a:Real)+(Q b:Real)-(D:Real))) := by exact_mod_cast H
    rw [Q_cast a (by omega),Q_cast b (by omega)] at E
    unfold c
    have E2 : (D:Real)*(500000*(-(q^a+q^b-1))-1)>0 := by nlinarith [E]
    have HE := (mul_pos_iff_of_pos_left hD).1 E2
    linarith
  · right
    let j:=jAt a b
    have hj : j ≤ 108 := by omega
    have HL : (D:Real) < 500000*((Q a:Real)+(Q b:Real)-(D:Real)-(Q (j+1):Real)) := by exact_mod_cast Hlo
    have HH : (D:Real) < 500000*((Q j:Real)-((Q a:Real)+(Q b:Real)-(D:Real))) := by exact_mod_cast Hhi
    rw [Q_cast a (by omega),Q_cast b (by omega),Q_cast (j+1) (by omega)] at HL
    rw [Q_cast a (by omega),Q_cast b (by omega),Q_cast j (by omega)] at HH
    refine ⟨j,hj,?_,?_⟩
    · have E : (D:Real)*(500000*(q^a+q^b-1-q^(j+1))-1)>0 := by nlinarith [HL]
      have H' := (mul_pos_iff_of_pos_left hD).1 E
      unfold c;linarith
    · have E : (D:Real)*(500000*(q^j-(q^a+q^b-1))-1)>0 := by nlinarith [HH]
      have H' := (mul_pos_iff_of_pos_left hD).1 E
      unfold c;linarith

theorem powers_monotone (j k : Nat) (H : j ≤ k) : q^k ≤ q^j :=
  pow_le_pow_of_le_one (by norm_num [q]) (by norm_num [q]) H

theorem pair_far (a b : Nat) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    c < |1-q^a-q^b| ∧ ∀ j ≥ 1, c < |1+q^j-q^a-q^b| := by
  by_cases HA : a ≤ 55
  · by_cases HB : b ≤ 55
    · rcases pair_bracket a b ha HA hb HB with H|⟨k,hk,Hlo,Hhi⟩
      · have hq (j : Nat) : 0 ≤ q^j := pow_nonneg (by norm_num [q]) _
        exact ⟨(show c < 1-q^a-q^b by linarith).trans_le (le_abs_self _),fun j hj=>(show c < 1+q^j-q^a-q^b by linarith [hq j]).trans_le (le_abs_self _)⟩
      · have HQ : 0 ≤ q^(k+1) := pow_nonneg (by norm_num [q]) _
        constructor
        · have Hneg : c < -(1-q^a-q^b) := by linarith
          exact Hneg.trans_le (neg_le_abs _)
        · intro j hj
          by_cases Hjk : j ≤ k
          · have Hpow := powers_monotone j k Hjk
            exact (show c < 1+q^j-q^a-q^b by linarith).trans_le (le_abs_self _)
          · have Hpow := powers_monotone (k+1) j (by omega)
            exact (show c < -(1+q^j-q^a-q^b) by linarith).trans_le (neg_le_abs _)
    · have H1 := powers_monotone 1 a ha
      have H2 := powers_monotone 56 b (by omega)
      have Hconst : q^1+q^56 < 1-c := by norm_num [q,c]
      have Hgap : c < 1-q^a-q^b := by linarith
      exact ⟨Hgap.trans_le (le_abs_self _),fun j hj=>(show c < 1+q^j-q^a-q^b by linarith [pow_nonneg (show 0 ≤ q by norm_num [q]) j]).trans_le (le_abs_self _)⟩
  · have H1 := powers_monotone 56 a (by omega)
    have H2 := powers_monotone 1 b hb
    have Hconst : q^1+q^56 < 1-c := by norm_num [q,c]
    have Hgap : c < 1-q^a-q^b := by linarith
    exact ⟨Hgap.trans_le (le_abs_self _),fun j hj=>(show c < 1+q^j-q^a-q^b by linarith [pow_nonneg (show 0 ≤ q by norm_num [q]) j]).trans_le (le_abs_self _)⟩

noncomputable def powerTerm (a : Option Nat) : Real :=
  match a with | none=>0 | some i=>q^i

theorem powerTerm_nonneg (a : Option Nat) : 0 ≤ powerTerm a := by
  cases a <;> simp [powerTerm,pow_nonneg (show 0 ≤ q by norm_num [q])]

theorem powerTerm_bound (a : Option Nat) (ha : ∀ i,a=some i→1 ≤ i) :
    powerTerm a ≤ q := by
  cases a with
  | none => norm_num [powerTerm,q]
  | some i =>
    have H:=powers_monotone 1 i (ha i rfl)
    simpa [powerTerm] using H

/-- Normalized sparse gap after cross-cancelling equal powers and moving a
    maximal remaining positive term to exponent zero. Its opposing terms
    (if present) have strictly positive exponents. -/
theorem normalized_sparse_gap (P A B : Option Nat)
    (hA : ∀ i,A=some i→1 ≤ i) (hB : ∀ i,B=some i→1 ≤ i) :
    c < |1+powerTerm P-powerTerm A-powerTerm B| := by
  cases A with
  | none =>
    have hP:=powerTerm_nonneg P
    have hB' := powerTerm_bound B hB
    have H : c < 1+powerTerm P-powerTerm none-powerTerm B := by
      simp only [powerTerm] at *
      unfold c q at *;linarith
    exact H.trans_le (le_abs_self _)
  | some a =>
    cases B with
    | none =>
      have hP:=powerTerm_nonneg P
      have hA' := powerTerm_bound (some a) hA
      have H : c < 1+powerTerm P-powerTerm (some a)-powerTerm none := by
        simp only [powerTerm] at *
        unfold c q at *;linarith
      exact H.trans_le (le_abs_self _)
    | some b =>
      have ha:=hA a rfl
      have hb:=hB b rfl
      cases P with
      | none => simpa [powerTerm] using (pair_far a b ha hb).1
      | some j =>
        by_cases Hj : j=0
        · subst j
          have H1 := powers_monotone 1 a ha
          have H2 := powers_monotone 1 b hb
          have H : c < 1+q^0-q^a-q^b := by simp only [pow_zero,pow_one] at *;unfold c q at *;linarith
          exact H.trans_le (le_abs_self _)
        · exact (pair_far a b ha hb).2 j (by omega)

end RiisP16Sparse
#print axioms RiisP16Sparse.pair_far

#print axioms RiisP16Sparse.normalized_sparse_gap

