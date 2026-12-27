import Mathlib.Data.Fintype.Perm
import Mathlib.Logic.Equiv.Fintype
import Mathlib.Algebra.Group.Equiv.Basic
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic

noncomputable section
open Finset
open scoped BigOperators
namespace BarthTensor

variable {X : Type*} [Fintype X] [DecidableEq X] {t : ℕ}

def Tuple (X : Type*) (t : ℕ) := Fin t → X

def entry {R : Type*} [AddCommMonoid R]
    (q : Equiv.Perm X → R) (a b : Fin t → X) : R :=
  ∑ g : Equiv.Perm X, if g ∘ a = b then q g else 0

noncomputable def act (g : Equiv.Perm X) (u : Fin t ↪ X) : Fin t ↪ X :=
  u.trans g.toEmbedding

omit [Fintype X] [DecidableEq X] in
theorem act_apply (g : Equiv.Perm X) (u : Fin t ↪ X) (i : Fin t) :
    act g u i = g (u i) := rfl

theorem embedding_factor (a : Fin t → X) (ht : t ≤ Fintype.card X) :
    ∃ (u : Fin t ↪ X) (f : Fin t → Fin t), u ∘ f = a := by
  classical
  let s : Finset X := univ.image a
  have hs : s.card ≤ t := by
    calc
      s.card ≤ (univ : Finset (Fin t)).card := card_image_le
      _ = t := by simp
  obtain ⟨v,hsv,hvu,hvc⟩ := exists_subsuperset_card_eq (subset_univ s) hs
    (by simpa using ht : t ≤ (univ : Finset X).card)
  let e : ↑v ≃ Fin t := Fintype.equivFinOfCardEq (by simpa using hvc)
  let u : Fin t ↪ X := e.symm.toEmbedding.trans (Function.Embedding.subtype _)
  have hmem (i : Fin t) : a i ∈ v := hsv (mem_image.mpr ⟨i,mem_univ _,rfl⟩)
  refine ⟨u, fun i=>e ⟨a i,hmem i⟩, ?_⟩
  funext i
  simp [u]

theorem entry_reconstruct {R : Type*} [AddCommMonoid R]
    (q : Equiv.Perm X → R) (a b : Fin t → X)
    (u : Fin t ↪ X) (f : Fin t → Fin t) (ha : u ∘ f = a) :
    entry q a b =
      ∑ v : Fin t ↪ X, if (v : Fin t → X) ∘ f = b then entry q u v else 0 := by
  classical
  unfold entry
  symm
  calc
    _ = ∑ v : Fin t ↪ X, ∑ g : Equiv.Perm X,
      if (v : Fin t → X) ∘ f = b then (if g ∘ (u : Fin t → X) = v then q g else 0) else 0 := by
        apply sum_congr rfl
        intro v hv
        split <;> simp [*]
    _ = _ := by
      rw [sum_comm]
      apply sum_congr rfl
      intro g hg
      rw [sum_eq_single (act g u)]
      · have e : g ∘ (u : Fin t → X) = act g u := rfl
        rw [if_pos e]
        have e2 : (act g u : Fin t → X) ∘ f = g ∘ a := by
          funext i
          simp only [Function.comp_apply,act_apply]
          rw [←ha];rfl
        rw [e2]
      · intro v hv hne
        have hne' : ¬g ∘ (u : Fin t → X) = v := by
          intro h
          apply hne
          ext i
          exact (congrFun h i).symm
        simp [hne']
      · simp

theorem integral_tensor_entries (q : Equiv.Perm X → ℚ) (ht : t ≤ Fintype.card X)
    (h : ∀ u v : Fin t ↪ X, ∃ z : ℤ, entry q u v = z) :
    ∀ a b : Fin t → X, ∃ z : ℤ, entry q a b = z := by
  classical
  intro a b
  obtain ⟨u,f,ha⟩ := embedding_factor a ht
  choose z hz using h u
  refine ⟨∑ v : Fin t ↪ X, if (v : Fin t → X) ∘ f = b then z v else 0, ?_⟩
  rw [entry_reconstruct q a b u f ha,Int.cast_sum]
  apply sum_congr rfl
  intro v hv
  split <;> simp [*]

theorem restriction_injective (q r : Equiv.Perm X → ℚ)
    (ht : t ≤ Fintype.card X)
    (h : ∀ u v : Fin t ↪ X, entry q u v = entry r u v) :
    ∀ a b : Fin t → X, entry q a b = entry r a b := by
  classical
  intro a b
  obtain ⟨u,f,ha⟩ := embedding_factor a ht
  rw [entry_reconstruct q a b u f ha,entry_reconstruct r a b u f ha]
  apply sum_congr rfl
  intro v hv
  rw [h]

/-- Exact restriction of integral tensor-image surjectivity to distinct tuples.
The hypothesis is the full tensor integral lift supplied by the cited integral
Schur–Weyl theorem, not a theorem proved here. -/
theorem saturated_distinct_conditional
    (q : Equiv.Perm X → ℚ) (ht : t ≤ Fintype.card X)
    (h : ∀ u v : Fin t ↪ X, ∃ z : ℤ, entry q u v = z)
    (fullLift : (∀ a b : Fin t → X, ∃ z : ℤ, entry q a b = z) →
      ∃ x : Equiv.Perm X → ℤ, ∀ a b : Fin t → X, entry (fun g=>(x g:ℚ)) a b = entry q a b) :
    ∃ x : Equiv.Perm X → ℤ, ∀ u v : Fin t ↪ X, entry (fun g=>(x g:ℚ)) u v = entry q u v := by
  obtain ⟨x,hx⟩ := fullLift (integral_tensor_entries q ht h)
  exact ⟨x,fun u v=>hx u v⟩

theorem signed_intersection_identity
    (x : Equiv.Perm X → ℤ)
    (h : ∀ u v : Fin t ↪ X, entry x u v = 1)
    (B C : Finset (Fin t ↪ X)) :
    (B.card : ℤ)*(C.card : ℤ) =
      ∑ g : Equiv.Perm X, x g * ((C.filter (fun u=>act g u∈B)).card:ℤ) := by
  classical
  calc
    _ = ∑ u ∈ C, ∑ v ∈ B, (1:ℤ) := by simp; ring
    _ = ∑ u ∈ C, ∑ v ∈ B, entry x u v := by simp [h]
    _ = _ := by
      unfold entry
      calc
        _ = ∑ u ∈ C, ∑ g : Equiv.Perm X, ∑ v ∈ B, if g ∘ (u : Fin t → X)=v then x g else 0 := by
          apply sum_congr rfl
          intro u hu
          exact sum_comm
        _ = ∑ g : Equiv.Perm X, ∑ u ∈ C, ∑ v ∈ B, if g ∘ (u : Fin t → X)=v then x g else 0 := sum_comm
        _ = _ := by
          apply sum_congr rfl
          intro g hg
          have hs : x g * ((C.filter (fun u=>act g u∈B)).card:ℤ) =
              ∑ u ∈ C, if act g u∈B then x g else 0 := by
            rw [←sum_filter,sum_const,nsmul_eq_mul,mul_comm]
          rw [hs]
          apply sum_congr rfl
          intro u hu
          by_cases hb : act g u ∈ B
          · rw [sum_eq_single (act g u),if_pos hb]
            · rw [if_pos (show g ∘ (u : Fin t → X) = act g u from rfl)]
            · intro v hv he
              have hh : ¬g ∘ (u : Fin t → X) = v := by
                intro heq
                apply he
                ext i
                exact (congrFun heq i).symm
              simp [hh]
            · simp [hb]
          · rw [if_neg hb]
            apply sum_eq_zero
            intro v hv
            have hh : ¬g ∘ (u : Fin t → X) = v := by
              intro heq
              apply hb
              have e : act g u = v := by ext i; exact congrFun heq i
              simpa [e] using hv
            simp [hh]

/-- No modulus can be a contradicting-subset witness under signed uniformity. -/
theorem no_contradicting_subsets
    (x : Equiv.Perm X → ℤ)
    (h : ∀ u v : Fin t ↪ X, entry x u v = 1)
    (B C : Finset (Fin t ↪ X)) (m : ℤ)
    (hm : ∀ g : Equiv.Perm X, m ∣ ((C.filter (fun u=>act g u∈B)).card:ℤ)) :
    m ∣ (B.card : ℤ)*(C.card : ℤ) := by
  classical
  rw [signed_intersection_identity x h B C]
  apply dvd_sum
  intro g hg
  exact dvd_mul_of_dvd_right (hm g) _

/-- The fibers of the full permutation action on injective tuples all
have equal cardinality, by actual left/right permutation translation. -/
theorem fiber_count_constant (u v u0 v0 : Fin t ↪ X) :
    entry (fun _ : Equiv.Perm X => (1:ℚ)) u v =
      entry (fun _ : Equiv.Perm X => (1:ℚ)) u0 v0 := by
  classical
  obtain ⟨p,hp⟩ := Equiv.Perm.exists_extending_pair (u : Fin t → X) (u0 : Fin t → X)
    u.injective u0.injective
  obtain ⟨r,hr⟩ := Equiv.Perm.exists_extending_pair (v0 : Fin t → X) (v : Fin t → X)
    v0.injective v.injective
  let e : Equiv.Perm X ≃ Equiv.Perm X := (Equiv.mulRight p).trans (Equiv.mulLeft r)
  have he (g : Equiv.Perm X) : (e g) ∘ (u : Fin t → X) = v ↔ g ∘ (u0 : Fin t → X) = v0 := by
    constructor
    · intro h
      funext i
      have h1 := congrFun h i
      change r (g (p (u i))) = v i at h1
      rw [hp i,←hr i] at h1
      exact r.injective h1
    · intro h
      funext i
      have h1 := congrFun h i
      change g (u0 i) = v0 i at h1
      change r (g (p (u i))) = v i
      rw [hp i,h1,hr i]
  unfold entry
  rw [←e.sum_comp (fun g=>if g ∘ (u : Fin t → X)=v then (1:ℚ) else 0)]
  apply sum_congr rfl
  intro g hg
  simp only [he]

set_option maxHeartbeats 1000000 in
theorem rational_uniform (u0 : Fin t ↪ X) :
    ∃ q : Equiv.Perm X → ℚ, ∀ u v : Fin t ↪ X, entry q u v = 1 := by
  classical
  let d := entry (fun _ : Equiv.Perm X=>(1:ℚ)) u0 u0
  have hd : 0 < d := by
    unfold d entry
    apply lt_of_lt_of_le (show (0:ℚ)<1 by norm_num)
    calc
      (1:ℚ) = (if (Equiv.refl X) ∘ (u0 : Fin t → X)=u0 then 1 else 0) := by simp
      _ ≤ ∑ g : Equiv.Perm X, (if g ∘ (u0 : Fin t → X)=u0 then (1:ℚ) else 0) := by
        apply single_le_sum (f:=fun g : Equiv.Perm X=>if g ∘ (u0 : Fin t → X)=u0 then (1:ℚ) else 0)
        · intro g hg; positivity
        · exact mem_univ (Equiv.refl X)
  refine ⟨fun _=>d⁻¹,fun u v=>?_⟩
  calc
    _ = d⁻¹ * entry (fun _ : Equiv.Perm X=>(1:ℚ)) u v := by
      unfold entry
      rw [mul_sum]
      apply sum_congr rfl
      intro g hg
      split <;> simp [*]
    _ = 1 := by rw [fiber_count_constant u v u0 u0]; exact inv_mul_cancel₀ (ne_of_gt hd)

theorem signed_uniform_conditional (u0 : Fin t ↪ X)
    (ht : t ≤ Fintype.card X)
    (fullLift : ∀ q : Equiv.Perm X → ℚ,
      (∀ a b : Fin t → X, ∃ z : ℤ, entry q a b = z) →
      ∃ x : Equiv.Perm X → ℤ, ∀ a b : Fin t → X, entry (fun g=>(x g:ℚ)) a b=entry q a b) :
    ∃ x : Equiv.Perm X → ℤ, ∀ u v : Fin t ↪ X, entry x u v = 1 := by
  obtain ⟨q,hq⟩ := rational_uniform u0
  obtain ⟨x,hx⟩ := saturated_distinct_conditional q ht (fun u v=>⟨1,by simp [hq]⟩) (fullLift q)
  refine ⟨x,fun u v=>?_⟩
  have he := (hx u v).trans (hq u v)
  unfold entry at he ⊢
  have hcast : ((∑ g : Equiv.Perm X, if g ∘ (u : Fin t → X)=v then x g else 0 : ℤ):ℚ)=1 := by
    push_cast
    simpa using he
  exact_mod_cast hcast

def actEmbedding (g : Equiv.Perm X) : (Fin t ↪ X) ↪ (Fin t ↪ X) where
  toFun := act g
  inj' := by
    intro u v h
    ext i
    exact g.injective (congrArg (fun z : Fin t ↪ X=>z i) h)

omit [Fintype X] in
theorem filter_card_actual_intersection (g : Equiv.Perm X) (B C : Finset (Fin t ↪ X)) :
    (C.filter (fun u=>act g u ∈ B)).card = (B ∩ C.map (actEmbedding g)).card := by
  classical
  have e : (C.filter (fun u=>act g u ∈ B)).map (actEmbedding g) =
      B ∩ C.map (actEmbedding g) := by
    ext v
    simp only [mem_map,mem_filter,mem_inter]
    constructor
    · rintro ⟨u,⟨hu,hb⟩,h⟩
      refine ⟨?_,u,hu,h⟩
      change act g u=v at h
      rwa [←h]
    · rintro ⟨hb,u,hu,h⟩
      refine ⟨u,⟨hu,?_⟩,h⟩
      change act g u=v at h
      rwa [h]
  rw [←e,card_map]

/-- Full finite modular-obstruction deduction, conditional only on the
credited full-tensor integral lift theorem. -/
theorem full_method_obstruction_conditional
    (ht : t ≤ Fintype.card X)
    (fullLift : ∀ q : Equiv.Perm X → ℚ,
      (∀ a b : Fin t → X, ∃ z : ℤ, entry q a b = z) →
      ∃ x : Equiv.Perm X → ℤ, ∀ a b : Fin t → X, entry (fun g=>(x g:ℚ)) a b=entry q a b)
    (B C : Finset (Fin t ↪ X)) (m : ℤ)
    (hm : ∀ g : Equiv.Perm X, m ∣ ((B ∩ C.map (actEmbedding g)).card:ℤ)) :
    m ∣ (B.card : ℤ)*(C.card : ℤ) := by
  classical
  obtain ⟨u0⟩ := Function.Embedding.nonempty_of_card_le (by simpa using ht : Fintype.card (Fin t) ≤ Fintype.card X)
  obtain ⟨x,hx⟩ := signed_uniform_conditional u0 ht fullLift
  apply no_contradicting_subsets x hx B C m
  intro g
  rw [filter_card_actual_intersection]
  exact hm g

#print axioms act_apply
#print axioms embedding_factor
#print axioms entry_reconstruct
#print axioms integral_tensor_entries
#print axioms restriction_injective
#print axioms saturated_distinct_conditional
#print axioms signed_intersection_identity
#print axioms no_contradicting_subsets
#print axioms fiber_count_constant
#print axioms rational_uniform
#print axioms signed_uniform_conditional
#print axioms filter_card_actual_intersection
#print axioms full_method_obstruction_conditional

end BarthTensor




