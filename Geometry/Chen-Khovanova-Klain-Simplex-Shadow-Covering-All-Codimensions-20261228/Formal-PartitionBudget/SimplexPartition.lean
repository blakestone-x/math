import Mathlib.Analysis.Convex.Basic
import Mathlib.Topology.Order.Compact
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic

namespace SimplexPartition
noncomputable section
open scoped BigOperators
open Finset Set
variable {m k : ℕ}

def zeroSum (x : Fin m → ℝ) : Prop := ∑ i,x i=0

def translatedFits (x : Fin k → Fin m → ℝ) : Prop :=
  ∃ t : Fin m → ℝ, zeroSum t ∧ ∀ j i, -(1/(m:ℝ)) ≤ x j i+t i

def assignmentValue (x : Fin k → Fin m → ℝ) (a : Fin m → Fin k) : ℝ :=
  ∑ i,-x (a i) i

def coordinateMin (x : Fin k → Fin m → ℝ) (hk : 0<k) (i : Fin m) : ℝ :=
  (Finset.univ : Finset (Fin k)).sup' ⟨⟨0,hk⟩,Finset.mem_univ _⟩ (fun j=>-x j i)

theorem max_assignment (x : Fin k → Fin m → ℝ) (hk : 0<k) :
    ∃ a : Fin m → Fin k, assignmentValue x a=∑ i, coordinateMin x hk i := by
  have h : ∀ i, ∃ j : Fin k, coordinateMin x hk i=-x j i := by
    intro i
    obtain ⟨j,hj,he⟩ := Finset.exists_mem_eq_sup' ⟨⟨0,hk⟩,Finset.mem_univ _⟩ (fun j:Fin k=>-x j i)
    exact ⟨j,he⟩
  choose a ha using h
  exact ⟨a,Finset.sum_congr rfl fun i _=>(ha i).symm⟩

theorem assignment_le_max (x : Fin k → Fin m → ℝ) (hk : 0<k) (a : Fin m → Fin k) :
    assignmentValue x a≤∑ i,coordinateMin x hk i := by
  apply Finset.sum_le_sum
  intro i hi
  exact Finset.le_sup' (fun j=>-x j i) (Finset.mem_univ (a i))

theorem translation_iff_assignment (x : Fin k → Fin m → ℝ) (hm : 0<m) (hk : 0<k) :
    translatedFits x ↔ ∀ a : Fin m → Fin k, assignmentValue x a≤1 := by
  have hmR : 0<(m:ℝ) := by exact_mod_cast hm
  constructor
  · rintro ⟨t,ht,hfit⟩ a
    have h : ∀ i, -x (a i) i ≤ t i+1/(m:ℝ) := by intro i; linarith [hfit (a i) i]
    calc
      assignmentValue x a ≤ ∑ i,(t i+1/(m:ℝ)) := Finset.sum_le_sum fun i _=>h i
      _ = 1 := by
        unfold zeroSum at ht
        simp [Finset.sum_add_distrib,ht,hmR.ne']
  · intro h
    obtain ⟨a,ha⟩ := max_assignment x hk
    have hmax : (∑ i,coordinateMin x hk i)≤1 := ha ▸ h a
    let t : Fin m→ℝ := fun i=>coordinateMin x hk i-1/(m:ℝ)+(1-∑ j,coordinateMin x hk j)/(m:ℝ)
    refine ⟨t,?_,?_⟩
    · unfold zeroSum t
      simp only [Finset.sum_add_distrib,Finset.sum_sub_distrib,Finset.sum_const,
        Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
      field_simp
      <;> ring
    · intro j i
      have hmi : -x j i≤coordinateMin x hk i := Finset.le_sup' (fun j=>-x j i) (Finset.mem_univ j)
      have hslack : 0≤(1-∑ j,coordinateMin x hk j)/(m:ℝ) := div_nonneg (sub_nonneg.mpr hmax) hmR.le
      dsimp [t]
      linarith

def fiber (a : Fin m → Fin k) (j : Fin k) : Finset (Fin m) :=
  Finset.univ.filter fun i=>a i=j

def subsetValue (B : Finset (Fin m)) (x : Fin m → ℝ) : ℝ := ∑ i∈B,-x i

theorem assignment_fibers (x : Fin k → Fin m → ℝ) (a : Fin m → Fin k) :
    assignmentValue x a=∑ j,subsetValue (fiber a j) (x j) := by
  unfold assignmentValue subsetValue fiber
  simp only [Finset.sum_filter]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i hi
  simp

def support (K : Set (Fin m → ℝ)) (B : Finset (Fin m)) : ℝ :=
  sSup (subsetValue B '' K)

theorem support_attained (K : Set (Fin m → ℝ)) (hc : IsCompact K) (hne : K.Nonempty)
    (B : Finset (Fin m)) :
    ∃ x∈K, subsetValue B x=support K B ∧ ∀ y∈K,subsetValue B y≤support K B := by
  have hcont : Continuous (subsetValue B) := by unfold subsetValue; fun_prop
  obtain ⟨a,ha⟩ := (hc.image hcont).exists_isGreatest (hne.image _)
  obtain ⟨x,hx,hax⟩ := ha.1
  have hs : support K B=a := ha.csSup_eq
  refine ⟨x,hx,hax.trans hs.symm,?_⟩
  intro y hy
  rw [hs]
  exact ha.2 ⟨y,hy,rfl⟩

theorem support_upper (K : Set (Fin m → ℝ)) (hc : IsCompact K) (hne : K.Nonempty)
    (B : Finset (Fin m)) (x : Fin m → ℝ) (hx : x∈K) : subsetValue B x≤support K B :=
  by obtain ⟨_,_,_,h⟩ := support_attained K hc hne B; exact h x hx

def fitsTuples (K : Set (Fin m → ℝ)) (k : ℕ) : Prop :=
  ∀ x : Fin k → Fin m → ℝ, (∀ j,x j∈K) → translatedFits x

def allFiberTests (K : Set (Fin m → ℝ)) (k : ℕ) : Prop :=
  ∀ a : Fin m → Fin k, (∑ j,support K (fiber a j))≤1

theorem tuple_partition_iff (K : Set (Fin m → ℝ)) (hc : IsCompact K) (hne : K.Nonempty)
    (hm : 0<m) (hk : 0<k) :
    fitsTuples K k ↔ allFiberTests K k := by
  constructor
  · intro ht a
    have h : ∀ j : Fin k, ∃ x∈K, subsetValue (fiber a j) x=support K (fiber a j) := by
      intro j
      obtain ⟨x,hx,he,_⟩ := support_attained K hc hne (fiber a j)
      exact ⟨x,hx,he⟩
    choose x hx he using h
    have hfit := (translation_iff_assignment x hm hk).1 (ht x hx) a
    rw [assignment_fibers] at hfit
    simpa only [he] using hfit
  · intro h x hx
    apply (translation_iff_assignment x hm hk).2
    intro a
    rw [assignment_fibers]
    exact (Finset.sum_le_sum (fun j _=>support_upper K hc hne (fiber a j) (x j) (hx j))).trans (h a)

theorem image_lt_of_not_surj (a : Fin m→Fin k) (ha : ¬Function.Surjective a) :
    ((Finset.univ : Finset (Fin m)).image a).card<k := by
  have hsub : (Finset.univ : Finset (Fin m)).image a ⊂ (Finset.univ : Finset (Fin k)) := by
    apply Finset.ssubset_iff_subset_ne.mpr
    refine ⟨Finset.subset_univ _,?_⟩
    intro he
    apply ha
    intro j
    have hj : j∈(Finset.univ : Finset (Fin m)).image a := by rw [he]; simp
    obtain ⟨i,_,hi⟩ := Finset.mem_image.mp hj
    exact ⟨i,hi⟩
  simpa using Finset.card_lt_card hsub

theorem split_label (a : Fin m→Fin k) (hkm : k≤m) (ha : ¬Function.Surjective a) :
    ∃ b : Fin m→Fin k, ∃ c : Fin k→Fin k,
      (∀ i,a i=c (b i)) ∧
      ((Finset.univ : Finset (Fin m)).image b).card =
        ((Finset.univ : Finset (Fin m)).image a).card+1 := by
  classical
  have hlt := image_lt_of_not_surj a ha
  have hni : ¬Function.Injective a := by
    intro hi
    have hc : ((Finset.univ : Finset (Fin m)).image a).card=m := by rw [Finset.card_image_of_injective _ hi]; simp
    omega
  obtain ⟨i,l,hil,hne⟩ := Function.not_injective_iff.mp hni
  unfold Function.Surjective at ha
  push_neg at ha
  obtain ⟨j,hj⟩ := ha
  let b := fun v => if v=i then j else a v
  let c := fun z => if z=j then a i else z
  refine ⟨b,c,?_,?_⟩
  · intro v
    by_cases hv : v=i
    · simp [b,c,hv]
    · simp [b,c,hv,hj v]
  · have he : (Finset.univ : Finset (Fin m)).image b =
        insert j ((Finset.univ : Finset (Fin m)).image a) := by
      ext z
      constructor
      · intro hz
        obtain ⟨v,_,hv⟩ := Finset.mem_image.mp hz
        by_cases h : v=i
        · exact Finset.mem_insert.mpr (Or.inl (by simpa [b,h] using hv.symm))
        · exact Finset.mem_insert.mpr (Or.inr (Finset.mem_image.mpr ⟨v,Finset.mem_univ _,by simpa [b,h] using hv⟩))
      · intro hz
        rcases Finset.mem_insert.mp hz with hz | hz
        · exact Finset.mem_image.mpr ⟨i,Finset.mem_univ _,by simp [b,hz]⟩
        · obtain ⟨v,_,hv⟩ := Finset.mem_image.mp hz
          by_cases h : v=i
          · refine Finset.mem_image.mpr ⟨l,Finset.mem_univ _,?_⟩
            have hl : l≠i := Ne.symm hne
            change (if l=i then j else a l)=z
            rw [if_neg hl,←hil,←h]
            exact hv
          · exact Finset.mem_image.mpr ⟨v,Finset.mem_univ _,by simp [b,h,hv]⟩
    have hj' : j∉(Finset.univ : Finset (Fin m)).image a := by
      intro h
      obtain ⟨v,_,hv⟩ := Finset.mem_image.mp h
      exact hj v hv
    rw [he,Finset.card_insert_of_notMem hj']

theorem refine_surjective (hkm : k≤m) (a : Fin m→Fin k) :
    ∃ b : Fin m→Fin k, ∃ c : Fin k→Fin k, Function.Surjective b ∧ ∀ i,a i=c (b i) := by
  have aux : ∀ r : ℕ, ∀ a : Fin m→Fin k,
      k-((Finset.univ : Finset (Fin m)).image a).card=r →
      ∃ b : Fin m→Fin k, ∃ c : Fin k→Fin k, Function.Surjective b ∧ ∀ i,a i=c (b i) := by
    intro r
    induction r using Nat.strong_induction_on with
    | h r ih =>
      intro a hr
      by_cases ha : Function.Surjective a
      · exact ⟨a,id,ha,fun _=>rfl⟩
      · obtain ⟨b,c,he,hcard⟩ := split_label a hkm ha
        have hlt := image_lt_of_not_surj a ha
        have hdecr : k-((Finset.univ : Finset (Fin m)).image b).card<r := by omega
        obtain ⟨b',c',hs,he'⟩ := ih _ hdecr b rfl
        exact ⟨b',c∘c',hs,fun i=>by rw [he i,he' i]; rfl⟩
  exact aux _ a rfl

def surjTests (K : Set (Fin m → ℝ)) (k : ℕ) : Prop :=
  ∀ a : Fin m→Fin k, Function.Surjective a → (∑ j,support K (fiber a j))≤1

theorem surj_partition_iff (K : Set (Fin m → ℝ)) (hc : IsCompact K) (hne : K.Nonempty)
    (hm : 0<m) (hk : 0<k) (hkm : k≤m) :
    fitsTuples K k ↔ surjTests K k := by
  constructor
  · intro h a ha
    exact (tuple_partition_iff K hc hne hm hk).1 h a
  · intro h x hx
    apply (translation_iff_assignment x hm hk).2
    intro a
    obtain ⟨b,c,hs,he⟩ := refine_surjective hkm a
    let y := fun j=>x (c j)
    have hval : assignmentValue x a=assignmentValue y b := by
      unfold assignmentValue y
      apply Finset.sum_congr rfl
      intro i hi
      rw [he i]
    rw [hval,assignment_fibers]
    exact (Finset.sum_le_sum (fun j _=>support_upper K hc hne (fiber b j) (y j) (hx _))).trans (h b hs)

theorem fiber_sum (a : Fin m→Fin k) : ∑ j,(fiber a j).card=m := by
  symm
  simpa [fiber] using (Finset.card_eq_sum_card_fiberwise
    (s := (Finset.univ : Finset (Fin m))) (t := (Finset.univ : Finset (Fin k)))
    (f := a) (fun i _=>Finset.mem_univ (a i)))

theorem fiber_positive (a : Fin m→Fin k) (ha : Function.Surjective a) (j : Fin k) :
    0<(fiber a j).card := by
  obtain ⟨i,hi⟩ := ha j
  exact Finset.card_pos.mpr ⟨i,by simp [fiber,hi]⟩

theorem fiber_bound (a : Fin m→Fin k) (ha : Function.Surjective a) (j : Fin k) :
    (fiber a j).card≤m-k+1 := by
  have htotal := fiber_sum a
  have hrest : k-1 ≤ ∑ l ∈ (Finset.univ : Finset (Fin k)).erase j, (fiber a l).card := by
    calc
      _ = ∑ l ∈ (Finset.univ : Finset (Fin k)).erase j, (1:ℕ) := by
        simp [Finset.card_erase_of_mem]
      _ ≤ _ := Finset.sum_le_sum fun l _=>fiber_positive a ha l
  rw [← Finset.sum_erase_add _ _ (Finset.mem_univ j)] at htotal
  have hk : 0<k := Nat.zero_lt_of_lt j.isLt
  omega

theorem sizes_realized (s : Fin k→ℕ) (hs : ∑ j,s j=m) (hp : ∀ j,0<s j) :
    ∃ a : Fin m→Fin k, Function.Surjective a ∧ ∀ j,(fiber a j).card=s j := by
  classical
  let E : Fin m ≃ Σ j : Fin k, Fin (s j) := Fintype.equivOfCardEq (by simp [Fintype.card_sigma,hs])
  let a := fun i => (E i).1
  refine ⟨a,?_,?_⟩
  · intro j
    refine ⟨E.symm ⟨j,⟨0,hp j⟩⟩,?_⟩
    simp [a]
  · intro j
    let e : (fiber a j : Type) ≃ {u : Σ l : Fin k,Fin (s l) // u.1=j} :=
      E.subtypeEquiv (fun i=>by simp [fiber,a])
    let e' := e.trans (Equiv.sigmaSubtype j)
    simpa using Fintype.card_congr e'

def sizeBudget (m k : ℕ) (b : ℕ→ℝ) : Prop :=
    ∀ s : Fin k→ℕ, (∀ j,0<s j) → (∑ j,s j=m) → (∑ j,b (s j))≤1

theorem size_budget_iff (b : ℕ→ℝ) :
    sizeBudget m k b ↔ ∀ a : Fin m→Fin k, Function.Surjective a → (∑ j,b ((fiber a j).card))≤1 := by
  constructor
  · intro h a ha
    exact h _ (fiber_positive a ha) (fiber_sum a)
  · intro h s hp hs
    obtain ⟨a,ha,he⟩ := sizes_realized s hs hp
    simpa only [he] using h a ha

theorem symmetric_partition_budget (K : Set (Fin m → ℝ)) (hc : IsCompact K) (hne : K.Nonempty)
    (hm : 0<m) (hk : 0<k) (hkm : k≤m) (b : ℕ→ℝ)
    (hs : ∀ B : Finset (Fin m), 0<B.card → B.card≤m-k+1 → support K B=b B.card) :
    fitsTuples K k ↔ sizeBudget m k b := by
  rw [surj_partition_iff K hc hne hm hk hkm, size_budget_iff]
  unfold surjTests
  constructor <;> intro h a ha
  · have he : (∑ j,support K (fiber a j))=∑ j,b ((fiber a j).card) :=
      Finset.sum_congr rfl fun j _=>hs _ (fiber_positive a ha j) (fiber_bound a ha j)
    rw [← he]
    exact h a ha
  · have he : (∑ j,support K (fiber a j))=∑ j,b ((fiber a j).card) :=
      Finset.sum_congr rfl fun j _=>hs _ (fiber_positive a ha j) (fiber_bound a ha j)
    rw [he]
    exact h a ha

def budgetPolytope (m k : ℕ) (b : ℕ→ℝ) : Set (Fin m→ℝ) :=
  {x | zeroSum x ∧ ∀ B : Finset (Fin m), 0<B.card → B.card≤m-k+1 → subsetValue B x≤b B.card}

theorem budget_polytope_feasible (b : ℕ→ℝ) (hB : sizeBudget m k b)
    (hm : 0<m) (hk : 0<k) (hkm : k≤m) :
    fitsTuples (budgetPolytope m k b) k := by
  intro x hx
  apply (translation_iff_assignment x hm hk).2
  intro a
  obtain ⟨a',c,hs,he⟩ := refine_surjective hkm a
  let y := fun j=>x (c j)
  have hval : assignmentValue x a=assignmentValue y a' := by
    unfold assignmentValue y
    apply Finset.sum_congr rfl
    intro i hi
    rw [he i]
  rw [hval,assignment_fibers]
  exact (Finset.sum_le_sum (fun j _=>(hx (c j)).2 _ (fiber_positive a' hs j) (fiber_bound a' hs j))).trans
    (hB _ (fiber_positive a' hs) (fiber_sum a'))

def affineBudget (m : ℕ) (S q : ℝ) (j : ℕ) : ℝ :=
  (j:ℝ)*S/(m:ℝ)-((j:ℝ)-1)*q

theorem affine_budget_sum (hm : 0<m) (s : Fin k→ℕ) (hs : ∑ j,s j=m) (S q : ℝ) :
    (∑ j,affineBudget m S q (s j))=S-((m:ℝ)-(k:ℝ))*q := by
  have hmR : (m:ℝ)≠0 := by exact_mod_cast hm.ne'
  have hcast : (∑ j,(s j:ℝ))=(m:ℝ) := by exact_mod_cast hs
  unfold affineBudget
  simp only [Finset.sum_sub_distrib,← Finset.sum_mul,← Finset.sum_div,Finset.sum_const,
    Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,hcast]
  field_simp
  <;> ring

theorem affine_budget_feasible (hm : 0<m) (hk : 0<k) (hkm : k≤m) (q : ℝ) :
    fitsTuples (budgetPolytope m k (affineBudget m (1+((m:ℝ)-(k:ℝ))*q) q)) k := by
  apply budget_polytope_feasible _ _ hm hk hkm
  intro s hp hs
  rw [affine_budget_sum hm s hs]
  linarith

theorem counts_realized (s : Fin k→ℕ) (hs : ∑ j,s j=m) :
    ∃ a : Fin m→Fin k, ∀ j,(fiber a j).card=s j := by
  classical
  let E : Fin m ≃ Σ j : Fin k, Fin (s j) := Fintype.equivOfCardEq (by simp [Fintype.card_sigma,hs])
  let a := fun i => (E i).1
  refine ⟨a,?_⟩
  intro j
  let e : (fiber a j : Type) ≃ {u : Σ l : Fin k,Fin (s l) // u.1=j} :=
    E.subtypeEquiv (fun i=>by simp [fiber,a])
  simpa using Fintype.card_congr (e.trans (Equiv.sigmaSubtype j))

theorem weighted_fibers {A : Type*} [AddCommMonoid A] (a : Fin m→Fin k) (g : Fin k→A) :
    (∑ j,(fiber a j).card • g j)=∑ i,g (a i) := by
  calc
    _ = ∑ j,∑ i∈fiber a j,g (a i) := by
      apply Finset.sum_congr rfl
      intro j hj
      rw [← Finset.sum_const]
      apply Finset.sum_congr rfl
      intro i hi
      have he : a i=j := by simpa [fiber] using hi
      rw [he]
    _ = _ := Finset.sum_fiberwise Finset.univ a (fun i=>g (a i))

def multiplicityBudget (m k : ℕ) (b : ℕ→ℝ) : Prop :=
  ∀ c : Fin (m-k+1)→ℕ, (∑ r,c r=k) →
    (∑ r,c r*(r.val+1)=m) →
    (∑ r,(c r:ℝ)*b (r.val+1))≤1

theorem size_multiplicity_iff (b : ℕ→ℝ) :
    sizeBudget m k b ↔ multiplicityBudget m k b := by
  constructor
  · intro h c hc hweight
    obtain ⟨a,ha⟩ := counts_realized c hc
    let s : Fin k→ℕ := fun j=>(a j).val+1
    have hsum := weighted_fibers (A:=ℕ) a (fun r=>r.val+1)
    simp only [ha,nsmul_eq_mul] at hsum
    have hs : ∑ j,s j=m := by
      change (∑ r,c r*(r.val+1))=∑ j,s j at hsum
      exact hsum.symm.trans hweight
    have hh := h s (fun j=>by dsimp [s]; omega) hs
    have hval := weighted_fibers a (fun r=>b (r.val+1))
    simp only [ha,nsmul_eq_mul] at hval
    rw [hval]
    exact hh
  · intro h s hp hs
    obtain ⟨a,ha,hcard⟩ := sizes_realized s hs hp
    have hb : ∀ j,s j≤m-k+1 := fun j=>hcard j ▸ fiber_bound a ha j
    let idx : Fin k→Fin (m-k+1) := fun j=>⟨s j-1,by have := hp j; have := hb j; omega⟩
    have hi : ∀ j,(idx j).val+1=s j := by intro j; change s j-1+1=s j; have := hp j; omega
    let c := fun r=>(fiber idx r).card
    have hc : ∑ r,c r=k := fiber_sum idx
    have hw : ∑ r,c r*(r.val+1)=m := by
      have he := weighted_fibers (A:=ℕ) idx (fun r=>r.val+1)
      simp only [nsmul_eq_mul,hi] at he
      exact he.trans hs
    have hval := weighted_fibers idx (fun r=>b (r.val+1))
    simp only [nsmul_eq_mul,hi] at hval
    exact hval ▸ h c hc hw

theorem actual_multiplicity_budget (K : Set (Fin m → ℝ)) (hc : IsCompact K) (hne : K.Nonempty)
    (hm : 0<m) (hk : 0<k) (hkm : k≤m) (b : ℕ→ℝ)
    (hs : ∀ B : Finset (Fin m), 0<B.card → B.card≤m-k+1 → support K B=b B.card) :
    fitsTuples K k ↔ multiplicityBudget m k b :=
  (symmetric_partition_budget K hc hne hm hk hkm b hs).trans (size_multiplicity_iff b)

theorem budgetPolytope_contains (K : Set (Fin m→ℝ)) (hc : IsCompact K) (hne : K.Nonempty)
    (hz : ∀ x∈K,zeroSum x) (b : ℕ→ℝ)
    (hs : ∀ B : Finset (Fin m), 0<B.card → B.card≤m-k+1 → support K B=b B.card) :
    K⊆budgetPolytope m k b := by
  intro x hx
  refine ⟨hz x hx,?_⟩
  intro B hp hb
  rw [← hs B hp hb]
  exact support_upper K hc hne B x hx

theorem budgetPolytope_nonempty (b : ℕ→ℝ) (hb : ∀ j,0<j → j≤m-k+1 → 0≤b j) :
    (budgetPolytope m k b).Nonempty := by
  refine ⟨0,⟨by simp [zeroSum],?_⟩⟩
  intro B hp hB
  simpa [subsetValue] using hb B.card hp hB

theorem budgetPolytope_coordinate_bounds (b : ℕ→ℝ) (x : Fin m→ℝ) (hx : x∈budgetPolytope m k b)
    (i : Fin m) :
    -b 1≤x i ∧ x i≤((m:ℝ)-1)*b 1 := by
  have hl : ∀ j : Fin m, -b 1≤x j := by
    intro j
    have h := hx.2 {j} (by simp) (by simp)
    simp [subsetValue] at h
    linarith
  refine ⟨hl i,?_⟩
  have hs : ∑ j,x j=0 := hx.1
  rw [← Finset.sum_erase_add _ _ (Finset.mem_univ i)] at hs
  have hbound : (∑ j ∈ (Finset.univ : Finset (Fin m)).erase i, -b 1) ≤
      ∑ j ∈ (Finset.univ : Finset (Fin m)).erase i, x j :=
    Finset.sum_le_sum fun j _=>hl j
  simp only [Finset.sum_const,Finset.card_erase_of_mem (Finset.mem_univ i),Finset.card_univ,
    Fintype.card_fin,nsmul_eq_mul] at hbound
  rw [Nat.cast_sub (Nat.succ_le_of_lt (Nat.zero_lt_of_lt i.isLt))] at hbound
  norm_num at hbound
  have hs0 : ∑ j,x j=0 := hx.1
  linarith

theorem budgetPolytope_closed (b : ℕ→ℝ) :
    IsClosed (budgetPolytope m k b) := by
  have he : budgetPolytope m k b =
      {x : Fin m→ℝ | zeroSum x} ∩ ⋂ (B : Finset (Fin m)), ⋂ (_ : 0<B.card), ⋂ (_ : B.card≤m-k+1),
        {x | subsetValue B x≤b B.card} := by
    ext x
    simp [budgetPolytope]
  rw [he]
  apply IsClosed.inter
  · unfold zeroSum
    exact isClosed_eq (by fun_prop) continuous_const
  · apply isClosed_iInter
    intro B
    apply isClosed_iInter
    intro hp
    apply isClosed_iInter
    intro hb
    exact isClosed_le (by unfold subsetValue; fun_prop) continuous_const

theorem budgetPolytope_compact (b : ℕ→ℝ) :
    IsCompact (budgetPolytope m k b) := by
  apply (isCompact_univ_pi (s := fun _ : Fin m => Set.Icc (-b 1) (((m:ℝ)-1)*b 1)) (fun _=>isCompact_Icc)).of_isClosed_subset
    (budgetPolytope_closed b)
  intro x hx
  rw [Set.mem_univ_pi]
  exact fun i=>budgetPolytope_coordinate_bounds b x hx i

theorem budgetPolytope_convex (b : ℕ→ℝ) : Convex ℝ (budgetPolytope m k b) := by
  intro x hx y hy a β ha hb hab
  refine ⟨?_,?_⟩
  · have hxs : ∑ i,x i=0 := hx.1
    have hys : ∑ i,y i=0 := hy.1
    unfold zeroSum
    simp [Pi.add_apply,Pi.smul_apply,smul_eq_mul,Finset.sum_add_distrib,← Finset.mul_sum,hxs,hys]
  · intro B hB hB'
    have h1 := hx.2 B hB hB'
    have h2 := hy.2 B hB hB'
    have he : subsetValue B (a • x+β • y)=a*subsetValue B x+β*subsetValue B y := by
      unfold subsetValue
      simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul,neg_add,← mul_neg,Finset.sum_add_distrib,← Finset.mul_sum]
    rw [he]
    nlinarith [mul_le_mul_of_nonneg_left h1 ha,mul_le_mul_of_nonneg_left h2 hb,
      congrArg (fun t : ℝ => t*b B.card) hab]

theorem multiplicity_polytope_feasible (b : ℕ→ℝ) (hB : multiplicityBudget m k b)
    (hm : 0<m) (hk : 0<k) (hkm : k≤m) :
    fitsTuples (budgetPolytope m k b) k :=
  budget_polytope_feasible b ((size_multiplicity_iff b).2 hB) hm hk hkm

end
end SimplexPartition

#print axioms SimplexPartition.zeroSum
#print axioms SimplexPartition.translatedFits
#print axioms SimplexPartition.assignmentValue
#print axioms SimplexPartition.coordinateMin
#print axioms SimplexPartition.max_assignment
#print axioms SimplexPartition.assignment_le_max
#print axioms SimplexPartition.translation_iff_assignment
#print axioms SimplexPartition.fiber
#print axioms SimplexPartition.subsetValue
#print axioms SimplexPartition.assignment_fibers
#print axioms SimplexPartition.support
#print axioms SimplexPartition.support_attained
#print axioms SimplexPartition.support_upper
#print axioms SimplexPartition.fitsTuples
#print axioms SimplexPartition.allFiberTests
#print axioms SimplexPartition.tuple_partition_iff
#print axioms SimplexPartition.image_lt_of_not_surj
#print axioms SimplexPartition.split_label
#print axioms SimplexPartition.refine_surjective
#print axioms SimplexPartition.surjTests
#print axioms SimplexPartition.surj_partition_iff
#print axioms SimplexPartition.fiber_sum
#print axioms SimplexPartition.fiber_positive
#print axioms SimplexPartition.fiber_bound
#print axioms SimplexPartition.sizes_realized
#print axioms SimplexPartition.sizeBudget
#print axioms SimplexPartition.size_budget_iff
#print axioms SimplexPartition.symmetric_partition_budget
#print axioms SimplexPartition.budgetPolytope
#print axioms SimplexPartition.budget_polytope_feasible
#print axioms SimplexPartition.affineBudget
#print axioms SimplexPartition.affine_budget_sum
#print axioms SimplexPartition.affine_budget_feasible
#print axioms SimplexPartition.counts_realized
#print axioms SimplexPartition.weighted_fibers
#print axioms SimplexPartition.multiplicityBudget
#print axioms SimplexPartition.size_multiplicity_iff
#print axioms SimplexPartition.actual_multiplicity_budget
#print axioms SimplexPartition.budgetPolytope_contains
#print axioms SimplexPartition.budgetPolytope_nonempty
#print axioms SimplexPartition.budgetPolytope_coordinate_bounds
#print axioms SimplexPartition.budgetPolytope_closed
#print axioms SimplexPartition.budgetPolytope_compact
#print axioms SimplexPartition.budgetPolytope_convex
#print axioms SimplexPartition.multiplicity_polytope_feasible
