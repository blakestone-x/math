import BPS.GroupMinClass
open scoped BigOperators
open Set Filter Topology
namespace BPS
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def nonzeroCode (c : ι→Bool) (i : ι) : Fin 3 := if c i then 1 else 2
omit [Fintype ι] [DecidableEq ι] in
theorem nonzeroCode_ne_zero (c : ι→Bool) (i : ι) : nonzeroCode c i≠0 := by unfold nonzeroCode; split_ifs <;> decide

noncomputable def signs (s : ι→ℝ) (i : ι) : Bool := by classical exact decide (0<s i)

omit [Fintype ι] [DecidableEq ι] in
theorem code_eq_nonzeroCode_signs (s : ι→ℝ) (h : ∀i,s i≠0) : code s=nonzeroCode (signs s) := by
  classical
  funext i
  unfold code nonzeroCode signs
  by_cases H : 0<s i <;> simp [H,h i]

omit [DecidableEq ι] in
theorem signs_decode (t : ℝ) (ht : 1/2<t) (ht1 : t<1) (c : ι→Bool) :
    signs (decode t ht ht1 (nonzeroCode c))=c := by
  classical
  funext i
  have h := Real.sqrt_pos.2 (sub_pos.mpr (chooseQ_spec t ht ht1 (codeCount (nonzeroCode c)-1)).1)
  cases H : c i <;> simp [signs,decode,nonzeroCode,H,h,not_lt_of_ge (neg_nonpos.mpr h.le)]

noncomputable def minimumEquiv (t : ℝ) (ht : 1/2<t) (ht2 : t<2/3) :
    {p : Directions ι // IsLocalMin (obj t) p} ≃ (ι→Bool) := by
  classical
  let ds := fun c : ι→Bool => decode t ht (show t<1 by linarith) (nonzeroCode c)
  have hdstat (c : ι→Bool) : groupStationary t (ds c) (ds c) (ds c) := decode_is_stationary t ht ht2 _
  have hdactive (c : ι→Bool) (i : ι) : ds c i≠0 := not_congr (decode_zero_iff t ht (by linarith) (nonzeroCode c) i) |>.2 (nonzeroCode_ne_zero c i)
  refine
    { toFun := fun p=>signs p.1.1
      invFun := fun c=>⟨(ds c,ds c,ds c),(exact_all_group_local_minima ht ht2 _).2 ((exact_all_group_global_minima ht ht2 _).2 ⟨rfl,rfl,hdstat c,hdactive c⟩)⟩
      left_inv := ?_
      right_inv := fun c=>signs_decode t ht _ c }
  intro p
  apply Subtype.ext
  have hp := local_min_all_active ht ht2 p.1 p.2
  have hcode : code (ds (signs p.1.1))=code p.1.1 := by
    rw [show code (ds (signs p.1.1))=nonzeroCode (signs p.1.1) from decode_code_identity t ht _ _]
    exact (code_eq_nonzeroCode_signs p.1.1 hp.2.2.2).symm
  have he := code_injective_stationary ht ht2 _ _ (hdstat (signs p.1.1)) hp.2.2.1 hcode
  exact Prod.ext he (Prod.ext (he.trans hp.1) (he.trans (hp.1.trans hp.2.1)))

theorem exact_local_minimum_count (t : ℝ) (ht : 1/2<t) (ht2 : t<2/3) :
    Nat.card {p : Directions ι // IsLocalMin (obj t) p}=2^(Fintype.card ι) := by
  rw [Nat.card_congr (minimumEquiv (ι:=ι) t ht ht2)]
  simp [Nat.card_eq_fintype_card]

theorem strict_minimum_in_sign_sector {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (p : Directions ι) (hp : IsLocalMin (obj t) p) (r : Directions ι)
    (hr : r≠p) (hsgn : signs r.1=signs p.1) : obj t p<obj t r := by
  have hmin := (exact_all_group_local_minima ht ht2 p).1 hp
  by_contra! H
  have hrmin : ∀q,obj t r≤obj t q := fun q=>H.trans (hmin q)
  have hrloc := (exact_all_group_local_minima ht ht2 r).2 hrmin
  have he : minimumEquiv t ht ht2 ⟨p,hp⟩=minimumEquiv t ht ht2 ⟨r,hrloc⟩ := hsgn.symm
  exact hr (congrArg Subtype.val ((minimumEquiv t ht ht2).injective he).symm)

end BPS

#print axioms BPS.nonzeroCode_ne_zero
#print axioms BPS.code_eq_nonzeroCode_signs
#print axioms BPS.signs_decode
#print axioms BPS.exact_local_minimum_count
#print axioms BPS.strict_minimum_in_sign_sector
