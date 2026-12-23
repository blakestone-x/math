import RiisLowCountShapeFormal
namespace RiisLowCountShape
open RiisUnequal RiisProfile RiisBorderGeometry RiisBorderCounts RiisBorderPeriods
theorem three_one_leading_relation (w : Bits) (n j : Nat) (ho : ones w n=3)
    (hj : j < n) (hb : border w n j) (h2 : ones w j=2) :
    let d:=n-j
    let k:=n-2*d
    0 < k ∧ border w n k ∧ ones w k=1 ∧
    2*(k-1) ≤ n-3 ∧ 2*(j-2)=(n-3)+(k-1) ∧
    n-3 ≤ 4*((j-2)-(k-1)) := by
  dsimp only
  let d:=n-j
  have hdpos : 0 < d := by dsimp [d];omega
  have hper : period w n d := (border_iff_period w n j hj.le).mp hb
  have Hov : n < 2*j := by
    by_contra! H
    have E:=disjoint_border_counts w n j H hb
    omega
  have Hd2 : 2*d < n := by dsimp [d];omega
  have Hk2 : 2 ≤ n/d := (Nat.le_div_iff_mul_le hdpos).2 (by omega)
  have E1:=period_chain_count w n d 1 hper (by omega)
  have Hj : n-d=j := by dsimp [d];omega
  simp only [one_mul,Hj,ho,h2] at E1
  have Hd1 : ones w d=1 := by omega
  have Efull:=period_full_count w n d hper
  rw [ho,Hd1,mul_one] at Efull
  have Hd4 : n < 4*d := (Nat.div_lt_iff_lt_mul hdpos).mp (by omega)
  have Hk : 0 < n-2*d := by omega
  have Hper2 := period_multiple w n d hper 2 (by omega)
  have Hborder : border w n (n-2*d) := (border_iff_period w n (n-2*d) (Nat.sub_le _ _)).2 (by
    rw [show n-(n-2*d)=2*d by omega];exact Hper2)
  have E2:=period_chain_count w n d 2 hper Hk2
  rw [ho,Hd1] at E2
  have H1 : ones w (n-2*d)=1 := by omega
  have Edis:=disjoint_border_counts w n (n-2*d) (by omega) Hborder
  rw [ho,H1] at Edis
  refine ⟨Hk,Hborder,H1,Edis.2,?_,?_⟩
  have Hn:=ones_le w n
  have Hjb:=ones_le w j
  have Hkb:=ones_le w (n-2*d)
  all_goals dsimp [d] at * <;> omega
end RiisLowCountShape
#print axioms RiisLowCountShape.three_one_leading_relation

