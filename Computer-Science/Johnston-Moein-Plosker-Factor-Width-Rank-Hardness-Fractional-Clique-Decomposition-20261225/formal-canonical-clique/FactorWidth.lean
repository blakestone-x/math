module
public import Mathlib.Algebra.BigOperators.Field
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Combinatorics.SimpleGraph.DegreeSum
public import Mathlib.Data.Complex.BigOperators
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Tactic

@[expose] public section
namespace FactorWidth
open Finset
open scoped BigOperators

variable {V J : Type*} [Fintype V] [Fintype J] [DecidableEq V]

noncomputable def support (x : V → ℝ) : Finset V := by
  classical exact Finset.univ.filter (fun i => x i≠0)

theorem mem_support (x : V → ℝ) (i : V) : i∈support x ↔ x i≠0 := by
  classical simp [support]

theorem support_sum (x : V → ℝ) : (∑ i∈support x, x i) = ∑ i, x i := by
  classical
  apply Finset.sum_subset (Finset.subset_univ _)
  intro i _ hi
  by_contra hh
  exact hi ((mem_support x i).mpr hh)

theorem support_sq_sum (x : V → ℝ) : (∑ i∈support x, (x i)^2) = ∑ i, (x i)^2 := by
  classical
  apply Finset.sum_subset (Finset.subset_univ _)
  intro i _ hi
  have h : x i=0 := by by_contra hh; exact hi ((mem_support x i).mpr hh)
  simp [h]

theorem pair_square_identity (S : Finset V) (x : V → ℝ) :
    (∑ i∈S, ∑ j∈S, (x i-x j)^2) =
      2*((S.card : ℝ)*(∑ i∈S, (x i)^2)-(∑ i∈S,x i)^2) := by
  classical
  calc
    (∑ i∈S, ∑ j∈S, (x i-x j)^2) =
        ∑ i∈S, ∑ j∈S, ((x i)^2+(x j)^2-2*x i*x j) := by
      apply Finset.sum_congr rfl
      intro i _
      apply Finset.sum_congr rfl
      intro j _; ring
    _ = _ := by
      simp only [Finset.sum_sub_distrib,Finset.sum_add_distrib,Finset.sum_const,nsmul_eq_mul,
        ← Finset.mul_sum,← Finset.sum_mul]
      ring

theorem sparse_trace_inequality (k : ℕ) (x : V → ℝ) (hk : (support x).card≤k) :
    (∑ i,x i)^2 ≤ (k:ℝ)*∑ i,(x i)^2 := by
  have hp : 0≤ ∑ i∈support x, ∑ j∈support x, (x i-x j)^2 :=
    Finset.sum_nonneg (fun i _ => Finset.sum_nonneg (fun j _ => sq_nonneg _))
  rw [pair_square_identity,support_sum,support_sq_sum] at hp
  have hkc : ((support x).card:ℝ) ≤ k := by exact_mod_cast hk
  have hn : 0≤∑ i,(x i)^2 := Finset.sum_nonneg (fun i _=>sq_nonneg _)
  have h := mul_le_mul_of_nonneg_right hkc hn
  linarith

/-- Sharp equality condition, including signed real factors. A nonzero
sparse row saturating the trace bound has exactly k identical nonzero entries. -/
theorem sparse_trace_equality (k : ℕ) (x : V → ℝ) (hk : (support x).card≤k)
    (he : (∑ i,x i)^2 = (k:ℝ)*∑ i,(x i)^2) (hn : ∃ i, x i≠0) :
    (support x).card=k ∧ ∃ a : ℝ, a≠0 ∧ ∀ i, x i=if i∈support x then a else 0 := by
  classical
  obtain ⟨i₀,hi₀⟩ := hn
  have hS : i₀∈support x := (mem_support x i₀).mpr hi₀
  have hpos : 0<∑ i,(x i)^2 :=
    (sq_pos_of_ne_zero hi₀).trans_le
      (Finset.single_le_sum (f := fun i => (x i)^2) (fun i _=>sq_nonneg _) (Finset.mem_univ i₀))
  have hp : 0≤ ∑ i∈support x, ∑ j∈support x, (x i-x j)^2 :=
    Finset.sum_nonneg (fun i _ => Finset.sum_nonneg (fun j _ => sq_nonneg _))
  rw [pair_square_identity,support_sum,support_sq_sum,he] at hp
  have hcard : (support x).card=k := by
    have hkc : ((support x).card:ℝ) ≤ k := by exact_mod_cast hk
    by_contra hh
    have hlt : ((support x).card:ℝ)<k := by exact_mod_cast (lt_of_le_of_ne hk hh)
    have h := mul_lt_mul_of_pos_right hlt hpos
    linarith
  have hzero : (∑ i∈support x, ∑ j∈support x, (x i-x j)^2)=0 := by
    rw [pair_square_identity,support_sum,support_sq_sum,hcard,he]
    ring
  refine ⟨hcard,x i₀,hi₀,?_⟩
  intro i
  by_cases hi : i∈support x
  · rw [if_pos hi]
    have h1 : (x i-x i₀)^2 ≤ ∑ j∈support x, (x i-x j)^2 :=
      Finset.single_le_sum (f := fun j => (x i-x j)^2) (fun j _=>sq_nonneg _) hS
    have h2 : (∑ j∈support x, (x i-x j)^2) ≤
        ∑ l∈support x, ∑ j∈support x, (x l-x j)^2 :=
      Finset.single_le_sum (f := fun l => ∑ j∈support x, (x l-x j)^2) (fun l _=>Finset.sum_nonneg (fun j _=>sq_nonneg _)) hi
    rw [hzero] at h2
    nlinarith [sq_nonneg (x i-x i₀)]
  · rw [if_neg hi]
    by_contra hh
    exact hi ((mem_support x i).mpr hh)

variable (G : SimpleGraph V) [DecidableRel G.Adj]

def edgeValue (i j : V) : ℝ := if G.Adj i j then 1 else 0

def degreeR (i : V) : ℝ := ∑ j, edgeValue G i j

noncomputable def canonical (k : ℕ) (i j : V) : ℝ :=
  (if i=j then degreeR G i/((k:ℝ)-1) else 0)+edgeValue G i j

def gram (F : J → V → ℝ) (i j : V) : ℝ := ∑ a, F a i*F a j

theorem canonical_diag (k : ℕ) (i : V) :
    canonical G k i i = degreeR G i/((k:ℝ)-1) := by simp [canonical,edgeValue]

theorem canonical_offdiag (k : ℕ) (i j : V) (h : i≠j) :
    canonical G k i j = edgeValue G i j := by simp [canonical,h]

theorem canonical_saturation (k : ℕ) (hk : 2≤k) :
    (∑ i,∑ j,canonical G k i j) = (k:ℝ)*∑ i,canonical G k i i := by
  have hkr : (1:ℝ)<k := by exact_mod_cast (show 1<k by omega)
  have hd : (k:ℝ)-1≠0 := by linarith
  calc
    (∑ i,∑ j,canonical G k i j) =
        ∑ i, (degreeR G i/((k:ℝ)-1)+degreeR G i) := by
      apply Finset.sum_congr rfl
      intro i _
      simp [canonical,Finset.sum_add_distrib,degreeR]
    _ = (k:ℝ)*∑ i,canonical G k i i := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i _
      rw [canonical_diag]
      field_simp
      ring

theorem gram_trace (F : J → V → ℝ) :
    (∑ i, gram F i i) = ∑ a, ∑ i,(F a i)^2 := by
  simp only [gram,pow_two]
  exact Finset.sum_comm

theorem gram_total (F : J → V → ℝ) :
    (∑ i,∑ j, gram F i j) = ∑ a,(∑ i,F a i)^2 := by
  calc
    (∑ i,∑ j, gram F i j) = ∑ i,∑ a,∑ j,F a i*F a j := by
      apply Finset.sum_congr rfl
      intro i _
      exact Finset.sum_comm
    _ = ∑ a,∑ i,∑ j,F a i*F a j := Finset.sum_comm
    _ = _ := by
      apply Finset.sum_congr rfl
      intro a _
      simp [← Finset.mul_sum, ← Finset.sum_mul, pow_two]

theorem all_rows_saturate (k : ℕ) (hk : 2≤k) (F : J → V → ℝ)
    (hwidth : ∀ a, (support (F a)).card≤k) (hF : ∀ i j, gram F i j=canonical G k i j) :
    ∀ a, (∑ i,F a i)^2 = (k:ℝ)*∑ i,(F a i)^2 := by
  have hh := canonical_saturation G k hk
  simp_rw [← hF] at hh
  rw [gram_total,gram_trace] at hh
  have hz : (∑ a, ((k:ℝ)*(∑ i,(F a i)^2)-(∑ i,F a i)^2))=0 := by
    rw [Finset.sum_sub_distrib,← Finset.mul_sum,hh]
    ring
  intro a
  have h := sparse_trace_inequality k (F a) (hwidth a)
  have hle : ((k:ℝ)*(∑ i,(F a i)^2))-(∑ i,F a i)^2≤
      ∑ a, ((k:ℝ)*(∑ i,(F a i)^2)-(∑ i,F a i)^2) :=
    Finset.single_le_sum (fun j _ => sub_nonneg.mpr (sparse_trace_inequality k (F j) (hwidth j))) (Finset.mem_univ a)
  rw [hz] at hle
  linarith

def weightMatrix (C : J → Finset V) (w : J → ℝ) (i j : V) : ℝ :=
  ∑ a, if i∈C a ∧ j∈C a then w a else 0

/-- Indexed fractional clique decomposition; zero rows are allowed, so
this captures at most |J| positive terms without requiring nonempty padding cliques. -/
def Fractional (k : ℕ) (C : J → Finset V) (w : J → ℝ) : Prop :=
  (∀ a, 0≤w a) ∧
  (∀ a, 0<w a → (C a).card=k ∧ ∀ i∈C a, ∀ j∈C a, i≠j → G.Adj i j) ∧
  (∀ i j, i≠j → weightMatrix C w i j=edgeValue G i j)

/-- Exact signed-real Gram extraction into cliques. No prior assumption
that Gram columns are nonnegative or have clique supports. -/
theorem gram_to_fractional (k : ℕ) (hk : 2≤k) (F : J → V → ℝ)
    (hwidth : ∀ a, (support (F a)).card≤k) (hF : ∀ i j, gram F i j=canonical G k i j) :
    ∃ C : J → Finset V, ∃ w : J → ℝ, Fractional G k C w ∧
      (∀ i j, gram F i j=weightMatrix C w i j) := by
  classical
  let C : J → Finset V := fun a => support (F a)
  have hr (a : J) : ∃ t : ℝ, (t≠0 → (C a).card=k) ∧
      ∀ i,F a i=if i∈C a then t else 0 := by
    by_cases hn : ∃ i,F a i≠0
    · obtain ⟨hcard,t,_,ht⟩ := sparse_trace_equality k (F a) (hwidth a)
        (all_rows_saturate G k hk F hwidth hF a) hn
      exact ⟨t,fun _=>hcard,ht⟩
    · exact ⟨0,by simp,fun i=>by simp; by_contra hh; exact hn ⟨i,hh⟩⟩
  choose t ht hrepr using hr
  let w : J→ℝ := fun a => (t a)^2
  have hwm (i j : V) : gram F i j=weightMatrix C w i j := by
    unfold gram weightMatrix
    apply Finset.sum_congr rfl
    intro a _
    rw [hrepr a i,hrepr a j]
    by_cases hi : i∈C a <;> by_cases hj : j∈C a <;> simp [hi,hj,w,pow_two]
  refine ⟨C,w,⟨fun a=>sq_nonneg _,?_,?_⟩,hwm⟩
  · intro a ha
    refine ⟨ht a (by intro hh; simp [w,hh] at ha),?_⟩
    intro i hi j hj hij
    by_contra hne
    have hz : weightMatrix C w i j=0 := by
      rw [← hwm,hF,canonical_offdiag G k i j hij]
      simp [edgeValue,hne]
    have hle : w a≤weightMatrix C w i j := by
      have h := Finset.single_le_sum (f := fun b => if i∈C b ∧ j∈C b then w b else 0)
        (fun b _ => ite_nonneg (sq_nonneg _) le_rfl) (Finset.mem_univ a)
      simpa [weightMatrix,hi,hj] using h
    linarith
  · intro i j hij
    rw [← hwm,hF,canonical_offdiag G k i j hij]

theorem sum_mem_const (S : Finset V) (w : ℝ) :
    (∑ i, if i∈S then w else 0) = (S.card:ℝ)*w := by
  classical
  rw [← Finset.sum_filter]
  simp

theorem fractional_row_sum (k : ℕ) (C : J → Finset V) (w : J → ℝ)
    (h : Fractional G k C w) (i : V) :
    (∑ j,weightMatrix C w i j) = (k:ℝ)*weightMatrix C w i i := by
  classical
  unfold weightMatrix
  rw [Finset.sum_comm, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro a _
  by_cases hw : w a=0
  · simp [hw]
  · have hp : 0<w a := lt_of_le_of_ne (h.1 a) (Ne.symm hw)
    have hc := (h.2.1 a hp).1
    by_cases hi : i∈C a
    · simp only [hi,true_and,if_true]
      rw [sum_mem_const, hc]
    · simp [hi]

theorem fractional_diag_sum (k : ℕ) (C : J → Finset V) (w : J → ℝ)
    (h : Fractional G k C w) :
    (∑ i,weightMatrix C w i i) = (k:ℝ)*∑ a,w a := by
  classical
  unfold weightMatrix
  rw [Finset.sum_comm, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro a _
  by_cases hw : w a=0
  · simp [hw]
  · have hp : 0<w a := lt_of_le_of_ne (h.1 a) (Ne.symm hw)
    have hc := (h.2.1 a hp).1
    simp only [and_self]
    rw [sum_mem_const,hc]

theorem fractional_diag_degree (k : ℕ) (C : J → Finset V) (w : J → ℝ)
    (h : Fractional G k C w) (i : V) :
    ((k:ℝ)-1)*weightMatrix C w i i=degreeR G i := by
  classical
  have hr := fractional_row_sum G k C w h i
  have hs : (∑ j∈Finset.univ.erase i,weightMatrix C w i j)=
      ∑ j∈Finset.univ.erase i,edgeValue G i j := by
    apply Finset.sum_congr rfl
    intro j hj
    exact h.2.2 i j ((Finset.ne_of_mem_erase hj).symm)
  have hm : (∑ j,weightMatrix C w i j)=
      (∑ j∈Finset.univ.erase i,weightMatrix C w i j)+weightMatrix C w i i :=
    (Finset.sum_erase_add _ _ (Finset.mem_univ i)).symm
  have hd : degreeR G i = ∑ j∈Finset.univ.erase i,edgeValue G i j := by
    unfold degreeR
    have hh := Finset.sum_erase_add Finset.univ (edgeValue G i) (Finset.mem_univ i)
    have hloop : edgeValue G i i=0 := by simp [edgeValue]
    rw [hloop,add_zero] at hh
    exact hh.symm
  rw [hm,hs,← hd] at hr
  linarith

theorem fractional_weightMatrix_canonical (k : ℕ) (hk : 2≤k)
    (C : J → Finset V) (w : J → ℝ) (h : Fractional G k C w) :
    ∀ i j,weightMatrix C w i j=canonical G k i j := by
  intro i j
  by_cases hij : i=j
  · subst j
    rw [canonical_diag]
    have hk' : (1:ℝ)<k := by exact_mod_cast (show 1<k by omega)
    have hd : (k:ℝ)-1≠0 := by linarith
    apply (eq_div_iff hd).mpr
    rw [mul_comm]
    exact fractional_diag_degree G k C w h i
  · rw [canonical_offdiag G k i j hij]
    exact h.2.2 i j hij

/-- Construct a real sparse Gram decomposition from any indexed fractional
clique edge decomposition. The diagonal is proved from the edge equations. -/
theorem fractional_to_gram (k : ℕ) (hk : 2≤k) (C : J → Finset V) (w : J → ℝ)
    (h : Fractional G k C w) :
    ∃ F : J → V → ℝ, (∀ a,(support (F a)).card≤k) ∧
      ∀ i j, gram F i j=canonical G k i j := by
  classical
  let F : J → V → ℝ := fun a i => if i∈C a then Real.sqrt (w a) else 0
  refine ⟨F,?_,?_⟩
  · intro a
    by_cases hw : w a=0
    · have hs : support (F a)=∅ := by
        ext i
        simp [mem_support,F,hw]
      rw [hs]; simp
    · have hp : 0<w a := lt_of_le_of_ne (h.1 a) (Ne.symm hw)
      rw [← (h.2.1 a hp).1]
      apply Finset.card_le_card
      intro i hi
      by_contra hn
      have hh := (mem_support (F a) i).mp hi
      exact hh (by simp [F,hn])
  · intro i j
    rw [← fractional_weightMatrix_canonical G k hk C w h]
    unfold gram weightMatrix
    apply Finset.sum_congr rfl
    intro a _
    by_cases hi : i∈C a <;> by_cases hj : j∈C a <;>
      simp [F,hi,hj,Real.mul_self_sqrt (h.1 a)]

/-- The canonical real factor-width rank problem exactly equals indexed
fractional clique decomposition, with the same finite column index. -/
theorem canonical_factor_iff_fractional (k : ℕ) (hk : 2≤k) :
    (∃ F : J → V → ℝ, (∀ a,(support (F a)).card≤k) ∧
      ∀ i j, gram F i j=canonical G k i j) ↔
      ∃ C : J → Finset V, ∃ w : J → ℝ, Fractional G k C w := by
  constructor
  · rintro ⟨F,hwidth,hF⟩
    obtain ⟨C,w,h,_⟩ := gram_to_fractional G k hk F hwidth hF
    exact ⟨C,w,h⟩
  · rintro ⟨C,w,h⟩
    exact fractional_to_gram G k hk C w h

theorem fractional_total_weight (k : ℕ) (C : J → Finset V) (w : J → ℝ)
    (h : Fractional G k C w) :
    (∑ i,degreeR G i)=(k:ℝ)*((k:ℝ)-1)*∑ a,w a := by
  calc
    (∑ i,degreeR G i) = ∑ i, ((k:ℝ)-1)*weightMatrix C w i i := by
      apply Finset.sum_congr rfl
      intro i _
      exact (fractional_diag_degree G k C w h i).symm
    _ = _ := by
      rw [← Finset.mul_sum, fractional_diag_sum G k C w h]
      ring

theorem fractional_weight_le_one (k : ℕ) (hk : 2≤k)
    (C : J → Finset V) (w : J → ℝ) (h : Fractional G k C w) (a : J) :
    w a≤1 := by
  classical
  by_cases hw : w a=0
  · simp [hw]
  have hp : 0<w a := lt_of_le_of_ne (h.1 a) (Ne.symm hw)
  have hc := (h.2.1 a hp).1
  have hne : (C a).Nonempty := Finset.card_pos.mp (by rw [hc]; omega)
  obtain ⟨i,hi⟩ := hne
  have hcard : ({i}:Finset V).card<(C a).card := by rw [hc]; simp; omega
  obtain ⟨j,hj,hji⟩ := Finset.exists_mem_notMem_of_card_lt_card hcard
  have hij : i≠j := by intro hh; apply hji; simp [hh]
  have hadj := (h.2.1 a hp).2 i hi j hj hij
  have hone : weightMatrix C w i j=1 := by rw [h.2.2 i j hij]; simp [edgeValue,hadj]
  have hh := Finset.single_le_sum (f := fun b => if i∈C b ∧ j∈C b then w b else 0)
    (fun b _ => ite_nonneg (h.1 b) le_rfl) (Finset.mem_univ a)
  have h' : w a≤weightMatrix C w i j := by simpa [weightMatrix,hi,hj] using hh
  rwa [hone] at h'

/-- Each graph edge belongs to exactly one size-k clique of the list. -/
def EdgePartition (k : ℕ) (C : J → Finset V) : Prop :=
  (∀ a,(C a).card=k ∧ ∀ i∈C a, ∀ j∈C a, i≠j → G.Adj i j) ∧
  ∀ i j, G.Adj i j → ∃! a, i∈C a ∧ j∈C a

theorem edgePartition_to_fractional (k : ℕ) (C : J → Finset V) (h : EdgePartition G k C) :
    Fractional G k C (fun _=>1) := by
  classical
  refine ⟨fun _=>by norm_num,fun a _=>h.1 a,?_⟩
  intro i j hij
  unfold weightMatrix edgeValue
  by_cases hadj : G.Adj i j
  · obtain ⟨a,ha,huniq⟩ := h.2 i j hadj
    rw [Finset.sum_eq_single a]
    · simp [ha,hadj]
    · intro b _ hba
      have hn : ¬(i∈C b ∧ j∈C b) := fun hb => hba (huniq b hb)
      simp [hn]
    · simp
  · rw [if_neg hadj]
    apply Finset.sum_eq_zero
    intro a _
    have hn : ¬(i∈C a ∧ j∈C a) := fun hh => hadj ((h.1 a).2 i hh.1 j hh.2 hij)
    simp [hn]

theorem fractional_ones_partition (k : ℕ) (C : J → Finset V) (w : J → ℝ)
    (h : Fractional G k C w) (hw : ∀ a,w a=1) :
    EdgePartition G k C := by
  classical
  refine ⟨fun a=>h.2.1 a (by rw [hw]; norm_num),?_⟩
  intro i j hij
  have hne : i≠j := G.ne_of_adj hij
  have hh := h.2.2 i j hne
  rw [show edgeValue G i j=1 by simp [edgeValue,hij]] at hh
  unfold weightMatrix at hh
  simp_rw [hw] at hh
  rw [← Finset.sum_filter] at hh
  let S : Finset J := Finset.univ.filter (fun a=>i∈C a ∧ j∈C a)
  have hc : S.card=1 := by
    change (∑ a∈S,(1:ℝ))=1 at hh
    simp at hh
    exact_mod_cast hh
  obtain ⟨a,ha⟩ := Finset.card_eq_one.mp hc
  refine ⟨a,?_,?_⟩
  · have hmem : a∈S := by rw [ha]; simp
    exact (Finset.mem_filter.mp hmem).2
  · intro b hb
    have hmem : b∈S := Finset.mem_filter.mpr ⟨Finset.mem_univ b,hb⟩
    rwa [ha,Finset.mem_singleton] at hmem

/-- Count ordered edges, equal to 2|E(G)| for a finite simple graph.
At the canonical saturation threshold all weights in the indexed
decomposition must be one. -/
theorem fractional_saturation_ones (k : ℕ) (hk : 2≤k)
    (C : J→Finset V) (w : J→ℝ) (h : Fractional G k C w)
    (hs : (∑ i,degreeR G i)= (k:ℝ)*((k:ℝ)-1)*Fintype.card J) :
    ∀ a,w a=1 := by
  have ht := fractional_total_weight G k C w h
  rw [hs] at ht
  have hk' : (2:ℝ)≤k := by exact_mod_cast hk
  have hp : 0<(k:ℝ)*((k:ℝ)-1) := mul_pos (by linarith) (by linarith)
  have hsum : (∑ a,w a)=Fintype.card J := by
    exact (mul_left_cancel₀ (ne_of_gt hp) ht).symm
  have hz : (∑ a,(1-w a))=0 := by
    rw [Finset.sum_sub_distrib,hsum]
    simp
  intro a
  have ha := fractional_weight_le_one G k hk C w h a
  have hh : 1-w a ≤ ∑ b, (1-w b) :=
    Finset.single_le_sum (fun b _=>sub_nonneg.mpr (fractional_weight_le_one G k hk C w h b))
      (Finset.mem_univ a)
  rw [hz] at hh
  linarith

/-- Sharp rank lower bound in ordered-edge form (equivalent to |E|/binom k 2). -/
theorem canonical_rank_lower (k : ℕ) (hk : 2≤k) (F : J→V→ℝ)
    (hwidth : ∀ a,(support (F a)).card≤k) (hF : ∀ i j,gram F i j=canonical G k i j) :
    (∑ i,degreeR G i)≤(k:ℝ)*((k:ℝ)-1)*Fintype.card J := by
  obtain ⟨C,w,h,_⟩ := gram_to_fractional G k hk F hwidth hF
  rw [fractional_total_weight G k C w h]
  have hk' : (2:ℝ)≤k := by exact_mod_cast hk
  apply mul_le_mul_of_nonneg_left _ (mul_nonneg (by linarith) (by linarith))
  calc
    (∑ a,w a)≤∑ _ : J,(1:ℝ) := Finset.sum_le_sum (fun a _=>fractional_weight_le_one G k hk C w h a)
    _ = _ := by simp

/-- Exact saturation iff genuine edge partition, with no cancellation,
sign restriction, or clique-support assumption on incoming real factors. -/
theorem canonical_saturation_iff_edge_partition (k : ℕ) (hk : 2≤k)
    (hs : (∑ i,degreeR G i)=(k:ℝ)*((k:ℝ)-1)*Fintype.card J) :
    (∃ F : J→V→ℝ, (∀ a,(support (F a)).card≤k) ∧
      ∀ i j,gram F i j=canonical G k i j) ↔
      ∃ C : J→Finset V, EdgePartition G k C := by
  constructor
  · rintro ⟨F,hwidth,hF⟩
    obtain ⟨C,w,h,_⟩ := gram_to_fractional G k hk F hwidth hF
    exact ⟨C,fractional_ones_partition G k C w h (fractional_saturation_ones G k hk C w h hs)⟩
  · rintro ⟨C,h⟩
    exact fractional_to_gram G k hk C (fun _=>1) (edgePartition_to_fractional G k C h)

/-- Degree and actual Mathlib edge count agree with the ordered-edge
formulation used in the saturation theorem. -/
theorem degreeR_eq_degree (i : V) : degreeR G i = (G.degree i:ℝ) := by
  classical
  unfold degreeR edgeValue
  rw [← Finset.sum_filter]
  simp [← SimpleGraph.card_neighborFinset_eq_degree, SimpleGraph.neighborFinset]

theorem total_degree_eq_twice_edges :
    (∑ i,degreeR G i)=2*(G.edgeFinset.card:ℝ) := by
  simp_rw [degreeR_eq_degree]
  exact_mod_cast G.sum_degrees_eq_twice_card_edges

noncomputable def complexSupport (x : V→ℂ) : Finset V := by
  classical exact Finset.univ.filter (fun i=>x i≠0)

theorem mem_complexSupport (x : V→ℂ) (i : V) : i∈complexSupport x ↔ x i≠0 := by
  classical simp [complexSupport]

noncomputable def complexGram (F : J→V→ℂ) (i j : V) : ℂ :=
  ∑ a,F a i * star (F a j)

theorem real_part_gram (F : J→V→ℂ) (i j : V) :
    (complexGram F i j).re =
      (∑ a, (F a i).re*(F a j).re) + (∑ a,(F a i).im*(F a j).im) := by
  simp [complexGram,Complex.re_sum,Complex.mul_re,Finset.sum_add_distrib,sub_eq_add_neg]

/-- Same-width real replacement of any complex sparse Gram decomposition
of the real canonical matrix. Each nonzero complex column has a constant
complex coefficient on a size-k support. -/
theorem complex_factor_to_real (k : ℕ) (hk : 2≤k) (F : J→V→ℂ)
    (hwidth : ∀ a,(complexSupport (F a)).card≤k)
    (hF : ∀ i j,complexGram F i j=(canonical G k i j:ℂ)) :
    ∃ H : J→V→ℝ, (∀ a,(support (H a)).card≤k) ∧
      ∀ i j,gram H i j=canonical G k i j := by
  classical
  let P : J ⊕ J → V → ℝ :=
    Sum.elim (fun a i=>(F a i).re) (fun a i=>(F a i).im)
  have hsubR (a : J) : support (fun i=>(F a i).re) ⊆ complexSupport (F a) := by
    intro i hi
    rw [mem_support] at hi
    rw [mem_complexSupport]
    intro hh; exact hi (by rw [hh]; simp)
  have hsubI (a : J) : support (fun i=>(F a i).im) ⊆ complexSupport (F a) := by
    intro i hi
    rw [mem_support] at hi
    rw [mem_complexSupport]
    intro hh; exact hi (by rw [hh]; simp)
  have hPwidth (a : J⊕J) : (support (P a)).card≤k := by
    cases a with
    | inl a => exact (Finset.card_le_card (hsubR a)).trans (hwidth a)
    | inr a => exact (Finset.card_le_card (hsubI a)).trans (hwidth a)
  have hP (i j : V) : gram P i j=canonical G k i j := by
    have hh := congr_arg Complex.re (hF i j)
    rw [real_part_gram] at hh
    simpa [gram,P,Fintype.sum_sum_type] using hh
  have hs (a : J⊕J) := all_rows_saturate G k hk P hPwidth hP a
  have hrepr (a : J) (x : V→ℝ) (hx : (support x)⊆complexSupport (F a))
      (hxs : (∑ i,x i)^2=(k:ℝ)*∑ i,(x i)^2) :
      ∃ t : ℝ, ∀ i, x i=if i∈complexSupport (F a) then t else 0 := by
    by_cases hn : ∃ i,x i≠0
    · obtain ⟨hcard,t,_,ht⟩ := sparse_trace_equality k x
        ((Finset.card_le_card hx).trans (hwidth a)) hxs hn
      have heq : support x=complexSupport (F a) :=
        Finset.eq_of_subset_of_card_le hx (hcard ▸ hwidth a)
      exact ⟨t,by simpa only [heq] using ht⟩
    · exact ⟨0,fun i=>by simp; by_contra hh; exact hn ⟨i,hh⟩⟩
  have hR (a : J) : ∃ t : ℝ, ∀ i,(F a i).re=if i∈complexSupport (F a) then t else 0 :=
    hrepr a _ (hsubR a) (hs (Sum.inl a))
  have hI (a : J) : ∃ t : ℝ, ∀ i,(F a i).im=if i∈complexSupport (F a) then t else 0 :=
    hrepr a _ (hsubI a) (hs (Sum.inr a))
  choose r hr using hR
  choose s hsi using hI
  let H : J→V→ℝ := fun a i=>if i∈complexSupport (F a) then Real.sqrt ((r a)^2+(s a)^2) else 0
  refine ⟨H,?_,?_⟩
  · intro a
    apply le_trans (Finset.card_le_card ?_) (hwidth a)
    intro i hi
    rw [mem_support] at hi
    by_contra hh
    exact hi (by simp [H,hh])
  · intro i j
    rw [← hP i j]
    unfold gram
    rw [Fintype.sum_sum_type,← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro a _
    change H a i * H a j = (F a i).re*(F a j).re+(F a i).im*(F a j).im
    rw [hr a i,hr a j,hsi a i,hsi a j]
    by_cases hi : i∈complexSupport (F a) <;> by_cases hj : j∈complexSupport (F a) <;>
      simp [H,hi,hj,Real.mul_self_sqrt (add_nonneg (sq_nonneg (r a)) (sq_nonneg (s a)))] <;> ring

theorem real_factor_to_complex (k : ℕ) (F : J→V→ℝ)
    (hwidth : ∀ a,(support (F a)).card≤k)
    (hF : ∀ i j,gram F i j=canonical G k i j) :
    ∃ H : J→V→ℂ, (∀ a,(complexSupport (H a)).card≤k) ∧
      ∀ i j,complexGram H i j=(canonical G k i j:ℂ) := by
  let H : J→V→ℂ := fun a i=>(F a i:ℂ)
  refine ⟨H,?_,?_⟩
  · intro a
    have heq : complexSupport (H a)=support (F a) := by
      ext i
      simp [H,mem_complexSupport,mem_support]
    rw [heq]
    exact hwidth a
  · intro i j
    rw [← hF i j]
    simp [complexGram,H,gram,Complex.ofReal_sum,Complex.ofReal_mul]

/-- Same exact canonical factor-width ranks over real and complex fields:
for each finite width index J, feasibility is equivalent. -/
theorem canonical_complex_iff_real (k : ℕ) (hk : 2≤k) :
    (∃ F : J→V→ℂ, (∀ a,(complexSupport (F a)).card≤k) ∧
      ∀ i j,complexGram F i j=(canonical G k i j:ℂ)) ↔
    (∃ F : J→V→ℝ, (∀ a,(support (F a)).card≤k) ∧
      ∀ i j,gram F i j=canonical G k i j) := by
  constructor
  · rintro ⟨F,hw,hF⟩; exact complex_factor_to_real G k hk F hw hF
  · rintro ⟨F,hw,hF⟩; exact real_factor_to_complex G k F hw hF

/-- Distinct positive supports: the literal fractional decomposition
used to define σ_k(G) in the source. -/
def DistinctFractional (k : ℕ) (S : Finset (Finset V)) (w : Finset V→ℝ) : Prop :=
  (∀ D∈S, 0<w D ∧ D.card=k ∧ ∀ i∈D, ∀ j∈D, i≠j→G.Adj i j) ∧
  ∀ i j, i≠j → (∑ D∈S,if i∈D ∧ j∈D then w D else 0)=edgeValue G i j

/-- Merge duplicate supports and discard zero columns without increasing
the number of positive fractional supports. -/
theorem indexed_to_distinct (k : ℕ) (C : J→Finset V) (w : J→ℝ)
    (h : Fractional G k C w) :
    ∃ S : Finset (Finset V), ∃ W : Finset V→ℝ,
      S.card≤Fintype.card J ∧ DistinctFractional G k S W := by
  classical
  let P : Finset J := Finset.univ.filter (fun a=>0<w a)
  let S : Finset (Finset V) := P.image C
  let W : Finset V→ℝ := fun D=>∑ a∈P.filter (fun a=>C a=D),w a
  refine ⟨S,W,Finset.card_image_le.trans (Finset.card_le_univ P),?_,?_⟩
  · intro D hD
    obtain ⟨a,ha,rfl⟩ := Finset.mem_image.mp hD
    have hpos : 0<w a := (Finset.mem_filter.mp ha).2
    have hm : a∈P.filter (fun b=>C b=C a) := Finset.mem_filter.mpr ⟨ha,rfl⟩
    have hW : 0<W (C a) :=
      hpos.trans_le (Finset.single_le_sum (fun b _=>h.1 b) hm)
    exact ⟨hW,(h.2.1 a hpos).1,(h.2.1 a hpos).2⟩
  · intro i j hij
    calc
      (∑ D∈S, if i∈D ∧ j∈D then W D else 0) =
          ∑ D∈S, ∑ a∈P.filter (fun a=>C a=D), (if i∈C a ∧ j∈C a then w a else 0) := by
        apply Finset.sum_congr rfl
        intro D _
        by_cases hd : i∈D ∧ j∈D
        · rw [if_pos hd]
          unfold W
          apply Finset.sum_congr rfl
          intro a ha
          have he := (Finset.mem_filter.mp ha).2
          simp [he,hd]
        · rw [if_neg hd]
          symm
          apply Finset.sum_eq_zero
          intro a ha
          have he := (Finset.mem_filter.mp ha).2
          simp [he,hd]
      _ = ∑ a∈P, if i∈C a ∧ j∈C a then w a else 0 :=
        Finset.sum_fiberwise_of_maps_to (fun a ha=>Finset.mem_image_of_mem C ha) _
      _ = weightMatrix C w i j := by
        unfold weightMatrix
        apply Finset.sum_subset (Finset.subset_univ P)
        intro a _ ha
        have hz : w a=0 := by
          apply le_antisymm _ (h.1 a)
          by_contra hh
          exact ha (Finset.mem_filter.mpr ⟨Finset.mem_univ a,lt_of_not_ge hh⟩)
        simp [hz]
      _ = edgeValue G i j := h.2.2 i j hij

/-- Distinct fractional weights yield an actual Gram with one indexed
column per distinct positive support. -/
theorem distinct_to_gram (k : ℕ) (hk : 2≤k) (S : Finset (Finset V))
    (w : Finset V→ℝ) (h : DistinctFractional G k S w) :
    ∃ F : S→V→ℝ, (∀ a,(support (F a)).card≤k) ∧
      ∀ i j,gram F i j=canonical G k i j := by
  classical
  let C : S→Finset V := fun a=>a
  let W : S→ℝ := fun a=>w a
  have hh : Fractional G k C W := by
    refine ⟨fun a=>(h.1 a a.2).1.le,fun a _=>⟨(h.1 a a.2).2.1,(h.1 a a.2).2.2⟩,?_⟩
    intro i j hij
    unfold weightMatrix
    change (∑ a:S,if i∈(a:Finset V) ∧ j∈(a:Finset V) then w a else 0)=_
    exact (Finset.sum_coe_sort S (fun D=>if i∈D ∧ j∈D then w D else 0)).trans (h.2 i j hij)
  exact fractional_to_gram G k hk C W hh

theorem gram_to_distinct (k : ℕ) (hk : 2≤k) (F : J→V→ℝ)
    (hwidth : ∀ a,(support (F a)).card≤k) (hF : ∀ i j,gram F i j=canonical G k i j) :
    ∃ S : Finset (Finset V), ∃ w : Finset V→ℝ,
      S.card≤Fintype.card J ∧ DistinctFractional G k S w := by
  obtain ⟨C,w,h,_⟩ := gram_to_fractional G k hk F hwidth hF
  exact indexed_to_distinct G k C w h

/-- A nonzero graph cannot have a canonical decomposition at smaller
support size than k, regardless of number of factors. -/
theorem canonical_no_smaller_width (k l : ℕ) (hk : 2≤k) (hl : l<k)
    (hedge : ∃ i j,G.Adj i j) :
    ¬ ∃ F : J→V→ℝ, (∀ a,(support (F a)).card≤l) ∧
      ∀ i j,gram F i j=canonical G k i j := by
  rintro ⟨F,hw,hF⟩
  have hwidth (a : J) : (support (F a)).card≤k := (hw a).trans hl.le
  have hs := all_rows_saturate G k hk F hwidth hF
  have hz (a : J) (i : V) : F a i=0 := by
    by_contra hh
    obtain ⟨hcard,_⟩ := sparse_trace_equality k (F a) (hwidth a) (hs a) ⟨i,hh⟩
    have h := hw a
    omega
  obtain ⟨i,j,hij⟩ := hedge
  have hh := hF i j
  rw [canonical_offdiag G k i j (G.ne_of_adj hij)] at hh
  simp [edgeValue,hij,gram,hz] at hh

#print axioms sparse_trace_equality
#print axioms canonical_saturation
#print axioms all_rows_saturate
#print axioms gram_to_fractional
#print axioms fractional_to_gram
#print axioms canonical_factor_iff_fractional
#print axioms fractional_total_weight
#print axioms fractional_weight_le_one
#print axioms canonical_rank_lower
#print axioms canonical_saturation_iff_edge_partition
#print axioms total_degree_eq_twice_edges
#print axioms complex_factor_to_real
#print axioms canonical_complex_iff_real
#print axioms gram_to_distinct
#print axioms distinct_to_gram
#print axioms canonical_no_smaller_width
end FactorWidth
