import RiisOneOneResidualFiniteGroup0
import RiisOneOneResidualFiniteGroup1
import RiisOneOneResidualFiniteGroup2
import RiisOneOneResidualFiniteGroup3
import RiisOneOneResidualFiniteGroup4
import RiisOneOneResidualFiniteGroup5
import RiisOneOneResidualFiniteGroup6
import RiisOneOneResidualFiniteGroup7
import RiisOneOneResidualFiniteGroup8
import RiisOneOneResidualFiniteGroup9
import RiisOneOneResidualFiniteGroup10
namespace RiisOneOneResidualFinite
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000
theorem all_range_step (f : Nat→Bool) (n : Nat)
    (H:(List.range n).all f=true) (Hn:f n=true) :
    (List.range (n+1)).all f=true := by
  rw [List.range_succ,List.all_append,H]
  simp [Hn]

theorem allZChecks : (List.range 110).all zCheck=true := by
  have E0:(List.range 0).all zCheck=true:=rfl
  have E1 := all_range_step zCheck 0 E0 zCheck0
  have E2 := all_range_step zCheck 1 E1 zCheck1
  have E3 := all_range_step zCheck 2 E2 zCheck2
  have E4 := all_range_step zCheck 3 E3 zCheck3
  have E5 := all_range_step zCheck 4 E4 zCheck4
  have E6 := all_range_step zCheck 5 E5 zCheck5
  have E7 := all_range_step zCheck 6 E6 zCheck6
  have E8 := all_range_step zCheck 7 E7 zCheck7
  have E9 := all_range_step zCheck 8 E8 zCheck8
  have E10 := all_range_step zCheck 9 E9 zCheck9
  have E11 := all_range_step zCheck 10 E10 zCheck10
  have E12 := all_range_step zCheck 11 E11 zCheck11
  have E13 := all_range_step zCheck 12 E12 zCheck12
  have E14 := all_range_step zCheck 13 E13 zCheck13
  have E15 := all_range_step zCheck 14 E14 zCheck14
  have E16 := all_range_step zCheck 15 E15 zCheck15
  have E17 := all_range_step zCheck 16 E16 zCheck16
  have E18 := all_range_step zCheck 17 E17 zCheck17
  have E19 := all_range_step zCheck 18 E18 zCheck18
  have E20 := all_range_step zCheck 19 E19 zCheck19
  have E21 := all_range_step zCheck 20 E20 zCheck20
  have E22 := all_range_step zCheck 21 E21 zCheck21
  have E23 := all_range_step zCheck 22 E22 zCheck22
  have E24 := all_range_step zCheck 23 E23 zCheck23
  have E25 := all_range_step zCheck 24 E24 zCheck24
  have E26 := all_range_step zCheck 25 E25 zCheck25
  have E27 := all_range_step zCheck 26 E26 zCheck26
  have E28 := all_range_step zCheck 27 E27 zCheck27
  have E29 := all_range_step zCheck 28 E28 zCheck28
  have E30 := all_range_step zCheck 29 E29 zCheck29
  have E31 := all_range_step zCheck 30 E30 zCheck30
  have E32 := all_range_step zCheck 31 E31 zCheck31
  have E33 := all_range_step zCheck 32 E32 zCheck32
  have E34 := all_range_step zCheck 33 E33 zCheck33
  have E35 := all_range_step zCheck 34 E34 zCheck34
  have E36 := all_range_step zCheck 35 E35 zCheck35
  have E37 := all_range_step zCheck 36 E36 zCheck36
  have E38 := all_range_step zCheck 37 E37 zCheck37
  have E39 := all_range_step zCheck 38 E38 zCheck38
  have E40 := all_range_step zCheck 39 E39 zCheck39
  have E41 := all_range_step zCheck 40 E40 zCheck40
  have E42 := all_range_step zCheck 41 E41 zCheck41
  have E43 := all_range_step zCheck 42 E42 zCheck42
  have E44 := all_range_step zCheck 43 E43 zCheck43
  have E45 := all_range_step zCheck 44 E44 zCheck44
  have E46 := all_range_step zCheck 45 E45 zCheck45
  have E47 := all_range_step zCheck 46 E46 zCheck46
  have E48 := all_range_step zCheck 47 E47 zCheck47
  have E49 := all_range_step zCheck 48 E48 zCheck48
  have E50 := all_range_step zCheck 49 E49 zCheck49
  have E51 := all_range_step zCheck 50 E50 zCheck50
  have E52 := all_range_step zCheck 51 E51 zCheck51
  have E53 := all_range_step zCheck 52 E52 zCheck52
  have E54 := all_range_step zCheck 53 E53 zCheck53
  have E55 := all_range_step zCheck 54 E54 zCheck54
  have E56 := all_range_step zCheck 55 E55 zCheck55
  have E57 := all_range_step zCheck 56 E56 zCheck56
  have E58 := all_range_step zCheck 57 E57 zCheck57
  have E59 := all_range_step zCheck 58 E58 zCheck58
  have E60 := all_range_step zCheck 59 E59 zCheck59
  have E61 := all_range_step zCheck 60 E60 zCheck60
  have E62 := all_range_step zCheck 61 E61 zCheck61
  have E63 := all_range_step zCheck 62 E62 zCheck62
  have E64 := all_range_step zCheck 63 E63 zCheck63
  have E65 := all_range_step zCheck 64 E64 zCheck64
  have E66 := all_range_step zCheck 65 E65 zCheck65
  have E67 := all_range_step zCheck 66 E66 zCheck66
  have E68 := all_range_step zCheck 67 E67 zCheck67
  have E69 := all_range_step zCheck 68 E68 zCheck68
  have E70 := all_range_step zCheck 69 E69 zCheck69
  have E71 := all_range_step zCheck 70 E70 zCheck70
  have E72 := all_range_step zCheck 71 E71 zCheck71
  have E73 := all_range_step zCheck 72 E72 zCheck72
  have E74 := all_range_step zCheck 73 E73 zCheck73
  have E75 := all_range_step zCheck 74 E74 zCheck74
  have E76 := all_range_step zCheck 75 E75 zCheck75
  have E77 := all_range_step zCheck 76 E76 zCheck76
  have E78 := all_range_step zCheck 77 E77 zCheck77
  have E79 := all_range_step zCheck 78 E78 zCheck78
  have E80 := all_range_step zCheck 79 E79 zCheck79
  have E81 := all_range_step zCheck 80 E80 zCheck80
  have E82 := all_range_step zCheck 81 E81 zCheck81
  have E83 := all_range_step zCheck 82 E82 zCheck82
  have E84 := all_range_step zCheck 83 E83 zCheck83
  have E85 := all_range_step zCheck 84 E84 zCheck84
  have E86 := all_range_step zCheck 85 E85 zCheck85
  have E87 := all_range_step zCheck 86 E86 zCheck86
  have E88 := all_range_step zCheck 87 E87 zCheck87
  have E89 := all_range_step zCheck 88 E88 zCheck88
  have E90 := all_range_step zCheck 89 E89 zCheck89
  have E91 := all_range_step zCheck 90 E90 zCheck90
  have E92 := all_range_step zCheck 91 E91 zCheck91
  have E93 := all_range_step zCheck 92 E92 zCheck92
  have E94 := all_range_step zCheck 93 E93 zCheck93
  have E95 := all_range_step zCheck 94 E94 zCheck94
  have E96 := all_range_step zCheck 95 E95 zCheck95
  have E97 := all_range_step zCheck 96 E96 zCheck96
  have E98 := all_range_step zCheck 97 E97 zCheck97
  have E99 := all_range_step zCheck 98 E98 zCheck98
  have E100 := all_range_step zCheck 99 E99 zCheck99
  have E101 := all_range_step zCheck 100 E100 zCheck100
  have E102 := all_range_step zCheck 101 E101 zCheck101
  have E103 := all_range_step zCheck 102 E102 zCheck102
  have E104 := all_range_step zCheck 103 E103 zCheck103
  have E105 := all_range_step zCheck 104 E104 zCheck104
  have E106 := all_range_step zCheck 105 E105 zCheck105
  have E107 := all_range_step zCheck 106 E106 zCheck106
  have E108 := all_range_step zCheck 107 E107 zCheck107
  have E109 := all_range_step zCheck 108 E108 zCheck108
  have E110 := all_range_step zCheck 109 E109 zCheck109
  exact E110

theorem checkRange (z : Nat) (hz:z<110) : zCheck z=true :=
  List.all_eq_true.mp allZChecks z (List.mem_range.mpr hz)

theorem finite_gate (z w r s : Nat) (hz:z<110) (hw:z<w ∧ w≤z+16)
    (hr:r≤z/2) (hs:s≤w/2) :
    rootGate z w=true ∨ leafGate z r w s=true ∨ known z r w s=true := by
  have E:=checkRange z hz
  unfold zCheck at E
  let d:=w-z-1
  have hd:d<16:=by unfold d;omega
  have R:=List.all_eq_true.mp E d (List.mem_range.mpr hd)
  have Hwd:z+d+1=w:=by unfold d;omega
  rw [Hwd] at R
  unfold rootCheck at R
  rcases Bool.or_eq_true_iff.mp R with K|K
  · exact Or.inl K
  · have A:=List.all_eq_true.mp K r (List.mem_range.mpr (by omega : r<z/2+1))
    have B:=List.all_eq_true.mp A s (List.mem_range.mpr (by omega : s<w/2+1))
    exact Or.inr (Bool.or_eq_true_iff.mp B)
end RiisOneOneResidualFinite
#print axioms RiisOneOneResidualFinite.finite_gate
