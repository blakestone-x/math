import Outages
import Fill

/-! Keep the original preimage when filling the degree budget.
The two conditions below are imposed on the same connection set. -/
namespace Robust
open Finset Transfer
set_option maxHeartbeats 900000

def Strong (N D m : ℕ) : Prop :=
  ∃ T : Finset (ZMod N), 0 ∉ T ∧ (∀ a ∈ T, -a ∈ T) ∧ T.card = D ∧
    (∃ z : ZMod N, z ∉ insert 0 T) ∧
    (∀ z : ZMod N, ∃ J : Finset (ZMod N), J.card = 2*m ∧ ∀ a ∈ J, Via T z a) ∧
    (∀ (F : Finset (ZMod N)), F.card < m →
      ∀ z, ∃ a, Via T z a ∧ Safe F a ∧ Safe F (z-a))

variable {n : ℕ} [NeZero n]

-- Adapted from Transfer.finish, retaining the subset proof.
theorem pad (d : ℕ) (hd : d+1 < n) (hn : n%2 = 0)
    (S : Finset (ZMod n)) (hs : ∀ x ∈ S, -x ∈ S) (hf : ∀ x ∈ S, -x ≠ x)
    (hc : S.card+1 < d) :
    ∃ U : Finset (ZMod n), S ⊆ U ∧ 0 ∉ U ∧ (∀ x ∈ U, -x ∈ U) ∧ U.card = d := by
  obtain ⟨h0,hi⟩ := halves hn
  have hnone : (0:ZMod n) ∉ S := fun h => hf _ h neg_zero
  have ht : ∀ x ∈ insert (half n) S, -x ∈ insert (half n) S := by
    intro x hx
    rcases mem_insert.mp hx with rfl|h
    · exact mem_insert.mpr (.inl hi)
    · exact mem_insert.mpr (.inr (hs _ h))
  let D := d+1-d%2
  obtain ⟨T,sub,no,sym,sz⟩ := Cubic.pad n D (by unfold D; omega)
    (by unfold D; omega) (insert (half n) S) (by simp [hnone,Ne.symm h0]) ht
    (by have := card_insert_le (half n) S; unfold D; omega)
  by_cases h : d%2=1
  · exact ⟨T,(subset_insert _ S).trans sub,no,sym,by unfold D at sz;omega⟩
  refine ⟨T.erase (half n),?_,fun a => no (mem_erase.mp a).2,?_,?_⟩
  · intro x hx
    refine mem_erase.mpr ⟨?_,sub (mem_insert_of_mem hx)⟩
    intro e
    subst x
    exact hf _ hx hi
  · intro x hx
    obtain ⟨hne,hx⟩ := mem_erase.mp hx
    refine mem_erase.mpr ⟨?_,sym _ hx⟩
    intro e
    exact hne (by rw [← neg_neg x,e,hi])
  · rw [card_erase_of_mem (sub (mem_insert_self _ _))]
    unfold D at sz
    omega

theorem secure {m D : ℕ} [NeZero m] (S : Finset (ZMod n)) (big : 16 < n)
    (sym : ∀ x ∈ S, -x ∈ S) (free : ∀ x ∈ S, -x ≠ x)
    (cov : ∀ t : ZMod n, ∃ x ∈ S, ∃ y ∈ S, x ≠ y ∧ x+y=t)
    (hn : n%2=0) (count : S.card+1 < D/m) (hd : D+1 < m*n) :
    Strong (m*n) D m := by
  have size : (pre m S).card + 1 < D := by
    rw [pre_card]
    have g := (Nat.mul_le_mul_left m (show S.card+2 ≤ D/m by omega)).trans (Nat.mul_div_le D m)
    have := NeZero.pos m
    rw [mul_add,mul_two] at g
    omega
  have a : ∀ x ∈ pre m S, -x ∈ pre m S := by
    intro x hx
    rw [mem_pre,map_neg]
    exact sym _ (mem_pre.mp hx)
  have b : ∀ x ∈ pre m S, -x ≠ x := by
    intro x hx e
    exact free _ (mem_pre.mp hx) ((map_neg (red m n) x).symm.trans (congrArg (red m n) e))
  have ev : m*n%2=0 := Nat.mod_eq_zero_of_dvd (dvd_mul_of_dvd_right (Nat.dvd_of_mod_eq_zero hn) _)
  obtain ⟨T,sub,h0,hs,ht⟩ := pad D hd ev _ a b size
  have mono (z x) (v : Via (pre m S) z x) : Via T z x := ⟨sub v.1,sub v.2⟩
  refine ⟨T,h0,hs,ht,?_,?_,?_⟩
  · by_contra! h
    have h' := card_le_card (show univ ⊆ insert (0:ZMod (m*n)) T from fun x _ => h x)
    rw [card_univ,ZMod.card,card_insert_of_notMem h0,ht] at h'
    omega
  · intro z
    obtain ⟨J,c,t⟩ := two_fibers S z cov
    exact ⟨J,c,fun x hx => mono _ _ (t _ hx)⟩
  · intro F hf z
    obtain ⟨x,hx,h⟩ := outages S big cov sym free z F hf
    exact ⟨x,mono _ _ hx,h⟩

theorem Strong.graph {N D m : ℕ} (hm : 0<m) (h : Strong N D m) :
    Lewis.ExactTwo N D := by
  obtain ⟨T,no,s,c,e,_,out⟩ := h
  refine ⟨T,no,s,c,?_,e⟩
  intro z
  obtain ⟨a,⟨ha,hb⟩,_⟩ := out ∅ (by simpa) z
  exact ⟨a,mem_insert_of_mem ha,z-a,mem_insert_of_mem hb,add_sub_cancel _ _⟩

#print axioms secure
#print axioms Strong.graph
end Robust
