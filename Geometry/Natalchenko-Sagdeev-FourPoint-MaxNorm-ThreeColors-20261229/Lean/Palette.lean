import Coloring
import Rotation
namespace FourPoint

def intervalColor (u v:ℕ) (j:ℕ):Color:=
  if j<u then 2 else if j<u+v then 0 else 1

def oddWord (u v:ℕ) (j:ℕ):Color:=
  if j<u then (if j%2=0 then 0 else 1)
  else if j<u+v then (if (j-u)%2=0 then 1 else 2)
  else (if (j-u-v)%2=0 then 2 else 0)

theorem odd_word_pair (u v w j:ℕ) (hu:u%2=1) (hv:v%2=1) (hw:w%2=1)
    (hj:j<u+v+w) (k:Color):
    (oddWord u v j=k ∨ oddWord u v ((j+1)%(u+v+w))=k) ↔ k≠intervalColor u v j:=by
  have hupos:0<u:=by omega
  have hvpos:0<v:=by omega
  have hwpos:0<w:=by omega
  by_cases hwrap:j+1=u+v+w
  · have hju:¬j<u:=by omega
    have hjv:¬j<u+v:=by omega
    have hp:(j-u-v)%2=0:=by omega
    rw [hwrap,Nat.mod_self]
    simp [oddWord,intervalColor,hju,hjv,hp,hupos]
    fin_cases k <;> decide
  · have hnot:j+1<u+v+w:=by omega
    rw [Nat.mod_eq_of_lt hnot]
    by_cases hju:j<u
    · by_cases hnext:j+1<u
      · have hpar: j%2=0 ∨ j%2=1:=by omega
        rcases hpar with hpar|hpar
        · have hpar':(j+1)%2≠0:=by omega
          simp [oddWord,intervalColor,hju,hnext,hpar,hpar']
          fin_cases k <;> decide
        · have hpar':(j+1)%2=0:=by omega
          have h0:j%2≠0:=by omega
          simp [oddWord,intervalColor,hju,hnext,h0,hpar']
          fin_cases k <;> decide
      · have he:j+1=u:=by omega
        have hpar:j%2=0:=by omega
        rw [he]
        have hnu:¬u<u:=by omega
        have hvn:u<u+v:=by omega
        simp [oddWord,intervalColor,hju,hpar,hvn]
        fin_cases k <;> decide
    · have hnju:¬j+1<u:=by omega
      by_cases hjv:j<u+v
      · by_cases hnext:j+1<u+v
        · have hpar:(j-u)%2=0 ∨ (j-u)%2=1:=by omega
          rcases hpar with hpar|hpar
          · have hp':(j+1-u)%2≠0:=by omega
            simp [oddWord,intervalColor,hju,hnju,hjv,hnext,hpar,hp']
            fin_cases k <;> decide
          · have hp':(j+1-u)%2=0:=by omega
            have h0:(j-u)%2≠0:=by omega
            simp [oddWord,intervalColor,hju,hnju,hjv,hnext,h0,hp']
            fin_cases k <;> decide
        · have he:j+1=u+v:=by omega
          have hpar:(j-u)%2=0:=by omega
          rw [he]
          have hnu:¬u+v<u:=by omega
          simp [oddWord,intervalColor,hju,hjv,hpar,hnu]
          fin_cases k <;> decide
      · have hjv':¬j+1<u+v:=by omega
        have hpar:(j-u-v)%2=0 ∨ (j-u-v)%2=1:=by omega
        rcases hpar with hpar|hpar
        · have hp':(j+1-u-v)%2≠0:=by omega
          simp [oddWord,intervalColor,hju,hnju,hjv,hjv',hpar,hp']
          fin_cases k <;> decide
        · have hp':(j+1-u-v)%2=0:=by omega
          have h0:(j-u-v)%2≠0:=by omega
          simp [oddWord,intervalColor,hju,hnju,hjv,hjv',h0,hp']
          fin_cases k <;> decide

-- A pair at safe cyclic displacement r cannot begin in the same
-- interval as the first pair if every interval has length ≤u.
theorem palette_safe_displacement (u v w j r:ℕ)
    (hvu:v≤u) (hwu:w≤u) (hj:j<u+v+w)
    (hr0:u≤r) (hr1:r≤u+v+w-u) (hupos:0<u) :
    intervalColor u v j≠intervalColor u v ((j+r)%(u+v+w)):=by
  let e:=u+v+w
  have he:0<e:=by dsimp [e]; omega
  have hj':j<e:=hj
  have hr':r<e:=by dsimp [e] at hr1 ⊢; omega
  have hjr:j+r<2*e:=by omega
  by_cases h:j+r<e
  · have hmod:(j+r)%e=j+r:=Nat.mod_eq_of_lt h
    change intervalColor u v j≠intervalColor u v ((j+r)%e)
    rw [hmod]
    unfold intervalColor
    split
    · rename_i h1
      have h2:¬j+r<u:=by omega
      simp [h2]
      split <;> decide
    · rename_i h1
      split
      · rename_i h2
        have h3:¬j+r<u:=by omega
        have h4:¬j+r<u+v:=by omega
        simp [h3,h4]
      · rename_i h2
        exfalso
        dsimp [e] at h
        omega
  · have hmod:(j+r)%e=j+r-e:=by
      rw [Nat.mod_eq_sub_mod (by omega : e≤j+r),Nat.mod_eq_of_lt (by omega : j+r-e<e)]
    change intervalColor u v j≠intervalColor u v ((j+r)%e)
    rw [hmod]
    have hgap:j+r-e+u≤j:=by dsimp [e] at hr1 ⊢; omega
    have hjre:j+r-e<e:=by omega
    unfold intervalColor
    split
    · rename_i h1
      exfalso; omega
    · rename_i h1
      split
      · rename_i h2
        have h3:j+r-e<u:=by omega
        simp [h3]
      · rename_i h2
        have h3:j+r-e<u+v:=by dsimp [e] at hj'; omega
        split
        · decide
        · simp

theorem safe_pairs_cover (u v w j r:ℕ) (hu:u%2=1) (hv:v%2=1) (hw:w%2=1)
    (hvu:v≤u) (hwu:w≤u) (hj:j<u+v+w)
    (hr0:u≤r) (hr1:r≤u+v+w-u) (k:Color):
    let e:=u+v+w
    let t:=(j+r)%e
    oddWord u v j=k ∨ oddWord u v ((j+1)%e)=k ∨
      oddWord u v t=k ∨ oddWord u v ((t+1)%e)=k:=by
  dsimp only
  have hp:0<u:=by omega
  have he:0<u+v+w:=by omega
  have hdiff:=palette_safe_displacement u v w j r hvu hwu hj hr0 hr1 hp
  by_cases h:k=intervalColor u v j
  · have hk:k≠intervalColor u v ((j+r)%(u+v+w)):=by rw [h]; exact hdiff
    have hh:=(odd_word_pair u v w _ hu hv hw (Nat.mod_lt _ he) k).2 hk
    exact Or.inr (Or.inr hh)
  · have hh:=(odd_word_pair u v w j hu hv hw hj k).2 h
    exact hh.elim Or.inl (fun h=>Or.inr (Or.inl h))

end FourPoint

#print axioms FourPoint.odd_word_pair
#print axioms FourPoint.palette_safe_displacement
#print axioms FourPoint.safe_pairs_cover
