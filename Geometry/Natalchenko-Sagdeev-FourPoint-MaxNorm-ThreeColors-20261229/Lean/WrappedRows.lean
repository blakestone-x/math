import Palette
namespace FourPoint

def rowWord (u v e:ℕ) (l:List ℕ) (i j:ℕ):Color:=
  oddWord u v ((j+(l.take i).sum)%e)

theorem mod_next (x e:ℕ):((x%e)+1)%e=(x+1)%e:=by
  conv_rhs => rw [Nat.add_mod]
  simp

theorem mod_add_next (x y e:ℕ):((x%e)+y)%e=(x+y)%e:=by
  conv_rhs => rw [Nat.add_mod]
  rw [Nat.add_mod (x%e) y e,Nat.mod_mod]

theorem row_adjacent_cover (u v w:ℕ) (l:List ℕ) (i j:ℕ)
    (hi:i<l.length)
    (hbound:∀ x∈l,u≤x ∧ x≤u+v+w-u)
    (hu:u%2=1) (hv:v%2=1) (hw:w%2=1)
    (hvu:v≤u) (hwu:w≤u) (k:Color):
    let e:=u+v+w
    rowWord u v e l i j=k ∨ rowWord u v e l i (j+1)=k ∨
      rowWord u v e l (i+1) j=k ∨ rowWord u v e l (i+1) (j+1)=k:=by
  let e:=u+v+w
  let s:=(l.take i).sum
  let r:=l[i]
  have he:0<e:=by dsimp [e]; omega
  have hr:=hbound r (List.getElem_mem hi)
  have htake:(l.take (i+1)).sum=s+r:=by
    rw [List.take_succ_eq_append_getElem hi,List.sum_append]
    rfl
  have h:=safe_pairs_cover u v w ((j+s)%e) r hu hv hw hvu hwu (Nat.mod_lt _ he) hr.1 hr.2 k
  change rowWord u v e l i j=k ∨ rowWord u v e l i (j+1)=k ∨
      rowWord u v e l (i+1) j=k ∨ rowWord u v e l (i+1) (j+1)=k
  unfold rowWord
  change oddWord u v ((j+s)%e)=k ∨ oddWord u v ((j+1+s)%e)=k ∨
    oddWord u v ((j+(l.take (i+1)).sum)%e)=k ∨
    oddWord u v ((j+1+(l.take (i+1)).sum)%e)=k
  rw [htake]
  have h1:(j+1+s)%e=(((j+s)%e)+1)%e:=by rw [mod_next]; congr 1; omega
  have h2:(j+(s+r))%e=(((j+s)%e)+r)%e:=by rw [mod_add_next]; congr 1; omega
  have h3:(j+1+(s+r))%e=((((((j+s)%e)+r)%e)+1)%e):=by
    rw [mod_next]
    conv_rhs => rw [Nat.add_assoc,mod_add_next]
    congr 1
    omega
  rw [h1,h2,h3]
  exact h

theorem row_seam_word (u v e:ℕ) (l:List ℕ) (τ j:ℕ) (h:l.sum≡τ [MOD e]):
    rowWord u v e l l.length j=rowWord u v e l 0 (j+τ):=by
  unfold rowWord
  simp only [List.take_length,List.take_zero,List.sum_nil,add_zero]
  have h' := h.add_left j
  exact congrArg (oddWord u v) h'

theorem odd_rows_complete (u v w d τ:ℕ)
    (hu:u%2=1) (hv:v%2=1) (hw:w%2=1)
    (hvu:v≤u) (hwu:w≤u) (he:19≤u+v+w) (hd:5≤d)
    (hbal:3*u≤u+v+w+4):
    ∃ row:ℕ→ℕ→Color,
      (∀ i j:ℕ,i+1<d → ∀ k:Color,
        row i j=k ∨ row i (j+1)=k ∨ row (i+1) j=k ∨ row (i+1) (j+1)=k) ∧
      (∀ j:ℕ,∀ k:Color,
        row (d-1) j=k ∨ row (d-1) (j+1)=k ∨ row 0 (j+τ)=k ∨ row 0 (j+1+τ)=k):=by
  obtain ⟨l,hl,hlbounds,hlmod⟩:=odd_row_seam u (u+v+w) d τ he hd hbal
  refine ⟨rowWord u v (u+v+w) l,?_,?_⟩
  · intro i j hi k
    exact row_adjacent_cover u v w l i j (by omega) hlbounds hu hv hw hvu hwu k
  · intro j k
    have h:=row_adjacent_cover u v w l (d-1) j (by omega) hlbounds hu hv hw hvu hwu k
    dsimp only at h
    rw [show d-1+1=l.length by omega,row_seam_word u v _ l τ j hlmod,
      row_seam_word u v _ l τ (j+1) hlmod] at h
    exact h

end FourPoint

#print axioms FourPoint.mod_next
#print axioms FourPoint.mod_add_next
#print axioms FourPoint.row_adjacent_cover
#print axioms FourPoint.row_seam_word
#print axioms FourPoint.odd_rows_complete
