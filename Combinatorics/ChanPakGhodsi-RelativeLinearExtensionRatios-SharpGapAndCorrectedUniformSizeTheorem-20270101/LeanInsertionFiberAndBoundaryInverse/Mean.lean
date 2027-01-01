import FiberLaw
namespace ChanPakShuffle
open scoped BigOperators
open ChanPakGap ChanPakInsertion

theorem J_le {M k:ℕ} (s:Fin (M+1)) (ell right:Fin k→Fin (M+1))
    (q:Orders (fiberRel ell right) (M+k)):J s ell right q≤k := by
  unfold J markedCount
  exact (Finset.card_filter_le _ _).trans_eq (by simp)

theorem fiber_mean_lower {M k:ℕ} (hM:0<M) (s:Fin (M+1)) (ell right:Fin k→Fin (M+1))
    (hs:∀i,ell i≤s ∧ s≤right i):
    k*Fintype.card (Orders (fiberRel ell right) (M+k))≤
      (M+1)*∑q:Orders (fiberRel ell right) (M+k),J s ell right q := by
  classical
  letI:Nonempty (Fin M):=⟨⟨0,hM⟩⟩
  have H:=composition_central_reweight k (caps s ell right) (caps_downward _ _ _) (fun x=>(x:ℚ)) (by intro i j h; change (i:ℚ)≤j; exact_mod_cast h)
  have HE:=central_mean_exact (α:=Fin M) k
  rw [Fintype.card_fin] at HE
  let N:ℚ:=Fintype.card (Sym (Option (Fin M)) k)
  let A:ℚ:=Fintype.card (Orders (fiberRel ell right) (M+k))
  let B:ℚ:=∑q:Orders (fiberRel ell right) (M+k),(J s ell right q:ℚ)
  let S:ℚ:=∑u:Sym (Option (Fin M)) k,(central u.val:ℚ)
  have Hc:(M+1:ℚ)*S=k*N:=by
    dsimp [S,N]
    exact_mod_cast HE
  have Hineq:S*A≤N*B:=by
    dsimp only [B,A]
    rw [fiber_sum s ell right hs (fun x=>(x:ℚ)),fiber_count s ell right hs]
    exact H
  have HN:0<N:=by dsimp [N]; exact_mod_cast layerCard_pos (α:=Option (Fin M)) k
  have Hfin:(k:ℚ)*A≤(M+1:ℚ)*B:=by
    apply le_of_mul_le_mul_left (a:=N) _ HN
    calc
      N*((k:ℚ)*A) = ((M+1:ℚ)*S)*A:=by rw [Hc]; ring
      _ ≤ (M+1:ℚ)*(N*B):=by rw [mul_assoc]; exact mul_le_mul_of_nonneg_left Hineq (by positivity)
      _ = N*((M+1:ℚ)*B):=by ring
  dsimp [A,B] at Hfin
  exact_mod_cast Hfin

theorem fiber_insertion_bounds {M k:ℕ} (hM:0<M) (s:Fin (M+1)) (ell right:Fin k→Fin (M+1))
    (hs:∀i,ell i≤s ∧ s≤right i):
    (M+k+1)*Fintype.card (Orders (fiberRel ell right) (M+k)) ≤
      (M+1)*Fintype.card (Orders (markedRel (fiberRel ell right) (DL s) (DU s)) (M+k+1)) ∧
    Fintype.card (Orders (markedRel (fiberRel ell right) (DL s) (DU s)) (M+k+1)) ≤
      (k+1)*Fintype.card (Orders (fiberRel ell right) (M+k)) := by
  classical
  rw [insertion_count]
  simp_rw [J_actual_gap_count,Finset.sum_add_distrib]
  have H:=fiber_mean_lower hM s ell right hs
  have Hupper:(∑q:Orders (fiberRel ell right) (M+k),J s ell right q) ≤
      k*Fintype.card (Orders (fiberRel ell right) (M+k)):=by
    calc
      _ ≤ ∑q:Orders (fiberRel ell right) (M+k),k:=Finset.sum_le_sum fun q _=>J_le s ell right q
      _ = _:=by simp [Finset.sum_const,mul_comm]
  simp only [Finset.sum_const,nsmul_eq_mul,Finset.card_univ,mul_one]
  constructor
  · nlinarith
  · nlinarith

end ChanPakShuffle
#print axioms ChanPakShuffle.J_le
#print axioms ChanPakShuffle.fiber_mean_lower
#print axioms ChanPakShuffle.fiber_insertion_bounds
