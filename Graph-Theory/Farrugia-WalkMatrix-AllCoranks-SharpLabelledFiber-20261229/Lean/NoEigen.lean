import QuotientEq
namespace WalkFiber

theorem no_orthogonal_eigenvector (k:ℕ) (hk:0<k) (c lam:ℝ) (x y:ℕ→ℝ)
    (hc:(k%2=1 ∧ c= -1)∨(k%2=0 ∧ c=0))
    (h:EigenEq k c lam x y):
    (∀ i<k,x i=0) ∧ (∀ i<k,y i=0):=by
  by_cases hlam:lam=0
  · subst lam; exact zero_eigenvalue k c x y h
  · by_cases hlc:lam-c=0
    · have he:lam=c:=by linarith
      subst lam
      rcases hc with ⟨hk',hc⟩|⟨hk',hc⟩
      · subst c; exact c_eigenvalue k hk x y h
      · subst c; exact False.elim (hlam rfl)
    · obtain ⟨X,hX0,hX,hdiff,hrec,hfirst,hlast,hlast'⟩:=extend_eigen k hk c lam x y h hlam hlc
      by_cases h0:X 0=0
      · have h1:X 1=0:=by rw [hfirst,h0,mul_zero]
        have hzero:=recurrence_unique_prefix (1-1/(lam*(lam-c))) X (fun _=>0) k h0 h1 hrec
          (fun i hi=>by ring)
        refine ⟨?_,?_⟩
        · intro i hi
          rw [←hX i hi]
          exact hzero (i+1) (by omega)
        · intro i hi
          rw [←hdiff i hi,hzero (i+1) (by omega),hzero i (by omega)]
          ring
      · exact False.elim (chosen_parity_no_boundary k c lam X hc hlam hlc h0 hrec hfirst hlast hlast')

end WalkFiber

#print axioms WalkFiber.no_orthogonal_eigenvector
