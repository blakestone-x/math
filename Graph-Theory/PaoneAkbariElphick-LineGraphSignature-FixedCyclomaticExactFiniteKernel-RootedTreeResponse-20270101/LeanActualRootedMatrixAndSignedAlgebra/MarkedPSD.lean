import PairTransfers
namespace Paone
open Matrix
noncomputable def markedSchur (L:ℕ) (s:ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  (1/((L:ℝ)+1)) • !![(L:ℝ),s;s,(L:ℝ)]
def exchange : Matrix (Fin 2) (Fin 2) ℝ := !![0,1;1,0]
noncomputable def markedImprovement (L:ℕ) (s:ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  markedSchur L s-s•exchange
theorem markedImprovement_quadratic (L:ℕ) (s:ℝ) (hs:s^2=1) (v:Fin 2→ℝ) :
    dotProduct v ((markedImprovement L s).mulVec v)=
      (L:ℝ)/((L:ℝ)+1)*(v 0-s*v 1)^2 := by
  have hL:(L:ℝ)+1≠0:=by positivity
  simp [markedImprovement,markedSchur,exchange,Matrix.mulVec,dotProduct,Fin.sum_univ_two,
    Matrix.sub_apply]
  field_simp
  nlinarith [congrArg (fun z:ℝ=>z*(L:ℝ)*v 1^2) hs]
theorem markedImprovement_psd (L:ℕ) (s:ℝ) (hs:s^2=1) (v:Fin 2→ℝ) :
    0≤dotProduct v ((markedImprovement L s).mulVec v) := by
  rw [markedImprovement_quadratic L s hs v]
  positivity
theorem markedImprovement_pullback {I:Type*} (L:ℕ) (s:ℝ) (hs:s^2=1) (f:Fin 2→I) (v:I→ℝ) :
    0≤dotProduct (v∘f) ((markedImprovement L s).mulVec (v∘f)) :=
  markedImprovement_psd L s hs _
theorem branch_replacement (t:Response) (ht:TreeGood t) (score:ℚ→ℤ)
    (hmono:Monotone score) (hrank:∀ x,score x≤score 0+2) :
    t.sig+score (1-t.rho)≤max (score 0) (score 2-1) := by
  have hsig:=ht.2.1
  by_cases hz:t.sig=0
  · rw [hz,ht.2.2.1 hz,sub_self,zero_add]
    exact le_max_left _ _
  · by_cases hm:t.sig= -1
    · have hr: -1≤t.rho := by
        by_cases hn:t.rho<0
        · rw [ht.2.2.2 hm hn]
        · linarith
      have hh:=hmono (show 1-t.rho≤2 by linarith)
      have hbound:t.sig+score (1-t.rho)≤score 2-1:=by omega
      exact hbound.trans (le_max_right _ _)
    · have hh:=hrank (1-t.rho)
      have hbound:t.sig+score (1-t.rho)≤score 0:=by omega
      exact hbound.trans (le_max_left _ _)
theorem multiple_marks_removal (m:ℕ) (hm:2≤m) (score:ℚ→ℤ) (hrank:∀ x,score x≤score 0+2) :
    score (2*m)-m≤score 0 := by
  have h:=hrank (2*m)
  omega
end Paone

#print axioms Paone.markedSchur
#print axioms Paone.exchange
#print axioms Paone.markedImprovement
#print axioms Paone.markedImprovement_quadratic
#print axioms Paone.markedImprovement_psd
#print axioms Paone.markedImprovement_pullback
#print axioms Paone.branch_replacement
#print axioms Paone.multiple_marks_removal
