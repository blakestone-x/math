import TupleAverage
open scoped BigOperators
namespace CaputoTuple
variable {A : Type*} [Fintype A] [DecidableEq A]
noncomputable def standardAverage (E : Finset A) (v : A→ℝ) (x : A) : ℝ :=
  (∑ e : supported E,v (e.1 x))/(Fintype.card (supported E):ℝ)
omit [Fintype A] in
theorem supported_preserves_mem (E : Finset A) (e : supported E) (x : A) :
    e.1 x∈E ↔ x∈E := by
  constructor
  · intro hx
    by_contra he
    exact he ((e.2 x he) ▸ hx)
  · intro hx
    by_contra he
    have hh : e.1 (e.1 x)=e.1 x := e.2 _ he
    have h : e.1 x=x := e.1.injective hh
    exact he (h.symm ▸ hx)
omit [DecidableEq A] in
theorem standardAverage_outside (E : Finset A) (v : A→ℝ) (x : A) (hx : x∉E) :
    standardAverage E v x=v x := by
  unfold standardAverage
  have h (e : supported E) : e.1 x=x := e.2 x hx
  simp_rw [h]
  simp [nsmul_eq_mul,Fintype.card_ne_zero]
theorem standardAverage_inside_const (E : Finset A) (v : A→ℝ) {x y : A} (hx : x∈E) (hy : y∈E) :
    standardAverage E v x=standardAverage E v y := by
  unfold standardAverage
  congr 1
  let p : supported E := ⟨Equiv.swap x y,supported_swap E hx hy⟩
  symm
  apply Fintype.sum_equiv (Equiv.mulRight p)
  intro e
  change v (e.1 y)=v (e.1 (Equiv.swap x y x))
  simp
omit [Fintype A] in
theorem supported_sum_preserve (E : Finset A) (v : A→ℝ) (e : supported E) :
    (∑ x∈E,v (e.1 x))=∑ x∈E,v x := by
  apply Finset.sum_bij (fun x hx=>e.1 x)
  · intro x hx
    exact (supported_preserves_mem E e x).mpr hx
  · intro x hx y hy he
    exact e.1.injective he
  · intro y hy
    refine ⟨e.1.symm y,?_,e.1.apply_symm_apply y⟩
    exact (supported_preserves_mem E e _).mp (by simpa using hy)
  · intro x hx
    rfl
theorem standardAverage_sum_inside (E : Finset A) (v : A→ℝ) :
    (∑ x∈E,standardAverage E v x)=∑ x∈E,v x := by
  unfold standardAverage
  rw [←Finset.sum_div,Finset.sum_comm]
  simp_rw [supported_sum_preserve]
  simp [nsmul_eq_mul,Fintype.card_ne_zero]
noncomputable def directAverage (E : Finset A) (v : A→ℝ) (x : A) : ℝ :=
  if x∈E then (∑ y∈E,v y)/(E.card:ℝ) else v x
theorem standardAverage_eq_direct (E : Finset A) (v : A→ℝ) (x : A) :
    standardAverage E v x=directAverage E v x := by
  unfold directAverage
  split
  next hx =>
    have hpos : (0:ℝ)<(E.card:ℝ) := by exact_mod_cast Finset.card_pos.mpr ⟨x,hx⟩
    apply (eq_div_iff hpos.ne').2
    have hh := standardAverage_sum_inside E v
    have hsum : (∑ y∈E,standardAverage E v y)=(E.card:ℝ)*standardAverage E v x := by
      calc
        _ = ∑ _y∈E,standardAverage E v x := Finset.sum_congr rfl (fun y hy=>standardAverage_inside_const E v hy hx)
        _ = _ := by simp [nsmul_eq_mul]
    rw [hsum] at hh
    linarith [mul_comm (standardAverage E v x) (E.card:ℝ)]
  next hx => exact standardAverage_outside E v x hx
noncomputable def centeredIndicator (S : Finset A) (x : A) : ℝ :=
  (if x∈S then 1 else 0)-(S.card:ℝ)/(Fintype.card A:ℝ)
theorem centered_sum_on (S E : Finset A) :
    (∑ x∈E,centeredIndicator S x)=((E∩S).card:ℝ)-(E.card:ℝ)*(S.card:ℝ)/(Fintype.card A:ℝ) := by
  unfold centeredIndicator
  rw [Finset.sum_sub_distrib]
  have he : (∑ x∈E,(if x∈S then (1:ℝ) else 0))=((E∩S).card:ℝ) := by
    rw [←Finset.sum_filter]
    have hh : E.filter (fun x=>x∈S)=E∩S := by ext x; simp
    rw [hh]
    simp
  rw [he]
  simp [nsmul_eq_mul,mul_div_assoc]
theorem centered_square_on (S E : Finset A) :
    (∑ x∈E,centeredIndicator S x^2)=
    ((E∩S).card:ℝ)*(1-(S.card:ℝ)/(Fintype.card A:ℝ))^2+
    ((E\S).card:ℝ)*((S.card:ℝ)/(Fintype.card A:ℝ))^2 := by
  unfold centeredIndicator
  have he : (∑ x∈E,((if x∈S then (1:ℝ) else 0)-(S.card:ℝ)/(Fintype.card A:ℝ))^2)=
      ∑ x∈E,if x∈S then (1-(S.card:ℝ)/(Fintype.card A:ℝ))^2 else ((S.card:ℝ)/(Fintype.card A:ℝ))^2 := by
    apply Finset.sum_congr rfl
    intro x hx
    by_cases hs : x∈S <;> simp [hs]
  rw [he,Finset.sum_ite]
  have h1 : E.filter (fun x=>x∈S)=E∩S := by ext x; simp
  have h2 : E.filter (fun x=>x∉S)=E\S := by ext x; simp
  rw [h1,h2]
  simp [nsmul_eq_mul]
theorem standard_centered_zero_sum (S : Finset A) (hn : 0<Fintype.card A) :
    (∑ x : A,centeredIndicator S x)=0 := by
  rw [centered_sum_on S Finset.univ]
  simp
  have hn' : (0:ℝ)<Fintype.card A := by exact_mod_cast hn
  field_simp
  ring
theorem centered_square_total (S : Finset A) (hn : 0<Fintype.card A) :
    (∑ x : A,centeredIndicator S x^2)=(S.card:ℝ)*
      ((Fintype.card A:ℝ)-(S.card:ℝ))/(Fintype.card A:ℝ) := by
  rw [centered_square_on S Finset.univ]
  simp
  have hcard : S.card≤Fintype.card A := Finset.card_le_univ _
  have hn' : (0:ℝ)<Fintype.card A := by exact_mod_cast hn
  have hcompl : Finset.univ\S=Sᶜ := rfl
  rw [hcompl,Finset.card_compl,Nat.cast_sub hcard]
  field_simp
  ring
theorem standard_deviation_loss (S E : Finset A) (hn : 0<Fintype.card A) (hm : 0<E.card) :
    (∑ x : A,centeredIndicator S x^2)-(∑ x : A,standardAverage E (centeredIndicator S) x^2)=
      ((E∩S).card:ℝ)*((E.card:ℝ)-((E∩S).card:ℝ))/(E.card:ℝ) := by
  have hinside : (∑ x∈E,standardAverage E (centeredIndicator S) x^2)=
      (E.card:ℝ)*((∑ y∈E,centeredIndicator S y)/(E.card:ℝ))^2 := by
    calc
      _ = ∑ _x∈E,((∑ y∈E,centeredIndicator S y)/(E.card:ℝ))^2 := by
        apply Finset.sum_congr rfl
        intro x hx
        rw [standardAverage_eq_direct]
        simp [directAverage,hx]
      _ = _ := by simp [nsmul_eq_mul]
  have hout : (∑ x∈Eᶜ,standardAverage E (centeredIndicator S) x^2)=∑ x∈Eᶜ,centeredIndicator S x^2 := by
    apply Finset.sum_congr rfl
    intro x hx
    rw [standardAverage_outside E _ x (Finset.mem_compl.mp hx)]
  rw [←Finset.sum_add_sum_compl E (fun x=>centeredIndicator S x^2),
      ←Finset.sum_add_sum_compl E (fun x=>standardAverage E (centeredIndicator S) x^2),
      hinside,hout,centered_square_on,centered_sum_on]
  have hcard : (E∩S).card≤E.card := Finset.card_le_card Finset.inter_subset_left
  have hn' : (0:ℝ)<Fintype.card A := by exact_mod_cast hn
  have hm' : (0:ℝ)<E.card := by exact_mod_cast hm
  have he : (E\S).card=E.card-(E∩S).card := by rw [Finset.card_sdiff,Finset.inter_comm]
  rw [he,Nat.cast_sub hcard]
  field_simp
  ring
noncomputable def sqNorm (v : A→ℝ) : ℝ := ∑ x,v x^2
theorem standard_rayleigh_formula (S E : Finset A) (hj : 0<S.card) (hnj : S.card<Fintype.card A) (hm : 0<E.card) :
    sqNorm (standardAverage E (centeredIndicator S))/sqNorm (centeredIndicator S)=
    1-(Fintype.card A:ℝ)*((E∩S).card:ℝ)*((E.card:ℝ)-(E∩S).card)/
      ((S.card:ℝ)*((Fintype.card A:ℝ)-S.card)*(E.card:ℝ)) := by
  have hn : 0<Fintype.card A := by omega
  have htot := centered_square_total S hn
  have hdiff := standard_deviation_loss S E hn hm
  unfold sqNorm
  rw [htot]
  have hn' : (0:ℝ)<Fintype.card A := by exact_mod_cast hn
  have hj' : (0:ℝ)<S.card := by exact_mod_cast hj
  have hnj' : (S.card:ℝ)<Fintype.card A := by exact_mod_cast hnj
  have hm' : (0:ℝ)<E.card := by exact_mod_cast hm
  have hproj : (∑ x : A,standardAverage E (centeredIndicator S) x^2)=
      (S.card:ℝ)*((Fintype.card A:ℝ)-S.card)/(Fintype.card A:ℝ)-
      ((E∩S).card:ℝ)*((E.card:ℝ)-(E∩S).card)/(E.card:ℝ) := by linarith
  rw [hproj]
  have hdiffne : (Fintype.card A:ℝ)-(S.card:ℝ) ≠ 0 := sub_ne_zero.mpr hnj'.ne'
  field_simp [hdiffne]
end CaputoTuple

#print axioms CaputoTuple.standardAverage
#print axioms CaputoTuple.supported_preserves_mem
#print axioms CaputoTuple.standardAverage_outside
#print axioms CaputoTuple.standardAverage_inside_const
#print axioms CaputoTuple.supported_sum_preserve
#print axioms CaputoTuple.standardAverage_sum_inside
#print axioms CaputoTuple.directAverage
#print axioms CaputoTuple.standardAverage_eq_direct
#print axioms CaputoTuple.centeredIndicator
#print axioms CaputoTuple.centered_sum_on
#print axioms CaputoTuple.centered_square_on
#print axioms CaputoTuple.standard_centered_zero_sum
#print axioms CaputoTuple.centered_square_total
#print axioms CaputoTuple.standard_deviation_loss
#print axioms CaputoTuple.sqNorm
#print axioms CaputoTuple.standard_rayleigh_formula
