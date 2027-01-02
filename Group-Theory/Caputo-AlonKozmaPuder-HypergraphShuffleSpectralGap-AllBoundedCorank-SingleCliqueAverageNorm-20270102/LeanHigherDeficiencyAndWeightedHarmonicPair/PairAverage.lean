import TupleAverage
open scoped BigOperators
namespace CaputoPair
open CaputoTuple
variable {A : Type*} [Fintype A] [DecidableEq A]
def Harmonic (f : A→A→ℝ) : Prop :=
  (∀ x y,f x y=f y x) ∧ (∀ x,f x x=0) ∧ (∀ x,∑ y : A,f x y=0)
noncomputable def pairAverage (E : Finset A) (f : A→A→ℝ) (x y : A) : ℝ :=
  (∑ e : supported E,f (e.1 x) (e.1 y))/(Fintype.card (supported E):ℝ)
omit [DecidableEq A] in
theorem pairAverage_invariant (E : Finset A) (f : A→A→ℝ) (x y : A) (e : supported E) :
    pairAverage E f (e.1 x) (e.1 y)=pairAverage E f x y := by
  unfold pairAverage
  congr 1
  apply Fintype.sum_equiv (Equiv.mulRight e)
  intro p
  rfl
omit [DecidableEq A] in
theorem pairAverage_harmonic (E : Finset A) {f : A→A→ℝ} (hf : Harmonic f) :
    Harmonic (pairAverage E f) := by
  rcases hf with ⟨hs,hd,hr⟩
  refine ⟨?_,?_,?_⟩
  · intro x y
    unfold pairAverage
    simp_rw [hs]
  · intro x
    unfold pairAverage
    simp [hd]
  · intro x
    unfold pairAverage
    rw [←Finset.sum_div,Finset.sum_comm]
    have hh : (∑ e : supported E,∑ y : A,f (e.1 x) (e.1 y))=0 := by
      apply Finset.sum_eq_zero
      intro e he
      have hsum : (∑ y : A,f (e.1 x) (e.1 y))=∑ y : A,f (e.1 x) y :=
        Fintype.sum_equiv e.1 _ _ (fun y=>rfl)
      rw [hsum,hr]
    rw [hh,zero_div]
omit [DecidableEq A] in
theorem pairAverage_fixed (E : Finset A) (f : A→A→ℝ) {x y : A}
    (hx : x∉E) (hy : y∉E) : pairAverage E f x y=f x y := by
  unfold pairAverage
  have h (e : supported E) : e.1 x=x ∧ e.1 y=y := ⟨e.2 x hx,e.2 y hy⟩
  simp_rw [(h _).1,(h _).2]
  simp [nsmul_eq_mul,Fintype.card_ne_zero]
theorem pairAverage_cross_const (E : Finset A) (f : A→A→ℝ) {x y z : A}
    (hx : x∉E) (hy : y∈E) (hz : z∈E) :
    pairAverage E f x y=pairAverage E f x z := by
  let e : supported E := ⟨Equiv.swap y z,supported_swap E hy hz⟩
  have h := pairAverage_invariant E f x y e
  have hx' : e.1 x=x := e.2 x hx
  have hy' : e.1 y=z := by simp [e]
  rw [hx',hy'] at h
  exact h.symm
theorem pairAverage_inside_const (E : Finset A) (f : A→A→ℝ) {x y z : A}
    (_hx : x∈E) (hy : y∈E) (hz : z∈E) (hxy : x≠y) (hxz : x≠z) :
    pairAverage E f x y=pairAverage E f x z := by
  let e : supported E := ⟨Equiv.swap y z,supported_swap E hy hz⟩
  have h := pairAverage_invariant E f x y e
  have hx' : e.1 x=x := Equiv.swap_apply_of_ne_of_ne hxy hxz
  have hy' : e.1 y=z := by simp [e]
  rw [hx',hy'] at h
  exact h.symm
theorem pairAverage_cross (E : Finset A) {f : A→A→ℝ} (hf : Harmonic f)
    {x y : A} (hx : x∉E) (hy : y∈E) :
    pairAverage E f x y=-(∑ z∈Eᶜ,f x z)/(E.card:ℝ) := by
  let F := pairAverage E f
  have hF := pairAverage_harmonic E hf
  have hrow : (∑ z∈E,F x z)+(∑ z∈Eᶜ,F x z)=0 := by rw [Finset.sum_add_sum_compl]; exact hF.2.2 x
  have he : (∑ z∈E,F x z)=(E.card:ℝ)*F x y := by
    calc
      _ = ∑ _z∈E,F x y := Finset.sum_congr rfl (fun z hz=>pairAverage_cross_const E f hx hz hy)
      _ = _ := by simp [nsmul_eq_mul]
  have hT : (∑ z∈Eᶜ,F x z)=∑ z∈Eᶜ,f x z :=
    Finset.sum_congr rfl (fun z hz=>pairAverage_fixed E f hx (Finset.mem_compl.mp hz))
  rw [he,hT] at hrow
  have hm : (0:ℝ)<E.card := by exact_mod_cast Finset.card_pos.mpr ⟨y,hy⟩
  apply (eq_div_iff hm.ne').2
  linarith [mul_comm (F x y) (E.card:ℝ)]
noncomputable def pairSum (f : A→A→ℝ) (S : Finset A) : ℝ := ∑ x∈S,∑ y∈S,f x y
theorem pairAverage_inside (E : Finset A) {f : A→A→ℝ} (hf : Harmonic f)
    {x y : A} (hx : x∈E) (hy : y∈E) (hxy : x≠y) :
    pairAverage E f x y=pairSum f Eᶜ/((E.card:ℝ)*((E.card:ℝ)-1)) := by
  let F := pairAverage E f
  have hF := pairAverage_harmonic E hf
  have hrow : (∑ z∈E,F x z)+(∑ z∈Eᶜ,F x z)=0 := by rw [Finset.sum_add_sum_compl]; exact hF.2.2 x
  have he : (∑ z∈E,F x z)=((E.card-1:ℕ):ℝ)*F x y := by
    have hsum : (∑ z∈E,F x z)=F x x+∑ z∈E.erase x,F x z := by
      rw [←Finset.sum_insert (Finset.notMem_erase _ _),Finset.insert_erase hx]
    rw [hsum,show F x x=0 from hF.2.1 x,zero_add]
    calc
      _ = ∑ _z∈E.erase x,F x y := by
        apply Finset.sum_congr rfl
        intro z hz
        exact pairAverage_inside_const E f hx (Finset.mem_erase.mp hz).2 hy
          (Finset.mem_erase.mp hz).1.symm hxy
      _ = _ := by simp [Finset.card_erase_of_mem hx,nsmul_eq_mul]
  have hT : (∑ z∈Eᶜ,F x z)=-(pairSum f Eᶜ)/(E.card:ℝ) := by
    calc
      _ = ∑ z∈Eᶜ,-(∑ u∈Eᶜ,f z u)/(E.card:ℝ) := by
        apply Finset.sum_congr rfl
        intro z hz
        change pairAverage E f x z=_
        rw [hF.1 x z,pairAverage_cross E hf (Finset.mem_compl.mp hz) hx]
      _ = _ := by unfold pairSum; rw [←Finset.sum_div,Finset.sum_neg_distrib]
  rw [he,hT] at hrow
  have htwo : 2≤E.card := Finset.one_lt_card.mpr ⟨x,hx,y,hy,hxy⟩
  have hm : (0:ℝ)<E.card := by exact_mod_cast (show 0<E.card by omega)
  have hm1 : (1:ℝ)<E.card := by exact_mod_cast (show 1<E.card by omega)
  rw [Nat.cast_sub (by omega : 1≤E.card)] at hrow
  apply (eq_div_iff (mul_pos hm (sub_pos.mpr hm1)).ne').2
  have heq := (eq_neg_of_add_eq_zero_left hrow)
  rw [neg_div,neg_neg] at heq
  have h' := (eq_div_iff hm.ne').1 heq
  change F x y*((E.card:ℝ)*((E.card:ℝ)-1))=pairSum f Eᶜ
  calc
    _ = ((E.card:ℝ)-1)*F x y*(E.card:ℝ) := by ring
    _ = _ := by simpa using h'
end CaputoPair

#print axioms CaputoPair.Harmonic
#print axioms CaputoPair.pairAverage
#print axioms CaputoPair.pairAverage_invariant
#print axioms CaputoPair.pairAverage_harmonic
#print axioms CaputoPair.pairAverage_fixed
#print axioms CaputoPair.pairAverage_cross_const
#print axioms CaputoPair.pairAverage_inside_const
#print axioms CaputoPair.pairAverage_cross
#print axioms CaputoPair.pairSum
#print axioms CaputoPair.pairAverage_inside
