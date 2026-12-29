import WrappedRows
namespace FourPoint

theorem odd_balanced_three (e:ℕ) (he:3≤e) (hodd:e%2=1):
    ∃ u v w:ℕ,e=u+v+w ∧ u%2=1 ∧ v%2=1 ∧ w%2=1 ∧ v≤u ∧ w≤v ∧ u≤w+2 ∧ 3*u≤e+4:=by
  let q:=(e-3)/6
  let r:=(e-3)%6
  have hh:6*q+r=e-3:=by dsimp [q,r]; omega
  have hr:r<6:=by dsimp [r]; omega
  have hcases:r=0 ∨ r=2 ∨ r=4:=by omega
  rcases hcases with h|h|h
  · exact ⟨2*q+1,2*q+1,2*q+1,by omega,by omega,by omega,by omega,by omega,by omega,by omega,by omega⟩
  · exact ⟨2*q+3,2*q+1,2*q+1,by omega,by omega,by omega,by omega,by omega,by omega,by omega,by omega⟩
  · exact ⟨2*q+3,2*q+3,2*q+1,by omega,by omega,by omega,by omega,by omega,by omega,by omega,by omega⟩

theorem actual_large_odd_row_coloring (e d τ:ℕ) (he:19≤e) (hd:5≤d) (hodd:e%2=1):
    ∃ row:ℕ→ℕ→Color,
      (∀ i j:ℕ,i+1<d → ∀ k:Color,
        row i j=k ∨ row i (j+1)=k ∨ row (i+1) j=k ∨ row (i+1) (j+1)=k) ∧
      (∀ j:ℕ,∀ k:Color,
        row (d-1) j=k ∨ row (d-1) (j+1)=k ∨ row 0 (j+τ)=k ∨ row 0 (j+1+τ)=k) ∧
      (∀ i j:ℕ,row i (j+e)=row i j):=by
  obtain ⟨u,v,w,heq,hu,hv,hw,hvu,hwv,huw,hbal⟩:=odd_balanced_three e (by omega) hodd
  obtain ⟨l,hl,hlbounds,hlmod⟩:=odd_row_seam u e d τ he hd hbal
  have hwu:w≤u:=hwv.trans hvu
  refine ⟨rowWord u v e l,?_,?_,?_⟩
  · intro i j hi k
    rw [heq] at hlbounds ⊢
    exact row_adjacent_cover u v w l i j (by omega) hlbounds hu hv hw hvu hwu k
  · intro j k
    rw [heq] at hlbounds ⊢
    have h:=row_adjacent_cover u v w l (d-1) j (by omega) hlbounds hu hv hw hvu hwu k
    dsimp only at h
    rw [show d-1+1=l.length by omega,row_seam_word u v _ l τ j (heq ▸ hlmod),
      row_seam_word u v _ l τ (j+1) (heq ▸ hlmod)] at h
    exact h
  · intro i j
    unfold rowWord
    congr 1
    rw [show j+e+(l.take i).sum=(j+(l.take i).sum)+e by omega,Nat.add_mod_right]

end FourPoint

#print axioms FourPoint.odd_balanced_three
#print axioms FourPoint.actual_large_odd_row_coloring
