import Mathlib.Combinatorics.Enumerative.InclusionExclusion
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic

namespace TLSignedTransfer

open Finset
open scoped BigOperators

def tri (x : Fin 3) : ℤ := (x.val : ℤ)-1
def res (x : Fin 7) : ℤ := (x.val : ℤ)-3
abbrev Row (s : ℕ) := Fin s → Fin 3
abbrev Col (s : ℕ) := Fin s → Fin 7 × Fin 7
abbrev ArrayR (s t : ℕ) := Fin t → Col s

structure Block (s t : ℕ) where
  x : Row s
  y : Row t
  a : Fin s → Fin t → Fin 3
  b : Fin s → Fin t → Fin 3

def u {s t : ℕ} (B : Block s t) (i : Fin s) (j : Fin t) : ℤ :=
  tri (B.a i j)-tri (B.x i)-tri (B.y j)
def v {s t : ℕ} (B : Block s t) (i : Fin s) (j : Fin t) : ℤ :=
  tri (B.b i j)-tri (B.x i)+tri (B.y j)

theorem tri_range (x : Fin 3) : -1 ≤ tri x ∧ tri x ≤ 1 := by
  unfold tri
  have := x.isLt
  omega

theorem exists_tri {z : ℤ} (hz : -1 ≤ z ∧ z ≤ 1) : ∃ x : Fin 3, tri x = z := by
  have h : z = -1 ∨ z = 0 ∨ z = 1 := by omega
  rcases h with rfl|rfl|rfl
  · exact ⟨0,by decide⟩
  · exact ⟨1,by decide⟩
  · exact ⟨2,by decide⟩

theorem res_range (x : Fin 7) : -3 ≤ res x ∧ res x ≤ 3 := by
  unfold res
  have := x.isLt
  omega

theorem residual_range {s t : ℕ} (B : Block s t) (i : Fin s) (j : Fin t) :
    (-3 ≤ u B i j ∧ u B i j ≤ 3) ∧ (-3 ≤ v B i j ∧ v B i j ≤ 3) := by
  unfold u v
  have hx := tri_range (B.x i)
  have hy := tri_range (B.y j)
  have ha := tri_range (B.a i j)
  have hb := tri_range (B.b i j)
  omega

/-- Exact fibers of the two signed residual coordinates, with row and column differences. -/
theorem residual_eq_iff {s t : ℕ} (B C : Block s t) :
    (∀ i j, u B i j = u C i j ∧ v B i j = v C i j) ↔
    ∃ R : Fin s → ℤ, ∃ D : Fin t → ℤ,
      (∀ i, tri (B.x i)-tri (C.x i)=R i) ∧
      (∀ j, tri (B.y j)-tri (C.y j)=D j) ∧
      (∀ i j, tri (B.a i j)-tri (C.a i j)=R i+D j ∧
        tri (B.b i j)-tri (C.b i j)=R i-D j) := by
  constructor
  · intro h
    refine ⟨fun i => tri (B.x i)-tri (C.x i),fun j => tri (B.y j)-tri (C.y j),?_,?_,?_⟩
    · simp
    · simp
    · intro i j
      have hh := h i j
      unfold u v at hh
      dsimp
      omega
  · rintro ⟨R,D,hR,hD,hAB⟩ i j
    have hx := hR i
    have hy := hD j
    have hab := hAB i j
    unfold u v
    omega

def Fits {s : ℕ} (x : Row s) (y : Fin 3) (c : Col s) : Prop :=
  ∀ i, |res (c i).1 + tri (x i) + tri y| ≤ 1 ∧
    |res (c i).2 + tri (x i) - tri y| ≤ 1

def Signature {s : ℕ} (x : Row s) (c : Col s) : Prop :=
  ∃ y, Fits x y c

def Attainable {s t : ℕ} (A : ArrayR s t) : Prop :=
  ∃ x : Row s, ∃ y : Row t, ∀ j, Fits x (y j) (A j)

theorem attainable_iff_block {s t : ℕ} (A : ArrayR s t) :
    Attainable A ↔ ∃ B : Block s t, ∀ i j,
      u B i j = res (A j i).1 ∧ v B i j = res (A j i).2 := by
  classical
  constructor
  · rintro ⟨x,y,h⟩
    have ha (i : Fin s) (j : Fin t) := exists_tri (abs_le.mp (h j i).1)
    have hb (i : Fin s) (j : Fin t) := exists_tri (abs_le.mp (h j i).2)
    choose a haa using ha
    choose b hbb using hb
    refine ⟨⟨x,y,a,b⟩,?_⟩
    intro i j
    have h1 := haa i j
    have h2 := hbb i j
    unfold u v
    dsimp
    omega
  · rintro ⟨B,hB⟩
    refine ⟨B.x,B.y,?_⟩
    intro j i
    have hh := hB i j
    have ha := tri_range (B.a i j)
    have hb := tri_range (B.b i j)
    unfold u v at hh
    exact ⟨abs_le.mpr (by omega),abs_le.mpr (by omega)⟩

theorem attainable_iff_common_signature {s t : ℕ} (A : ArrayR s t) :
    Attainable A ↔ ∃ x : Row s, ∀ j, Signature x (A j) := by
  classical
  constructor
  · rintro ⟨x,y,h⟩
    exact ⟨x,fun j => ⟨y j,h j⟩⟩
  · rintro ⟨x,h⟩
    choose y hy using h
    exact ⟨x,y,hy⟩

noncomputable def accepted {s t : ℕ} : Finset (ArrayR s t) :=
  open Classical in univ.filter Attainable

noncomputable def rowEvent {s t : ℕ} (x : Row s) : Finset (ArrayR s t) :=
  open Classical in Fintype.piFinset (fun _ : Fin t => univ.filter (Signature x))

noncomputable def commonColumns {s : ℕ} (W : Finset (Row s)) : Finset (Col s) :=
  open Classical in univ.filter (fun c => ∀ x ∈ W, Signature x c)

theorem accepted_union (s t : ℕ) :
    accepted (s := s) (t := t) = univ.biUnion (rowEvent (t := t)) := by
  classical
  ext A
  simp [accepted,rowEvent,attainable_iff_common_signature]

theorem intersection_event {s t : ℕ} (W : Finset (Row s)) (hW : W.Nonempty) :
    W.inf' hW (rowEvent (t := t)) =
      Fintype.piFinset (fun _ : Fin t => commonColumns W) := by
  classical
  ext A
  simp only [mem_inf',rowEvent,Fintype.mem_piFinset,mem_filter,mem_univ,true_and,commonColumns]
  constructor
  · intro h j x hx
    exact h x hx j
  · intro h x hx j
    exact h j x hx

theorem signed_transfer_formula (s t : ℕ) :
    (accepted (s := s) (t := t)).card = ∑ W : ((univ : Finset (Row s)).powerset.filter (·.Nonempty)),
      (-1 : ℤ) ^ (W.val.card+1) * ((commonColumns W.val).card : ℤ)^t := by
  classical
  rw [accepted_union]
  rw [inclusion_exclusion_card_biUnion]
  apply Finset.sum_congr rfl
  intro W hW
  rw [intersection_event, Fintype.card_piFinset_const]
  push_cast
  rfl

/-- Actual two-column integer residual hole; entries (0,-1) and (2,1). -/
def hole : ArrayR 1 2 := fun j _ => if j.val = 0 then (3,2) else (5,4)

theorem hole_real :
    ∃ x y₁ y₂ : ℝ, |x| ≤ 1 ∧ |y₁| ≤ 1 ∧ |y₂| ≤ 1 ∧
      |0+x+y₁| ≤ 1 ∧ |-1+x-y₁| ≤ 1 ∧
      |2+x+y₂| ≤ 1 ∧ |1+x-y₂| ≤ 1 := by
  refine ⟨-(1/2),-(1/2),-(1/2),?_⟩
  norm_num

theorem hole_integer : ¬ Attainable hole := by
  rintro ⟨x,y,h⟩
  have h0 := h (0 : Fin 2) (0 : Fin 1)
  have h1 := h (1 : Fin 2) (0 : Fin 1)
  change |0 + tri (x 0) + tri (y 0)| ≤ 1 ∧ |-1 + tri (x 0) - tri (y 0)| ≤ 1 at h0
  change |2 + tri (x 0) + tri (y 1)| ≤ 1 ∧ |1 + tri (x 0) - tri (y 1)| ≤ 1 at h1
  have hx := tri_range (x 0)
  have hy0 := tri_range (y 0)
  have hy1 := tri_range (y 1)
  have a := abs_le.mp h0.1
  have b := abs_le.mp h0.2
  have c := abs_le.mp h1.1
  have d := abs_le.mp h1.2
  omega

instance fitsDecidable {s : ℕ} (x : Row s) (y : Fin 3) (c : Col s) :
    Decidable (Fits x y c) := by
  unfold Fits
  infer_instance

instance sigDecidable {s : ℕ} (x : Row s) (c : Col s) :
    Decidable (Signature x c) := by
  unfold Signature
  infer_instance

def computableColumns {s : ℕ} (W : Finset (Row s)) : Finset (Col s) :=
  univ.filter (fun c => ∀ x ∈ W, Signature x c)

theorem computableColumns_eq {s : ℕ} (W : Finset (Row s)) :
    computableColumns W = commonColumns W := by
  classical
  ext c
  simp [computableColumns,commonColumns]


def r0 : Row 1 := fun _ => 0
def r1 : Row 1 := fun _ => 1
def r2 : Row 1 := fun _ => 2

theorem row_subsets_one :
    ((univ : Finset (Row 1)).powerset.filter (·.Nonempty)) =
      {{r0},{r1},{r2},{r0,r1},{r0,r2},{r1,r2},{r0,r1,r2}} := by
  decide

theorem one_column_counts :
    (computableColumns {r0}).card = 19 ∧
    (computableColumns {r1}).card = 19 ∧
    (computableColumns {r2}).card = 19 ∧
    (computableColumns {r0,r1}).card = 10 ∧
    (computableColumns {r0,r2}).card = 3 ∧
    (computableColumns {r1,r2}).card = 10 ∧
    (computableColumns {r0,r1,r2}).card = 3 := by
  decide

theorem one_row_transfer (t : ℕ) :
    ((accepted (s := 1) (t := t)).card : ℤ) = 3*19^t - 2*10^t := by
  classical
  rw [signed_transfer_formula]
  change (∑ W ∈ ((univ : Finset (Row 1)).powerset.filter (·.Nonempty)).attach,
    (-1 : ℤ) ^ (W.val.card+1) * ((commonColumns W.val).card : ℤ)^t) = _
  rw [Finset.sum_attach _ (fun W : Finset (Row 1) => (-1 : ℤ) ^ (W.card+1) * ((commonColumns W).card : ℤ)^t), row_subsets_one]
  have ⟨h0,h1,h2,h01,h02,h12,h012⟩ := one_column_counts
  simp only [← computableColumns_eq]
  have hne01 : r0 ≠ r1 := by decide
  have hne02 : r0 ≠ r2 := by decide
  have hne12 : r1 ≠ r2 := by decide
  repeat rw [Finset.sum_insert (by decide)]
  rw [Finset.sum_singleton]
  simp [hne01,hne02,hne12,h0,h1,h2,h01,h02,h12,h012]
  ring


end TLSignedTransfer

#print axioms TLSignedTransfer.residual_range
#print axioms TLSignedTransfer.residual_eq_iff
#print axioms TLSignedTransfer.attainable_iff_block
#print axioms TLSignedTransfer.attainable_iff_common_signature
#print axioms TLSignedTransfer.signed_transfer_formula
#print axioms TLSignedTransfer.hole_real
#print axioms TLSignedTransfer.hole_integer
#print axioms TLSignedTransfer.computableColumns_eq
#print axioms TLSignedTransfer.row_subsets_one
#print axioms TLSignedTransfer.one_column_counts
#print axioms TLSignedTransfer.one_row_transfer
