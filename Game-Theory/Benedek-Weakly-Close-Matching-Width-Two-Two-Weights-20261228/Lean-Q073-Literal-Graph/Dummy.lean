import Global

namespace Kidney
open Finset
open scoped BigOperators
variable {X J : Type*} [Fintype X] [Fintype J]

abbrev Occ (F : Formula X J) := Σ x : X, Fin (F.r x)
-- Every old singleton is either a variable nonport or a clause right vertex.
abbrev Singleton (F : Formula X J) := (Occ F × Fin 3) ⊕ (J × Fin 3)
abbrev Country (F : Formula X J) := (J × Fin 3) ⊕ Singleton F
abbrev Vertex (F : Formula X J) := Country F × Bool

theorem singleton_count (F : Formula X J) : Fintype.card (Singleton F) = 12*Fintype.card J := by
  have h := occurrence_count F
  simp [Singleton,Occ,Fintype.card_sum,Fintype.card_prod,Fintype.card_sigma,h]
  omega

theorem country_count (F : Formula X J) : Fintype.card (Country F) = 15*Fintype.card J := by
  have h := occurrence_count F
  simp [Country,Fintype.card_sum,Fintype.card_prod,h]
  omega

theorem vertex_count (F : Formula X J) : Fintype.card (Vertex F) = 30*Fintype.card J := by
  have h := occurrence_count F
  simp [Vertex,Fintype.card_prod,h]
  omega

noncomputable def singletonPairs (F : Formula X J) : Singleton F ≃ Fin (6*Fintype.card J) × Bool :=
  Fintype.equivOfCardEq (by have h := occurrence_count F; simp [Fintype.card_prod,h]; omega)

def countryOf (F : Formula X J) (v : Vertex F) := v.1

def exact_country_fiber (F : Formula X J) (c : Country F) :
    {v : Vertex F // countryOf F v = c} ≃ Bool :=
    { toFun := fun v => v.val.2
      invFun := fun b => ⟨(c,b),rfl⟩
      left_inv := by rintro ⟨⟨c',b⟩, h⟩; have hh : c' = c := h; subst c'; rfl
      right_inv := fun _ => rfl }

-- The first bit is the old vertex (for singleton), or variable port (for pair).
-- The second bit is the dummy endpoint (for singleton), or clause port (for pair).
def varVertex (F : Formula X J) (x : Occ F) : Fin 4 → Vertex F
| ⟨0,_⟩ => (Sum.inl (F.occur x),false)
| ⟨1,_⟩ => (Sum.inr (Sum.inl (x,0)),false)
| ⟨2,_⟩ => (Sum.inr (Sum.inl (x,1)),false)
| ⟨3,_⟩ => (Sum.inr (Sum.inl (x,2)),false)

def oldClauseVertex (F : Formula X J) (j : J) : Fin 3 ⊕ Fin 3 → Vertex F
| .inl i => (Sum.inl (j,i),true)
| .inr i => (Sum.inr (Sum.inr (j,i)),false)

noncomputable def dummyVertex (F : Formula X J) (e : Fin (6*Fintype.card J)) (b : Bool) : Vertex F :=
  (Sum.inr ((singletonPairs F).symm (e,b)),true)

theorem dummy_inj (F : Formula X J) : Function.Injective
    (fun p : Fin (6*Fintype.card J) × Bool => dummyVertex F p.1 p.2) := by
  intro p q h
  apply (singletonPairs F).symm.injective
  exact Sum.inr.inj (congrArg Prod.fst h)

-- Exact independent K2 components: occupancy 0 or 1.
structure ExtendedMatching (F : Formula X J) where
  base : Matching F
  dummy : Fin (6*Fintype.card J) → Bool

def ExtendedMatching.welfare (F : Formula X J) (M : ExtendedMatching F) :=
  M.base.welfare F + ∑ e, if M.dummy e then 96 else 0

def dummyMax (_F : Formula X J) := 96*(6*Fintype.card J)

def ExtendedMatching.maximal (F : Formula X J) (M : ExtendedMatching F) :=
  ∀ M' : ExtendedMatching F, M'.welfare F ≤ M.welfare F

def ExtendedMatching.perfect (F : Formula X J) (M : ExtendedMatching F) :=
  M.base.perfect F ∧ ∀ e, M.dummy e = true

omit [Fintype X] in
theorem dummy_welfare_le (F : Formula X J) (M : ExtendedMatching F) :
    (∑ e, if M.dummy e then 96 else 0) ≤ dummyMax F := by
  calc
    _ ≤ ∑ _e : Fin (6*Fintype.card J), 96 := sum_le_sum (fun e _ => by split <;> omega)
    _ = _ := by simp [dummyMax,Nat.mul_comm]

theorem perfect_ext_welfare (F : Formula X J) (M : ExtendedMatching F) (hp : M.perfect F) :
    M.welfare F = maxWelfare F + dummyMax F := by
  simp [ExtendedMatching.welfare,perfect_welfare F M.base hp.1,hp.2,dummyMax,Nat.mul_comm]

theorem max_ext_perfect (F : Formula X J) (M : ExtendedMatching F) (hm : M.maximal F) :
    M.perfect F := by
  classical
  have hbase : M.base.maximal F := by
    intro B
    have hh := hm ⟨B,M.dummy⟩
    simp only [ExtendedMatching.welfare] at hh
    omega
  refine ⟨maximal_perfect F M.base hbase,?_⟩
  intro e
  by_contra h
  have hl : ∑ d, (if M.dummy d then 96 else 0) < ∑ _d : Fin (6*Fintype.card J), 96 :=
    sum_lt_sum (fun d _ => by split <;> omega) ⟨e,mem_univ _,by simp [h]⟩
  have hh := hm ⟨M.base,fun _ => true⟩
  simp only [ExtendedMatching.welfare,if_true] at hh
  omega

theorem ext_perfect_maximal (F : Formula X J) (M : ExtendedMatching F) (hp : M.perfect F) :
    M.maximal F := by
  intro M'
  rw [perfect_ext_welfare F M hp]
  have h1 := global_welfare_le F M'.base
  have h2 := dummy_welfare_le F M'
  unfold ExtendedMatching.welfare
  omega

def singletonUtility (F : Formula X J) (M : Matching F) : Singleton F → ℕ
| .inl (x,i) => (M.cycle x.1).utility (F.sign x.1) x.2 ⟨i.val+1,by omega⟩
| .inr (j,i) => (M.clause j).right i

def singletonTarget {F : Formula X J} : Singleton F → ℕ
| .inl (_,i) => if i = 0 then 53 else 51
| .inr (_,i) => if i = 0 then 54 else 48

noncomputable def ExtendedMatching.utility (F : Formula X J) (M : ExtendedMatching F) : Country F → ℕ
| .inl (j,i) => M.base.pairUtility F j i
| .inr s => singletonUtility F M.base s + if M.dummy (singletonPairs F s).1 then 48 else 0

def target {F : Formula X J} : Country F → ℕ
| .inl _ => 99
| .inr s => singletonTarget s + 48

noncomputable def ExtendedMatching.fair (F : Formula X J) (M : ExtendedMatching F) :=
  ∀ c, M.utility F c ≤ target c + 6 ∧ target c ≤ M.utility F c + 6

omit [Fintype X] [Fintype J] in
theorem base_fair_singleton (F : Formula X J) (M : Matching F) :
    M.fair F ↔
    (∀ j i, 93 ≤ M.pairUtility F j i ∧ M.pairUtility F j i ≤ 105) ∧
    (∀ s : Singleton F, singletonUtility F M s ≤ singletonTarget s+6 ∧
       singletonTarget s ≤ singletonUtility F M s+6) := by
  constructor
  · intro h
    refine ⟨h.1,?_⟩
    intro s
    cases s with
    | inl p =>
      obtain ⟨⟨x,b⟩,i⟩ := p
      have hh := h.2.1 x b
      dsimp at hh
      fin_cases i <;> simp [singletonUtility,singletonTarget] <;> omega
    | inr p =>
      obtain ⟨j,i⟩ := p
      exact h.2.2 j i
  · rintro ⟨hpair,hs⟩
    refine ⟨hpair,?_,?_⟩
    · intro x b
      have h0 := hs (Sum.inl (⟨x,b⟩,0))
      have h1 := hs (Sum.inl (⟨x,b⟩,1))
      have h2 := hs (Sum.inl (⟨x,b⟩,2))
      simp [singletonUtility,singletonTarget] at h0 h1 h2
      dsimp
      omega
    · intro j i
      exact hs (Sum.inr (j,i))

theorem ext_fair_iff (F : Formula X J) (M : ExtendedMatching F) (hp : M.perfect F) :
    M.fair F ↔ M.base.fair F := by
  rw [base_fair_singleton]
  constructor
  · intro h
    constructor
    · intro j i
      have hh := h (Sum.inl (j,i))
      simp only [ExtendedMatching.utility,target] at hh
      omega
    · intro s
      have hh := h (Sum.inr s)
      simp only [ExtendedMatching.utility,target,hp.2,if_true] at hh
      omega
  · rintro ⟨hpair,hs⟩ c
    cases c with
    | inl p =>
      obtain ⟨j,i⟩ := p
      have hh := hpair j i
      simp only [ExtendedMatching.utility,target]
      omega
    | inr s =>
      have hh := hs s
      simp only [ExtendedMatching.utility,target,hp.2,if_true]
      omega

theorem exact_width_two_reduction (F : Formula X J) :
    (∃ a, F.sat a) ↔ ∃ M : ExtendedMatching F, M.maximal F ∧ M.fair F := by
  rw [exact_reduction F]
  constructor
  · rintro ⟨B,hm,hf⟩
    let M : ExtendedMatching F := ⟨B,fun _ => true⟩
    have hp : M.perfect F := ⟨maximal_perfect F B hm,fun _ => rfl⟩
    exact ⟨M,ext_perfect_maximal F M hp,(ext_fair_iff F M hp).mpr hf⟩
  · rintro ⟨M,hm,hf⟩
    have hp := max_ext_perfect F M hm
    exact ⟨M.base,perfect_maximal F M.base hp.1,(ext_fair_iff F M hp).mp hf⟩

theorem exact_width_two_efficient_target (F : Formula X J) :
    254*(∑ x, F.r x) + 150*Fintype.card J + 48*Fintype.card (Singleton F) =
      maxWelfare F + dummyMax F := by
  rw [efficient_targets]
  have h := occurrence_count F
  simp [dummyMax,h]
  omega

#print axioms Occ
#print axioms Singleton
#print axioms Country
#print axioms Vertex
#print axioms singleton_count
#print axioms country_count
#print axioms vertex_count
#print axioms singletonPairs
#print axioms countryOf
#print axioms exact_country_fiber
#print axioms varVertex
#print axioms oldClauseVertex
#print axioms dummyVertex
#print axioms dummy_inj
#print axioms ExtendedMatching
#print axioms ExtendedMatching.welfare
#print axioms dummyMax
#print axioms ExtendedMatching.maximal
#print axioms ExtendedMatching.perfect
#print axioms dummy_welfare_le
#print axioms perfect_ext_welfare
#print axioms max_ext_perfect
#print axioms ext_perfect_maximal
#print axioms singletonUtility
#print axioms singletonTarget
#print axioms ExtendedMatching.utility
#print axioms target
#print axioms ExtendedMatching.fair
#print axioms base_fair_singleton
#print axioms ext_fair_iff
#print axioms exact_width_two_reduction
#print axioms exact_width_two_efficient_target
#print axioms ExtendedMatching.mk
#print axioms ExtendedMatching.base
#print axioms ExtendedMatching.dummy

end Kidney
