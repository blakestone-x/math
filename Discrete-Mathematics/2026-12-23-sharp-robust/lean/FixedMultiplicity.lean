import SharpTradeoff
import Mathlib.Data.Nat.Sqrt
namespace Sharp
open Finset Robust
set_option maxHeartbeats 1000000

/-- Fixed multiplicity version. The degree threshold can depend on m. -/
theorem fixed {m n R a b : ℕ} (hm : 0<m) (hn : 2*m+296 ≤ n) (ev : 4 ∣ n)
    (hR : 2*m ≤ R^2) (gain : a*(n+4*R)^2 < b*m*n) :
    ∃ d₀ : ℕ, ∀ D ≥ d₀, ∃ (N : ℕ) (_ : NeZero N) (T : Finset (ZMod N)),
      a*D^2 < b*(m*N) ∧ 0 ∉ T ∧ (∀ x ∈ T, -x ∈ T) ∧
      Guarantees N D m T ∧ Mixed N m T := by
  obtain ⟨d₀,g⟩ := model_scale hn ev hR a b gain
  refine ⟨d₀,fun D hD => ?_⟩
  obtain ⟨W,nz,S,M,cost,big,w⟩ := g (D+1) (by omega)
  obtain ⟨T,h⟩ := use_model M (show m ≤ 1*m by simp) cost big (show D+1=D/1+1 by simp)
  have c : Certificate (1*W) D m T := h
  refine ⟨1*W,inferInstance,T,?_,c.1,c.2.1,guarantees hm c⟩
  rw [one_mul,← mul_assoc]
  exact lt_of_le_of_lt (Nat.mul_le_mul_left a (Nat.pow_le_pow_left (Nat.le_succ _) _)) w

private theorem gain83 (m : ℕ) (hm : 2048 ≤ m) :
    ∃ n R : ℕ, 2*m+296 ≤ n ∧ 4 ∣ n ∧ 2*m ≤ R^2 ∧ 83*(n+4*R)^2 < 200*m*n := by
  let n := 2*m+296+2*(m%2)
  let u := Nat.sqrt (2*m)
  have p : 64 ≤ u := Nat.le_sqrt.mpr (by omega)
  have q : u*u ≤ 2*m := Nat.sqrt_le _
  have t := (Nat.mul_le_mul_right _ p).trans q
  have b : 8*(n+4*(u+1)) ≤ 17*m+2416 := by unfold n;omega
  refine ⟨n,u+1,by unfold n;omega,by unfold n;omega,(Nat.lt_succ_sqrt' _).le,?_⟩
  have g : 83*(17*m+2416)^2 < 64*(200*m*(2*m+296)) := by
    nlinarith only [hm,Nat.mul_le_mul_left m hm]
  apply Nat.lt_of_mul_lt_mul_left (a:=64)
  calc
    _ = 83*(8*(n+4*(u+1)))^2 := by ring
    _ ≤ 83*(17*m+2416)^2 := by gcongr
    _ < _ := g
    _ ≤ 64*(200*m*n) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (by unfold n;omega))

theorem uniform83 :
    ∃ K : ℕ, ∀ m ≥ 2048, ∀ D ≥ m*K,
      ∃ (N : ℕ) (_ : NeZero N) (T : Finset (ZMod N)),
        83*D^2 < 200*(m*N) ∧ 0 ∉ T ∧ (∀ x ∈ T, -x ∈ T) ∧
        Guarantees N D m T ∧ Mixed N m T := by
  let P (m D : ℕ) := ∃ (N : ℕ) (_ : NeZero N) (T : Finset (ZMod N)),
    83*D^2 < 200*(m*N) ∧ 0 ∉ T ∧ (∀ x ∈ T, -x ∈ T) ∧
    Guarantees N D m T ∧ Mixed N m T
  have ex (m : ℕ) : ∃ d₀ : ℕ, ∀ D ≥ d₀, 2048 ≤ m → P m D := by
    by_cases h : 2048 ≤ m
    · obtain ⟨n,R,s,e,t,g⟩ := gain83 m h
      obtain ⟨d,f⟩ := fixed (by omega) s e t g
      exact ⟨d,fun D hd _ => f D hd⟩
    exact ⟨0,fun _ _ a => False.elim (h a)⟩
  choose d f using ex
  obtain ⟨J,hJ,g⟩ := growing 83 200 (by decide)
  let K := J+(range J).sup d
  refine ⟨K,fun m hm D hd => ?_⟩
  by_cases h : m < J
  · have a : d m ≤ (range J).sup d := le_sup (f:=d) (mem_range.mpr h)
    have t := Nat.le_mul_of_pos_left K (show 0 < m by omega)
    exact f m D (by unfold K at *;omega) hm
  obtain ⟨N,nz,T,ratio,cert⟩ := g m (by omega) D
    ((Nat.mul_le_mul_left _ (show J ≤ K by unfold K;omega)).trans hd)
  exact ⟨N,nz,T,ratio,cert.1,cert.2.1,guarantees (by omega) cert⟩

theorem strict_improvement : Real.sqrt 2 - 1 < 83/200 := by
  have s := Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)
  nlinarith

#print axioms fixed
#print axioms uniform83
#print axioms strict_improvement
end Sharp
