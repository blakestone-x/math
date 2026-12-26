import Mathlib.Combinatorics.SetFamily.Shatter
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Data.Rat.Lemmas
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset

open scoped BigOperators
namespace BISTVCNet
noncomputable section
attribute [local instance] Classical.propDecidable
set_option linter.unusedSectionVars false
set_option linter.unnecessarySimpa false
variable {Ω I : Type*} [Fintype Ω] [DecidableEq Ω] [Fintype I] [DecidableEq I]
def trace (s : I → Ω) (R : Finset Ω) : Finset I := Finset.univ.filter fun i => s i ∈ R
def traceFamily (F : Finset (Finset Ω)) (s : I → Ω) : Finset (Finset I) := F.image (trace s)
theorem mem_trace (s : I → Ω) (R : Finset Ω) (i : I) : i ∈ trace s R ↔ s i ∈ R := by simp [trace]

theorem trace_shattering (F : Finset (Finset Ω)) (s : I → Ω) (A : Finset I)
    (h : (traceFamily F s).Shatters A) :
    F.Shatters (A.image s) ∧ (A.image s).card = A.card := by
  classical
  have hinj : Set.InjOn s A := by
    intro i hi j hj he
    by_contra hn
    have hsub : {i} ⊆ A := Finset.singleton_subset_iff.mpr hi
    obtain ⟨B,hB,hAB⟩ := h hsub
    obtain ⟨R,hR,rfl⟩ := Finset.mem_image.mp hB
    have h1 : i ∈ trace s R := by
      have hm : i ∈ A ∩ trace s R := by rw [hAB]; simp
      exact (Finset.mem_inter.mp hm).2
    have h2 : j ∈ trace s R := (mem_trace _ _ _).mpr (by rw [←he]; exact (mem_trace _ _ _).mp h1)
    have hm : j ∈ A ∩ trace s R := Finset.mem_inter.mpr ⟨hj,h2⟩
    rw [hAB,Finset.mem_singleton] at hm
    exact hn hm.symm
  refine ⟨?_, Finset.card_image_of_injOn hinj⟩
  intro T hT
  let C := A.filter fun i => s i ∈ T
  obtain ⟨B,hB,hAB⟩ := h (t := C) (Finset.filter_subset _ _)
  obtain ⟨R,hR,rfl⟩ := Finset.mem_image.mp hB
  refine ⟨R,hR,?_⟩
  ext x
  constructor
  · intro hx
    obtain ⟨hxA,hxR⟩ := Finset.mem_inter.mp hx
    obtain ⟨i,hi,he⟩ := Finset.mem_image.mp hxA
    have htr : i ∈ trace s R := (mem_trace _ _ _).mpr (he ▸ hxR)
    have hAi : i ∈ A ∩ trace s R := Finset.mem_inter.mpr ⟨hi,htr⟩
    rw [hAB] at hAi
    exact he ▸ (Finset.mem_filter.mp hAi).2
  · intro hx
    have hxA := hT hx
    obtain ⟨i,hi,he⟩ := Finset.mem_image.mp hxA
    have hCi : i ∈ C := Finset.mem_filter.mpr ⟨hi,he ▸ hx⟩
    rw [←hAB] at hCi
    exact Finset.mem_inter.mpr ⟨hxA,he ▸ (mem_trace _ _ _).mp (Finset.mem_inter.mp hCi).2⟩
theorem trace_vc (F : Finset (Finset Ω)) (s : I → Ω) :
    (traceFamily F s).vcDim ≤ F.vcDim := by
  unfold Finset.vcDim
  apply Finset.sup_le
  intro A hA
  have h := trace_shattering F s A (Finset.mem_shatterer.mp hA)
  rw [← h.2]
  exact Finset.le_sup (Finset.mem_shatterer.mpr h.1)
theorem trace_card (F : Finset (Finset Ω)) (s : I → Ω) :
    (traceFamily F s).card ≤ ∑ j ∈ Finset.Iic F.vcDim, (Fintype.card I).choose j := by
  calc
    _ ≤ (traceFamily F s).shatterer.card := Finset.card_le_card_shatterer _
    _ ≤ ∑ j ∈ Finset.Iic (traceFamily F s).vcDim, (Fintype.card I).choose j :=
      Finset.card_shatterer_le_sum_vcDim
    _ ≤ _ := by
      apply Finset.sum_le_sum_of_subset
      intro j hj
      exact Finset.mem_Iic.mpr ((Finset.mem_Iic.mp hj).trans (trace_vc F s))

abbrev PairSample (I Ω : Type*) := I → Bool → Ω
def swap (s : PairSample I Ω) (b : I → Bool) : PairSample I Ω := fun i c => s i (Bool.xor c (b i))
def active (T : Finset (I × Bool)) : Finset I :=
  Finset.univ.filter fun i => (i,false) ∈ T ∨ (i,true) ∈ T
def rightHits (T : Finset (I × Bool)) (b : I → Bool) : Finset I :=
  Finset.univ.filter fun i => (i,!(b i)) ∈ T
def goodFlip (T : Finset (I × Bool)) (k : ℕ) : Finset (I → Bool) :=
  Finset.univ.filter fun b => (∀ i, (i,b i) ∉ T) ∧ k ≤ (rightHits T b).card
theorem active_right (T : Finset (I × Bool)) (b : I → Bool)
    (h : ∀ i, (i,b i) ∉ T) : active T = rightHits T b := by
  ext i
  have hc := h i
  cases hb : b i <;> simp [active,rightHits,hb] at hc ⊢
  all_goals tauto
theorem active_forces (T : Finset (I × Bool)) (b c : I → Bool)
    (hb : ∀ i, (i,b i) ∉ T) (hc : ∀ i, (i,c i) ∉ T) {i : I} (hi : i ∈ active T) :
    b i = c i := by
  specialize hb i
  specialize hc i
  simp [active] at hi
  cases hbi : b i <;> cases hci : c i <;> simp [hbi,hci] at hb hc ⊢
  all_goals tauto
theorem goodFlip_count (T : Finset (I × Bool)) (k : ℕ) :
    (goodFlip T k).card ≤ 2^(Fintype.card I-k) := by
  classical
  by_cases h : (goodFlip T k).Nonempty
  · obtain ⟨b,hb⟩ := h
    have hb' := (Finset.mem_filter.mp hb).2
    have hk : k ≤ (active T).card := by rw [active_right T b hb'.1]; exact hb'.2
    let A := {i : I // i ∉ active T}
    let f : goodFlip T k → (A → Bool) := fun b i => b.1 i.1
    have hf : Function.Injective f := by
      intro b c he
      apply Subtype.ext
      funext i
      by_cases hi : i ∈ active T
      · exact active_forces T b.1 c.1 (Finset.mem_filter.mp b.2).2.1 (Finset.mem_filter.mp c.2).2.1 hi
      · exact congrFun he ⟨i,hi⟩
    have hcard := Fintype.card_le_of_injective f hf
    rw [Fintype.card_coe,Fintype.card_fun,Fintype.card_bool] at hcard
    have hA : Fintype.card A = Fintype.card I - (active T).card := by
      rw [Fintype.card_subtype_compl]
      simp [Fintype.card_coe]
    rw [hA] at hcard
    exact hcard.trans (Nat.pow_le_pow_right (by decide) (by omega))
  · rw [Finset.not_nonempty_iff_eq_empty.mp h]
    simp

def uncurrySample (s : PairSample I Ω) : I × Bool → Ω := fun a => s a.1 a.2
def ghost (F : Finset (Finset Ω)) (k : ℕ) (s : PairSample I Ω) : Prop :=
  ∃ R ∈ F, (∀ i, s i false ∉ R) ∧ k ≤ (Finset.univ.filter fun i => s i true ∈ R).card
def ghostPairs (F : Finset (Finset Ω)) (k : ℕ) : Finset (PairSample I Ω) :=
  Finset.univ.filter (ghost F k)
def goodSwaps (F : Finset (Finset Ω)) (k : ℕ) (s : PairSample I Ω) : Finset (I → Bool) :=
  (traceFamily F (uncurrySample s)).biUnion fun T => goodFlip T k
theorem swap_ghost_iff (F : Finset (Finset Ω)) (k : ℕ) (s : PairSample I Ω) (b : I → Bool) :
    ghost F k (swap s b) ↔ b ∈ goodSwaps F k s := by
  classical
  have hfalse : ∀ i, swap s b i false = s i (b i) := by intro i; cases hb : b i <;> simp [swap,hb]
  have htrue : ∀ i, swap s b i true = s i (!(b i)) := by intro i; cases hb : b i <;> simp [swap,hb]
  simp only [ghost,hfalse,htrue,goodSwaps,Finset.mem_biUnion,traceFamily,Finset.mem_image]
  constructor
  · rintro ⟨R,hR,hL,hRcount⟩
    refine ⟨trace (uncurrySample s) R,⟨R,hR,rfl⟩,?_⟩
    simp only [goodFlip,Finset.mem_filter,Finset.mem_univ,true_and,mem_trace,uncurrySample]
    refine ⟨hL,?_⟩
    simpa [rightHits,mem_trace,uncurrySample] using hRcount
  · rintro ⟨T,⟨R,hR,rfl⟩,hb⟩
    refine ⟨R,hR,?_⟩
    simp only [goodFlip,Finset.mem_filter,Finset.mem_univ,true_and,mem_trace,uncurrySample] at hb
    exact ⟨hb.1,by simpa [rightHits,mem_trace,uncurrySample] using hb.2⟩
theorem goodSwaps_bound (F : Finset (Finset Ω)) (k : ℕ) (s : PairSample I Ω) :
    (goodSwaps F k s).card ≤
      (∑ j ∈ Finset.Iic F.vcDim, (Fintype.card (I × Bool)).choose j) * 2^(Fintype.card I-k) := by
  classical
  calc
    _ ≤ ∑ T ∈ traceFamily F (uncurrySample s), (goodFlip T k).card := Finset.card_biUnion_le
    _ ≤ ∑ _T ∈ traceFamily F (uncurrySample s), 2^(Fintype.card I-k) :=
      Finset.sum_le_sum fun T _ => goodFlip_count T k
    _ = (traceFamily F (uncurrySample s)).card * 2^(Fintype.card I-k) := by simp
    _ ≤ _ := Nat.mul_le_mul_right _ (trace_card F _)
theorem swap_swap (s : PairSample I Ω) (b : I → Bool) : swap (swap s b) b = s := by
  funext i c
  cases c <;> cases hb : b i <;> simp [swap,hb]
def trip (F : Finset (Finset Ω)) (k : ℕ) : Finset (PairSample I Ω × (I → Bool)) :=
  Finset.univ.filter fun p => ghost F k (swap p.1 p.2)
theorem trip_card (F : Finset (Finset Ω)) (k : ℕ) :
    (trip (I:=I) F k).card = (ghostPairs (I:=I) F k).card * 2^Fintype.card I := by
  classical
  rw [← Fintype.card_bool, ← Fintype.card_fun]
  have h : (trip (I:=I) F k).card =
      (ghostPairs (I:=I) F k ×ˢ (Finset.univ : Finset (I → Bool))).card := by
    refine Finset.card_bij' (fun p _ => (swap p.1 p.2,p.2)) (fun p _ => (swap p.1 p.2,p.2)) ?_ ?_ ?_ ?_
    · intro p hp
      simpa [trip,ghostPairs] using hp
    · intro p hp
      simpa [trip,ghostPairs,swap_swap] using hp
    · rintro ⟨s,b⟩ hp
      change (swap (swap s b) b,b) = (s,b)
      rw [swap_swap]
    · rintro ⟨s,b⟩ hp
      change (swap (swap s b) b,b) = (s,b)
      rw [swap_swap]
  rw [h,Finset.card_product,Finset.card_univ]
theorem ghost_upper (F : Finset (Finset Ω)) (k : ℕ) :
    (ghostPairs (I:=I) F k).card * 2^Fintype.card I ≤
      Fintype.card (PairSample I Ω) *
        ((∑ j ∈ Finset.Iic F.vcDim, (Fintype.card (I × Bool)).choose j) * 2^(Fintype.card I-k)) := by
  classical
  rw [← trip_card]
  have hs : trip (I:=I) F k ⊆
      (Finset.univ : Finset (PairSample I Ω)).biUnion (fun s => (goodSwaps F k s).image (fun b => (s,b))) := by
    intro p hp
    apply Finset.mem_biUnion.mpr
    refine ⟨p.1,Finset.mem_univ _,Finset.mem_image.mpr ⟨p.2,?_,Prod.eta _⟩⟩
    exact (swap_ghost_iff F k p.1 p.2).mp (Finset.mem_filter.mp hp).2
  calc
    _ ≤ _ := Finset.card_le_card hs
    _ ≤ ∑ s : PairSample I Ω, ((goodSwaps F k s).image (fun b => (s,b))).card := Finset.card_biUnion_le
    _ ≤ ∑ s : PairSample I Ω, (goodSwaps F k s).card := Finset.sum_le_sum fun _ _ => Finset.card_image_le
    _ ≤ ∑ _s : PairSample I Ω, (∑ j ∈ Finset.Iic F.vcDim, (Fintype.card (I × Bool)).choose j) * 2^(Fintype.card I-k) :=
      Finset.sum_le_sum fun s _ => goodSwaps_bound F k s
    _ = _ := by simp

def hits (R : Finset Ω) (s : I → Ω) : Finset I := trace s R
def ghostGood (R : Finset Ω) (k : ℕ) : Finset (I → Ω) :=
  Finset.univ.filter fun s => k ≤ (hits R s).card
theorem coord_count (R : Finset Ω) (i : I) :
    (Finset.univ.filter fun s : I → Ω => s i ∈ R).card =
      R.card * Fintype.card Ω ^ (Fintype.card I-1) := by
  classical
  let A := {j : I // j ≠ i}
  let S := (Finset.univ.filter fun s : I → Ω => s i ∈ R)
  let e : S ≃ (R × (A → Ω)) :=
    { toFun := fun s => (⟨s.1 i,(Finset.mem_filter.mp s.2).2⟩, fun j => s.1 j.1)
      invFun := fun z => ⟨fun j => if hj : j=i then z.1.1 else z.2 ⟨j,hj⟩, by
        apply Finset.mem_filter.mpr
        exact ⟨Finset.mem_univ _, by simpa using z.1.2⟩⟩
      left_inv := by
        intro s
        apply Subtype.ext
        funext j
        by_cases hj : j=i
        · subst j; simp
        · simp [hj]
      right_inv := by
        intro z
        apply Prod.ext
        · apply Subtype.ext
          simp
        · funext j
          simp [j.2] }
  have hc := Fintype.card_congr e
  rw [Fintype.card_coe,Fintype.card_prod,Fintype.card_coe,Fintype.card_fun] at hc
  have hA : Fintype.card A = Fintype.card I - 1 := by
    rw [Fintype.card_subtype_compl]
    simp
  rwa [hA] at hc
theorem sum_hits (R : Finset Ω) :
    (∑ s : I → Ω, (hits R s).card) =
      Fintype.card I * R.card * Fintype.card Ω ^ (Fintype.card I-1) := by
  classical
  simp only [hits,trace,Finset.card_filter]
  rw [Finset.sum_comm]
  simp only [Finset.sum_boole, Nat.cast_id, coord_count]
  simp [Nat.mul_assoc]
theorem ghostGood_lower (R : Finset Ω) (k : ℕ)
    (hm : 0 < Fintype.card I) (hR : Fintype.card Ω ≤ 40*R.card) (hk : 80*k ≤ Fintype.card I) :
    Fintype.card (I → Ω) ≤ 80*(ghostGood (I:=I) R k).card := by
  classical
  let m := Fintype.card I
  let N := Fintype.card Ω
  let T := Fintype.card (I → Ω)
  let S := ∑ s : I → Ω, (hits R s).card
  let B := (ghostGood (I:=I) R k).card
  have hT : T=N^m := Fintype.card_fun
  have hS : S=m*R.card*N^(m-1) := sum_hits R
  have hpow : N^m = N^(m-1)*N := by
    conv_lhs => rw [show m=(m-1)+1 by omega,pow_succ]
  have hA : m*T ≤ 40*S := by
    rw [hT,hpow,hS]
    have hh := Nat.mul_le_mul_left (m*N^(m-1)) hR
    nlinarith only [hh]
  have hB : S ≤ k*T + m*B := by
    have hh : ∀ s : I → Ω, (hits R s).card ≤ k + m*(if k ≤ (hits R s).card then 1 else 0) := by
      intro s
      have hc := Finset.card_le_univ (hits R s)
      by_cases h : k ≤ (hits R s).card
      · simpa [h,m] using (hc.trans (Nat.le_add_left _ k))
      · simp [h]; omega
    have hsum := Finset.sum_le_sum (s:=Finset.univ) (fun s _ => hh s)
    simp only [Finset.sum_add_distrib,Finset.sum_const,Finset.card_univ,nsmul_eq_mul, ← Finset.mul_sum,
      Finset.sum_boole,Nat.cast_id] at hsum
    change S ≤ T*k + m*B at hsum
    simpa [Nat.mul_comm] using hsum
  have hC := Nat.mul_le_mul_right T hk
  have hD : m*T ≤ m*(80*B) := by nlinarith only [hA,hB,hC]
  exact Nat.le_of_mul_le_mul_left hD hm

def bad (F : Finset (Finset Ω)) : Finset (I → Ω) :=
  Finset.univ.filter fun s => ∃ R ∈ F, Fintype.card Ω ≤ 40*R.card ∧ ∀ i, s i ∉ R
noncomputable def badWitness (F : Finset (Finset Ω)) (s : bad (I:=I) F) : Finset Ω :=
  Classical.choose ((Finset.mem_filter.mp s.2).2)
theorem badWitness_spec (F : Finset (Finset Ω)) (s : bad (I:=I) F) :
    badWitness F s ∈ F ∧ Fintype.card Ω ≤ 40*(badWitness F s).card ∧ ∀ i, s.1 i ∉ badWitness F s :=
  Classical.choose_spec ((Finset.mem_filter.mp s.2).2)
def combine (a b : I → Ω) : PairSample I Ω := fun i c => if c then b i else a i
theorem ghost_lower (F : Finset (Finset Ω)) (k : ℕ)
    (hm : 0 < Fintype.card I) (hk : 80*k ≤ Fintype.card I) :
    (bad (I:=I) F).card * Fintype.card (I → Ω) ≤ 80*(ghostPairs (I:=I) F k).card := by
  classical
  let A := bad (I:=I) F
  let B (s : A) := ghostGood (I:=I) (badWitness F s) k
  let f : (Σ s : A, B s) → ghostPairs (I:=I) F k := fun z =>
    ⟨combine z.1.1 z.2.1, Finset.mem_filter.mpr ⟨Finset.mem_univ _, by
      refine ⟨badWitness F z.1,(badWitness_spec F z.1).1,?_,?_⟩
      · intro i; simpa [combine] using (badWitness_spec F z.1).2.2 i
      · simpa [combine,hits,trace] using (Finset.mem_filter.mp z.2.2).2⟩⟩
  have hf : Function.Injective f := by
    intro a b h
    have he : a.1=b.1 := by
      apply Subtype.ext
      funext i
      exact congrArg (fun z : ghostPairs (I:=I) F k => z.1 i false) h
    cases a with
    | mk s g =>
      cases b with
      | mk t j =>
        dsimp at he
        subst t
        have hej : g=j := by
          apply Subtype.ext
          funext i
          exact congrArg (fun z : ghostPairs (I:=I) F k => z.1 i true) h
        subst j
        rfl
  have hcard := Fintype.card_le_of_injective f hf
  rw [Fintype.card_sigma,Fintype.card_coe] at hcard
  simp only [Fintype.card_coe] at hcard
  have hsum : ∑ _s : A, Fintype.card (I → Ω) ≤ ∑ s : A, 80*(B s).card :=
    Finset.sum_le_sum fun s _ => ghostGood_lower _ _ hm (badWitness_spec F s).2.1 hk
  simp only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul,Fintype.card_coe,←Finset.mul_sum] at hsum
  exact hsum.trans (Nat.mul_le_mul_left _ hcard)
theorem pair_card : Fintype.card (PairSample I Ω) = Fintype.card (I → Ω) * Fintype.card (I → Ω) := by
  classical
  let e : PairSample I Ω ≃ ((I → Ω) × (I → Ω)) :=
    { toFun := fun s => (fun i => s i false,fun i => s i true)
      invFun := fun p => combine p.1 p.2
      left_inv := by intro s; funext i b; cases b <;> rfl
      right_inv := by intro p; rfl }
  rw [Fintype.card_congr e, Fintype.card_prod]
theorem epsilon_net_count (F : Finset (Finset Ω)) (k : ℕ)
    (hm : 0 < Fintype.card I) (hk : 80*k ≤ Fintype.card I) (hΩ : 0 < Fintype.card Ω) :
    (bad (I:=I) F).card * 2^k ≤
      80 * Fintype.card (I → Ω) * (∑ j ∈ Finset.Iic F.vcDim, (Fintype.card (I × Bool)).choose j) := by
  classical
  let m := Fintype.card I
  let T := Fintype.card (I → Ω)
  let B := (bad (I:=I) F).card
  let C := ∑ j ∈ Finset.Iic F.vcDim, (Fintype.card (I × Bool)).choose j
  have hT : 0 < T := by rw [show T=Fintype.card (I→Ω) from rfl,Fintype.card_fun]; exact Nat.pow_pos hΩ
  have hl := ghost_lower (I:=I) F k hm hk
  have hu := ghost_upper (I:=I) F k
  rw [pair_card] at hu
  have h1 := Nat.mul_le_mul_right (2^m) hl
  have h2 := Nat.mul_le_mul_left 80 hu
  have h3 : B*T*2^m ≤ 80*(T*T*(C*2^(m-k))) := by
    calc
      _ ≤ (80*(ghostPairs (I:=I) F k).card)*2^m := h1
      _ = 80*((ghostPairs (I:=I) F k).card*2^m) := Nat.mul_assoc _ _ _
      _ ≤ _ := h2
  have hpow : 2^m = 2^k * 2^(m-k) := by
    rw [←pow_add, Nat.add_sub_of_le (by omega : k≤m)]
  rw [hpow] at h3
  have h4 : (B*2^k)*(T*2^(m-k)) ≤ (80*T*C)*(T*2^(m-k)) := by
    simpa only [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using h3
  exact Nat.le_of_mul_le_mul_right h4 (Nat.mul_pos hT (by positivity))

theorem weighted_sum (n v : ℕ) (hv : v ≤ n) :
    (∑ j ∈ Finset.Iic v, (n.choose j : ℚ)) ≤ 1024^v * (1025/1024 : ℚ)^n := by
  have h1 : ∑ j ∈ Finset.Iic v, (n.choose j : ℚ) ≤
      ∑ j ∈ Finset.Iic v, 1024^v * ((1/1024 : ℚ)^j * (n.choose j : ℚ)) := by
    apply Finset.sum_le_sum
    intro j hj
    have hj' := Finset.mem_Iic.mp hj
    have hh : (1:ℚ) ≤ 1024^v * (1/1024:ℚ)^j := by
      have hp : (1024:ℚ)^j ≤ (1024:ℚ)^v := pow_le_pow_right₀ (by norm_num) hj'
      have hm := mul_le_mul_of_nonneg_right hp (show (0:ℚ) ≤ (1/1024:ℚ)^j by positivity)
      rw [← mul_pow] at hm
      norm_num at hm
      exact hm
    rw [←mul_assoc]
    simpa using mul_le_mul_of_nonneg_right hh (show (0:ℚ) ≤ (n.choose j : ℚ) by positivity)
  have h2 : ∑ j ∈ Finset.Iic v, ((1/1024 : ℚ)^j * (n.choose j : ℚ)) ≤
      ∑ j ∈ Finset.range (n+1), ((1/1024 : ℚ)^j * (n.choose j : ℚ)) := by
    apply Finset.sum_le_sum_of_subset_of_nonneg
    · intro j hj
      exact Finset.mem_range.mpr (by have h := Finset.mem_Iic.mp hj; omega)
    · intro j hj hn
      positivity
  have h3 : ∑ j ∈ Finset.range (n+1), ((1/1024 : ℚ)^j * (n.choose j : ℚ)) = (1025/1024 : ℚ)^n := by
    have h := add_pow (1/1024:ℚ) 1 n
    norm_num only [one_pow,mul_one] at h
    exact h.symm
  rw [h3] at h2
  rw [← Finset.mul_sum] at h1
  exact h1.trans (mul_le_mul_of_nonneg_left h2 (by positivity))

theorem epsilon_net_fraction (F : Finset (Finset Ω)) (r : ℕ)
    (hr : 0 < r) (hv : F.vcDim ≤ r) (hI : Fintype.card I = 2560*r)
    (hΩ : 0 < Fintype.card Ω) :
    ((bad (I:=I) F).card : ℚ) / (Fintype.card (I → Ω) : ℚ) ≤ (1/2:ℚ)^r := by
  classical
  let v := F.vcDim
  let T := Fintype.card (I→Ω)
  have hT : 0 < (T:ℚ) := by exact_mod_cast (show 0<T by rw [show T=Fintype.card (I→Ω) from rfl,Fintype.card_fun]; exact Nat.pow_pos hΩ)
  have hc := epsilon_net_count (I:=I) F (32*r) (by omega) (by omega) hΩ
  rw [Fintype.card_prod,Fintype.card_bool,hI] at hc
  have hsum : (∑ j ∈ Finset.Iic v, (((2560*r)*2).choose j : ℚ)) ≤ 1024^r * (1025/1024:ℚ)^(5120*r) := by
    have h := weighted_sum ((2560*r)*2) v (by dsimp [v]; omega)
    rw [show 2560*r*2=5120*r by omega] at h ⊢
    exact h.trans (mul_le_mul_of_nonneg_right (pow_le_pow_right₀ (by norm_num) hv) (by positivity))
  have hcc : ((bad (I:=I) F).card : ℚ) * 2^(32*r) ≤
      80*(T:ℚ)*(∑ j ∈ Finset.Iic v, (((2560*r)*2).choose j : ℚ)) := by
    dsimp [v,T]
    exact_mod_cast hc
  have hB : ((bad (I:=I) F).card : ℚ) / (T:ℚ) ≤
      80*1024^r*(1025/1024:ℚ)^(5120*r)/2^(32*r) := by
    have hh := mul_le_mul_of_nonneg_left hsum (show (0:ℚ) ≤ 80*(T:ℚ) by positivity)
    have hhh := hcc.trans hh
    apply (div_le_iff₀ hT).mpr
    rw [div_mul_eq_mul_div]
    apply (le_div_iff₀ (show (0:ℚ) < 2^(32*r) by positivity)).2
    simpa only [mul_assoc,mul_comm,mul_left_comm] using hhh
  have hp : (1025/1024 : ℚ)^(160:ℕ) ≤ 5/4 := by norm_num
  have hpow : (1025/1024 : ℚ)^(5120*r) ≤ (5/4:ℚ)^(32*r) := by
    rw [show 5120*r=160*(32*r) by omega,pow_mul]
    exact pow_le_pow_left₀ (by positivity) hp _
  have h80 : (80:ℚ) ≤ 80^r := by
    simpa using pow_le_pow_right₀ (show (1:ℚ) ≤ 80 by norm_num) (show 1≤r by omega)
  calc
    _ ≤ _ := hB
    _ ≤ 80^r*1024^r*(5/4:ℚ)^(32*r)/2^(32*r) := by
      apply div_le_div_of_nonneg_right
      · exact mul_le_mul (mul_le_mul_of_nonneg_right h80 (by positivity)) hpow (by positivity) (by positivity)
      · positivity
    _ = (80*1024*(5/4:ℚ)^32/2^32)^r := by rw [pow_mul (5/4:ℚ) 32 r,pow_mul (2:ℚ) 32 r,← mul_pow,← mul_pow,← div_pow]
    _ ≤ _ := pow_le_pow_left₀ (by positivity) (by norm_num) _
#print axioms trace_shattering
#print axioms trace_vc
#print axioms trace_card
#print axioms active_right
#print axioms active_forces
#print axioms goodFlip_count
#print axioms swap_ghost_iff
#print axioms goodSwaps_bound
#print axioms swap_swap
#print axioms trip_card
#print axioms ghost_upper
#print axioms coord_count
#print axioms sum_hits
#print axioms ghostGood_lower
#print axioms badWitness_spec
#print axioms ghost_lower
#print axioms pair_card
#print axioms epsilon_net_count
#print axioms weighted_sum
#print axioms epsilon_net_fraction
end
end BISTVCNet
