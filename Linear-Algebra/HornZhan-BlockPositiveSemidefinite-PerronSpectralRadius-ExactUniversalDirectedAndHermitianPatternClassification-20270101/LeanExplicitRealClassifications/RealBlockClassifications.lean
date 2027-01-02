import RationalWitness
import Mathlib.LinearAlgebra.Matrix.Symmetric
open scoped BigOperators Matrix ComplexOrder
namespace HornPatterns
noncomputable section
def RealEntries {ι : Type*} (A : Matrix ι ι C) : Prop := ∀ i j, ∃ r : ℝ, A i j=(r:C)
theorem rational_real_entries {ι : Type*} (A : Matrix ι ι C) (h : RationalEntries A) : RealEntries A := by
  intro i j
  obtain ⟨q,hq⟩ := h i j
  exact ⟨(q:ℝ),by simpa using hq⟩
theorem real_symm_iff_hermitian {ι : Type*} (A : Matrix ι ι C) (h : RealEntries A) :
  A.IsSymm↔A.IsHermitian := by
  constructor
  · intro H
    change Aᴴ=A
    ext i j
    have he := congrFun (congrFun H.eq i) j
    obtain ⟨r,hr⟩ := h j i
    rw [Matrix.conjTranspose_apply,hr]
    simpa [Matrix.transpose_apply,hr] using he
  · intro H
    change Aᵀ=A
    ext i j
    have he := congrFun (congrFun H.eq i) j
    obtain ⟨r,hr⟩ := h j i
    rw [Matrix.transpose_apply,hr]
    simpa [Matrix.conjTranspose_apply,hr] using he
variable {V W : Type*} [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W] [Nonempty V] [Nonempty W]
omit [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W] [Nonempty V] [Nonempty W] in theorem real_family_block_symm (R : V→V→Prop) (A : Matrix (V×W) (V×W) C)
  (hR : RealEntries A) (hA : BlockFamily R A) :
  ∀ i j, (blockAt A i j).IsSymm := by
  intro i j
  apply (real_symm_iff_hermitian _ ?_).mpr (hA.1 i j).isHermitian
  exact fun u v => hR (i,u) (j,v)
def UniversalRealPSD (R : V→V→Prop) : Prop :=
  ∀ A : Matrix (V×W) (V×W) C, RealEntries A→BlockFamily R A→Perron _ A
def UniversalRealExactPD (R : V→V→Prop) : Prop :=
  ∀ A : Matrix (V×W) (V×W) C, RealEntries A→ExactPDFamily R A→Perron _ A
def UniversalRealSymmetricPSD (R : V→V→Prop) : Prop :=
  ∀ A : Matrix (V×W) (V×W) C, RealEntries A→A.IsSymm→BlockFamily R A→Perron _ A
def UniversalRealSymmetricExactPD (R : V→V→Prop) : Prop :=
  ∀ A : Matrix (V×W) (V×W) C, RealEntries A→A.IsSymm→ExactPDFamily R A→Perron _ A
theorem full_real_relaxed_directed (R : V→V→Prop) (f : Two↪W) :
  UniversalRealPSD (W:=W) R↔HornSCC.SafeComponents R := by
  constructor
  · intro H
    apply (rational_relaxed_directed R f).mp
    intro A hA hQ
    exact H A (rational_real_entries A hQ) hA
  · intro H A hR hA
    exact (full_relaxed_directed R f).mpr H A hA
theorem full_real_exactPD_directed (R : V→V→Prop) (f : Two↪W) :
  UniversalRealExactPD (W:=W) R↔HornSCC.SafeComponents R := by
  constructor
  · intro H
    apply (full_rational_exactPD_directed R f).mp
    intro A hA hQ
    exact H A (rational_real_entries A hQ) hA
  · intro H A hR hA
    exact (full_exactPD_directed R f).mpr H A hA
theorem full_real_symmetric_relaxed (R : V→V→Prop) (hsym : ∀ i j,i≠j→(R i j↔R j i)) (f : Two↪W) :
  UniversalRealSymmetricPSD (W:=W) R↔OffBipartite R := by
  constructor
  · intro H
    apply (rational_relaxed_hermitian R hsym f).mp
    intro A hH hA hQ
    have hR := rational_real_entries A hQ
    exact H A hR ((real_symm_iff_hermitian A hR).mpr hH) hA
  · intro H A hR hS hA
    exact (full_relaxed_hermitian R hsym f).mpr H A ((real_symm_iff_hermitian A hR).mp hS) hA
theorem full_real_symmetric_exactPD (R : V→V→Prop) (hsym : ∀ i j,i≠j→(R i j↔R j i)) (f : Two↪W) :
  UniversalRealSymmetricExactPD (W:=W) R↔OffBipartite R := by
  constructor
  · intro H
    apply (full_rational_exactPD_hermitian R hsym f).mp
    intro A hH hA hQ
    have hR := rational_real_entries A hQ
    exact H A hR ((real_symm_iff_hermitian A hR).mpr hH) hA
  · intro H A hR hS hA
    exact (full_exactPD_hermitian R hsym f).mpr H A ((real_symm_iff_hermitian A hR).mp hS) hA
theorem rational_witness_directed_real_blocks (R : V→V→Prop) (f : Two↪W) (H : ¬HornSCC.SafeComponents R) :
  ∃ A : Matrix (V×W) (V×W) C, ExactPDFamily R A ∧ RationalEntries A ∧
     (∀ i j,(blockAt A i j).IsSymm) ∧ ¬Perron _ A := by
  obtain ⟨A,hA,hQ,hbad⟩ := exists_rational_exactPD_bad_directed R f H
  exact ⟨A,hA,hQ,real_family_block_symm R A (rational_real_entries A hQ) (exactPD_to_blockFamily R A hA),hbad⟩
theorem rational_witness_hermitian_real_symmetric (R : V→V→Prop)
  (hsym : ∀ i j,i≠j→(R i j↔R j i)) (f : Two↪W) (H : ¬OffBipartite R) :
  ∃ A : Matrix (V×W) (V×W) C, A.IsSymm ∧ ExactPDFamily R A ∧ RationalEntries A ∧
     (∀ i j,(blockAt A i j).IsSymm) ∧ ¬Perron _ A := by
  obtain ⟨A,hH,hA,hQ,hbad⟩ := exists_rational_exactPD_bad_hermitian R hsym f H
  have hR := rational_real_entries A hQ
  exact ⟨A,(real_symm_iff_hermitian A hR).mpr hH,hA,hQ,
    real_family_block_symm R A hR (exactPD_to_blockFamily R A hA),hbad⟩
end
end HornPatterns
#print axioms HornPatterns.RealEntries
#print axioms HornPatterns.rational_real_entries
#print axioms HornPatterns.real_symm_iff_hermitian
#print axioms HornPatterns.real_family_block_symm
#print axioms HornPatterns.UniversalRealPSD
#print axioms HornPatterns.UniversalRealExactPD
#print axioms HornPatterns.UniversalRealSymmetricPSD
#print axioms HornPatterns.UniversalRealSymmetricExactPD
#print axioms HornPatterns.full_real_relaxed_directed
#print axioms HornPatterns.full_real_exactPD_directed
#print axioms HornPatterns.full_real_symmetric_relaxed
#print axioms HornPatterns.full_real_symmetric_exactPD
#print axioms HornPatterns.rational_witness_directed_real_blocks
#print axioms HornPatterns.rational_witness_hermitian_real_symmetric
