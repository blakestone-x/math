import Mathlib.Tactic
open Finset
namespace SplitWitness
def W (N t : ℕ) := {S : Finset (Fin N) // S.card=t-1}
def leafCovered {N t : ℕ} (A : Finset (Fin N)) (B : Finset (W N t)) : Prop :=
  ∀ S : W N t, S∈B ∨ ∃ i∈A,i∉S.val
theorem t_designated_cover {N t : ℕ} (ht : 0<t) (A : Finset (Fin N)) (hA : t≤A.card) :
    leafCovered A (∅ : Finset (W N t)) := by
  intro S
  right
  have hn : ¬A⊆S.val := by
    intro h
    have hh := card_le_card h
    rw [S.property] at hh
    omega
  obtain ⟨i,hi⟩ := sdiff_nonempty.mpr hn
  exact ⟨i,(mem_sdiff.mp hi).1,(mem_sdiff.mp hi).2⟩
theorem split_lower {N t : ℕ} (ht : 0<t) (htN : t≤N)
    (A : Finset (Fin N)) (B : Finset (W N t)) (hcover : leafCovered A B) :
    t≤A.card+B.card := by
  classical
  by_contra! h
  have hA : A.card<t := by omega
  let C : Finset (Fin N) := univ \ A
  have hc : C.card=N-A.card := by simp [C,card_sdiff]
  obtain ⟨T,hT,hTc⟩ := exists_subset_card_eq (show t-A.card≤C.card by omega)
  have hdis : Disjoint A T := by
    apply disjoint_left.mpr
    intro x hx hy
    exact (mem_sdiff.mp (hT hy)).2 hx
  have hcard : ∀ j : T, (A ∪ T.erase j.val).card=t-1 := by
    intro j
    rw [card_union_of_disjoint (hdis.mono_right (erase_subset _ _)),card_erase_of_mem j.property,hTc]
    omega
  let f : T → W N t := fun j => ⟨A ∪ T.erase j.val,hcard j⟩
  have hf : Function.Injective f := by
    intro i j he
    apply Subtype.ext
    by_contra hn
    have hi : i.val∉A := (mem_sdiff.mp (hT i.property)).2
    have hmem : i.val∈(f j).val := mem_union_right _ (mem_erase.mpr ⟨hn,i.property⟩)
    rw [← he] at hmem
    rcases mem_union.mp hmem with h1|h1
    · exact hi h1
    · exact (mem_erase.mp h1).1 rfl
  have hfB : ∀ j:T, f j∈B := by
    intro j
    rcases hcover (f j) with h|⟨i,hi,hn⟩
    · exact h
    · exact (hn (mem_union_left _ hi)).elim
  have hs : (univ.image f)⊆B := by
    intro S hS
    obtain ⟨j,_,rfl⟩ := mem_image.mp hS
    exact hfB j
  have hh := card_le_card hs
  rw [card_image_of_injective _ hf,card_univ,Fintype.card_coe,hTc] at hh
  omega
theorem split_exact {N t : ℕ} (ht : 0<t) (htN : t≤N) :
    ∃ A : Finset (Fin N), A.card=t ∧ leafCovered A (∅ : Finset (W N t)) := by
  obtain ⟨A,_,hA⟩ := exists_subset_card_eq (show t≤(univ : Finset (Fin N)).card by simpa)
  exact ⟨A,hA,t_designated_cover ht A (by omega)⟩
def Node (N t : ℕ) := Fin N ⊕ W N t
def closedFromDesignated {N t : ℕ} (i : Fin N) (y : Node N t) : Prop :=
  match y with
  | Sum.inl _ => True
  | Sum.inr S => i∉S.val
theorem product_witness {X : Type*} {N t : ℕ} (ht : 0<t)
    (B : Fin N → Set X) (hfold : ∀ x : X, ∃ A : Finset (Fin N), t≤A.card ∧ ∀ i∈A,x∈B i) :
    ∀ x (y : Node N t), ∃ i : Fin N, x∈B i ∧ closedFromDesignated i y := by
  intro x y
  obtain ⟨A,hA,hx⟩ := hfold x
  cases y with
  | inl j =>
      have hn : A.Nonempty := card_pos.mp (lt_of_lt_of_le ht hA)
      obtain ⟨i,hi⟩ := hn
      exact ⟨i,hx i hi,trivial⟩
  | inr S =>
      have hh := t_designated_cover ht A hA S
      rcases hh with h|⟨i,hi,hn⟩
      · simp at h
      · exact ⟨i,hx i hi,hn⟩
theorem fiber_multicover {X Y : Type*} {N t : ℕ} (B : Fin N → Set X) (C : Fin N → Set Y)
    (hcover : ∀ x y, ∃ i, x∈B i ∧ y∈C i)
    (hY : ∀ A : Finset (Fin N), (∀ y, ∃ i∈A,y∈C i) → t≤A.card) :
    ∀ x : X, ∃ A : Finset (Fin N), t≤A.card ∧ ∀ i∈A,x∈B i := by
  classical
  intro x
  let A := univ.filter (fun i => x∈B i)
  have hA : ∀ y, ∃ i∈A,y∈C i := by
    intro y
    obtain ⟨i,hx,hy⟩ := hcover x y
    exact ⟨i,mem_filter.mpr ⟨mem_univ _,hx⟩,hy⟩
  exact ⟨A,hY A hA,fun i hi => (mem_filter.mp hi).2⟩
noncomputable def weightAt {X I : Type*} [Fintype I] (B : I → Set X) (w : I → ℝ) (x : X) : ℝ := by
  classical
  exact ∑ i, if x∈B i then w i else 0
theorem fractional_tensor {X Y I J : Type*} [Fintype I] [Fintype J]
    (B : I → Set X) (C : J → Set Y) (w : I → ℝ) (v : J → ℝ)
    (hw : ∀ x,1≤weightAt B w x) (hv : ∀ y,1≤weightAt C v y) :
    ∀ xy : X×Y, 1≤weightAt (fun ij : I×J => B ij.1 ×ˢ C ij.2) (fun ij => w ij.1*v ij.2) xy := by
  classical
  intro xy
  have he : weightAt (fun ij : I×J => B ij.1 ×ˢ C ij.2) (fun ij => w ij.1*v ij.2) xy =
      weightAt B w xy.1 * weightAt C v xy.2 := by
    unfold weightAt
    rw [← univ_product_univ,sum_product,sum_mul]
    apply sum_congr rfl
    intro i _
    rw [mul_sum]
    apply sum_congr rfl
    intro j _
    by_cases hi : xy.1∈B i <;> by_cases hj : xy.2∈C j <;> simp [Set.mem_prod,hi,hj]
  rw [he]
  exact one_le_mul_of_one_le_of_one_le (hw _) (hv _)
theorem fractional_fiber {X Y I : Type*} [Fintype I]
    (B : I → Set X) (C : I → Set Y) (w : I → ℝ) (L : ℝ)
    (hw : ∀ i,0≤w i) (hL : 0<L)
    (hcover : ∀ xy : X×Y, 1≤weightAt (fun i => B i ×ˢ C i) w xy)
    (hY : ∀ u : I → ℝ, (∀ i,0≤u i) → (∀ y,1≤weightAt C u y) → L≤∑ i,u i) :
    ∀ x,1≤weightAt B (fun i => w i/L) x := by
  classical
  intro x
  let v : I → ℝ := fun i => if x∈B i then w i else 0
  have hv : ∀ i,0≤v i := by intro i; unfold v; split_ifs <;> simp [hw]
  have hc : ∀ y,1≤weightAt C v y := by
    intro y
    have he : weightAt C v y=weightAt (fun i => B i ×ˢ C i) w (x,y) := by
      unfold weightAt v
      apply sum_congr rfl
      intro i _
      by_cases hx : x∈B i <;> by_cases hy : y∈C i <;> simp [Set.mem_prod,hx,hy]
    rw [he]
    exact hcover (x,y)
  have h := hY v hv hc
  have he : weightAt B (fun i => w i/L) x=(∑ i,v i)/L := by
    unfold weightAt v
    rw [sum_div]
    apply sum_congr rfl
    intro i _
    by_cases hx : x∈B i <;> simp [hx]
  rw [he]
  exact (le_div_iff₀ hL).2 (by simpa using h)
end SplitWitness
#print axioms SplitWitness.t_designated_cover
#print axioms SplitWitness.split_lower
#print axioms SplitWitness.split_exact
#print axioms SplitWitness.product_witness
#print axioms SplitWitness.fiber_multicover
#print axioms SplitWitness.fractional_tensor
#print axioms SplitWitness.fractional_fiber
