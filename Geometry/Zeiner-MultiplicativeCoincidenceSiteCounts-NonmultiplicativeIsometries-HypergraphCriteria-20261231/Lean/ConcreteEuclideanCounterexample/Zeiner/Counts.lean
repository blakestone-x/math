import Zeiner.Index
namespace Zeiner

def idx (e : Sign) : ℕ := (if active3 e then 3 else 1)*(if active5 e then 5 else 1)

theorem idx_eq_actual (e : Sign) : idx e=cIndex e := (actual_index e).symm

noncomputable def sites (m : ℕ) : Finset (AddSubgroup Z4) := by
  classical
  exact ((Finset.univ : Finset Sign).filter fun e=>idx e=m).image CSL

noncomputable def f (m : ℕ) : ℕ := (sites m).card

def fullCount (m : ℕ) : ℕ :=
    ((Finset.univ : Finset Sign).filter fun e=>idx e=m).card

def normalCount (m : ℕ) : ℕ :=
    ((Finset.univ : Finset Sign).filter fun e=>e 0=false ∧ idx e=m).card

theorem idx_range (e : Sign) : idx e∈({1,3,5,15}:Finset ℕ) := by
  unfold idx
  cases active3 e <;> cases active5 e <;> decide

theorem idx_realizable (m : ℕ) (h : m∈({1,3,5,15}:Finset ℕ)) :
    ∃ e : Sign, idx e=m := by
  simp at h
  rcases h with rfl|rfl|rfl|rfl
  · exact ⟨![false,false,false,false],by decide⟩
  · exact ⟨![false,false,true,false],by decide⟩
  · exact ⟨![false,false,false,true],by decide⟩
  · exact ⟨![false,false,true,true],by decide⟩

theorem same_index_same_CSL (e f : Sign) (h : idx e=idx f) : CSL e=CSL f := by
  rw [idx_eq_actual,idx_eq_actual] at h
  exact (CSL_eq_iff_activity e f).mpr ((index_eq_iff_activity e f).mp h)

theorem f_exact (m : ℕ) : f m=if m∈({1,3,5,15}:Finset ℕ) then 1 else 0 := by
  classical
  unfold f
  by_cases h : m∈({1,3,5,15}:Finset ℕ)
  · rw [if_pos h,Finset.card_eq_one]
    obtain ⟨e,he⟩:=idx_realizable m h
    refine ⟨CSL e,?_⟩
    ext H
    change H∈((Finset.univ:Finset Sign).filter fun e=>idx e=m).image CSL ↔ H∈{CSL e}
    simp only [Finset.mem_image,Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_singleton]
    constructor
    · rintro ⟨g,hg,rfl⟩
      exact same_index_same_CSL g e (hg.trans he.symm)
    · rintro rfl
      exact ⟨e,he,rfl⟩
  · rw [if_neg h,Finset.card_eq_zero]
    apply Finset.eq_empty_iff_forall_notMem.mpr
    intro H hH
    change H∈((Finset.univ:Finset Sign).filter fun e=>idx e=m).image CSL at hH
    obtain ⟨e,he,_⟩:=Finset.mem_image.mp hH
    have hh := (Finset.mem_filter.mp he).2
    exact h (hh ▸ idx_range e)

theorem normal_counts : normalCount 1=1 ∧ normalCount 3=1 ∧ normalCount 5=1 ∧ normalCount 15=5 := by decide

theorem full_counts : fullCount 1=2 ∧ fullCount 3=2 ∧ fullCount 5=2 ∧ fullCount 15=10 := by decide

theorem normal_zero_elsewhere (m : ℕ) (h : m∉({1,3,5,15}:Finset ℕ)) :
    normalCount m=0 := by
  unfold normalCount
  rw [Finset.card_eq_zero]
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro e he
  have H := (Finset.mem_filter.mp he).2.2
  exact h (H ▸ idx_range e)

theorem full_zero_elsewhere (m : ℕ) (h : m∉({1,3,5,15}:Finset ℕ)) :
    fullCount m=0 := by
  unfold fullCount
  rw [Finset.card_eq_zero]
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro e he
  have H := (Finset.mem_filter.mp he).2
  exact h (H ▸ idx_range e)

theorem normalization_exact (m : ℕ) : fullCount m = 2*normalCount m := by
  by_cases h : m∈({1,3,5,15}:Finset ℕ)
  · simp at h
    rcases h with rfl|rfl|rfl|rfl <;> decide
  · rw [normal_zero_elsewhere m h,full_zero_elsewhere m h,mul_zero]

theorem point_group_count : ((Finset.univ : Finset Sign).filter fun e=>∀ i,e i=e 0).card=2 := by decide

theorem divisors15 (m : ℕ) : m∈({1,3,5,15}:Finset ℕ) ↔ m∣15 := by
  constructor
  · intro h
    simp at h
    rcases h with rfl|rfl|rfl|rfl <;> decide
  · intro h
    have H : m≤15 := Nat.le_of_dvd (by decide) h
    interval_cases m <;> first | decide | norm_num at h

theorem f_multiplicative (m n : ℕ) (h : Nat.Coprime m n) : f (m*n)=f m*f n := by
  simp only [f_exact,divisors15]
  have H : m*n∣15 ↔ m∣15 ∧ n∣15 := by
    constructor
    · intro hd
      exact ⟨dvd_trans (dvd_mul_right m n) hd,dvd_trans (dvd_mul_left n m) hd⟩
    · rintro ⟨hm,hn⟩
      exact h.mul_dvd_of_dvd_of_dvd hm hn
  simp only [H]
  by_cases hm : m∣15 <;> by_cases hn : n∣15 <;> simp [hm,hn]

theorem actual_nonmultiplicative : Nat.Coprime 3 5 ∧
    f 3=1 ∧ f 5=1 ∧ f (3*5)=1 ∧
    normalCount 3=1 ∧ normalCount 5=1 ∧ normalCount (3*5)=5 ∧
    normalCount (3*5)≠normalCount 3*normalCount 5 := by
  rw [f_exact,f_exact,f_exact]
  decide

end Zeiner

#print axioms Zeiner.idx_eq_actual
#print axioms Zeiner.idx_range
#print axioms Zeiner.idx_realizable
#print axioms Zeiner.same_index_same_CSL
#print axioms Zeiner.f_exact
#print axioms Zeiner.normal_counts
#print axioms Zeiner.full_counts
#print axioms Zeiner.normal_zero_elsewhere
#print axioms Zeiner.full_zero_elsewhere
#print axioms Zeiner.normalization_exact
#print axioms Zeiner.point_group_count
#print axioms Zeiner.divisors15
#print axioms Zeiner.f_multiplicative
#print axioms Zeiner.actual_nonmultiplicative
