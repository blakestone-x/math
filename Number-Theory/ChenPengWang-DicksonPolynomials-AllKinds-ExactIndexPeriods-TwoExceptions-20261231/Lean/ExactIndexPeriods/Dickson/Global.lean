import Dickson.Finite
namespace Dickson
set_option linter.unusedSectionVars false
variable {F E : Type*} [Field F] [Fintype F] [Field E] [Algebra F E]

def GlobalPeriod (a k : F) (t : ℕ) := ∀ x : F,Period a k x t

def RootPossible (a : F) (u : E) : Prop :=
  u≠0 ∧ (u^Fintype.card F=u ∨ u^(Fintype.card F+1)=algebraMap F E a)

noncomputable def RootActive (a k u : E) : Prop := by
  classical
  exact if u*u=a then k≠0 ∨ (2:E)≠0 else u^2≠(1-k)*a

theorem root_possible_iff (a : F) (ha : a≠0) (u : E) :
    RootPossible a u ↔ u≠0 ∧ ∃ x : F,algebraMap F E x=u+(algebraMap F E a)/u := by
  by_cases hu : u=0
  · simp [RootPossible,hu]
  · have hv : algebraMap F E a/u≠0 := div_ne_zero ((map_ne_zero (algebraMap F E)).mpr ha) hu
    have hp : u*(algebraMap F E a/u)=algebraMap F E a := by field_simp
    have he := root_sum_in_base u (algebraMap F E a/u) a hp hu hv
    have hr : u^Fintype.card F=algebraMap F E a/u ↔ u^(Fintype.card F+1)=algebraMap F E a := by
      rw [pow_succ,eq_div_iff hu]
    rw [RootPossible,he,hr]

theorem repeated_possible_square (a : F) (u : E) (hu : RootPossible a u)
    (he : u*u=algebraMap F E a) : ∃ r : F,r*r=a := by
  have hp : u^Fintype.card F=u := by
    rcases hu.2 with h|h
    · exact h
    · rw [pow_succ,←he] at h
      exact mul_right_cancel₀ hu.1 h
  obtain ⟨r,hr⟩ := (fixed_iff u).mp hp
  exact ⟨r,(algebraMap F E).injective (by rw [map_mul,hr,he])⟩

theorem source_global_root_iff (a k : F) (ha : a≠0) (t : ℕ)
    (hs : ∀ x : F,∃ u v : E,u*v=algebraMap F E a ∧ u+v=algebraMap F E x) :
    GlobalPeriod a k t ↔
      (∀ u : E,RootPossible a u → RootActive (algebraMap F E a) (algebraMap F E k) u → u^t=1) ∧
      (k≠0 → (∃ r : F,r*r=a) → (t:F)=0) := by
  constructor
  · intro hp
    constructor
    · intro u hu hactive
      obtain ⟨hu0,x,hx⟩ := (root_possible_iff a ha u).mp hu
      let v := algebraMap F E a/u
      have hv : v≠0 := div_ne_zero ((map_ne_zero (algebraMap F E)).mpr ha) hu0
      have huv : u*v=algebraMap F E a := by dsimp [v]; field_simp
      have hpx := (map_period (algebraMap F E) a k x t).mp (hp x)
      change algebraMap F E x=u+v at hx
      rw [←huv,hx] at hpx
      by_cases he : u=v
      · have he' : u*u=algebraMap F E a := by rwa [←he] at huv
        rw [←he,←two_mul] at hpx
        simp only [RootActive,he',if_true] at hactive
        rcases hactive with hk | htwo
        · exact ((source_repeated_nonzero _ _ hk hu0 t).mp hpx).1
        · by_cases hk : algebraMap F E k=0
          · rw [hk] at hpx
            exact ((source_repeated_zero u t).mp hpx).resolve_left htwo
          · exact ((source_repeated_nonzero _ _ hk hu0 t).mp hpx).1
      · have he' : u*u≠algebraMap F E a := by intro h; exact he (mul_left_cancel₀ hu0 (h.trans huv.symm))
        simp only [RootActive,he',if_false] at hactive
        exact ((source_distinct_period _ _ _ he hu0 hv t).mp hpx).1 (by rwa [huv])
    · intro hk ⟨r,hr⟩
      have hpx := hp (2*r)
      rw [←hr] at hpx
      have hr0 : r≠0 := by intro h; simp [h] at hr; exact ha hr.symm
      exact ((source_repeated_nonzero k r hk hr0 t).mp hpx).2
  · rintro ⟨hact,hchar⟩ x
    obtain ⟨u,v,huv,hsum⟩ := hs x
    have hprod : u*v≠0 := huv ▸ (map_ne_zero (algebraMap F E)).mpr ha
    have hu := (mul_ne_zero_iff.mp hprod).1
    have hv := (mul_ne_zero_iff.mp hprod).2
    have hpu : RootPossible a u := by
      apply (root_possible_iff a ha u).mpr
      refine ⟨hu,x,?_⟩
      rw [←huv,←hsum,mul_comm u v,mul_div_cancel_right₀ _ hu]
    have hpv : RootPossible a v := by
      apply (root_possible_iff a ha v).mpr
      refine ⟨hv,x,?_⟩
      rw [←huv,←hsum,mul_div_cancel_right₀ _ hv,add_comm]
    apply (map_period (algebraMap F E) a k x t).mpr
    rw [←huv,←hsum]
    by_cases he : u=v
    · have he' : u*u=algebraMap F E a := by rwa [←he] at huv
      rw [←he,←two_mul]
      by_cases hk : k=0
      · rw [hk,map_zero]
        apply (source_repeated_zero u t).mpr
        by_cases ht : (2:E)=0
        · exact Or.inl ht
        · exact Or.inr (hact u hpu (by simp [RootActive,he',ht]))
      · apply (source_repeated_nonzero _ _ ((map_ne_zero (algebraMap F E)).mpr hk) hu t).mpr
        refine ⟨hact u hpu (by simp [RootActive,he',(map_ne_zero (algebraMap F E)).mpr hk]),?_⟩
        have h := hchar hk (repeated_possible_square a u hpu he')
        simpa only [map_natCast,map_zero] using congrArg (algebraMap F E) h
    · apply (source_distinct_period _ _ _ he hu hv t).mpr
      have heu : u*u≠algebraMap F E a := by intro h; exact he (mul_left_cancel₀ hu (h.trans huv.symm))
      have hev : v*v≠algebraMap F E a := by intro h; exact (Ne.symm he) (mul_right_cancel₀ hv (h.trans huv.symm))
      exact ⟨fun h => hact u hpu (by simpa [RootActive,heu,huv] using h),
             fun h => hact v hpv (by simpa [RootActive,hev,huv] using h)⟩

theorem source_global_root_iff_extension (p : ℕ) [Fact p.Prime] [CharP F p]
    (a k : F) (ha : a≠0) (t : ℕ) :
    GlobalPeriod a k t ↔
      (∀ u : FiniteField.Extension F p 2,RootPossible a u →
        RootActive (algebraMap F _ a) (algebraMap F _ k) u → u^t=1) ∧
      (k≠0 → (∃ r : F,r*r=a) → p∣t) := by
  rw [←CharP.cast_eq_zero_iff F p]
  exact source_global_root_iff a k ha t (source_quadratic_roots p a)


#print axioms Dickson.root_possible_iff
#print axioms Dickson.repeated_possible_square
#print axioms Dickson.source_global_root_iff
#print axioms Dickson.source_global_root_iff_extension

end Dickson
