import Mathlib.Tactic
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Group.Fin.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.BigOperators



namespace Crossing
open Classical
variable {I:Type*} {d:ℕ}
def above (p:I→Fin d→ℤ) (h:I→ℤ) (i j:I) : Prop :=
  h j<h i ∨ ∃ a,p j a<p i a
def bigAbove (p:I→Fin d→ℤ) (h:I→ℤ) (i j:I) : Prop :=
  h j+2≤h i ∨ ∃ a,p j a+2≤p i a
def valid (p:I→Fin d→ℤ) (h:I→ℤ) : Prop :=
  ∀ i j,i≠j→above p h i j ∧ above p h j i ∧ ¬(bigAbove p h i j ∧ bigAbove p h j i)
def short (p:I→Fin d→ℤ) (h:I→ℤ) (i j:I) : Prop :=
  h i=h j+1 ∧ ∀ a,p i a≤p j a
def long (p:I→Fin d→ℤ) (h:I→ℤ) (i j:I) : Prop :=
  h j=h i+1 ∧ ∃ a,p j a+2≤p i a
def edge (p:I→Fin d→ℤ) (h:I→ℤ) (i j:I) : Prop := short p h i j ∨ long p h i j
def walk (R:I→I→Prop) : ℕ→I→I→Prop
  | 0,i,j=>i=j
  | n+1,i,j=>∃ k,R i k ∧ walk R n k j
theorem walk_cons (R:I→I→Prop) {n:ℕ} {i j k:I} (h:R i j) (w:walk R n j k) : walk R (n+1) i k :=
  ⟨j,h,w⟩
theorem walk_append {R:I→I→Prop} {m n:ℕ} {i j k:I} (h:walk R m i j) (H:walk R n j k) :
    walk R (m+n) i k := by
  induction m generalizing i with
  | zero=>subst i; simpa using H
  | succ m ih=>
    obtain ⟨l,hl,hw⟩:=h
    rw [Nat.succ_add]
    exact ⟨l,hl,ih hw⟩
def reach (R:I→I→Prop) (i j:I) : Prop := ∃ n,walk R n i j
theorem reach_refl (R:I→I→Prop) (i:I) : reach R i i := ⟨0,rfl⟩
theorem reach_closed {R:I→I→Prop} {i j k:I} (h:reach R i j) (H:R j k) : reach R i k := by
  obtain ⟨n,hn⟩:=h
  exact ⟨n+1,walk_append hn (show walk R 1 j k from ⟨k,H,rfl⟩)⟩
noncomputable def shift (h:I→ℤ) (S:Set I) (i:I) : ℤ := h i-(if i∈S then 1 else 0)
theorem valid_shift_one_side {p:I→Fin d→ℤ} {h:I→ℤ} {S:Set I} (hv:valid p h)
    (hc:∀ i∈S,∀ j,edge p h i j→j∈S) {i j:I} (hi:i∈S) (hj:j∉S) :
    above p (shift h S) i j ∧ above p (shift h S) j i ∧ ¬(bigAbove p (shift h S) i j ∧ bigAbove p (shift h S) j i) := by
  have hn:i≠j:=fun H=>hj (H ▸ hi)
  obtain ⟨h1,h2,h3⟩:=hv i j hn
  unfold above bigAbove at *
  simp only [shift,if_pos hi,if_neg hj,sub_zero]
  refine ⟨?_,?_,?_⟩
  · rcases h1 with h1|h1
    · by_cases hlt:h j<h i-1
      · exact Or.inl hlt
      · right
        by_contra H
        push Not at H
        have Hs:short p h i j:=⟨by omega,fun a=>H a⟩
        exact hj (hc i hi j (Or.inl Hs))
    · exact Or.inr h1
  · rcases h2 with h2|h2
    · exact Or.inl (by omega)
    · exact Or.inr h2
  · rintro ⟨hp1,hp2⟩
    have ho1:h j+2≤h i ∨ ∃ a,p j a+2≤p i a:=by
      rcases hp1 with hp1|hp1
      · exact Or.inl (by omega)
      · exact Or.inr hp1
    by_cases ho2:h i+2≤h j ∨ ∃ a,p i a+2≤p j a
    · exact h3 ⟨ho1,ho2⟩
    · rcases hp2 with hp2|hp2
      · have he:h j=h i+1:=by
          have H:¬h i+2≤h j:=fun H=>ho2 (Or.inl H)
          omega
        have hex:∃ a,p j a+2≤p i a:=by
          rcases ho1 with H|H
          · omega
          · exact H
        exact hj (hc i hi j (Or.inr ⟨he,hex⟩))
      · exact ho2 (Or.inr hp2)
theorem valid_shift {p:I→Fin d→ℤ} {h:I→ℤ} {S:Set I} (hv:valid p h)
    (hc:∀ i∈S,∀ j,edge p h i j→j∈S) :
    valid p (shift h S) := by
  intro i j hn
  by_cases hi:i∈S <;> by_cases hj:j∈S
  · simpa only [above,bigAbove,shift,if_pos hi,if_pos hj,sub_lt_sub_iff_right,show ∀ a b:ℤ,a-1+2≤b-1↔a+2≤b by intros; omega] using hv i j hn
  · exact valid_shift_one_side hv hc hi hj
  · obtain ⟨H1,H2,H3⟩:=valid_shift_one_side hv hc hj hi
    exact ⟨H2,H1,fun h=>H3 ⟨h.2,h.1⟩⟩
  · simpa [above,bigAbove,shift,hi,hj] using hv i j hn
theorem valid_translate {p:I→Fin d→ℤ} {h:I→ℤ} (hv:valid p h) (c:ℤ) :
    valid p (fun i=>h i+c) := by
  intro i j hn
  simpa [above,bigAbove,add_lt_add_iff_right,show ∀ a b:ℤ,a+c+2≤b+c↔a+2≤b by intros; omega] using hv i j hn
variable [Fintype I]
noncomputable def cost (h:I→ℤ) : ℕ := ∑ i,(h i).toNat
theorem normalize_height {p:I→Fin d→ℤ} {h:I→ℤ} (hv:valid p h) :
    ∃ h':I→ℤ,valid p h' ∧ ∀ i,0≤h' i := by
  let C:ℤ:=∑ i,(h i).natAbs
  refine ⟨fun i=>h i+C,valid_translate hv C,?_⟩
  intro i
  have H:(Int.natAbs (h i):ℤ)≤C:=Finset.single_le_sum (f:=fun j=>(Int.natAbs (h j):ℤ)) (fun _ _=>Int.natCast_nonneg _) (Finset.mem_univ i)
  change 0≤h i+C
  omega
theorem shift_cost_lt {h:I→ℤ} {S:Set I} (_hn:∀ i,0≤h i) (hs:∀ i∈S,0<h i) (hS:S.Nonempty) :
    cost (shift h S)<cost h := by
  unfold cost
  obtain ⟨i,hi⟩:=hS
  apply Finset.sum_lt_sum
  · intro j _
    by_cases hj:j∈S
    · simp [shift,hj]
    · simp [shift,hj]
  · exact ⟨i,Finset.mem_univ i,by simp [shift,hi]; have H:=hs i hi; omega⟩
theorem compressed_family {p:I→Fin d→ℤ} {h:I→ℤ} (hv:valid p h) :
    ∃ H:I→ℤ,valid p H∧(∀ i,0≤H i)∧∀ i,∃ j,H j=0∧reach (edge p H) i j := by
  obtain ⟨h0,hv0,hn0⟩:=normalize_height hv
  let P:=fun n:ℕ=>∃ H:I→ℤ,valid p H∧(∀ i,0≤H i)∧cost H=n
  have hex:∃ n,P n:=⟨cost h0,h0,hv0,hn0,rfl⟩
  obtain ⟨H,hvH,hnH,hmin⟩:=Nat.find_spec hex
  refine ⟨H,hvH,hnH,?_⟩
  intro i
  by_contra Hbad
  let S:Set I:={j|reach (edge p H) i j}
  have hnonempty:S.Nonempty:=⟨i,reach_refl _ _⟩
  have hs:∀ j∈S,0<H j:=by
    intro j hj
    have hn:0≤H j:=hnH j
    by_contra h
    exact Hbad ⟨j,by omega,hj⟩
  have hclosed:∀ j∈S,∀ k,edge p H j k→k∈S:=fun _ hj _ hk=>reach_closed hj hk
  have hv':valid p (shift H S):=valid_shift hvH hclosed
  have hn':∀ j,0≤shift H S j:=by
    intro j
    by_cases hj:j∈S
    · simp [shift,hj]; have H:=hs j hj; omega
    · simp [shift,hj,hnH]
  have hlt:=shift_cost_lt hnH hs hnonempty
  have Hle:=Nat.find_min' hex (show P (cost (shift H S)) from ⟨_,hv',hn',rfl⟩)
  omega
end Crossing

#print axioms Crossing.above
#print axioms Crossing.bigAbove
#print axioms Crossing.valid
#print axioms Crossing.short
#print axioms Crossing.long
#print axioms Crossing.edge
#print axioms Crossing.walk
#print axioms Crossing.walk_cons
#print axioms Crossing.walk_append
#print axioms Crossing.reach
#print axioms Crossing.reach_refl
#print axioms Crossing.reach_closed
#print axioms Crossing.shift
#print axioms Crossing.valid_shift_one_side
#print axioms Crossing.valid_shift
#print axioms Crossing.valid_translate
#print axioms Crossing.cost
#print axioms Crossing.normalize_height
#print axioms Crossing.shift_cost_lt
#print axioms Crossing.compressed_family
