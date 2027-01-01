import TieFinal
namespace CSR.Tie

def HasCost (w : List Bool) (n : ℕ) : Prop :=
  ∃ (s : ℕ) (T : Table s) (p : List Bool), emit T 0 p=w ∧ cost T p=n

theorem optimal_exists (w : List Bool) (h : ∃n,HasCost w n) :
    ∃ (s : ℕ) (T : Table s) (p : List Bool), Optimal w T p := by
  classical
  obtain ⟨s,T,p,he,hc⟩:=Nat.find_spec h
  refine ⟨s,T,p,he,?_⟩
  intro r U u hu
  rw [hc]
  exact Nat.find_min' h ⟨r,U,u,hu,rfl⟩

theorem all_tie_cost_lower (t : ℕ) {s : ℕ} (T : Table s) (p : List Bool)
    (h : emit T 0 p=tieWord t) :
    8*an t+15≤cost T p := by
  obtain ⟨r,U,u,ho⟩:=optimal_exists (tieWord t) ⟨cost T p,s,T,p,h,rfl⟩
  have hc:=every_tie_optimum t U u ho
  rw [←hc.1]
  exact ho.2 s T p h

theorem exact_optimal_state_set (t : ℕ) (s : ℕ) :
    (∃ (T : Table s) (p : List Bool),Optimal (tieWord t) T p) ↔ (s=0∨s=1) := by
  constructor
  · rintro ⟨T,p,h⟩
    exact (every_tie_optimum t T p h).2
  · intro hs
    have H:=actual_two_descriptions t
    rcases hs with h|h <;> subst s
    · refine ⟨oneTable (an t) (bn t),
        List.replicate (2*an t) false++List.replicate (cn t) true,H.1,?_⟩
      intro r U u hu
      rw [H.2.2.1]
      exact all_tie_cost_lower t U u hu
    · refine ⟨twoTable (an t),
        List.replicate (2*an t) false++true::List.replicate (2*an t) false,H.2.1,?_⟩
      intro r U u hu
      rw [H.2.2.2]
      exact all_tie_cost_lower t U u hu

theorem tieWords_strict_in_length {t v : ℕ} (h : t<v) :
    (tieWord t).length<(tieWord v).length := by
  have hU : u t<u v := by unfold u; omega
  have hU0:=u_ge t
  have hU1:=u_ge v
  have hmul:=mul_pos (show 0<u v-u t by omega) (show 0<u v+u t by omega)
  have hL : L t<L v := by unfold L; nlinarith
  have ht : (an t:ℤ)=L t := Int.toNat_of_nonneg (by have H:=L_ge t; omega)
  have hv : (an v:ℤ)=L v := Int.toNat_of_nonneg (by have H:=L_ge v; omega)
  have han : an t<an v := by omega
  have han0:=nat_L_ge t
  simp [tieWord]
  nlinarith [Nat.mul_lt_mul_of_pos_right han (show 0<an v by omega),
             Nat.mul_lt_mul_of_pos_left han (show 0<an t by omega)]

end CSR.Tie

#print axioms CSR.Tie.optimal_exists
#print axioms CSR.Tie.all_tie_cost_lower
#print axioms CSR.Tie.exact_optimal_state_set
#print axioms CSR.Tie.tieWords_strict_in_length
