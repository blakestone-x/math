import Saturation
import Mathlib.Tactic.NormNum

/-! The proposed transversal cannot work in the entire parameter range
in which the nominal coefficient would beat the parity bound. -/
namespace Descent.Saturation
set_option maxHeartbeats 1200000

variable {p n : ℕ}

private theorem fifteen [NeZero p] {f : ZMod 15 → ZMod p} (r : Rigidity f) : False := by
  have e := r.four 2 (by decide)
  have g := r.four 3 (by decide)
  rw [show (2+2+(2+2):ZMod 15)=8 by decide] at e
  rw [show (3+3+(3+3):ZMod 15)=12 by decide] at g
  have h := r.unique 2 3 8 12 (by decide) (by decide) (by decide) (by decide) (by decide)
    (by decide) (by decide) (by decide) (by rw [e,g])
  exact (by decide : ¬ ((2:ZMod 15)=8 ∨ (2:ZMod 15)=12)) h

private theorem twentyOne [NeZero p] {f : ZMod 21 → ZMod p} (r : Rigidity f) : False := by
  have e := r.four 1 (by decide)
  have g := r.four 6 (by decide)
  rw [show (1+1+(1+1):ZMod 21)=4 by decide] at e
  rw [show (6+6+(6+6):ZMod 21)=3 by decide] at g
  have h := r.unique 1 6 4 3 (by decide) (by decide) (by decide) (by decide) (by decide)
    (by decide) (by decide) (by decide) (by rw [e,g])
  exact (by decide : ¬ ((1:ZMod 21)=4 ∨ (1:ZMod 21)=3)) h

private theorem nz (a : ℕ) (h : 0 < a) (hn : a < n) : (a:ZMod n) ≠ 0 := by
  rw [Ne, ZMod.natCast_eq_zero_iff]
  exact fun b => hn.not_ge (Nat.le_of_dvd h b)

theorem no_column [NeZero n] [NeZero p] (size : n+1=2*p) (hp : 8 ≤ p)
    (f : ZMod n → ZMod p) (a : ZMod p) (h0 : f 0=0) (sym : ∀ i, f (-i)= -f i) :
    ¬ Covers f a := by
  intro cov
  have r := rigid size h0 sym cov
  by_cases s : n=15
  · subst n;exact fifteen r
  by_cases t : n=21
  · subst n;exact twentyOne r
  have b : 17 ≤ n := by omega
  have n₁ : (1:ZMod n) ≠ 0 := by exact_mod_cast nz 1 (by decide) (by omega : 1<n)
  have n₂ : (2:ZMod n) ≠ 0 := by exact_mod_cast nz 2 (by decide) (by omega : 2<n)
  have n₃ : (7:ZMod n) ≠ 0 := by exact_mod_cast nz 7 (by decide) (by omega : 7<n)
  have n₄ : (8:ZMod n) ≠ 0 := by exact_mod_cast nz 8 (by decide) (by omega : 8<n)
  have n₅ : (14:ZMod n) ≠ 0 := by exact_mod_cast nz 14 (by decide) (by omega : 14<n)
  have n₆ : (9:ZMod n) ≠ 0 := by exact_mod_cast nz 9 (by decide) (by omega : 9<n)
  have n₇ : (15:ZMod n) ≠ 0 := by exact_mod_cast nz 15 (by decide) (by omega : 15<n)
  have n₈ : (21:ZMod n) ≠ 0 := by
    have g : ¬ n ∣ 21 := fun e => t (Nat.eq_of_dvd_of_lt_two_mul (by decide) e (by omega)).symm
    exact_mod_cast (mt (ZMod.natCast_eq_zero_iff 21 n).mp g)
  have val : (8:ZMod n) ≠ 14 := by
    intro h
    have x : (6:ZMod n) ≠ 0 := by exact_mod_cast nz 6 (by decide) (by omega : 6<n)
    apply x
    rw [show (6:ZMod n)=14-8 by ring,h,sub_self]
  have u : (8:ZMod n) ≠ -1 := by
    intro g;apply n₆;rw [show (9:ZMod n)=8+1 by ring,g,neg_add_cancel]
  have v : (14:ZMod n) ≠ -7 := by
    intro g;apply n₈;rw [show (21:ZMod n)=14+7 by ring,g,neg_add_cancel]
  have z : (8:ZMod n) ≠ -7 := by
    intro g;apply n₇;rw [show (15:ZMod n)=8+7 by ring,g,neg_add_cancel]
  have e := r.four 2 n₂
  rw [show (2+2+(2+2):ZMod n)=8 by ring] at e
  have g := r.dbl 1 (-7) n₁ (neg_ne_zero.mpr n₃)
  rw [show (1+1:ZMod n)=2 by ring,show (-7+ -7:ZMod n)= -14 by ring,sym,sym] at g
  have eq : f 8 + f (-1) = f 14 + f (-7) := by
    rw [e,sym,sym]
    have h := congrArg (fun x => x + f 14 + -f 1) g
    rw [show f 2+ -f 14+f 14+ -f 1=f 2+ -f 1 by abel,
        show f 1+ -f 7+f 14+ -f 1=f 14+ -f 7 by abel] at h
    exact h
  have collision := r.unique 8 (-1) 14 (-7) n₄ (neg_ne_zero.mpr n₁) n₅ (neg_ne_zero.mpr n₃)
    u v (by rwa [show (8+ -1:ZMod n)=7 by ring]) (by ring) eq
  exact collision.elim val z

#print axioms no_column
end Descent.Saturation
