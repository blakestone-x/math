import Pak.Substitution
namespace Pak
open MvPolynomial
namespace Construct
variable {e M : ℕ} (u v : Fin e → ℕ) (uv : ∀ j, 0 < u j ∧ u j < v j ∧ v j ≤ M)

def width (e M : ℕ) : ℕ := p M e

include uv
theorem q_bound (j : Fin e) : q M j (u j) (v j) ≤ width e M := by
  have h := uv j
  have hh := separated (M:=M) j.isLt (by omega : u j≤M) h.2.2
  unfold width; omega

def activeCol (j : Fin e × Fin 2) : Fin (width e M) :=
  ⟨(if j.2=0 then p M j.1 else q M j.1 (u j.1) (v j.1))-1, by
    have hq := q_bound u v uv j.1
    have hp : 0<p M j.1 := by unfold p; omega
    have hpq : p M j.1 ≤ q M j.1 (u j.1) (v j.1) := by unfold q; omega
    split <;> omega⟩

theorem activeCol_val (j : Fin e × Fin 2) :
    (activeCol u v uv j).val+1 = if j.2=0 then p M j.1 else q M j.1 (u j.1) (v j.1) := by
  have hp : 0<p M j.1 := by unfold p; omega
  change (if j.2=0 then p M j.1 else q M j.1 (u j.1) (v j.1))-1+1 = _
  unfold q
  split <;> omega

theorem activeCol_injective : Function.Injective (activeCol u v uv) := by
  intro x y h
  have hv := congrArg (fun i : Fin (width e M) => i.val+1) h
  change (activeCol u v uv x).val+1 = (activeCol u v uv y).val+1 at hv
  rw [activeCol_val,activeCol_val] at hv
  have hu₁ := uv x.1
  have hu₂ := uv y.1
  have hfirst : x.1=y.1 := by
    apply Fin.ext
    by_contra! hn
    rcases lt_or_gt_of_ne hn with hh|hh
    · have sep := separated (M:=M) hh (by omega : u x.1≤M) hu₁.2.2
      unfold q at *
      split at hv <;> split at hv <;> omega
    · have sep := separated (M:=M) hh (by omega : u y.1≤M) hu₂.2.2
      unfold q at *
      split at hv <;> split at hv <;> omega
  apply Prod.ext hfirst
  rw [hfirst] at hv hu₁
  apply Fin.ext
  by_contra! hn
  unfold q at hv
  split at hv <;> split at hv <;> omega

noncomputable def Gap := {i : Fin (width e M) // i ∉ Set.range (activeCol u v uv)}

noncomputable instance : Fintype (Gap u v uv) := by
  classical
  unfold Gap
  infer_instance

noncomputable def gaps : ℕ := Fintype.card (Gap u v uv)

noncomputable def gapEnum : Fin (gaps u v uv) ≃ Gap u v uv := (Fintype.equivFin _).symm

noncomputable def columnEquiv : Idx (gaps u v uv) e ≃ Fin (width e M) := by
  classical
  let p : Fin (width e M) → Prop := fun i => i ∉ Set.range (activeCol u v uv)
  let A : Fin e × Fin 2 ≃ {i : Fin (width e M) // ¬ p i} :=
    Equiv.ofBijective (fun x => ⟨activeCol u v uv x, not_not_intro ⟨x,rfl⟩⟩)
      ⟨fun x y h => activeCol_injective u v uv (congrArg Subtype.val h),
       fun i => by
         obtain ⟨x,hx⟩ := not_not.mp i.property
         exact ⟨x,Subtype.ext hx⟩⟩
  exact (Equiv.sumCongr (gapEnum u v uv) A).trans (Equiv.sumCompl p)

theorem columnEquiv_gap (i : Fin (gaps u v uv)) :
    columnEquiv u v uv (.inl i) = (gapEnum u v uv i).val := rfl

theorem columnEquiv_active (i : Fin e × Fin 2) :
    columnEquiv u v uv (.inr i) = activeCol u v uv i := rfl

noncomputable def layout : Layout (gaps u v uv) e (width e M) M where
  u := u
  v := v
  uv := uv
  gap i := (gapEnum u v uv i).val.val+1
  gap_pos i := by omega
  gap_le i := by have := ((gapEnum u v uv i).val).isLt; omega
  active_le := q_bound u v uv
  col_injective := by
    intro x y h
    apply (columnEquiv u v uv).injective
    apply Fin.ext
    have hc (x : Idx (gaps u v uv) e) :
      (columnEquiv u v uv x).val+1 = (match x with
        | .inl i => (gapEnum u v uv i).val.val+1
        | .inr (j,k) => if k=0 then p M j else q M j (u j) (v j)) := by
      cases x with
      | inl i => rfl
      | inr a => exact activeCol_val u v uv a
    have hx := hc x
    have hy := hc y
    dsimp only at h
    cases x <;> cases y <;> simp only at h hx hy <;> omega

theorem column_eq (i : Idx (gaps u v uv) e) :
    (layout u v uv).column i = (columnEquiv u v uv i).val+1 := by
  cases i with
  | inl i => rfl
  | inr a => exact (activeCol_val u v uv a).symm

theorem dimensions : gaps u v uv + e*2 = width e M := by
  have h := Fintype.card_congr (columnEquiv u v uv)
  simpa [Idx, Fintype.card_sum, Fintype.card_prod] using h
end Construct
end Pak

#print axioms Pak.Construct.width
#print axioms Pak.Construct.q_bound
#print axioms Pak.Construct.activeCol
#print axioms Pak.Construct.activeCol_val
#print axioms Pak.Construct.activeCol_injective
#print axioms Pak.Construct.Gap
#print axioms Pak.Construct.gaps
#print axioms Pak.Construct.gapEnum
#print axioms Pak.Construct.columnEquiv
#print axioms Pak.Construct.columnEquiv_gap
#print axioms Pak.Construct.columnEquiv_active
#print axioms Pak.Construct.layout
#print axioms Pak.Construct.column_eq
#print axioms Pak.Construct.dimensions
