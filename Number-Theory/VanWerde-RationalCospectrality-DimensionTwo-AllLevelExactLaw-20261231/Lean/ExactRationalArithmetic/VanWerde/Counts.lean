import VanWerde.PrimeSupport
namespace VanWerde

noncomputable def Options (E F a : ℕ) : Finset ℤ :=
    (Finset.Icc (-(F:ℤ)) (E:ℤ)).filter (fun t => t.natAbs=a)

theorem options_mem (E F a : ℕ) (t : ℤ) :
    t∈Options E F a ↔ -(F:ℤ)≤t ∧ t≤(E:ℤ) ∧ t.natAbs=a := by
  simp [Options, Finset.mem_Icc, and_assoc]

theorem options_zero (E F : ℕ) : Options E F 0 = {0} := by
  ext t
  rw [options_mem]
  simp
  omega

theorem options_pos (E F a : ℕ) (ha : 0<a) :
    Options E F a =
      (if a≤E then {(a:ℤ)} else ∅) ∪ (if a≤F then {-(a:ℤ)} else ∅) := by
  ext t
  rw [options_mem]
  have H : t.natAbs=a ↔ t=(a:ℤ) ∨ t= -(a:ℤ) := by omega
  rw [H]
  by_cases hE : a≤E <;> by_cases hF : a≤F <;> simp [hE,hF] <;> omega

theorem options_card (E F a : ℕ) :
    (Options E F a).card = if a=0 then 1 else (if a≤E then 1 else 0)+(if a≤F then 1 else 0) := by
  by_cases h : a=0
  · subst a
    simp [options_zero]
  · rw [options_pos E F a (Nat.pos_of_ne_zero h),if_neg h]
    by_cases hE : a≤E <;> by_cases hF : a≤F <;> simp [hE,hF]
    have H : (a:ℤ)≠ -(a:ℤ) := by omega
    simp [H]

theorem options_nonempty (E F a : ℕ) : (Options E F a).Nonempty ↔ a≤max E F := by
  rw [← Finset.card_pos, options_card,le_max_iff]
  by_cases h : a=0
  · simp [h]
  · by_cases hE : a≤E <;> by_cases hF : a≤F <;> simp [h,hE,hF]

theorem all_count (E F : ℕ) : (Finset.Icc (-(F:ℤ)) (E:ℤ)).card = 1+E+F := by
  rw [Int.card_Icc]
  omega

open scoped BigOperators
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
noncomputable def CoordinateOptions (E F a : ι→ℕ) : Finset (∀ i∈(Finset.univ:Finset ι),ℤ) :=
    (Finset.univ:Finset ι).pi (fun i=>Options (E i) (F i) (a i))

theorem exact_count_at_level (E F a : ι→ℕ) :
    (CoordinateOptions E F a).card =
      ∏ i, (if a i=0 then 1 else (if a i≤E i then 1 else 0)+(if a i≤F i then 1 else 0)) := by
  simp only [CoordinateOptions,Finset.card_pi,options_card]

theorem exact_total_count (E F : ι→ℕ) :
    ((Finset.univ:Finset ι).pi (fun i => Finset.Icc (-(F i:ℤ)) (E i:ℤ))).card =
      ∏ i, (1+E i+F i) := by
  simp only [Finset.card_pi,all_count]

theorem all_admissible_iff (E F a : ι→ℕ) :
    (CoordinateOptions E F a).Nonempty ↔ ∀ i,a i≤max (E i) (F i) := by
  classical
  constructor
  · rintro ⟨f,hf⟩ i
    have H := (Finset.mem_pi.mp hf) i (Finset.mem_univ i)
    exact (options_nonempty _ _ _).1 ⟨_,H⟩
  · intro h
    choose f hf using fun i => (options_nonempty _ _ _).2 (h i)
    refine ⟨fun i _=>f i, Finset.mem_pi.mpr ?_⟩
    intro i _
    exact hf i

theorem valuation_bounds (v w : ℕ) (t : ℤ) :
    0≤(v:ℤ)-2*t ∧ 0≤(w:ℤ)+2*t ↔ -((w/2:ℕ):ℤ)≤t ∧ t≤((v/2:ℕ):ℤ) := by omega

end VanWerde

#print axioms VanWerde.options_mem
#print axioms VanWerde.options_zero
#print axioms VanWerde.options_pos
#print axioms VanWerde.options_card
#print axioms VanWerde.options_nonempty
#print axioms VanWerde.all_count
#print axioms VanWerde.exact_count_at_level
#print axioms VanWerde.exact_total_count
#print axioms VanWerde.all_admissible_iff
#print axioms VanWerde.valuation_bounds
