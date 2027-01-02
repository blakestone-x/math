import Mathlib.Data.Real.Sqrt
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Tactic

noncomputable section
open Finset
open scoped BigOperators
namespace TreeHit
variable {V : Type*} [Fintype V] [DecidableEq V]

def deg (w : V→V→ℝ) (a : V) := ∑ b,w a b

def lap (w : V→V→ℝ) (h : V→ℝ) (a : V) := ∑ b,w a b*(h a-h b)

def energy (w : V→V→ℝ) (g h : V→ℝ) := ∑ a,∑ b,g a*w a b*(h a-h b)^2

omit [DecidableEq V] in
theorem lap_pair (w : V→V→ℝ) (hw : ∀ a b,w a b=w b a) (f h : V→ℝ) :
    (∑ a,f a*lap w h a) = ∑ a,h a*lap w f a := by
  unfold lap
  simp_rw [Finset.mul_sum]
  have hcross : (∑ a : V,∑ b : V,f a*w a b*h b)=∑ a : V,∑ b : V,h a*w a b*f b := by
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro a _
    apply Finset.sum_congr rfl
    intro b _
    rw [hw b a]
    ring
  simp_rw [← mul_assoc,mul_sub,Finset.sum_sub_distrib]
  rw [hcross]
  congr 1
  apply Finset.sum_congr rfl
  intro a _
  apply Finset.sum_congr rfl
  intro b _
  ring

omit [DecidableEq V] in
theorem lap_square (w : V→V→ℝ) (h : V→ℝ) (a : V) :
    lap w (fun v=>h v^2) a=2*h a*lap w h a-∑ b,w a b*(h a-h b)^2 := by
  unfold lap
  rw [Finset.mul_sum,← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro b _
  ring

theorem occupation_pair (w : V→V→ℝ) (hw : ∀ a b,w a b=w b a) (g f : V→ℝ) (x y : V)
    (hxy:x≠y) (hf:f y=0) (hg:∀ a≠y,lap w g a=if a=x then 1 else 0) :
    (∑ a,g a*lap w f a)=f x := by
  rw [lap_pair w hw]
  have he (a : V) : f a*lap w g a=if a=x then f x else 0 := by
    by_cases ha:a=y
    · subst a; simp [hf,hxy.symm]
    · rw [hg a ha]
      by_cases ha':a=x
      · subst a; simp
      · simp [ha']
  simp_rw [he]
  simp

theorem mean_occupation (w : V→V→ℝ) (hw : ∀ a b,w a b=w b a) (g h : V→ℝ) (x y : V)
    (hxy:x≠y) (hh:h y=0) (hg0:g y=0)
    (hp:∀ a≠y,lap w h a=deg w a) (hg:∀ a≠y,lap w g a=if a=x then 1 else 0) :
    h x=∑ a,g a*deg w a := by
  have he (a : V) : g a*lap w h a=g a*deg w a := by
    by_cases ha:a=y
    · subst a; simp [hg0]
    · rw [hp a ha]
  rw [← occupation_pair w hw g h x y hxy hh hg]
  simp_rw [he]

theorem moment_energy (w : V→V→ℝ) (hw : ∀ a b,w a b=w b a) (g h q : V→ℝ) (x y : V)
    (hxy:x≠y) (hh:h y=0) (hq:q y=0) (hg0:g y=0)
    (hp:∀ a≠y,lap w h a=deg w a)
    (hpq:∀ a≠y,lap w q a=2*deg w a*h a-deg w a)
    (hg:∀ a≠y,lap w g a=if a=x then 1 else 0) :
    q x-(h x)^2+h x=energy w g h := by
  have hm := mean_occupation w hw g h x y hxy hh hg0 hp hg
  have hq' := occupation_pair w hw g q x y hxy hq hg
  have hsq := occupation_pair w hw g (fun a=>h a^2) x y hxy (by simp [hh]) hg
  have he (a : V) : g a*lap w q a=2*(g a*deg w a*h a)-g a*deg w a := by
    by_cases ha:a=y
    · subst a; simp [hg0]
    · rw [hpq a ha]; ring
  simp_rw [he,Finset.sum_sub_distrib,← Finset.mul_sum] at hq'
  rw [← hm] at hq'
  have hsq' (a : V) : g a*lap w (fun v=>h v^2) a =
      2*(g a*deg w a*h a)-∑ b,g a*w a b*(h a-h b)^2 := by
    rw [lap_square]
    by_cases ha:a=y
    · subst a; simp [hg0]
    · rw [hp a ha,mul_sub,Finset.mul_sum]
      congr 1
      · ring
      · apply Finset.sum_congr rfl
        intro b _
        ring
  simp_rw [hsq',Finset.sum_sub_distrib,← Finset.mul_sum] at hsq
  unfold energy
  linarith

end TreeHit

#print axioms TreeHit.deg
#print axioms TreeHit.lap
#print axioms TreeHit.energy
#print axioms TreeHit.lap_pair
#print axioms TreeHit.lap_square
#print axioms TreeHit.occupation_pair
#print axioms TreeHit.mean_occupation
#print axioms TreeHit.moment_energy
