import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.BigOperators
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Finsupp.Pi
import Mathlib.LinearAlgebra.Vandermonde
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Data.ZMod.Basic
import Mathlib.NumberTheory.Bertrand
import Mathlib.Data.Int.Lemmas
import Mathlib.Tactic

open Finset
open scoped BigOperators
namespace MarkerLumping
set_option linter.unusedSectionVars false
variable {V D L : Type*} [Fintype V] [Fintype D] [DecidableEq V] [DecidableEq D] [DecidableEq L]

def dot (x y : D→ℚ) : ℚ := ∑ k, x k*y k
def block (p : V→L) (a : L) : Finset V := univ.filter (fun j => p j=a)
def blockSum (b : V→D→ℚ) (B : Finset V) : D→ℚ := fun k => ∑ j∈B, b j k
def adj (C : ℚ) (u b : V→D→ℚ) (i j : V) : ℚ := C + dot (u i) (b j)
def Lumpable (A : V→V→ℚ) (p : V→L) : Prop :=
  ∀ i i', p i=p i' → ∀ a : L, (∑ j∈block p a,A i j) = ∑ j∈block p a,A i' j

theorem mem_block {p : V→L} {a : L} {i : V} : i∈block p a ↔ p i=a := by
  simp [block]

theorem block_formula (C : ℚ) (u b : V→D→ℚ) (i : V) (B : Finset V) :
    (∑ j∈B,adj C u b i j) = B.card*C + dot (u i) (blockSum b B) := by
  simp only [adj,dot,blockSum,Finset.sum_add_distrib,Finset.sum_const,nsmul_eq_mul,Finset.mul_sum]
  rw [Finset.sum_comm]

theorem block_constraint {C : ℚ} {u b : V→D→ℚ} {p : V→L}
    (h : Lumpable (adj C u b) p) {i i' : V} (hi : p i=p i') (a : L) :
    dot (u i-u i') (blockSum b (block p a))=0 := by
  have hh := h i i' hi a
  rw [block_formula,block_formula,add_right_inj] at hh
  unfold dot at *
  simp only [Pi.sub_apply,sub_mul,Finset.sum_sub_distrib]
  linarith

theorem block_zero_lump {C : ℚ} {u b : V→D→ℚ} {p : V→L}
    (h : ∀ a, blockSum b (block p a)=0) : Lumpable (adj C u b) p := by
  intro i i' _ a
  rw [block_formula,block_formula,h]
  simp [dot]

def OrderedRows (u : V→D→ℚ) : Prop :=
  ∀ i j, i≠j → (∀ k, u i k < u j k) ∨ (∀ k,u j k < u i k)

def SpanningRows (u : V→D→ℚ) : Prop :=
  ∀ B : Finset V, Fintype.card D < B.card →
    Submodule.span ℚ {v : D→ℚ | ∃ i∈B, ∃ j∈B, v=u i-u j} = ⊤

def dotLinear (z : D→ℚ) : (D→ℚ) →ₗ[ℚ] ℚ where
  toFun x := dot x z
  map_add' x y := by simp [dot,Pi.add_apply,add_mul,Finset.sum_add_distrib]
  map_smul' a x := by simp [dot,Pi.smul_apply,smul_eq_mul,Finset.mul_sum,mul_assoc]

theorem span_annihilator {u : V→D→ℚ} (hspan : SpanningRows u)
    {B : Finset V} (hB : Fintype.card D < B.card) (z : D→ℚ)
    (hz : ∀ i∈B, ∀ j∈B, dot (u i-u j) z=0) : z=0 := by
  have hs : Submodule.span ℚ {v : D→ℚ | ∃ i∈B, ∃ j∈B, v=u i-u j} ≤ LinearMap.ker (dotLinear z) := by
    apply Submodule.span_le.mpr
    intro v hv
    obtain ⟨i,hi,j,hj,rfl⟩ := hv
    exact hz i hi j hj
  rw [hspan B hB] at hs
  funext k
  have hk : dotLinear z (fun l => if l=k then 1 else 0)=0 :=
    hs (show (fun l => if l=k then (1:ℚ) else 0)∈(⊤ : Submodule ℚ (D→ℚ)) from trivial)
  simpa [dotLinear,dot,ite_mul] using hk

theorem strict_dot_nonzero (x z : D→ℚ) (hz : ∀ k, 0≤z k) (hZ : ∃ k, 0<z k)
    (hx : (∀ k,0<x k) ∨ (∀ k,x k<0)) : dot x z≠0 := by
  obtain ⟨k,hk⟩ := hZ
  rcases hx with hp|hn
  · exact ne_of_gt (Finset.sum_pos' (fun j _ => mul_nonneg (hp j).le (hz j))
      ⟨k,mem_univ _,mul_pos (hp k) hk⟩)
  · exact ne_of_lt (Finset.sum_neg' (fun j _ => mul_nonpos_of_nonpos_of_nonneg (hn j).le (hz j))
      ⟨k,mem_univ _,mul_neg_of_neg_of_pos (hn k) hk⟩)

/-- Two labeled markers: all other columns are nonzero nonnegative vectors. -/
theorem nonmarker_block_impossible {C : ℚ} {u b : V→D→ℚ} {p : V→L}
    (hOrd : OrderedRows u) (hL : Lumpable (adj C u b) p)
    {i j : V} (hij : i≠j) (hEq : p i=p j) (a : L)
    (hB : (block p a).Nonempty)
    (hPos : ∀ x∈block p a, (∀ k,0≤b x k) ∧ ∃ k,0<b x k) : False := by
  have hz : ∀ k,0≤blockSum b (block p a) k := by
    intro k
    exact Finset.sum_nonneg (fun x hx => (hPos x hx).1 k)
  have hZ : ∃ k,0<blockSum b (block p a) k := by
    obtain ⟨x,hx⟩ := hB
    obtain ⟨k,hk⟩ := (hPos x hx).2
    exact ⟨k,Finset.sum_pos' (fun y hy => (hPos y hy).1 k) ⟨x,hx,hk⟩⟩
  have hsign : (∀ k,0<(u i-u j) k) ∨ (∀ k,(u i-u j) k<0) := by
    rcases hOrd i j hij with h|h
    · exact Or.inr (fun k => sub_neg.mpr (h k))
    · exact Or.inl (fun k => sub_pos.mpr (h k))
  exact strict_dot_nonzero _ _ hz hZ hsign (block_constraint hL hEq a)

/-- Every label used by a proper nondiscrete lumping must contain one marker.
This is the actual soundness argument, not a restriction on allowed partitions. -/
theorem only_marker_labels {C : ℚ} {u b : V→D→ℚ} {p : V→L}
    {v₁ v₂ : V} (hOrd : OrderedRows u) (hL : Lumpable (adj C u b) p)
    (hMerge : ∃ i j, i≠j ∧ p i=p j)
    (hPos : ∀ x, x≠v₁ → x≠v₂ → (∀ k,0≤b x k) ∧ ∃ k,0<b x k) :
    ∀ x, p x=p v₁ ∨ p x=p v₂ := by
  intro x
  by_contra! hn
  obtain ⟨i,j,hij,he⟩ := hMerge
  apply nonmarker_block_impossible hOrd hL hij he (p x) ⟨x,mem_block.mpr rfl⟩
  intro z hz
  have he' := mem_block.mp hz
  exact hPos z (fun hz' => hn.1 (hz' ▸ he').symm) (fun hz' => hn.2 (hz' ▸ he').symm)

/-- In a nontrivial partition the two markers must have distinct labels. -/
theorem markers_distinct {p : V→L} {v₁ v₂ : V}
    (hlabels : ∀ x,p x=p v₁ ∨ p x=p v₂)
    (hnon : ∃ i j,p i≠p j) : p v₁≠p v₂ := by
  intro he
  obtain ⟨i,j,hij⟩ := hnon
  have h (x : V) : p x=p v₁ := by
    rcases hlabels x with h|h
    · exact h
    · exact h.trans he.symm
  exact hij ((h i).trans (h j).symm)

theorem large_marker_block {p : V→L} {v₁ v₂ : V}
    (hlabels : ∀ x,p x=p v₁ ∨ p x=p v₂)
    (hdim : 2*Fintype.card D < Fintype.card V) :
    Fintype.card D < (block p (p v₁)).card ∨ Fintype.card D < (block p (p v₂)).card := by
  have hU : block p (p v₁) ∪ block p (p v₂) = univ := by
    ext x
    simp only [Finset.mem_union,mem_block,mem_univ,iff_true]
    exact hlabels x
  have h := Finset.card_union_le (block p (p v₁)) (block p (p v₂))
  rw [hU,Finset.card_univ] at h
  omega

theorem all_block_zero {C : ℚ} {u b : V→D→ℚ} {p : V→L} {v₁ v₂ : V}
    (hOrd : OrderedRows u) (hSpan : SpanningRows u)
    (hdim : 2*Fintype.card D<Fintype.card V) (hL : Lumpable (adj C u b) p)
    (hMerge : ∃ i j,i≠j ∧ p i=p j)
    (hPos : ∀ x, x≠v₁ → x≠v₂ → (∀ k,0≤b x k) ∧ ∃ k,0<b x k) :
    ∀ a, blockSum b (block p a)=0 := by
  have hlabels := only_marker_labels hOrd hL hMerge hPos
  intro a
  rcases large_marker_block (D:=D) hlabels hdim with h|h
  · apply span_annihilator hSpan h
    intro i hi j hj
    exact block_constraint hL ((mem_block.mp hi).trans (mem_block.mp hj).symm) a
  · apply span_annihilator hSpan h
    intro i hi j hj
    exact block_constraint hL ((mem_block.mp hi).trans (mem_block.mp hj).symm) a

end MarkerLumping

namespace MarkerLumping
variable {A D L : Type*} [Fintype A] [Fintype D] [DecidableEq A] [DecidableEq D] [DecidableEq L]
set_option linter.unusedSectionVars false

abbrev Vertices (A : Type*) := A⊕Bool
def first : Vertices A := Sum.inr false
def second : Vertices A := Sum.inr true

def columns (inc : A→D→ℚ) : Vertices A→D→ℚ
  | Sum.inl i => inc i
  | Sum.inr false => fun _ => -1
  | Sum.inr true => fun k => 1 - ∑ i,inc i k

def ExactCover (inc : A→D→ℚ) (J : Finset A) : Prop :=
  ∀ k, ∑ i∈J,inc i k=1

theorem columns_total (inc : A→D→ℚ) : blockSum (columns inc) univ=0 := by
  funext k
  simp [blockSum,columns,Fintype.sum_sum_type]
  ring

def selected (p : Vertices A→L) : Finset A :=
  univ.filter (fun i => p (Sum.inl i)=p first)

theorem first_block_sum (inc : A→D→ℚ) (p : Vertices A→L)
    (h : p first≠p second) (k : D) :
    blockSum (columns inc) (block p (p first)) k =
      (∑ i∈selected p,inc i k)-1 := by
  simp only [blockSum,block,selected,Finset.sum_filter,Fintype.sum_sum_type,Fintype.sum_bool]
  change p (.inr false) ≠ p (.inr true) at h
  simp [columns,first,Ne.symm h,sub_eq_add_neg]
  apply Finset.sum_congr rfl
  intro x _
  by_cases hh : p (.inl x)=p (.inr false) <;> simp [hh]

theorem second_block_sum (inc : A→D→ℚ) (p : Vertices A→L)
    (h : p first≠p second) (k : D) :
    blockSum (columns inc) (block p (p second)) k =
      (∑ i : A, if p (Sum.inl i)=p second then inc i k else 0) + (1-∑ i,inc i k) := by
  simp only [blockSum,block,Finset.sum_filter,Fintype.sum_sum_type,Fintype.sum_bool]
  change p (.inr false) ≠ p (.inr true) at h
  simp [columns,second,h]
  apply Finset.sum_congr rfl
  intro x _
  by_cases hh : p (.inl x)=p (.inr true) <;> simp [hh]

def labels (J : Finset A) : Vertices A→Bool
  | Sum.inl i => if i∈J then false else true
  | Sum.inr b => b

theorem labels_selected (J : Finset A) : selected (labels J)=J := by
  ext i
  simp [selected,labels,first]

theorem labels_regular (J : Finset A) : ∃ i j : Vertices A, labels J i≠labels J j :=
  ⟨first,second,by simp [labels,first,second]⟩

theorem labels_merge (J : Finset A) [Nonempty A] :
    ∃ i j : Vertices A, i≠j ∧ labels J i=labels J j := by
  let a : A := Classical.choice inferInstance
  by_cases h : a∈J
  · exact ⟨Sum.inl a,first,by simp [first],by simp [labels,first,h]⟩
  · exact ⟨Sum.inl a,second,by simp [second],by simp [labels,second,h]⟩

theorem exactCover_lump {inc : A→D→ℚ} {J : Finset A} (hJ : ExactCover inc J)
    (C : ℚ) (u : Vertices A→D→ℚ) : Lumpable (adj C u (columns inc)) (labels J) := by
  apply block_zero_lump
  intro a
  cases a
  · funext k
    change blockSum (columns inc) (block (labels J) (labels J first)) k=0
    rw [first_block_sum inc _ (by simp [labels,first,second]),labels_selected,hJ k]
    norm_num
  · funext k
    change blockSum (columns inc) (block (labels J) (labels J second)) k=0
    rw [second_block_sum inc _ (by simp [labels,first,second])]
    have he : (∑ i : A, if labels J (Sum.inl i)=labels J second then inc i k else 0) =
        ∑ i∈(univ\J),inc i k := by
      rw [←Finset.sum_filter]
      congr 1
      ext i
      simp [labels,second]
    rw [he]
    have hsum := Finset.sum_sdiff (s₁:=J) (s₂:=(univ:Finset A)) (fun _ _ => mem_univ _) (f:=fun i => inc i k)
    rw [hJ k] at hsum
    linarith

theorem columns_nonmarker (inc : A→D→ℚ)
    (hInc : ∀ i, (∀ k,0 ≤ inc i k) ∧ ∃ k,0 < inc i k)
    (v : Vertices A) (h₁ : v≠first) (h₂ : v≠second) :
    (∀ k,0≤columns inc v k) ∧ ∃ k,0<columns inc v k := by
  rcases v with i|b
  · exact hInc i
  · cases b
    · exact (h₁ rfl).elim
    · exact (h₂ rfl).elim

theorem lump_exactCover {inc : A→D→ℚ} {u : Vertices A→D→ℚ} {C : ℚ}
    (hInc : ∀ i, (∀ k,0 ≤ inc i k) ∧ ∃ k,0 < inc i k)
    (hOrd : OrderedRows u) (hSpan : SpanningRows u)
    (hdim : 2*Fintype.card D < Fintype.card (Vertices A))
    (p : Vertices A→L) (hL : Lumpable (adj C u (columns inc)) p)
    (hMerge : ∃ i j,i≠j ∧ p i=p j) (hNon : ∃ i j,p i≠p j) :
    p first≠p second ∧ ExactCover inc (selected p) ∧
      (∀ i j, p i=p j ↔ labels (selected p) i=labels (selected p) j) := by
  have hp := columns_nonmarker inc hInc
  have hlabels := only_marker_labels (v₁:=first) (v₂:=second) hOrd hL hMerge hp
  have hne := markers_distinct hlabels hNon
  have hz := all_block_zero (v₁:=first) (v₂:=second) hOrd hSpan hdim hL hMerge hp
  refine ⟨hne,?_,?_⟩
  · intro k
    have he := congrFun (hz (p first)) k
    rw [first_block_sum inc p hne] at he
    linarith [show (0 : D→ℚ) k=0 from rfl]
  · have hFalse (i : Vertices A) :
        labels (selected p) i=false ↔ p i=p first := by
      rcases i with j|b
      · simp [labels,selected]
      · change p (.inr false) ≠ p (.inr true) at hne
        cases b <;> simp [labels,first,Ne.symm hne]
    intro i j
    cases hi : labels (selected p) i <;> cases hj : labels (selected p) j
    · have h1 := (hFalse i).1 hi
      have h2 := (hFalse j).1 hj
      exact iff_of_true (h1.trans h2.symm) rfl
    · have h1 := (hFalse i).1 hi
      have h2 : p j≠p first := fun he => Bool.noConfusion (hj.symm.trans ((hFalse j).2 he))
      exact iff_of_false (fun he => h2 (he.symm.trans h1)) (by decide)
    · have h1 : p i≠p first := fun he => Bool.noConfusion (hi.symm.trans ((hFalse i).2 he))
      have h2 := (hFalse j).1 hj
      exact iff_of_false (fun he => h1 (he.trans h2)) (by decide)
    · have h1 : p i≠p first := fun he => Bool.noConfusion (hi.symm.trans ((hFalse i).2 he))
      have h2 : p j≠p first := fun he => Bool.noConfusion (hj.symm.trans ((hFalse j).2 he))
      exact iff_of_true (((hlabels i).resolve_left h1).trans ((hlabels j).resolve_left h2).symm) rfl

/-- Every actual nontrivial nondiscrete partition is represented by a
canonical exact-cover bit labeling, and conversely. -/
theorem reduction_iff {inc : A→D→ℚ} {u : Vertices A→D→ℚ} {C : ℚ}
    [Nonempty A]
    (hInc : ∀ i, (∀ k,0 ≤ inc i k) ∧ ∃ k,0 < inc i k)
    (hOrd : OrderedRows u) (hSpan : SpanningRows u)
    (hdim : 2*Fintype.card D < Fintype.card (Vertices A)) :
    (∃ p : Vertices A→Bool, Lumpable (adj C u (columns inc)) p ∧
      (∃ i j,i≠j ∧ p i=p j) ∧ (∃ i j,p i≠p j)) ↔ ∃ J,ExactCover inc J := by
  constructor
  · rintro ⟨p,hL,hM,hN⟩
    exact ⟨selected p,(lump_exactCover hInc hOrd hSpan hdim p hL hM hN).2.1⟩
  · rintro ⟨J,hJ⟩
    exact ⟨labels J,exactCover_lump hJ C u,labels_merge J,labels_regular J⟩

end MarkerLumping

namespace MarkerLumping
variable {V D : Type*} [Fintype V] [Fintype D] [DecidableEq V] [DecidableEq D]
set_option linter.unusedSectionVars false

def centered (a : V→D→ℚ) : V→D→ℚ :=
  fun i k => Fintype.card V * a i k - ∑ j, a j k

theorem centered_total (a : V→D→ℚ) : blockSum (centered a) univ=0 := by
  funext k
  simp [blockSum,centered,Finset.sum_sub_distrib,Finset.mul_sum,nsmul_eq_mul]

theorem centered_ordered {a : V→D→ℚ} (h : OrderedRows a) :
    OrderedRows (centered a) := by
  intro i j hn
  have hpos : (0:ℚ)<Fintype.card V := by
    have : Nonempty V := ⟨i⟩
    exact_mod_cast Fintype.card_pos
  rcases h i j hn with h|h
  · exact Or.inl (fun k => sub_lt_sub_right (mul_lt_mul_of_pos_left (h k) hpos) _)
  · exact Or.inr (fun k => sub_lt_sub_right (mul_lt_mul_of_pos_left (h k) hpos) _)

theorem centered_spanning {a : V→D→ℚ} (h : SpanningRows a) :
    SpanningRows (centered a) := by
  intro B hB
  have hpos : (0:ℚ)<Fintype.card V := by
    have hV : 0<Fintype.card V := lt_of_lt_of_le (by omega : 0<B.card) (Finset.card_le_univ B)
    exact_mod_cast hV
  apply top_unique
  rw [←h B hB]
  apply Submodule.span_le.mpr
  rintro x ⟨i,hi,j,hj,rfl⟩
  have hv : centered a i-centered a j ∈
      Submodule.span ℚ {v : D→ℚ | ∃ i∈B,∃ j∈B,v=centered a i-centered a j} :=
    Submodule.subset_span ⟨i,hi,j,hj,rfl⟩
  have hm := Submodule.smul_mem _ ((Fintype.card V:ℚ)⁻¹) hv
  have he : ((Fintype.card V:ℚ)⁻¹) • (centered a i-centered a j) = a i-a j := by
    funext k
    simp only [Pi.smul_apply,smul_eq_mul,Pi.sub_apply,centered]
    field_simp
    ring
  rwa [he] at hm

theorem row_regular {C : ℚ} {u b : V→D→ℚ} (hb : blockSum b univ=0) (i : V) :
    (∑ j:V,adj C u b i j)=Fintype.card V*C := by
  rw [block_formula,hb]
  simp [dot]

theorem column_regular {C : ℚ} {u b : V→D→ℚ} (hu : blockSum u univ=0) (j : V) :
    (∑ i:V,adj C u b i j)=Fintype.card V*C := by
  have he : ∀ i,adj C u b i j = adj C b u j i := by
    intro i
    simp [adj,dot,mul_comm]
  simp_rw [he]
  exact row_regular hu j

theorem adj_positive {C : ℚ} {u b : V→D→ℚ} (hC : 0<C)
    (hbound : ∀ i j, |dot (u i) (b j)|≤C/2) (i j : V) :
    0<adj C u b i j ∧ C/2≤adj C u b i j ∧ adj C u b i j≤3*C/2 := by
  have h := abs_le.mp (hbound i j)
  unfold adj
  constructor
  · linarith
  constructor <;> linarith

end MarkerLumping

namespace MarkerLumping
variable {V D : Type*} [Fintype V] [Fintype D] [DecidableEq V] [DecidableEq D]
set_option linter.unusedSectionVars false

theorem functional_dot (f : (D→ℚ)→ₗ[ℚ]ℚ) (x : D→ℚ) :
    f x=dot x (fun k => f (Pi.single k 1)) := by
  have hx : x=∑ k : D, x k • (Pi.single k (1:ℚ)) := by
    funext j
    simp [Finset.sum_apply,Pi.single_apply,Pi.smul_apply,smul_eq_mul,mul_ite]
  conv_lhs => rw [hx]
  simp [dot,map_sum,smul_eq_mul]

theorem annihilator_spanning (u : V→D→ℚ)
    (h : ∀ B : Finset V, Fintype.card D<B.card → ∀ z : D→ℚ,
      (∀ i∈B,∀ j∈B,dot (u i-u j) z=0) → z=0) :
    SpanningRows u := by
  intro B hB
  let T := Submodule.span ℚ {v : D→ℚ | ∃ i∈B,∃ j∈B,v=u i-u j}
  change T=⊤
  rw [← Submodule.dualAnnihilator_eq_bot_iff]
  apply bot_unique
  intro f hf
  let z (k : D) := f (Pi.single k 1)
  have hz : z=0 := by
    apply h B hB
    intro i hi j hj
    rw [←functional_dot f]
    exact (Submodule.mem_dualAnnihilator f).mp hf _ (Submodule.subset_span ⟨i,hi,j,hj,rfl⟩)
  change f=0
  apply LinearMap.ext
  intro x
  rw [functional_dot]
  change dot x z=_
  rw [hz]
  simp [dot]

/-- Ordered, bounded integer modular moment curve. Row indices start at one. -/
def momentNat (p n d : ℕ) (i : Fin n) (k : Fin d) : ℕ :=
  p*(i.val+1) + ((i.val+1)^(k.val+1))%p

def moment (p n d : ℕ) : Fin n→Fin d→ℚ :=
  fun i k => (momentNat p n d i k:ℚ)

theorem moment_ordered (p n d : ℕ) (hp : 0<p) :
    OrderedRows (moment p n d) := by
  intro i j hne
  have hlt (x y : Fin n) (hxy : x<y) (k : Fin d) : moment p n d x k < moment p n d y k := by
    have h1 := Nat.mod_lt ((x.val+1)^(k.val+1)) hp
    have h2 : p*(x.val+1)+p ≤ p*(y.val+1) := by
      calc
        _ = p*(x.val+2) := by ring
        _ ≤ _ := Nat.mul_le_mul_left _ (by omega)
    unfold moment momentNat
    exact_mod_cast (show p*(x.val+1)+(x.val+1)^(k.val+1)%p <
      p*(y.val+1)+(y.val+1)^(k.val+1)%p from by omega)
  rcases lt_or_gt_of_ne hne with h|h
  · exact Or.inl (hlt i j h)
  · exact Or.inr (hlt j i h)

def augmented (p n d : ℕ) (e : Fin (d+1)→Fin n) :
    Matrix (Fin (d+1)) (Fin (d+1)) ℤ :=
  fun i j => Fin.cases 1 (fun k => (momentNat p n d (e i) k:ℤ)) j

theorem augmented_mod (p n d : ℕ) (e : Fin (d+1)→Fin n) :
    (augmented p n d e).map (Int.castRingHom (ZMod p)) =
      Matrix.vandermonde (fun i => (((e i).val+1:ℕ):ZMod p)) := by
  ext i j
  refine Fin.cases ?_ (fun k => ?_) j
  · simp [augmented,Matrix.vandermonde]
  · simp [augmented,Matrix.vandermonde,momentNat]

theorem augmented_det (p n d : ℕ) [Fact p.Prime] (hn : n<p)
    (e : Fin (d+1)→Fin n) (he : Function.Injective e) :
    (augmented p n d e).det≠0 := by
  intro h
  have hm := congrArg (Int.castRingHom (ZMod p)) h
  rw [RingHom.map_det] at hm
  simp only [RingHom.mapMatrix_apply,map_zero,augmented_mod] at hm
  apply Matrix.det_vandermonde_ne_zero_iff.mpr ?_ hm
  intro i j hij
  apply he
  apply Fin.ext
  have h' := (ZMod.natCast_eq_natCast_iff' ((e i).val+1) ((e j).val+1) p).mp hij
  rw [Nat.mod_eq_of_lt (by omega : (e i).val+1<p),
    Nat.mod_eq_of_lt (by omega : (e j).val+1<p)] at h'
  omega

end MarkerLumping

namespace MarkerLumping
open Matrix
set_option linter.unusedSectionVars false

def augmentedRat (p n d : ℕ) (e : Fin (d+1)→Fin n) :
    Matrix (Fin (d+1)) (Fin (d+1)) ℚ :=
  (augmented p n d e).map (Int.castRingHom ℚ)

theorem augmentedRat_det (p n d : ℕ) [Fact p.Prime] (hn : n<p)
    (e : Fin (d+1)→Fin n) (he : Function.Injective e) :
    (augmentedRat p n d e).det≠0 := by
  unfold augmentedRat
  rw [← RingHom.mapMatrix_apply,← RingHom.map_det]
  change ((augmented p n d e).det : ℚ) ≠ 0
  exact_mod_cast augmented_det p n d hn e he

theorem augmentedRat_apply_zero (p n d : ℕ) (e : Fin (d+1)→Fin n) (i : Fin (d+1)) :
    augmentedRat p n d e i 0=1 := by
  simp [augmentedRat,augmented]

theorem augmentedRat_apply_succ (p n d : ℕ) (e : Fin (d+1)→Fin n)
    (i : Fin (d+1)) (k : Fin d) :
    augmentedRat p n d e i k.succ=moment p n d (e i) k := by
  simp [augmentedRat,augmented,moment]

theorem moment_spanning (p n d : ℕ) [Fact p.Prime] (hn : n<p) :
    SpanningRows (moment p n d) := by
  apply annihilator_spanning
  intro B hB z hz
  have hcard : Fintype.card (Fin (d+1)) ≤ Fintype.card B := by
    simp at hB ⊢
    omega
  obtain ⟨e⟩ := (Function.Embedding.nonempty_of_card_le hcard)
  let e' : Fin (d+1)→Fin n := fun i => (e i).val
  have hInj : Function.Injective e' := fun i j he => e.injective (Subtype.ext he)
  let v : Fin (d+1)→ℚ := Fin.cases (-dot (moment p n d (e' 0)) z) z
  have hv : augmentedRat p n d e' *ᵥ v=0 := by
    funext i
    change (∑ k : Fin (d+1), augmentedRat p n d e' i k * v k)=0
    rw [Fin.sum_univ_succ,augmentedRat_apply_zero]
    simp only [augmentedRat_apply_succ,v,Fin.cases_zero,Fin.cases_succ,one_mul]
    have hzi := hz (e' i) (e i).property (e' 0) (e 0).property
    simp only [dot,Pi.sub_apply,sub_mul,Finset.sum_sub_distrib] at hzi
    unfold dot
    linarith
  have hv' := Matrix.eq_zero_of_mulVec_eq_zero (augmentedRat_det p n d hn e' hInj) hv
  funext k
  exact congrFun hv' k.succ

end MarkerLumping

namespace MarkerLumping
variable {V W D : Type*} [Fintype V] [Fintype W] [Fintype D]
  [DecidableEq V] [DecidableEq W] [DecidableEq D]
set_option linter.unusedSectionVars false

theorem ordered_pullback {a : W→D→ℚ} (h : OrderedRows a) (e : V ↪ W) :
    OrderedRows (a ∘ e) := by
  intro i j hne
  exact h (e i) (e j) (fun he => hne (e.injective he))

theorem spanning_pullback {a : W→D→ℚ} (h : SpanningRows a) (e : V ↪ W) :
    SpanningRows (a ∘ e) := by
  apply annihilator_spanning
  intro B hB z hz
  let T := B.map e
  have hT : Fintype.card D<T.card := by simpa [T] using hB
  apply span_annihilator h hT
  intro i hi j hj
  obtain ⟨x,hx,rfl⟩ := Finset.mem_map.mp hi
  obtain ⟨y,hy,rfl⟩ := Finset.mem_map.mp hj
  exact hz x hx y hy

noncomputable def constructedRows (V : Type*) [Fintype V] (p d : ℕ) :
    V→Fin d→ℚ := centered (moment p (Fintype.card V) d ∘ Fintype.equivFin V)

theorem constructed_ordered (p d : ℕ) (hp : 0<p) :
    OrderedRows (constructedRows V p d) :=
  centered_ordered (ordered_pullback (moment_ordered p (Fintype.card V) d hp)
    (Fintype.equivFin V).toEmbedding)

theorem constructed_spanning (p d : ℕ) [Fact p.Prime] (hn : Fintype.card V<p) :
    SpanningRows (constructedRows V p d) :=
  centered_spanning (spanning_pullback (moment_spanning p (Fintype.card V) d hn)
    (Fintype.equivFin V).toEmbedding)

theorem constructed_centered (p d : ℕ) :
    blockSum (constructedRows V p d) univ = 0 := centered_total _

end MarkerLumping

namespace MarkerLumping
set_option maxHeartbeats 1000000
variable {A : Type*} [Fintype A] [DecidableEq A]
set_option linter.unusedSectionVars false

def incidence {d : ℕ} (sets : A→Finset (Fin d)) : A→Fin d→ℚ :=
  fun i k => if k∈sets i then 1 else 0

def X3Cover {d : ℕ} (sets : A→Finset (Fin d)) (J : Finset A) : Prop :=
  ∀ k, (J.filter (fun i => k∈sets i)).card=1

theorem cover_incidence_iff {d : ℕ} (sets : A→Finset (Fin d)) (J : Finset A) :
    ExactCover (incidence sets) J ↔ X3Cover sets J := by
  unfold ExactCover X3Cover
  constructor <;> intro h k
  · have he := h k
    simp [incidence] at he
    exact_mod_cast he
  · have he := h k
    simp [incidence]
    exact_mod_cast he

theorem incidence_nonzero {d : ℕ} (sets : A→Finset (Fin d))
    (hsets : ∀ i,(sets i).card=3) :
    ∀ i, (∀ k,0 ≤ incidence sets i k) ∧ ∃ k,0 < incidence sets i k := by
  intro i
  constructor
  · intro k; unfold incidence; split <;> norm_num
  · have hne : (sets i).Nonempty := Finset.card_pos.mp (by rw [hsets]; decide)
    obtain ⟨k,hk⟩ := hne
    exact ⟨k,by simp [incidence,hk]⟩

def incidenceInt {d : ℕ} (sets : A→Finset (Fin d)) : A→Fin d→ℤ :=
  fun i k => if k∈sets i then 1 else 0

def columnsInt {d : ℕ} (sets : A→Finset (Fin d)) : Vertices A→Fin d→ℤ
  | Sum.inl i => incidenceInt sets i
  | Sum.inr false => fun _ => -1
  | Sum.inr true => fun k => 1-∑ i,incidenceInt sets i k

theorem columns_cast {d : ℕ} (sets : A→Finset (Fin d)) (v : Vertices A) (k : Fin d) :
    (columnsInt sets v k:ℚ)=columns (incidence sets) v k := by
  rcases v with i|b
  · simp only [columnsInt,incidenceInt,columns,incidence]
    split <;> norm_num
  · cases b
    · norm_num [columnsInt,columns]
    · simp [columnsInt,columns,incidenceInt,incidence]

noncomputable def rowsInt (V : Type*) [Fintype V] (p d : ℕ) : V→Fin d→ℤ := fun v k =>
  Fintype.card V * (momentNat p (Fintype.card V) d (Fintype.equivFin V v) k:ℤ) -
    ∑ x:V,(momentNat p (Fintype.card V) d (Fintype.equivFin V x) k:ℤ)

theorem rows_cast {V : Type*} [Fintype V] (p d : ℕ) (v : V) (k : Fin d) :
    (rowsInt V p d v k:ℚ)=constructedRows V p d v k := by
  simp [rowsInt,constructedRows,centered,moment]

noncomputable def dotInt {d : ℕ} (p : ℕ) (sets : A→Finset (Fin d)) (i j : Vertices A) : ℤ :=
  ∑ k, rowsInt (Vertices A) p d i k * columnsInt sets j k

theorem dotInt_cast {d : ℕ} (p : ℕ) (sets : A→Finset (Fin d)) (i j : Vertices A) :
    (dotInt p sets i j:ℚ)=dot (constructedRows (Vertices A) p d i) (columns (incidence sets) j) := by
  simp [dotInt,dot,rows_cast,columns_cast]

noncomputable def maxDot {d : ℕ} (p : ℕ) (sets : A→Finset (Fin d)) : ℕ :=
  (Finset.univ : Finset (Vertices A × Vertices A)).sup (fun ij => (dotInt p sets ij.1 ij.2).natAbs)

noncomputable def shiftC {d : ℕ} (p : ℕ) (sets : A→Finset (Fin d)) : ℕ :=
  1+2*maxDot p sets

noncomputable def graphInt {d : ℕ} (p : ℕ) (sets : A→Finset (Fin d)) (i j : Vertices A) : ℤ :=
  (shiftC p sets:ℤ)+dotInt p sets i j

noncomputable def graphNat {d : ℕ} (p : ℕ) (sets : A→Finset (Fin d)) (i j : Vertices A) : ℕ :=
  (graphInt p sets i j).toNat

theorem dot_bound {d : ℕ} (p : ℕ) (sets : A→Finset (Fin d)) (i j : Vertices A) :
    |dot (constructedRows (Vertices A) p d i) (columns (incidence sets) j)|≤(shiftC p sets:ℚ)/2 := by
  let f : Vertices A×Vertices A → ℕ := fun ij => (dotInt p sets ij.1 ij.2).natAbs
  have h := @Finset.le_sup ℕ (Vertices A×Vertices A) _ _ Finset.univ f (i,j) (Finset.mem_univ (i,j))
  change (dotInt p sets i j).natAbs≤maxDot p sets at h
  rw [←dotInt_cast]
  have h' : ((dotInt p sets i j).natAbs:ℚ)≤(maxDot p sets:ℚ) := by exact_mod_cast h
  rw [Nat.cast_natAbs,Int.cast_abs] at h'
  unfold shiftC
  push_cast
  linarith

theorem graphInt_cast {d : ℕ} (p : ℕ) (sets : A→Finset (Fin d)) (i j : Vertices A) :
    (graphInt p sets i j:ℚ)=adj (shiftC p sets) (constructedRows (Vertices A) p d) (columns (incidence sets)) i j := by
  simp [graphInt,adj,dotInt_cast]

theorem graphInt_positive {d : ℕ} (p : ℕ) (sets : A→Finset (Fin d)) (i j : Vertices A) :
    0<graphInt p sets i j := by
  have hC : (0:ℚ)<shiftC p sets := by unfold shiftC; positivity
  have hh := (adj_positive hC (dot_bound p sets) i j).1
  rw [←graphInt_cast] at hh
  exact_mod_cast hh

theorem graphNat_cast {d : ℕ} (p : ℕ) (sets : A→Finset (Fin d)) (i j : Vertices A) :
    (graphNat p sets i j:ℚ)=adj (shiftC p sets) (constructedRows (Vertices A) p d) (columns (incidence sets)) i j := by
  rw [←graphInt_cast]
  unfold graphNat
  have h := Int.toNat_of_nonneg (graphInt_positive p sets i j).le
  exact_mod_cast h

theorem graph_positive {d : ℕ} (p : ℕ) (sets : A→Finset (Fin d)) (i j : Vertices A) :
    0<graphNat p sets i j := by
  unfold graphNat
  have h := graphInt_positive p sets i j
  omega

theorem graph_row_regular {d : ℕ} (p : ℕ) (sets : A→Finset (Fin d)) (i : Vertices A) :
    (∑ j : Vertices A,graphNat p sets i j)=Fintype.card (Vertices A)*shiftC p sets := by
  have h := row_regular (C:=(shiftC p sets:ℚ)) (u:=constructedRows (Vertices A) p d)
    (columns_total (incidence sets)) i
  simp_rw [←graphNat_cast] at h
  exact_mod_cast h

theorem graph_column_regular {d : ℕ} (p : ℕ) (sets : A→Finset (Fin d)) (j : Vertices A) :
    (∑ i : Vertices A,graphNat p sets i j)=Fintype.card (Vertices A)*shiftC p sets := by
  have h := column_regular (C:=(shiftC p sets:ℚ)) (b:=columns (incidence sets))
    (constructed_centered (V:=Vertices A) p d) j
  simp_rw [←graphNat_cast] at h
  exact_mod_cast h

def NatLumpable {V L : Type*} [Fintype V] [DecidableEq L] (G : V→V→ℕ) (p : V→L) : Prop :=
  ∀ i j,p i=p j → ∀ a, (∑ k∈block p a,G i k) = ∑ k∈block p a,G j k

theorem natLumpable_iff {V L : Type*} [Fintype V] [DecidableEq L] (G : V→V→ℕ) (p : V→L) :
    NatLumpable G p ↔ Lumpable (fun i j => (G i j:ℚ)) p := by
  constructor
  · intro h i j hij a
    change (∑ k∈block p a,(G i k:ℚ))=∑ k∈block p a,(G j k:ℚ)
    exact_mod_cast h i j hij a
  · intro h i j hij a
    have hh := h i j hij a
    change (∑ k∈block p a,(G i k:ℚ))=∑ k∈block p a,(G j k:ℚ) at hh
    exact_mod_cast hh

theorem explicit_X3C_reduction {d : ℕ} [Nonempty A] (p : ℕ) [Fact p.Prime]
    (hp : Fintype.card (Vertices A)<p) (hdim : 2*d<Fintype.card (Vertices A))
    (sets : A→Finset (Fin d)) (hsets : ∀ i,(sets i).card=3) :
    (∃ l : Vertices A→Bool, NatLumpable (graphNat p sets) l ∧
      (∃ i j,i≠j ∧ l i=l j) ∧ (∃ i j,l i≠l j)) ↔ ∃ J,X3Cover sets J := by
  simp_rw [natLumpable_iff,graphNat_cast,←cover_incidence_iff]
  apply reduction_iff (incidence_nonzero sets hsets)
    (constructed_ordered p d (Fact.out (p:=p.Prime)).pos)
    (constructed_spanning p d hp)
  simpa using hdim

end MarkerLumping

namespace MarkerLumping
section RankTwo
variable {V L : Type*} [Fintype V] [DecidableEq V] [DecidableEq L]
set_option linter.unusedSectionVars false

def rankTwoAdj (C ε : ℚ) (v : V→ℚ) (i j : V) : ℚ := C+ε*v i*v j

theorem rankTwo_block_sum (C ε : ℚ) (v : V→ℚ) (i : V) (B : Finset V) :
    (∑ j∈B,rankTwoAdj C ε v i j)=B.card*C + ε*v i*(∑ j∈B,v j) := by
  simp [rankTwoAdj,Finset.sum_add_distrib,Finset.mul_sum,nsmul_eq_mul]

theorem rankTwo_structure {C ε : ℚ} {v : V→ℚ} (he : ε≠0) (p : V→L) :
    Lumpable (rankTwoAdj C ε v) p ↔
      (∀ i j,p i=p j → v i=v j) ∨ (∀ a,∑ k∈block p a,v k=0) := by
  constructor
  · intro h
    by_cases hsame : ∀ i j,p i=p j → v i=v j
    · exact Or.inl hsame
    · push Not at hsame
      obtain ⟨i,j,hij,hv⟩ := hsame
      refine Or.inr (fun a => ?_)
      have hh := h i j hij a
      rw [rankTwo_block_sum,rankTwo_block_sum,add_right_inj] at hh
      have hmul : ε*(v i-v j)*(∑ k∈block p a,v k)=0 := by linarith
      exact (mul_eq_zero.mp hmul).resolve_left (mul_ne_zero he (sub_ne_zero.mpr hv))
  · rintro (h|h) i j hij a
    · rw [rankTwo_block_sum,rankTwo_block_sum,h i j hij]
    · rw [rankTwo_block_sum,rankTwo_block_sum,h a]
      ring

def properSubset (S : Finset V) : Prop := S.Nonempty ∧ S≠univ

theorem rankTwo_distinct_iff {C ε : ℚ} {v : V→ℚ}
    (he : ε≠0) (hv : Function.Injective v) (hsum : ∑ i,v i=0)
    (hn : 3≤Fintype.card V) :
    (∃ p : V→Bool,Lumpable (rankTwoAdj C ε v) p ∧
      (∃ i j,i≠j ∧ p i=p j) ∧ (∃ i j,p i≠p j)) ↔
      ∃ S : Finset V, properSubset S ∧ ∑ i∈S,v i=0 := by
  classical
  constructor
  · rintro ⟨p,hL,⟨i,j,hij,hEq⟩,⟨x,y,hNe⟩⟩
    have hZ := ((rankTwo_structure he p).mp hL).resolve_left
      (fun h => hij (hv (h i j hEq)))
    refine ⟨block p (p x),⟨⟨x,mem_block.mpr rfl⟩,?_⟩,hZ (p x)⟩
    intro heq
    have hy : y∈block p (p x) := by rw [heq]; exact mem_univ _
    exact hNe (mem_block.mp hy).symm
  · rintro ⟨S,⟨hS,hproper⟩,hzero⟩
    let p (i : V) := decide (i∈S)
    have hTrue : block p true=S := by
      ext i
      simp [block,p]
    have hFalse : block p false=univ\S := by
      ext i
      simp [block,p]
    have hzero' : ∑ i∈univ\S,v i=0 := by
      have hh := Finset.sum_sdiff (s₁:=S) (s₂:=(univ:Finset V)) (fun _ _ => mem_univ _) (f:=v)
      rw [hzero,hsum,add_zero] at hh
      exact hh
    have hL : Lumpable (rankTwoAdj C ε v) p := by
      apply (rankTwo_structure he p).mpr
      right
      intro a
      cases a
      · rw [hFalse]; exact hzero'
      · rw [hTrue]; exact hzero
    obtain ⟨x,hx⟩ := hS
    have hnot : ∃ y, y∉S := by
      by_contra! h
      apply hproper
      ext y; simp [h y]
    obtain ⟨y,hy⟩ := hnot
    have hMerge : ∃ i j,i≠j ∧ p i=p j := by
      by_contra! hh
      have hinj : Function.Injective p := fun i j he => by_contra fun hne => hh i j hne he
      have hcard := Fintype.card_le_of_injective p hinj
      simp at hcard
      omega
    exact ⟨p,hL,hMerge,x,y,by simp [p,hx,hy]⟩

end RankTwo
end MarkerLumping

namespace MarkerLumping
variable {A L : Type*} [Fintype A] [DecidableEq A] [DecidableEq L]
set_option linter.unusedSectionVars false

theorem explicit_all_lumps {d : ℕ} (p : ℕ) [Fact p.Prime]
    (hp : Fintype.card (Vertices A)<p) (hdim : 2*d<Fintype.card (Vertices A))
    (sets : A→Finset (Fin d)) (hsets : ∀ i,(sets i).card=3)
    (l : Vertices A→L) (hL : NatLumpable (graphNat p sets) l)
    (hM : ∃ i j,i≠j ∧ l i=l j) (hN : ∃ i j,l i≠l j) :
    l first≠l second ∧ X3Cover sets (selected l) ∧
      (∀ i j,l i=l j ↔ labels (selected l) i=labels (selected l) j) := by
  rw [natLumpable_iff] at hL
  simp_rw [graphNat_cast] at hL
  rw [←cover_incidence_iff]
  exact lump_exactCover (incidence_nonzero sets hsets)
    (constructed_ordered p d (Fact.out (p:=p.Prime)).pos)
    (constructed_spanning p d hp) (by simpa using hdim) l hL hM hN

theorem canonical_labels_inv (l : Vertices A→Bool)
    (h₁ : l first=false) (h₂ : l second=true) : labels (selected l)=l := by
  funext v
  rcases v with i|b
  · cases he : l (Sum.inl i) <;> simp [labels,selected,h₁,he]
  · cases b
    · exact h₁.symm
    · exact h₂.symm

def CanonicalLump (G : Vertices A→Vertices A→ℕ) :=
  {l : Vertices A→Bool // NatLumpable G l ∧ l first=false ∧ l second=true}

noncomputable def coverEquivLump {d : ℕ} [Nonempty A] (p : ℕ) [Fact p.Prime]
    (hp : Fintype.card (Vertices A)<p) (hdim : 2*d<Fintype.card (Vertices A))
    (sets : A→Finset (Fin d)) (hsets : ∀ i,(sets i).card=3) :
    {J : Finset A // X3Cover sets J} ≃ CanonicalLump (graphNat p sets) where
  toFun J := ⟨labels J.val,by
    rw [natLumpable_iff]
    simp_rw [graphNat_cast]
    exact ⟨exactCover_lump ((cover_incidence_iff sets J.val).2 J.property) _ _,rfl,rfl⟩⟩
  invFun l := ⟨selected l.val,by
    have hM : ∃ i j,i≠j ∧ l.val i=l.val j := by
      let i : A := Classical.choice inferInstance
      cases he : l.val (Sum.inl i)
      · exact ⟨Sum.inl i,first,by simp [first],he.trans l.property.2.1.symm⟩
      · exact ⟨Sum.inl i,second,by simp [second],he.trans l.property.2.2.symm⟩
    have hN : ∃ i j,l.val i≠l.val j :=
      ⟨first,second,by rw [l.property.2.1,l.property.2.2]; decide⟩
    exact (explicit_all_lumps p hp hdim sets hsets l.val l.property.1 hM hN).2.1⟩
  left_inv J := Subtype.ext (labels_selected J.val)
  right_inv l := Subtype.ext (canonical_labels_inv l.val l.property.2.1 l.property.2.2)

end MarkerLumping

namespace MarkerLumping
set_option linter.unusedSectionVars false
set_option maxHeartbeats 1000000

theorem momentNat_bound (p n d : ℕ) (hp : 0<p) (hle : p≤2*n) (i : Fin n) (k : Fin d) :
    momentNat p n d i k ≤ 4*n^2 := by
  have hn : 1≤n := by omega
  have h1 : (i.val+1)^(k.val+1)%p < p := Nat.mod_lt _ hp
  have h2 : p*(i.val+1) ≤ p*n := Nat.mul_le_mul_left _ (by omega)
  have h3 : p*n ≤ (2*n)*n := Nat.mul_le_mul_right _ hle
  unfold momentNat
  nlinarith

theorem rowsInt_bound {V : Type*} [Fintype V] (p d : ℕ)
    (hp : 0<p) (hle : p≤2*Fintype.card V) (i : V) (k : Fin d) :
    (rowsInt V p d i k).natAbs≤4*(Fintype.card V)^3 := by
  let n := Fintype.card V
  let a : V→ℕ := fun v => momentNat p n d (Fintype.equivFin V v) k
  have ha : ∀ v,a v≤4*n^2 := fun v => momentNat_bound p n d hp hle _ _
  have h₁ : n*a i≤4*n^3 := by
    calc
      _ ≤ n*(4*n^2) := Nat.mul_le_mul_left _ (ha i)
      _ = _ := by ring
  have h₂ : (∑ v:V,a v)≤4*n^3 := by
    calc
      _ ≤ ∑ _v:V,4*n^2 := Finset.sum_le_sum (fun v _ => ha v)
      _ = _ := by simp [n]; ring
  have hh := Int.natAbs_coe_sub_coe_le_of_le h₁ h₂
  unfold rowsInt
  have hEq : ((n*a i:ℕ):ℤ)-((∑ v:V,a v:ℕ):ℤ) = n*(a i:ℤ)-∑ v:V,(a v:ℤ) := by push_cast; rfl
  rw [hEq] at hh
  exact hh

variable {A : Type*} [Fintype A] [DecidableEq A]

theorem columnsInt_bound {d : ℕ} (sets : A→Finset (Fin d)) (j : Vertices A) (k : Fin d) :
    (columnsInt sets j k).natAbs≤Fintype.card (Vertices A) := by
  have hn : 2 ≤ Fintype.card (Vertices A) := by simp [Vertices]
  rcases j with i|b
  · simp only [columnsInt,incidenceInt]
    split <;> norm_num
  · cases b
    · simp [columnsInt]
    · let a : A→ℕ := fun i => if k∈sets i then 1 else 0
      have h₁ : (1:ℕ)≤Fintype.card (Vertices A) := by omega
      have h₂ : (∑ i:A,a i)≤Fintype.card (Vertices A) := by
        calc
          _ ≤ ∑ _i:A,1 := Finset.sum_le_sum (fun i _ => by unfold a; split <;> omega)
          _ ≤ _ := by simp [Vertices]
      have hh := Int.natAbs_coe_sub_coe_le_of_le h₁ h₂
      have hEq : ((∑ i:A,a i:ℕ):ℤ)=∑ i:A,incidenceInt sets i k := by
        push_cast
        apply Finset.sum_congr rfl
        intro i _
        unfold a incidenceInt
        split <;> norm_num
      rw [hEq] at hh
      exact hh

theorem dotInt_bound {d : ℕ} (p : ℕ) (sets : A→Finset (Fin d))
    (hp : 0<p) (hle : p≤2*Fintype.card (Vertices A))
    (hd : d≤Fintype.card (Vertices A)) (i j : Vertices A) :
    (dotInt p sets i j).natAbs≤4*(Fintype.card (Vertices A))^5 := by
  let n := Fintype.card (Vertices A)
  unfold dotInt
  calc
    _ ≤ ∑ k:Fin d,(rowsInt (Vertices A) p d i k * columnsInt sets j k).natAbs :=
      Int.natAbs_sum_le _ _
    _ ≤ ∑ _k:Fin d,4*n^3*n := by
      apply Finset.sum_le_sum
      intro k _
      rw [Int.natAbs_mul]
      exact Nat.mul_le_mul (rowsInt_bound p d hp hle i k) (columnsInt_bound sets j k)
    _ = d*(4*n^3*n) := by simp
    _ ≤ n*(4*n^3*n) := Nat.mul_le_mul_right _ hd
    _ = _ := by ring

theorem shiftC_bound {d : ℕ} (p : ℕ) (sets : A→Finset (Fin d))
    (hp : 0<p) (hle : p≤2*Fintype.card (Vertices A))
    (hd : d≤Fintype.card (Vertices A)) :
    shiftC p sets≤1+8*(Fintype.card (Vertices A))^5 := by
  have h : maxDot p sets≤4*(Fintype.card (Vertices A))^5 := by
    unfold maxDot
    apply Finset.sup_le
    intro ij _
    exact dotInt_bound p sets hp hle hd ij.1 ij.2
  unfold shiftC
  omega

theorem explicit_arc_count_bound {d : ℕ} (p : ℕ) (sets : A→Finset (Fin d))
    (hp : 0<p) (hle : p≤2*Fintype.card (Vertices A))
    (hd : d≤Fintype.card (Vertices A)) :
    (∑ i:Vertices A,∑ j:Vertices A,graphNat p sets i j) ≤
      (Fintype.card (Vertices A))^2 * (1+8*(Fintype.card (Vertices A))^5) := by
  simp_rw [graph_row_regular]
  rw [Finset.sum_const,nsmul_eq_mul,Finset.card_univ,←Nat.mul_assoc,pow_two]
  exact Nat.mul_le_mul_left _ (shiftC_bound p sets hp hle hd)

theorem exists_explicit_reduction {d : ℕ} [Nonempty A] (hdim : 2*d<Fintype.card (Vertices A))
    (sets : A→Finset (Fin d)) (hsets : ∀ i,(sets i).card=3) :
    ∃ G : Vertices A→Vertices A→ℕ, ∃ k : ℕ,
      (∀ i j,0<G i j) ∧ (∀ i,∑ j,G i j=k) ∧ (∀ j,∑ i,G i j=k) ∧
      (∑ i,∑ j,G i j) ≤ (Fintype.card (Vertices A))^2*(1+8*(Fintype.card (Vertices A))^5) ∧
      ((∃ l : Vertices A→Bool,NatLumpable G l ∧
        (∃ i j,i≠j ∧ l i=l j) ∧ (∃ i j,l i≠l j)) ↔ ∃ J,X3Cover sets J) := by
  let n := Fintype.card (Vertices A)
  have hn : n≠0 := Fintype.card_ne_zero
  obtain ⟨p,hp,hlt,hle⟩ := Nat.bertrand n hn
  letI : Fact p.Prime := ⟨hp⟩
  exact ⟨graphNat p sets,n*shiftC p sets,graph_positive p sets,graph_row_regular p sets,
    graph_column_regular p sets,explicit_arc_count_bound p sets hp.pos hle (by omega),
    explicit_X3C_reduction p hlt hdim sets hsets⟩

end MarkerLumping

namespace MarkerLumping
variable {A : Type*} [Fintype A] [DecidableEq A]
set_option linter.unusedSectionVars false

def copiedSets {d t : ℕ} (sets : A→Finset (Fin d)) (i : A×Fin t) : Finset (Fin d) :=
  sets i.1

theorem copied_cover_project {d t : ℕ} (sets : A→Finset (Fin d)) {J : Finset (A×Fin t)}
    (hJ : X3Cover (copiedSets sets) J) : X3Cover sets (J.image Prod.fst) := by
  intro k
  have he : (J.image Prod.fst).filter (fun i => k∈sets i) =
      (J.filter (fun i => k∈copiedSets sets i)).image Prod.fst := by
    ext i
    simp only [Finset.mem_filter,Finset.mem_image,copiedSets]
    constructor
    · rintro ⟨⟨j,hj,rfl⟩,hk⟩
      exact ⟨j,⟨hj,hk⟩,rfl⟩
    · rintro ⟨j,⟨hj,hk⟩,rfl⟩
      exact ⟨⟨j,hj,rfl⟩,hk⟩
  rw [he]
  obtain ⟨x,hx⟩ := Finset.card_eq_one.mp (hJ k)
  rw [hx,Finset.image_singleton,Finset.card_singleton]

theorem copied_cover_lift {d t : ℕ} (ht : 0<t) (sets : A→Finset (Fin d)) {J : Finset A}
    (hJ : X3Cover sets J) : ∃ J' : Finset (A×Fin t), X3Cover (copiedSets sets) J' := by
  let e : A ↪ A×Fin t := ⟨fun i => (i,⟨0,ht⟩),fun i j h => congrArg Prod.fst h⟩
  refine ⟨J.map e,fun k => ?_⟩
  have he : (J.map e).filter (fun i => k∈copiedSets sets i) =
      (J.filter (fun i => k∈sets i)).map e := by
    ext x
    simp only [Finset.mem_filter,Finset.mem_map]
    constructor
    · rintro ⟨⟨i,hi,rfl⟩,hk⟩
      exact ⟨i,⟨hi,hk⟩,rfl⟩
    · rintro ⟨i,⟨hi,hk⟩,rfl⟩
      exact ⟨⟨i,hi,rfl⟩,hk⟩
  rw [he,Finset.card_map]
  exact hJ k

theorem copied_cover_iff {d t : ℕ} (ht : 0<t) (sets : A→Finset (Fin d)) :
    (∃ J : Finset (A×Fin t),X3Cover (copiedSets sets) J) ↔ ∃ J : Finset A,X3Cover sets J := by
  constructor
  · rintro ⟨J,hJ⟩
    exact ⟨J.image Prod.fst,copied_cover_project sets hJ⟩
  · rintro ⟨J,hJ⟩
    exact copied_cover_lift ht sets hJ

/-- Polynomial padding of any nonempty indexed exact-cover instance. The
unasserted complexity-class bridge is the usual X3C reduction. -/
theorem padded_explicit_X3C {d : ℕ} [Nonempty A] (sets : A→Finset (Fin d))
    (hsets : ∀ i,(sets i).card=3) :
    let V := Vertices (A×Fin (2*d+2))
    ∃ G : V→V→ℕ, ∃ k : ℕ,
      (∀ i j,0<G i j) ∧ (∀ i,∑ j,G i j=k) ∧ (∀ j,∑ i,G i j=k) ∧
      (∑ i,∑ j,G i j)≤(Fintype.card V)^2*(1+8*(Fintype.card V)^5) ∧
      ((∃ l : V→Bool,NatLumpable G l ∧ (∃ i j,i≠j ∧ l i=l j) ∧
        (∃ i j,l i≠l j)) ↔ ∃ J,X3Cover sets J) := by
  let t := 2*d+2
  have ht : 0<t := by dsimp [t]; omega
  letI : Nonempty (Fin t) := ⟨⟨0,ht⟩⟩
  have hd : 2*d<Fintype.card (Vertices (A×Fin t)) := by
    have hA : 0<Fintype.card A := Fintype.card_pos
    simp [Vertices,t]
    nlinarith
  obtain ⟨G,k,hpos,hr,hc,ha,h⟩ := exists_explicit_reduction (A:=A×Fin t) hd
    (copiedSets sets) (fun i => hsets i.1)
  exact ⟨G,k,hpos,hr,hc,ha,h.trans (copied_cover_iff ht sets)⟩

end MarkerLumping

#print axioms MarkerLumping.mem_block
#print axioms MarkerLumping.block_formula
#print axioms MarkerLumping.block_constraint
#print axioms MarkerLumping.block_zero_lump
#print axioms MarkerLumping.span_annihilator
#print axioms MarkerLumping.strict_dot_nonzero
#print axioms MarkerLumping.nonmarker_block_impossible
#print axioms MarkerLumping.only_marker_labels
#print axioms MarkerLumping.markers_distinct
#print axioms MarkerLumping.large_marker_block
#print axioms MarkerLumping.all_block_zero
#print axioms MarkerLumping.columns_total
#print axioms MarkerLumping.first_block_sum
#print axioms MarkerLumping.second_block_sum
#print axioms MarkerLumping.labels_selected
#print axioms MarkerLumping.labels_regular
#print axioms MarkerLumping.labels_merge
#print axioms MarkerLumping.exactCover_lump
#print axioms MarkerLumping.columns_nonmarker
#print axioms MarkerLumping.lump_exactCover
#print axioms MarkerLumping.reduction_iff
#print axioms MarkerLumping.centered_total
#print axioms MarkerLumping.centered_ordered
#print axioms MarkerLumping.centered_spanning
#print axioms MarkerLumping.row_regular
#print axioms MarkerLumping.column_regular
#print axioms MarkerLumping.adj_positive
#print axioms MarkerLumping.functional_dot
#print axioms MarkerLumping.annihilator_spanning
#print axioms MarkerLumping.moment_ordered
#print axioms MarkerLumping.augmented_mod
#print axioms MarkerLumping.augmented_det
#print axioms MarkerLumping.augmentedRat_det
#print axioms MarkerLumping.augmentedRat_apply_zero
#print axioms MarkerLumping.augmentedRat_apply_succ
#print axioms MarkerLumping.moment_spanning
#print axioms MarkerLumping.ordered_pullback
#print axioms MarkerLumping.spanning_pullback
#print axioms MarkerLumping.constructed_ordered
#print axioms MarkerLumping.constructed_spanning
#print axioms MarkerLumping.constructed_centered
#print axioms MarkerLumping.cover_incidence_iff
#print axioms MarkerLumping.incidence_nonzero
#print axioms MarkerLumping.columns_cast
#print axioms MarkerLumping.rows_cast
#print axioms MarkerLumping.dotInt_cast
#print axioms MarkerLumping.dot_bound
#print axioms MarkerLumping.graphInt_cast
#print axioms MarkerLumping.graphInt_positive
#print axioms MarkerLumping.graphNat_cast
#print axioms MarkerLumping.graph_positive
#print axioms MarkerLumping.graph_row_regular
#print axioms MarkerLumping.graph_column_regular
#print axioms MarkerLumping.natLumpable_iff
#print axioms MarkerLumping.explicit_X3C_reduction
#print axioms MarkerLumping.rankTwo_block_sum
#print axioms MarkerLumping.rankTwo_structure
#print axioms MarkerLumping.rankTwo_distinct_iff
#print axioms MarkerLumping.explicit_all_lumps
#print axioms MarkerLumping.canonical_labels_inv
#print axioms MarkerLumping.momentNat_bound
#print axioms MarkerLumping.rowsInt_bound
#print axioms MarkerLumping.columnsInt_bound
#print axioms MarkerLumping.dotInt_bound
#print axioms MarkerLumping.shiftC_bound
#print axioms MarkerLumping.explicit_arc_count_bound
#print axioms MarkerLumping.exists_explicit_reduction
#print axioms MarkerLumping.copied_cover_project
#print axioms MarkerLumping.copied_cover_lift
#print axioms MarkerLumping.copied_cover_iff
#print axioms MarkerLumping.padded_explicit_X3C
