import BalancedRows
namespace FourPoint

def evenPalette (d i:ℕ):Color:=
  if i+1=d ∧ d%2=1 then 2 else if i%2=0 then 0 else 1

def evenRowWord (d i j:ℕ):Color:=
  if evenPalette d i=0 then (if j%2=0 then 1 else 2)
  else if evenPalette d i=1 then (if j%2=0 then 0 else 2)
  else (if j%2=0 then 0 else 1)

theorem even_row_pair (d i j:ℕ) (k:Color):
    (evenRowWord d i j=k ∨ evenRowWord d i (j+1)=k) ↔ k≠evenPalette d i:=by
  have h:j%2=0 ∨ j%2=1:=by omega
  rcases h with h|h
  · have h':(j+1)%2≠0:=by omega
    unfold evenRowWord
    generalize he:evenPalette d i=p
    fin_cases p <;> fin_cases k <;> simp [h,h']
  · have h':(j+1)%2=0:=by omega
    have h0:j%2≠0:=by omega
    unfold evenRowWord
    generalize he:evenPalette d i=p
    fin_cases p <;> fin_cases k <;> simp [h0,h']

theorem even_palette_neighbor (d i:ℕ) (hi:i+1<d):evenPalette d i≠evenPalette d (i+1):=by
  have hi':¬(i+1=d ∧ d%2=1):=by omega
  by_cases hlast:(i+1)+1=d ∧ d%2=1
  · simp only [evenPalette,if_neg hi',if_pos hlast]
    split <;> decide
  · simp only [evenPalette,if_neg hi',if_neg hlast]
    by_cases h:i%2=0
    · have h':(i+1)%2≠0:=by omega
      simp [h,h']
    · have h':(i+1)%2=0:=by omega
      simp [h,h']

theorem even_palette_seam (d:ℕ) (hd:2≤d):evenPalette d (d-1)≠evenPalette d 0:=by
  unfold evenPalette
  have h0:¬(0+1=d ∧ d%2=1):=by omega
  simp only [if_neg h0,Nat.zero_mod,if_true]
  by_cases h:d%2=1
  · have h':d-1+1=d ∧ d%2=1:=⟨by omega,h⟩
    simp [h']
  · have h':¬(d-1+1=d ∧ d%2=1):=by omega
    have hp:(d-1)%2≠0:=by omega
    simp [h',hp]

theorem even_rows_complete (e d τ:ℕ) (he:e%2=0) (hd:2≤d):
    ∃ row:ℕ→ℕ→Color,
      (∀ i j:ℕ,i+1<d → ∀ k:Color,
        row i j=k ∨ row i (j+1)=k ∨ row (i+1) j=k ∨ row (i+1) (j+1)=k) ∧
      (∀ j:ℕ,∀ k:Color,
        row (d-1) j=k ∨ row (d-1) (j+1)=k ∨ row 0 (j+τ)=k ∨ row 0 (j+1+τ)=k) ∧
      (∀ i j:ℕ,row i (j+e)=row i j):=by
  refine ⟨evenRowWord d,?_,?_,?_⟩
  · intro i j hi k
    by_cases hk:k=evenPalette d i
    · have hneq:k≠evenPalette d (i+1):=by rw [hk]; exact even_palette_neighbor d i hi
      exact Or.inr (Or.inr ((even_row_pair d (i+1) j k).2 hneq))
    · exact ((even_row_pair d i j k).2 hk).elim Or.inl (fun h=>Or.inr (Or.inl h))
  · intro j k
    by_cases hk:k=evenPalette d (d-1)
    · have hneq:k≠evenPalette d 0:=by rw [hk]; exact even_palette_seam d hd
      have hh:=(even_row_pair d 0 (j+τ) k).2 hneq
      rw [show j+τ+1=j+1+τ by omega] at hh
      exact Or.inr (Or.inr hh)
    · exact ((even_row_pair d (d-1) j k).2 hk).elim Or.inl (fun h=>Or.inr (Or.inl h))
  · intro i j
    unfold evenRowWord
    have hmod:(j+e)%2=j%2:=by omega
    rw [hmod]

end FourPoint

#print axioms FourPoint.even_row_pair
#print axioms FourPoint.even_palette_neighbor
#print axioms FourPoint.even_palette_seam
#print axioms FourPoint.even_rows_complete
