import Mathlib.Tactic
import Mathlib.LinearAlgebra.Basis.Basic
namespace TreeSupportFormal
open Finset Matrix
variable {V : Type*} [Fintype V] [DecidableEq V] {F : Type*} [Field F]

theorem nonzero_update (A : Matrix V V F) (j : V) (S : Set (V → F))
    (h : A.det ≠ 0) (hs : (fun i => A i j) ∈ Submodule.span F S) :
    ∃ w ∈ S, (A.updateCol j w).det ≠ 0 := by
  by_contra hn
  push Not at hn
  have hz : (A.updateCol j (fun i => A i j)).det = 0 := by
    apply Submodule.span_induction (p := fun w _ => (A.updateCol j w).det = 0) _ _ _ _ hs
    · exact hn
    · have hz := Matrix.det_updateCol_smul A j (0:F) (fun i => A i j)
      simpa using hz
    · intro x y hx hy hzx hzy
      rw [Matrix.det_updateCol_add,hzx,hzy,add_zero]
    · intro a x hx hzx
      rw [Matrix.det_updateCol_smul,hzx,mul_zero]
  have he : A.updateCol j (fun i => A i j) = A := by
    ext x y
    by_cases hy : y=j <;> simp [hy]
  exact h (he ▸ hz)

theorem simultaneous_replacement (A : Matrix V V F) (S : V → Set (V → F))
    (J : Finset V) (hA : A.det ≠ 0)
    (hS : ∀ j ∈ J, (fun i => A i j) ∈ Submodule.span F (S j)) :
    ∃ B : Matrix V V F, B.det ≠ 0 ∧ (∀ j ∈ J, (fun i => B i j) ∈ S j) ∧
      (∀ j ∉ J, ∀ i, B i j = A i j) := by
  induction J using Finset.induction_on generalizing A with
  | empty => exact ⟨A,hA,by simp,by simp⟩
  | insert j J hj ih =>
    obtain ⟨w,hw,hd⟩ := nonzero_update A j (S j) hA (hS j (by simp))
    let C := A.updateCol j w
    have hC : ∀ k ∈ J, (fun i => C i k) ∈ Submodule.span F (S k) := by
      intro k hk
      have hkj : k ≠ j := by intro h; subst k; contradiction
      have he : (fun i => C i k) = (fun i => A i k) := by
        funext i; simp [C,hkj]
      rw [he]
      exact hS k (mem_insert_of_mem hk)
    obtain ⟨B,hB,hBJ,hBA⟩ := ih C hd hC
    refine ⟨B,hB,?_,?_⟩
    · intro k hk
      rcases mem_insert.mp hk with hkj | hk
      · subst k
        have he : (fun i => B i j) = w := by
          funext i
          rw [hBA j hj i]
          simp [C]
        rwa [he]
      · exact hBJ k hk
    · intro k hk i
      have hkJ : k ∉ J := fun h => hk (mem_insert_of_mem h)
      have hkj : k ≠ j := fun h => hk (h ▸ mem_insert_self j J)
      rw [hBA k hkJ i]
      simp [C,hkj]

def edge (a b : V) : V → F := fun i => (if i=a then 1 else 0) - (if i=b then 1 else 0)

def edgeSet (I : Finset V) : Set (V → F) := {w | ∃ a∈I, ∃ b∈I, a ≠ b ∧ w=edge a b}

def supportedZeroSum (I : Finset V) (w : V → F) : Prop :=
  (∀ i ∉ I, w i = 0) ∧ ∑ i, w i = 0

theorem edge_supported (I : Finset V) {a b : V} (ha : a ∈ I) (hb : b ∈ I) :
    supportedZeroSum I (edge (F:=F) a b) := by
  constructor
  · intro i hi
    have hia : i ≠ a := fun h => hi (h.symm ▸ ha)
    have hib : i ≠ b := fun h => hi (h.symm ▸ hb)
    simp [edge,hia,hib]
  · simp [edge,Finset.sum_sub_distrib]

theorem zeroSum_span_edges (I : Finset V) (w : V → F) (hw : supportedZeroSum I w) :
    w ∈ Submodule.span F (edgeSet I) := by
  by_cases hI : I.Nonempty
  · obtain ⟨b,hb⟩ := hI
    have he : w = ∑ a ∈ I.erase b, w a • edge (F:=F) a b := by
      funext i
      simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,edge,mul_sub,Finset.sum_sub_distrib]
      have hsum : ∑ a ∈ I, w a = 0 := by
        rw [← hw.2]
        exact Finset.sum_subset (subset_univ _) (fun x _ hx => hw.1 x hx)
      have herase : ∑ a ∈ I.erase b, w a = - w b := by
        have h := Finset.sum_erase_add I w hb
        rw [hsum] at h
        linear_combination h
      by_cases hi : i=b
      · subst i
        simp [herase]
      · by_cases hii : i∈I
        · have hie : i ∈ I.erase b := mem_erase.mpr ⟨hi,hii⟩
          simp [hi,hie]
        · have hie : i ∉ I.erase b := fun h => hii (mem_of_mem_erase h)
          simp [hi,hie,hw.1 i hii]
    rw [he]
    apply Submodule.sum_mem
    intro a ha
    apply Submodule.smul_mem
    apply Submodule.subset_span
    exact ⟨a,mem_of_mem_erase ha,b,hb,ne_of_mem_erase ha,rfl⟩
  · have he : w=0 := by
      funext i; exact hw.1 i (by intro hi; exact hI ⟨i,hi⟩)
    rw [he]
    exact Submodule.zero_mem _

theorem common_edge_replacement {H : Type*} [Fintype H] [DecidableEq H]
    (I : H → Finset V) (A : Matrix V V F) (J : Finset V)
    (hA : A.det ≠ 0)
    (hused : ∀ j ∈ J, ∃ h, supportedZeroSum (I h) (fun i => A i j)) :
    ∃ B : Matrix V V F, B.det ≠ 0 ∧
      (∀ j ∈ J, ∃ a b : V, a ≠ b ∧ (fun i => B i j)=edge a b ∧
        ∀ h, supportedZeroSum (I h) (fun i => A i j) → a ∈ I h ∧ b ∈ I h) ∧
      (∀ j ∉ J, ∀ i, B i j = A i j) := by
  classical
  let K : V → Finset V := fun j => Finset.univ.filter (fun v =>
    ∀ h, supportedZeroSum (I h) (fun i => A i j) → v ∈ I h)
  have hm : ∀ j ∈ J, (fun i => A i j) ∈ Submodule.span F (edgeSet (K j)) := by
    intro j hj
    apply zeroSum_span_edges
    constructor
    · intro v hv
      by_contra hn
      apply hv
      simp only [K,Finset.mem_filter,Finset.mem_univ,true_and]
      intro h hh
      by_contra hvi
      exact hn (hh.1 v hvi)
    · obtain ⟨h,hh⟩ := hused j hj
      exact hh.2
  obtain ⟨B,hB,hBJ,hBA⟩ := simultaneous_replacement A (fun j => edgeSet (K j)) J hA hm
  refine ⟨B,hB,?_,hBA⟩
  intro j hj
  obtain ⟨a,ha,b,hb,hab,he⟩ := hBJ j hj
  refine ⟨a,b,hab,he,?_⟩
  intro h hh
  simp only [K,Finset.mem_filter,Finset.mem_univ,true_and] at ha hb
  exact ⟨ha h hh,hb h hh⟩

theorem det_independent_columns (B : Matrix V V F) (hB : B.det ≠ 0) (c : V → F)
    (hc : ∀ i, (∑ j, c j * B i j) = 0) : ∀ j, c j=0 := by
  intro j
  have h := Matrix.det_updateCol_sum B j c
  have he : (fun k => ∑ i, c i • B k i) = 0 := by
    funext i
    simpa only [smul_eq_mul,Pi.zero_apply] using hc i
  rw [he,smul_eq_mul] at h
  have hz : (B.updateCol j (0 : V → F)).det = 0 := by
    simpa using Matrix.det_updateCol_smul B j (0:F) (fun i => B i j)
  rw [hz] at h
  exact (mul_eq_zero.mp h.symm).resolve_right hB

omit [Fintype V] in
theorem telescoping_edges (v : ℕ → V) (n : ℕ) :
    (∑ k ∈ Finset.range n, edge (F:=F) (v k) (v (k+1))) = edge (v 0) (v n) := by
  induction n with
  | zero =>
    simp only [Finset.range_zero,Finset.sum_empty]
    funext i
    simp [edge]
  | succ n ih =>
    rw [Finset.sum_range_succ,ih]
    funext i
    simp only [edge,Pi.add_apply]
    ring

theorem no_distinct_signed_closed_walk (B : Matrix V V F) (hB : B.det ≠ 0)
    (v : ℕ → V) (n : ℕ) (hn : 0<n) (hclosed : v n=v 0)
    (j : ℕ → V) (hj : Set.InjOn j (Finset.range n : Set ℕ))
    (sgn : ℕ → F) (hnz : ∀ k<n, sgn k ≠ 0)
    (hcol : ∀ k<n, ∀ i, sgn k * B i (j k) = edge (v k) (v (k+1)) i) : False := by
  classical
  let c : V → F := fun x => ∑ k ∈ Finset.range n, if j k=x then sgn k else 0
  have hc : ∀ i, (∑ x, c x * B i x) = 0 := by
    intro i
    simp only [c,Finset.sum_mul]
    rw [Finset.sum_comm]
    have he : (∑ k ∈ Finset.range n, ∑ x : V, (if j k=x then sgn k else 0)*B i x) =
        ∑ k ∈ Finset.range n, edge (F:=F) (v k) (v (k+1)) i := by
      apply Finset.sum_congr rfl
      intro k hk
      simp only [ite_mul,zero_mul]
      rw [Finset.sum_ite_eq]
      simp only [Finset.mem_univ,if_true]
      exact hcol k (Finset.mem_range.mp hk) i
    rw [he,← Finset.sum_apply,telescoping_edges,hclosed]
    simp [edge]
  have hz := det_independent_columns B hB c hc (j 0)
  have hk : c (j 0)=sgn 0 := by
    unfold c
    rw [Finset.sum_eq_single 0]
    · simp
    · intro k hk hne
      have hdiff : j k ≠ j 0 := fun h => hne (hj hk (Finset.mem_range.mpr hn) h)
      simp [hdiff]
    · intro h; exact (h (Finset.mem_range.mpr hn)).elim
  rw [hk] at hz
  exact hnz 0 hn hz

omit [Fintype V] in
theorem side_sum_edge (K : Finset V) (a b : V) :
    ∑ i ∈ K, edge (F:=F) a b i = (if a∈K then 1 else 0) - (if b∈K then 1 else 0) := by
  simp [edge,Finset.sum_sub_distrib]

theorem no_cut_when_spanning (I K : Finset V) (a b : V)
    (ha : a∈I) (hb : b∈I) (haK : a∈K) (hbK : b∉K)
    (S : Set (V → F))
    (hside : ∀ w∈S, ∃ x y : V, w=edge x y ∧ (x∈K ↔ y∈K))
    (hspan : ∀ w, supportedZeroSum I w → w∈Submodule.span F S) : False := by
  have he := hspan (edge a b) (edge_supported I ha hb)
  have hz : (∑ i ∈ K, edge (F:=F) a b i) = 0 := by
    apply Submodule.span_induction (p := fun w _ => (∑ i ∈ K, w i)=0) _ _ _ _ he
    · intro w hw
      obtain ⟨x,y,rfl,hxy⟩ := hside w hw
      rw [side_sum_edge]
      by_cases hx : x∈K
      · simp [hx,hxy.mp hx]
      · have hy : y∉K := fun h => hx (hxy.mpr h)
        simp [hx,hy]
    · simp
    · intro x y hx hy hxs hys
      simp [Finset.sum_add_distrib,hxs,hys]
    · intro c x hx hxs
      simp [smul_eq_mul,← Finset.mul_sum,hxs]
  rw [side_sum_edge] at hz
  simp [haK,hbK] at hz

end TreeSupportFormal
#print axioms TreeSupportFormal.nonzero_update
#print axioms TreeSupportFormal.simultaneous_replacement
#print axioms TreeSupportFormal.edge_supported
#print axioms TreeSupportFormal.zeroSum_span_edges
#print axioms TreeSupportFormal.common_edge_replacement
#print axioms TreeSupportFormal.det_independent_columns
#print axioms TreeSupportFormal.telescoping_edges
#print axioms TreeSupportFormal.no_distinct_signed_closed_walk
#print axioms TreeSupportFormal.side_sum_edge
#print axioms TreeSupportFormal.no_cut_when_spanning
