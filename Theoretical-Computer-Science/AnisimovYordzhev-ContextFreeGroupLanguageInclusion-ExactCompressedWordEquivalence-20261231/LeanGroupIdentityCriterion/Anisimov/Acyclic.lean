import Anisimov.TestSet
open Benso
namespace Anisimov
universe u v
variable {V : Type u} {T : Type v}
noncomputable section
theorem size_witness (P : Grammar V T) (A : V) (h : productive P A) :
    ∃ n : ℕ, ∃ t : Benso.Tree V T, symbol t = Sum.inl A ∧ valid P t ∧ sizeOf t = n := by
  obtain ⟨t,hs,hv⟩ := h
  exact ⟨sizeOf t,t,hs,hv,rfl⟩
def minRank (P : Grammar V T) (A : V) : ℕ := by
  classical
  exact if h : productive P A then Nat.find (size_witness P A h) else 0
theorem rank_witness (P : Grammar V T) (A : V) (h : productive P A) :
    ∃ t : Benso.Tree V T, symbol t = Sum.inl A ∧ valid P t ∧ sizeOf t = minRank P A := by
  classical
  unfold minRank
  rw [dif_pos h]
  exact Nat.find_spec (size_witness P A h)
theorem rank_le (P : Grammar V T) (A : V) (t : Benso.Tree V T)
    (hs : symbol t = Sum.inl A) (hv : valid P t) : minRank P A ≤ sizeOf t := by
  classical
  unfold minRank
  have h : productive P A := ⟨t,hs,hv⟩
  rw [dif_pos h]
  exact Nat.find_min' (size_witness P A h) ⟨t,hs,hv,rfl⟩
def minTree (P : Grammar V T) (A : V) : Benso.Tree V T := by
  classical
  exact if h : productive P A then Classical.choose (rank_witness P A h) else .node A []
theorem minTree_spec (P : Grammar V T) (A : V) (h : productive P A) :
    symbol (minTree P A) = Sum.inl A ∧ valid P (minTree P A) ∧ sizeOf (minTree P A) = minRank P A := by
  classical
  unfold minTree
  rw [dif_pos h]
  exact Classical.choose_spec (rank_witness P A h)
def chosenRule (P : Grammar V T) (A : V) : List (V ⊕ T) :=
  match minTree P A with
  | .leaf _ => []
  | .node _ ts => ts.map symbol
theorem chosenRule_valid (P : Grammar V T) (A : V) (h : productive P A) : P A (chosenRule P A) := by
  obtain ⟨hs,hv,_⟩ := minTree_spec P A h
  unfold chosenRule
  cases he : minTree P A with
  | leaf a => rw [he] at hs; simp [symbol] at hs
  | node B ts =>
    rw [he] at hs hv
    have hBA : B = A := by simpa [symbol] using hs
    subst B
    exact (valid_node P A ts).1 hv |>.1
theorem chosenRule_decreases (P : Grammar V T) (A B : V) (h : productive P A)
    (hB : Sum.inl B ∈ chosenRule P A) : productive P B ∧ minRank P B < minRank P A := by
  obtain ⟨hs,hv,hr⟩ := minTree_spec P A h
  unfold chosenRule at hB
  cases he : minTree P A with
  | leaf a => rw [he] at hs; simp [symbol] at hs
  | node C ts =>
    rw [he] at hs hv hr hB
    obtain ⟨t,ht,hts⟩ := List.mem_map.1 hB
    have hvt := (valid_node P C ts).1 hv |>.2 t ht
    exact ⟨⟨t,hts,hvt⟩,lt_of_le_of_lt (rank_le P B t hts hvt) (hr ▸ subtree_size C ts ht)⟩
def program (P : Grammar V T) : Grammar V T :=
  fun A rhs => productive P A ∧ rhs = chosenRule P A
theorem program_subgrammar (P : Grammar V T) (A : V) (rhs : List (V ⊕ T))
    (h : program P A rhs) : P A rhs := by
  obtain ⟨hp,rfl⟩ := h
  exact chosenRule_valid P A hp
theorem program_wellFounded_rule (P : Grammar V T) (A B : V) (rhs : List (V ⊕ T))
    (h : program P A rhs) (hm : Sum.inl B ∈ rhs) :
      productive P B ∧ minRank P B < minRank P A := by
  obtain ⟨hp,rfl⟩ := h
  exact chosenRule_decreases P A B hp hm
theorem program_productive (P : Grammar V T) (A : V) (h : productive P A) :
    productive (program P) A := by
  have hprod : rhsProductive (program P) (chosenRule P A) := by
    intro B hB
    have hh := chosenRule_decreases P A B h hB
    exact program_productive P B hh.1
  obtain ⟨t,hs,hv,_⟩ := rhs_tree (program P) A (chosenRule P A) ⟨h,rfl⟩ hprod
  exact ⟨t,hs,hv⟩
termination_by minRank P A
decreasing_by exact hh.2
theorem program_valid_original (P : Grammar V T) (t : Benso.Tree V T) (ht : valid (program P) t) :
    valid P t := by
  cases t with
  | leaf a => exact valid_leaf P a
  | node A ts =>
    have hv := (valid_node (program P) A ts).1 ht
    exact (valid_node P A ts).2 ⟨program_subgrammar P A _ hv.1,
      fun x hx => program_valid_original P x (hv.2 x hx)⟩
termination_by sizeOf t
decreasing_by subst t; exact subtree_size _ _ hx
theorem acyclic_representatives (P : Grammar V T) :
    (∀ A rhs, program P A rhs → P A rhs) ∧
      (∀ A rhs rhs', program P A rhs → program P A rhs' → rhs = rhs') ∧
      (∀ A B rhs, program P A rhs → Sum.inl B ∈ rhs → minRank P B < minRank P A) ∧
      (∀ A, productive P A ↔ productive (program P) A) := by
  refine ⟨program_subgrammar P,?_ ,?_,?_⟩
  · intro A rhs rhs' h h'; exact h.2.trans h'.2.symm
  · intro A B rhs h hm; exact (program_wellFounded_rule P A B rhs h hm).2
  · intro A
    constructor
    · exact program_productive P A
    · rintro ⟨t,hs,hv⟩; exact ⟨t,hs,program_valid_original P t hv⟩
theorem program_yield_unique (P : Grammar V T) (t t' : Benso.Tree V T)
    (ht : valid (program P) t) (ht' : valid (program P) t')
    (hs : symbol t = symbol t') : yield t = yield t' := by
  cases t with
  | leaf a =>
    cases t' with
    | leaf b =>
      have he : a = b := by simpa [symbol] using hs
      subst b
      rfl
    | node B rs => simp [symbol] at hs
  | node A ts =>
    cases t' with
    | leaf b => simp [symbol] at hs
    | node B rs =>
      have he : A = B := by simpa [symbol] using hs
      subst B
      have h1 := (valid_node (program P) A ts).1 ht
      have h2 := (valid_node (program P) A rs).1 ht'
      have hmap := h1.1.2.trans h2.1.2.symm
      have aux (ls ms : List (Benso.Tree V T)) (hsub : ∀ x ∈ ls, x ∈ ts)
          (hv : ∀ x ∈ ms, valid (program P) x) (hm : ls.map symbol = ms.map symbol) :
          ls.flatMap yield = ms.flatMap yield := by
        induction ls generalizing ms with
        | nil => cases ms <;> simp_all
        | cons l ls ih =>
          cases ms with
          | nil => simp at hm
          | cons m ms =>
            simp only [List.map_cons,List.cons.injEq] at hm
            have hl := hsub l (by simp)
            have hfirst := program_yield_unique P l m (h1.2 _ hl) (hv m (by simp)) hm.1
            have hrest := ih ms (fun x hx => hsub x (by simp [hx])) (fun x hx => hv x (by simp [hx])) hm.2
            simp [hfirst,hrest]
      simpa using aux ts rs (fun _ h => h) h2.2 hmap
termination_by sizeOf t
decreasing_by
  subst t
  exact subtree_size _ _ hl
theorem program_singleton (P : Grammar V T) (A : V) (hp : productive P A) :
    ∃ w : List T, ∀ z, Derives (program P) [Sum.inl A] (z.map Sum.inr) ↔ z = w := by
  obtain ⟨t,hs,hv⟩ := program_productive P A hp
  refine ⟨yield t,?_⟩
  intro z
  rw [← language_iff_derives]
  constructor
  · rintro ⟨s,hsy,hvs,rfl⟩
    exact program_yield_unique P s t hvs hv (hsy.trans hs.symm)
  · rintro rfl
    exact ⟨t,hs,hv,rfl⟩
end
end Anisimov

#print axioms Anisimov.size_witness
#print axioms Anisimov.minRank
#print axioms Anisimov.rank_witness
#print axioms Anisimov.rank_le
#print axioms Anisimov.minTree
#print axioms Anisimov.minTree_spec
#print axioms Anisimov.chosenRule
#print axioms Anisimov.chosenRule_valid
#print axioms Anisimov.chosenRule_decreases
#print axioms Anisimov.program
#print axioms Anisimov.program_subgrammar
#print axioms Anisimov.program_wellFounded_rule
#print axioms Anisimov.program_productive
#print axioms Anisimov.program_valid_original
#print axioms Anisimov.acyclic_representatives
#print axioms Anisimov.program_yield_unique
#print axioms Anisimov.program_singleton
