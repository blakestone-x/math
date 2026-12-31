import Mathlib.Tactic
import Mathlib.LinearAlgebra.Dual.Lemmas

namespace MRDRec
open scoped BigOperators
set_option linter.unusedSectionVars false

variable {F M : Type*} [Field F] [AddCommGroup M] [Module F M]

def envelope (G : ℕ → M) (L : ℕ) : Submodule F M :=
  Submodule.span F (Set.range fun i : Fin L => G i.val)

def singleRows (G : ℕ → M) (k h t : ℕ) (eta : ℕ → F) : Set M :=
  {x | (∃ i j : ℕ, i < k ∧ i ≠ h ∧ j ≤ t ∧ x = G (i+j)) ∨
    (∃ j : ℕ, j ≤ t ∧ x = G (h+j) + eta j • G (k-1+t+j))}

def singleSum (G : ℕ → M) (k h t : ℕ) (eta : ℕ → F) : Submodule F M :=
  Submodule.span F (singleRows G k h t eta)

theorem envelope_mem (G : ℕ → M) {L i : ℕ} (hi : i < L) :
    G i ∈ envelope (F := F) G L := Submodule.subset_span ⟨⟨i,hi⟩,rfl⟩

theorem pure_mem (G : ℕ → M) (k h t : ℕ) (eta : ℕ → F) {i j : ℕ}
    (hi : i < k) (hne : i ≠ h) (hj : j ≤ t) :
    G (i+j) ∈ singleSum G k h t eta :=
  Submodule.subset_span (Or.inl ⟨i,j,hi,hne,hj,rfl⟩)

theorem mixed_mem (G : ℕ → M) (k h t : ℕ) (eta : ℕ → F) {j : ℕ}
    (hj : j ≤ t) :
    G (h+j) + eta j • G (k-1+t+j) ∈ singleSum G k h t eta :=
  Submodule.subset_span (Or.inr ⟨j,hj,rfl⟩)

theorem isolate_tail (G : ℕ → M) (k h t : ℕ) (eta : ℕ → F) {j : ℕ}
    (hj : j ≤ t) (he : eta j ≠ 0) (hh : G (h+j) ∈ singleSum G k h t eta) :
    G (k-1+t+j) ∈ singleSum G k h t eta := by
  have hm := (singleSum G k h t eta).sub_mem (mixed_mem G k h t eta hj) hh
  rw [add_sub_cancel_left] at hm
  have hm' := (singleSum G k h t eta).smul_mem (eta j)⁻¹ hm
  simpa [smul_smul,he] using hm'

theorem isolate_hook (G : ℕ → M) (k h t : ℕ) (eta : ℕ → F) {j : ℕ}
    (hj : j ≤ t) (hh : G (k-1+t+j) ∈ singleSum G k h t eta) :
    G (h+j) ∈ singleSum G k h t eta := by
  have hm := (singleSum G k h t eta).sub_mem (mixed_mem G k h t eta hj)
    ((singleSum G k h t eta).smul_mem (eta j) hh)
  simpa using hm

theorem pure_middle (G : ℕ → M) (k h t : ℕ) (eta : ℕ → F)
    (hk : 2 ≤ k) (ht : 1 ≤ t) (hh : 0 < h ∧ h < k-1)
    (x : ℕ) (hx : x ≤ k-1+t) :
    G x ∈ singleSum G k h t eta := by
  let i := min x (k-1)
  have hix : i ≤ x := min_le_left _ _
  have hik : i ≤ k-1 := min_le_right _ _
  by_cases he : i = h
  · have hxh : x = h := by omega
    have hm := pure_mem G k h t eta (i := h-1) (j := 1) (by omega) (by omega) ht
    rwa [show h-1+1=x by omega] at hm
  · have hj : x-i ≤ t := by omega
    have hm := pure_mem G k h t eta (i := i) (j := x-i) (by omega) he hj
    rwa [show i+(x-i)=x by omega] at hm

theorem pure_first (G : ℕ → M) (k t : ℕ) (eta : ℕ → F)
    (hk : 2 ≤ k) (x : ℕ) (hx : 1 ≤ x ∧ x ≤ k-1+t) :
    G x ∈ singleSum G k 0 t eta := by
  let i := min x (k-1)
  have hix : i ≤ x := min_le_left _ _
  have hik : i ≤ k-1 := min_le_right _ _
  have hm := pure_mem G k 0 t eta (i := i) (j := x-i) (by omega) (by omega) (by omega)
  rwa [show i+(x-i)=x by omega] at hm

theorem pure_last (G : ℕ → M) (k t : ℕ) (eta : ℕ → F)
    (hk : 2 ≤ k) (x : ℕ) (hx : x ≤ k-2+t) :
    G x ∈ singleSum G k (k-1) t eta := by
  let i := min x (k-2)
  have hix : i ≤ x := min_le_left _ _
  have hik : i ≤ k-2 := min_le_right _ _
  have hm := pure_mem G k (k-1) t eta (i := i) (j := x-i) (by omega) (by omega) (by omega)
  rwa [show i+(x-i)=x by omega] at hm

theorem all_single_indices (G : ℕ → M) (k h t : ℕ) (eta : ℕ → F)
    (hk : 2 ≤ k) (ht : 1 ≤ t) (hh : h < k) (he : ∀ j ≤ t, eta j ≠ 0)
    (x : ℕ) (hx : x < k+2*t) : G x ∈ singleSum G k h t eta := by
  by_cases hfirst : h = 0
  · subst h
    by_cases hx0 : x = 0
    · subst x
      have hp := pure_first G k t eta hk (k-1+t) (by omega)
      simpa using isolate_hook G k 0 t eta (j := 0) (by omega) (by simpa using hp)
    · by_cases hx' : x ≤ k-1+t
      · exact pure_first G k t eta hk x (by omega)
      · let j := x-(k-1+t)
        have hj : j ≤ t := by omega
        have hhook := pure_first G k t eta hk j (by omega)
        have htail := isolate_tail G k 0 t eta hj (he j hj) (by simpa using hhook)
        rwa [show k-1+t+j=x by omega] at htail
  · by_cases hlast : h = k-1
    · subst h
      have htail (j : ℕ) (hj : j < t) :
          G (k-1+t+j) ∈ singleSum G k (k-1) t eta :=
        isolate_tail G k (k-1) t eta (by omega) (he j (by omega))
          (pure_last G k t eta hk _ (by omega))
      have hall := isolate_tail G k (k-1) t eta (j := t) le_rfl (he t le_rfl)
        (by simpa using htail 0 (by omega))
      by_cases hx' : x ≤ k-2+t
      · exact pure_last G k t eta hk x hx'
      · by_cases hxe : x = k-1+2*t
        · rwa [show k-1+t+t=x by omega] at hall
        · let j := x-(k-1+t)
          have h := htail j (by omega)
          rwa [show k-1+t+j=x by omega] at h
    · by_cases hx' : x ≤ k-1+t
      · exact pure_middle G k h t eta hk ht (by omega) x hx'
      · let j := x-(k-1+t)
        have hj : j ≤ t := by omega
        have hhook := pure_middle G k h t eta hk ht (by omega) (h+j) (by omega)
        have htail := isolate_tail G k h t eta hj (he j hj) hhook
        rwa [show k-1+t+j=x by omega] at htail

theorem source_single_envelope (G : ℕ → M) (k h t : ℕ) (eta : ℕ → F)
    (hk : 2 ≤ k) (ht : 1 ≤ t) (hh : h < k) (he : ∀ j ≤ t, eta j ≠ 0) :
    singleSum G k h t eta = envelope G (k+2*t) := by
  apply le_antisymm
  · apply Submodule.span_le.mpr
    rintro x (⟨i,j,hi,hi',hj,rfl⟩ | ⟨j,hj,rfl⟩)
    · exact envelope_mem G (by omega)
    · exact Submodule.add_mem _ (envelope_mem G (by omega))
        (Submodule.smul_mem _ _ (envelope_mem G (by omega)))
  · apply Submodule.span_le.mpr
    rintro _ ⟨i,rfl⟩
    exact all_single_indices G k h t eta hk ht hh he i.val i.isLt

end MRDRec
#print axioms MRDRec.envelope_mem
#print axioms MRDRec.pure_mem
#print axioms MRDRec.mixed_mem
#print axioms MRDRec.isolate_tail
#print axioms MRDRec.isolate_hook
#print axioms MRDRec.pure_middle
#print axioms MRDRec.pure_first
#print axioms MRDRec.pure_last
#print axioms MRDRec.all_single_indices
#print axioms MRDRec.source_single_envelope
