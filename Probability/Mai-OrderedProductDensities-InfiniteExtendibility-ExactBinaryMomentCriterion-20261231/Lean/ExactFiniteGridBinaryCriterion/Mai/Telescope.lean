import Mai.Moments
open scoped BigOperators
namespace Mai
variable {d N : ℕ}

theorem suffix_telescope (a : ℕ→ℝ) (ha : ∀ j,a j≠0) (n i : ℕ) (hi : i≤n) :
    a n*(∏ j∈Finset.range n,if i≤j then a j/a (j+1) else 1)=a i := by
  induction n generalizing i with
  | zero =>
    have h : i=0 := by omega
    rw [h]
    simp
  | succ n ih =>
    rw [Finset.prod_range_succ]
    by_cases h : i≤n
    · rw [if_pos h]
      calc _ = a n*(∏ j∈Finset.range n,if i≤j then a j/a (j+1) else 1) := by field_simp [ha (n+1)]
        _=a i:=ih i h
    · have he : i=n+1 := by omega
      subst i
      rw [if_neg (by omega : ¬n+1≤n)]
      have hp : (∏ j∈Finset.range n,if n+1≤j then a j/a (j+1) else 1)=1 := by
        apply Finset.prod_eq_one
        intro j hj
        rw [if_neg (by have hh:=Finset.mem_range.mp hj; omega)]
      rw [hp,mul_one,mul_one]

theorem grid_telescope (g : Fin d→Fin (N+1)→ℝ) (hg : ∀ r i,0<g r i)
    (r : Fin d) (i : Fin (N+1)) :
    g r (Fin.last N)*(∏ j : Fin N,if i≤j.castSucc then g r j.castSucc/g r j.succ else 1)=g r i := by
  let a : ℕ→ℝ := fun j=> if h : j<N+1 then g r ⟨j,h⟩ else 1
  have ha (j : ℕ) : a j≠0 := by
    unfold a
    split <;> rename_i h
    · exact ne_of_gt (hg r ⟨j,h⟩)
    · exact one_ne_zero
  have hl : a N = g r (Fin.last N) := by simp [a,Fin.last]
  have he : a i.val=g r i := by unfold a; rw [dif_pos i.isLt]
  have hprod : (∏ j : Fin N,if i≤j.castSucc then g r j.castSucc/g r j.succ else 1)=
      ∏ j∈Finset.range N,if i.val≤j then a j/a (j+1) else 1 := by
    rw [←Fin.prod_univ_eq_prod_range]
    apply Finset.prod_congr rfl
    intro j hj
    have hj' : j.val<N+1 := by omega
    have hj'' : j.val+1<N+1 := by omega
    have h1 : a j.val=g r j.castSucc := by unfold a; rw [dif_pos hj']; rfl
    have h2 : a (j.val+1)=g r j.succ := by unfold a; rw [dif_pos hj'']; rfl
    rw [h1,h2]
    rfl
  rw [hprod,←hl,←he]
  exact suffix_telescope a ha N i.val (Nat.le_of_lt_succ i.isLt)

theorem grid_cut_product (g : Fin d→Fin (N+1)→ℝ) (hg : ∀ r i,0<g r i)
    (f : Fin d→Fin (N+1)) (k : Fin N→ℕ)
    (hk : ∀ j r, f r≤j.castSucc ↔ r.val<k j) :
    baseProduct g (Fin.last N)*(∏ j,ratioMoment g j (k j))=orderProduct g f := by
  unfold baseProduct orderProduct ratioMoment
  have he : (∏ j : Fin N,∏ r : Fin d,if r.val<k j then g r j.castSucc/g r j.succ else 1)=
      ∏ r : Fin d, ∏ j : Fin N, if f r≤j.castSucc then g r j.castSucc/g r j.succ else 1 := by
    rw [Finset.prod_comm]
    apply Finset.prod_congr rfl
    intro r hr
    apply Finset.prod_congr rfl
    intro j hj
    by_cases h : f r≤j.castSucc
    · rw [if_pos ((hk j r).mp h),if_pos h]
    · rw [if_neg (fun hh=>h ((hk j r).mpr hh)),if_neg h]
  rw [he,←Finset.prod_mul_distrib]
  apply Finset.prod_congr rfl
  intro r hr
  exact grid_telescope g hg r (f r)

end Mai

#print axioms Mai.suffix_telescope
#print axioms Mai.grid_telescope
#print axioms Mai.grid_cut_product
