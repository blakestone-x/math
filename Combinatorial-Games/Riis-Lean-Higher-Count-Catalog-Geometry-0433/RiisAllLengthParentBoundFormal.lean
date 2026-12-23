import Mathlib
import RiisP16TailFormal
noncomputable section
namespace RiisAllLengthParentBound
open RiisP16Tail
set_option maxHeartbeats 1000000

theorem nq_step_up (n : Nat) (hn:n≤15) :
    (n:Real)*(15/16:Real)^n≤((n+1:Nat):Real)*(15/16:Real)^(n+1) := by
  rw [pow_succ]
  push_cast
  have H : (n:Real)≤((n:Real)+1)*(15/16:Real) := by
    have E:(n:Real)≤15:=by exact_mod_cast hn
    linarith
  calc
    _ ≤ (((n:Real)+1)*(15/16:Real))*(15/16:Real)^n := mul_le_mul_of_nonneg_right H (pow_nonneg (by norm_num) _)
    _ = _ := by ring

theorem nq_mono_to16 (n m : Nat) (H : n ≤ m) (hm : m ≤ 16) :
    (n:Real)*(15/16:Real)^n≤(m:Real)*(15/16:Real)^m := by
  induction H with
  | refl=>rfl
  | @step m hm' ih=>
    exact (ih (by omega)).trans (nq_step_up m (by omega))

theorem parent_bound_all (Z O z o : Nat)
    (hz:Z≤z) (ho:O≤o) (hz1:1≤z) (ho4:4≤o) :
    let o0:=max O 4
    let z0:=max (max Z 1) (16-o0)
    ((z+o:Nat):Real)*u z o≤((z0+o0:Nat):Real)*u z0 o0 := by
  dsimp only
  let o0:=max O 4
  let z0:=max (max Z 1) (16-o0)
  have ho0:o0≤o:=max_le ho ho4
  have h16:16≤z0+o0:=by unfold z0;omega
  have Hn : ((z+o:Nat):Real)*(15/16:Real)^(z+o)≤((z0+o0:Nat):Real)*(15/16:Real)^(z0+o0) := by
    by_cases H:z0+o0≤z+o
    · exact nq_antitone (z0+o0) (z+o) (by omega) H
    · have He:z0+o0=16:=by unfold z0 at *;omega
      rw [He]
      exact nq_mono_to16 (z+o) 16 (by omega) (by omega)
  rw [u_factor,u_factor,←mul_assoc,←mul_assoc]
  exact mul_le_mul Hn (pow_le_pow_of_le_one (by norm_num) (by norm_num) ho0)
    (pow_nonneg (by norm_num) _) (mul_nonneg (by positivity) (pow_nonneg (by norm_num) _))

end RiisAllLengthParentBound
#print axioms RiisAllLengthParentBound.parent_bound_all

