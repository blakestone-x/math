import OtherRows
import ShortRows
namespace FourPoint

def RowCoverage (e d τ:ℕ) (row:ℕ→ℕ→Color):Prop:=
  (∀ i j:ℕ,i+1<d → ∀ k:Color,
    row i j=k ∨ row i (j+1)=k ∨ row (i+1) j=k ∨ row (i+1) (j+1)=k) ∧
  (∀ j:ℕ,∀ k:Color,
    row (d-1) j=k ∨ row (d-1) (j+1)=k ∨ row 0 (j+τ)=k ∨ row 0 (j+1+τ)=k) ∧
  (∀ i j:ℕ,row i (j+e)=row i j)

theorem all_source_row_cases (e d τ:ℕ) (hd:2≤d)
    (h:e%2=0 ∨ e%3=0 ∨ (19≤e ∧ 5≤d)):
    ∃ row:ℕ→ℕ→Color,RowCoverage e d τ row:=by
  by_cases he:e%2=0
  · exact even_rows_complete e d τ he hd
  · by_cases h3:e%3=0
    · exact short_rows_complete e d τ h3 hd
    · have hb:19≤e ∧ 5≤d:=by
        rcases h with h|h|h
        · contradiction
        · contradiction
        · exact h
      exact actual_large_odd_row_coloring e d τ hb.1 hb.2 (by omega)

end FourPoint

#print axioms FourPoint.all_source_row_cases
