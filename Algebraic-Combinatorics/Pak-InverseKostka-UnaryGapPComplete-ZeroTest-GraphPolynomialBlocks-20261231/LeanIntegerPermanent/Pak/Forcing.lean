import Pak.Coefficient
namespace Pak
open MvPolynomial
abbrev Idx (d e : ℕ) := Sum (Fin d) (Fin e × Fin 2)
structure Layout (d e n M : ℕ) where
  u : Fin e → ℕ
  v : Fin e → ℕ
  uv : ∀ j, 0 < u j ∧ u j < v j ∧ v j ≤ M
  gap : Fin d → ℕ
  gap_pos : ∀ i, 0 < gap i
  gap_le : ∀ i, gap i ≤ n
  active_le : ∀ j : Fin e, q M j (u j) (v j) ≤ n
  col_injective : Function.Injective (fun x : Idx d e => match x with
    | .inl i => gap i
    | .inr (j,k) => if k = 0 then p M j else q M j (u j) (v j))

namespace Layout
variable {d e n M : ℕ} (L : Layout d e n M)
def column : Idx d e → ℕ
  | .inl i => L.gap i
  | .inr (j,k) => if k=0 then p M j else q M j (L.u j) (L.v j)
def offset : Idx d e → ℤ
  | .inl i => dummy n M d i
  | .inr (j,k) => active n M j (if k=0 then L.u j else L.v j)
def index (i j : Idx d e) : ℤ := L.offset i + L.column j
def targetDummy (i : Fin d) : ℤ := L.index (.inl i) (.inl i)
noncomputable def target (α : Fin M → ℕ) : ℤ →₀ ℕ :=
  (∑ i, Finsupp.single (L.targetDummy i) 1) +
  ∑ t : Fin M, (Finsupp.single (C n M-(t.val+1:ℤ)) (α t) +
                Finsupp.single (C n M+(t.val+1:ℤ)) (α t))

def good : Idx d e → Idx d e → Prop
  | .inl i, .inl j => i=j
  | .inr (i,_), .inr (j,_) => i=j
  | _, _ => False

theorem column_bounds (i : Idx d e) : 0 < L.column i ∧ L.column i ≤ n := by
  cases i with
  | inl i => exact ⟨L.gap_pos i,L.gap_le i⟩
  | inr a =>
    rcases a with ⟨j,k⟩
    have h := L.active_le j
    have hq : p M j ≤ q M j (L.u j) (L.v j) := by unfold q; omega
    have hp : 0 < p M j := by unfold p; omega
    simp only [column]
    split <;> omega

theorem support_target (α : Fin M → ℕ) (x : ℤ) (hx : 0 < L.target α x) :
    (∃ i, x = L.targetDummy i) ∨ (C n M-M ≤ x ∧ x ≤ C n M+M) := by
  classical
  by_contra! h
  obtain ⟨hd,ha⟩ := h
  have hzero : L.target α x = 0 := by
    unfold target
    simp only [Finsupp.add_apply, Finsupp.coe_finset_sum, Finset.sum_apply]
    have h₁ : (∑ i : Fin d, (Finsupp.single (L.targetDummy i) 1) x) = 0 := by
      apply Finset.sum_eq_zero
      intro i _
      simp [(hd i).symm]
    rw [h₁, zero_add]
    apply Finset.sum_eq_zero
    intro t _
    have hlt : (t.val+1:ℤ) ≤ M := by have := t.isLt; omega
    have hpos : (0:ℤ) ≤ t.val+1 := by positivity
    have hn1 : C n M-(t.val+1:ℤ) ≠ x := by omega
    have hn2 : C n M+(t.val+1:ℤ) ≠ x := by omega
    simp only [Finsupp.single_apply, if_neg hn1, if_neg hn2, add_zero]
  omega

theorem dummy_forced (α : Fin M → ℕ) (σ : Equiv.Perm (Idx d e))
    (hσ : counts (fun i => L.index (σ i) i) = L.target α) (i : Fin d) :
    σ (.inl i) = .inl i := by
  have hb := L.column_bounds (σ.symm (.inl i))
  have h := count_positive (fun k => L.index (σ k) k) (σ.symm (.inl i))
  rw [hσ, σ.apply_symm_apply] at h
  have hh := L.support_target α _ h
  have hbase : L.offset (.inl i) = dummy n M d i := rfl
  unfold index at hh
  rw [hbase] at hh
  have hdhigh : C n M + M < dummy n M d i + L.column (σ.symm (.inl i)) := by
    unfold dummy
    have hnon : (0:ℤ) ≤ (↑(d-i.val):ℤ)*(n+1) := by positivity
    omega
  rcases hh with ⟨k,hk⟩ | ⟨_,hhigh⟩
  · have hg := L.column_bounds (.inl k)
    change dummy n M d i + L.column (σ.symm (.inl i)) =
      dummy n M d k + L.column (.inl k) at hk
    have hi : i=k := by
      apply Fin.ext
      by_contra! hn
      rcases lt_or_gt_of_ne hn with hlt|hlt
      · have hgap := dummy_gap (n:=n) (M:=M) (d:=d) hlt (Nat.le_of_lt k.isLt)
        omega
      · have hgap := dummy_gap (n:=n) (M:=M) (d:=d) hlt (Nat.le_of_lt i.isLt)
        omega
    subst k
    have he : L.column (σ.symm (.inl i)) = L.column (.inl i) := by omega
    have he' : σ.symm (.inl i) = .inl i := L.col_injective (by exact he)
    exact (σ.symm_apply_eq).mp he' |>.symm
  · omega

theorem all_forced (α : Fin M → ℕ) (σ : Equiv.Perm (Idx d e))
    (hσ : counts (fun i => L.index (σ i) i) = L.target α) :
    ∀ i, good (σ i) i := by
  intro i
  cases i with
  | inl i => rw [L.dummy_forced α σ hσ i]; rfl
  | inr a =>
    rcases a with ⟨j,k⟩
    generalize he : σ (.inr (j,k)) = x
    cases x with
    | inl i =>
      have hh := σ.injective (he.trans (L.dummy_forced α σ hσ i).symm)
      contradiction
    | inr a =>
      rcases a with ⟨s,t⟩
      change s=j
      have h := count_positive (fun i => L.index (σ i) i) (.inr (j,k))
      rw [hσ, he] at h
      have hh := L.support_target α _ h
      have ha := L.column_bounds (.inr (j,k))
      let tag := if t=0 then L.u s else L.v s
      have htag : tag≤M := by have := L.uv s; unfold tag; split <;> omega
      have hind : L.index (.inr (s,t)) (.inr (j,k)) =
        active n M s tag + L.column (.inr (j,k)) := rfl
      rw [hind] at hh
      rcases hh with ⟨i,hi⟩ | hb
      · have hh := active_below_dummy (M:=M) (d:=d) (i:=i.val) (j:=s.val) (t:=tag) ha.2
        have hg := L.column_bounds (.inl i)
        change active n M s tag + L.column (.inr (j,k)) =
          dummy n M d i + L.column (.inl i) at hi
        omega
      · apply Fin.ext
        by_contra! hn
        rcases lt_or_gt_of_ne hn with hlt|hlt
        · have hp : p M j ≤ L.column (.inr (j,k)) := by
            simp only [column, q]
            split <;> omega
          have hh := later_outside (n:=n) hlt htag hp
          omega
        · have hq : L.column (.inr (j,k)) ≤ q M j (L.u j) (L.v j) := by
            simp only [column, q]
            split <;> omega
          have hv := L.uv j
          have hh := earlier_outside (n:=n) (t:=tag) hlt (by omega : L.u j≤M) hv.2.2 hq
          omega
end Layout
end Pak

#print axioms Pak.Idx
#print axioms Pak.Layout
#print axioms Pak.Layout.column
#print axioms Pak.Layout.offset
#print axioms Pak.Layout.index
#print axioms Pak.Layout.targetDummy
#print axioms Pak.Layout.target
#print axioms Pak.Layout.good
#print axioms Pak.Layout.column_bounds
#print axioms Pak.Layout.support_target
#print axioms Pak.Layout.dummy_forced
#print axioms Pak.Layout.all_forced
