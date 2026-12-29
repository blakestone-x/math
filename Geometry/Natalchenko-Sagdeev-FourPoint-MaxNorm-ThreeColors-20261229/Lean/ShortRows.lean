import Coloring
namespace FourPoint

def modColor (n:ℕ):Color:=⟨n%3,by omega⟩
def alternatingPhase (i:ℕ):Color:=if i%2=0 then 0 else 1

def thirdColor (x y:Color):Color:=
  if x≠0 ∧ y≠0 then 0 else if x≠1 ∧ y≠1 then 1 else 2

theorem thirdColor_avoids (x y:Color):thirdColor x y≠x ∧ thirdColor x y≠y:=by
  fin_cases x <;> fin_cases y <;> decide

def phase (d τ i:ℕ):Color:=
  if i+1=d then thirdColor (alternatingPhase (d-2)) (modColor τ) else alternatingPhase i

theorem phase_start (d τ:ℕ) (hd:2≤d):phase d τ 0=0:=by
  simp [phase,show ¬0+1=d by omega,alternatingPhase]

theorem phase_neighbor (d τ i:ℕ) (hi:i+1<d):phase d τ i≠phase d τ (i+1):=by
  unfold phase
  rw [if_neg (by omega : ¬i+1=d)]
  by_cases h:i+1+1=d
  · rw [if_pos h,show d-2=i by omega]
    exact Ne.symm (thirdColor_avoids _ _).1
  · rw [if_neg h]
    unfold alternatingPhase
    by_cases h0:i%2=0
    · have h1:(i+1)%2≠0:=by omega
      simp [h0,h1]
    · have h1:(i+1)%2=0:=by omega
      simp [h0,h1]

theorem phase_seam (d τ:ℕ) (hd:2≤d):phase d τ (d-1)≠modColor τ:=by
  unfold phase
  rw [if_pos (by omega : d-1+1=d)]
  exact (thirdColor_avoids _ _).2

def shortRowWord (d τ i j:ℕ):Color:=modColor (j+(phase d τ i).val)

theorem mod_pair (x:ℕ) (k:Color):
    (modColor x=k ∨ modColor (x+1)=k) ↔ k≠modColor (x+2):=by
  fin_cases k <;> simp [modColor,Fin.ext_iff] <;> omega

theorem phase_missing_distinct (x:ℕ) (p q:Color) (h:p≠q):
    modColor (x+p.val+2)≠modColor (x+q.val+2):=by
  intro he
  have he':(x+p.val+2)%3=(x+q.val+2)%3:=congrArg Fin.val he
  have hp:p.val<3:=p.isLt
  have hq:q.val<3:=q.isLt
  exact h (Fin.ext (by omega))

theorem short_rows_complete (e d τ:ℕ) (he:e%3=0) (hd:2≤d):
    ∃ row:ℕ→ℕ→Color,
      (∀ i j:ℕ,i+1<d → ∀ k:Color,
        row i j=k ∨ row i (j+1)=k ∨ row (i+1) j=k ∨ row (i+1) (j+1)=k) ∧
      (∀ j:ℕ,∀ k:Color,
        row (d-1) j=k ∨ row (d-1) (j+1)=k ∨ row 0 (j+τ)=k ∨ row 0 (j+1+τ)=k) ∧
      (∀ i j:ℕ,row i (j+e)=row i j):=by
  refine ⟨shortRowWord d τ,?_,?_,?_⟩
  · intro i j hi k
    let p:=phase d τ i
    let q:=phase d τ (i+1)
    have hneq:=phase_missing_distinct j p q (phase_neighbor d τ i hi)
    change modColor (j+p.val)=k ∨ modColor (j+1+p.val)=k ∨
      modColor (j+q.val)=k ∨ modColor (j+1+q.val)=k
    rw [show j+1+p.val=j+p.val+1 by omega,show j+1+q.val=j+q.val+1 by omega]
    by_cases hk:k=modColor (j+p.val+2)
    · have h':k≠modColor (j+q.val+2):=by rw [hk]; exact hneq
      exact Or.inr (Or.inr ((mod_pair _ k).2 h'))
    · exact ((mod_pair _ k).2 hk).elim Or.inl (fun h=>Or.inr (Or.inl h))
  · intro j k
    let p:=phase d τ (d-1)
    let q:=modColor τ
    have hneq:=phase_missing_distinct j p q (phase_seam d τ hd)
    unfold shortRowWord
    rw [phase_start d τ hd]
    change modColor (j+p.val)=k ∨ modColor (j+1+p.val)=k ∨ modColor (j+τ+0)=k ∨ modColor (j+1+τ+0)=k
    have hmod (x:ℕ):modColor (x+τ)=modColor (x+q.val):=by
      apply Fin.ext
      change (x+τ)%3=(x+τ%3)%3
      omega
    simp only [add_zero]
    rw [hmod j,hmod (j+1),show j+1+p.val=j+p.val+1 by omega,show j+1+q.val=j+q.val+1 by omega]
    by_cases hk:k=modColor (j+p.val+2)
    · have h':k≠modColor (j+q.val+2):=by rw [hk]; exact hneq
      exact Or.inr (Or.inr ((mod_pair _ k).2 h'))
    · exact ((mod_pair _ k).2 hk).elim Or.inl (fun h=>Or.inr (Or.inl h))
  · intro i j
    apply Fin.ext
    change (j+e+(phase d τ i).val)%3=(j+(phase d τ i).val)%3
    omega

end FourPoint

#print axioms FourPoint.thirdColor_avoids
#print axioms FourPoint.phase_start
#print axioms FourPoint.phase_neighbor
#print axioms FourPoint.phase_seam
#print axioms FourPoint.mod_pair
#print axioms FourPoint.phase_missing_distinct
#print axioms FourPoint.short_rows_complete
