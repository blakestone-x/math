import Replay
import Mathlib.Algebra.Order.BigOperators.Group.Finset
namespace CycleReplay
open Finset
open scoped BigOperators
variable {V : Type*} [DecidableEq V]

def collect (g : V) (l : List (V×ℤ)) : List ℤ :=
  l.filterMap fun p => if p.1=g then some p.2 else none

theorem collect_append (g : V) (l r : List (V×ℤ)) :
    collect g (l++r)=collect g l++collect g r := by simp [collect]

theorem collect_length (g : V) (l : List (V×ℤ)) :
    (collect g l).length=(l.map Prod.fst).count g := by
  induction l with
  | nil => rfl
  | cons p l ih =>
    by_cases hp : p.1=g <;> simp [collect,hp,List.filterMap,←ih]

theorem collect_sum [Fintype V] (l : List (V×ℤ)) :
    ∑ g : V, (collect g l).sum=(l.map Prod.snd).sum := by
  induction l with
  | nil => simp [collect]
  | cons p l ih =>
    have h : ∀ g : V, (collect g (p::l)).sum =
        (if p.1=g then p.2 else 0)+(collect g l).sum := by
      intro g
      by_cases hg : p.1=g <;> simp [collect,hg,List.filterMap]
    simp_rw [h]
    rw [sum_add_distrib,ih,sum_ite_eq]
    simp

theorem length_conservation {S : State V} {x : V} (h : Inv S x) :
    S.history.length=S.released.length+S.stack.tail.length := by
  -- Reconstruct the equality by summing multiplicities over the finite support union.
  classical
  let support := S.history.toFinset ∪ S.released.toFinset ∪ S.stack.tail.toFinset
  have hs : ∀ l : List V, (∀ g∈l, g∈support) → ∑ g∈support, l.count g = l.length := by
    intro l hl
    induction l with
    | nil => simp
    | cons a l ih =>
      have ha := hl a (by simp)
      have hl' := ih (fun g hg => hl g (by simp [hg]))
      simp only [List.count_cons,List.length_cons]
      rw [sum_add_distrib,hl']
      have he : ∑ g∈support, (if a==g then 1 else 0) = 1 := by
        simp [ha]
      omega
  have h1 := hs S.history (fun g hg => by simp [support,hg])
  have h2 := hs S.released (fun g hg => by simp [support,hg])
  have h3 := hs S.stack.tail (fun g hg => by simp [support,hg])
  have hh : ∑ g∈support, S.history.count g =
      ∑ g∈support, (S.released.count g+S.stack.tail.count g) := sum_congr rfl fun g _ => h.2.2 g
  rw [sum_add_distrib,h1,h2,h3] at hh
  exact hh

theorem global_replay_discrepancy [Fintype V] {S : State V} {x : V}
    (h : Inv S x) (D lam C : ℤ) (dummy : V → ℤ) (rec : V → List ℤ)
    (hr : ∀ g, (rec g).length=S.released.count g)
    (hD : 0≤D) (hd : ∀ g, |dummy g|≤D)
    (hrec : ∀ g z, z∈rec g → |z|≤D)
    (hbalance : |(∑ g : V, (rec g).sum)-(S.released.length : ℤ)*lam|≤C) :
    |(∑ g : V, (ReplayActions (dummy g) (rec g) (S.history.count g)).sum)-
        (S.history.length : ℤ)*lam| ≤
      4*(Fintype.card V : ℤ)*D+((Fintype.card V-1 : ℕ) : ℤ)*|lam|+C := by
  let actual : V → ℤ := fun g => (ReplayActions (dummy g) (rec g) (S.history.count g)).sum
  let released : V → ℤ := fun g => (rec g).sum
  have hdg : ∀ g, |actual g-released g|≤4*D := by
    intro g
    exact replay_discrepancy D (dummy g) (rec g) (S.history.count g) hD (hd g) (hrec g)
      (by rw [hr]; exact (delay_count h g).1)
  have hsum : |(∑ g : V, actual g)-(∑ g : V, released g)|≤4*(Fintype.card V : ℤ)*D := by
    rw [←sum_sub_distrib]
    calc
      |∑ g : V, (actual g-released g)| ≤ ∑ g : V, |actual g-released g| := abs_sum_le_sum_abs .. 
      _ ≤ ∑ _ : V, 4*D := sum_le_sum (fun g _ => hdg g)
      _ = 4*(Fintype.card V : ℤ)*D := by simp; ring
  have hlen := length_conservation h
  have hres := residual_size h
  have hres' : (S.stack.tail.length : ℤ)≤((Fintype.card V-1 : ℕ) : ℤ) := by exact_mod_cast hres
  have hlen' : (S.history.length : ℤ)=(S.released.length : ℤ)+(S.stack.tail.length : ℤ) := by exact_mod_cast hlen
  change |(∑ g : V, actual g)-(S.history.length : ℤ)*lam|≤_
  change |(∑ g : V, released g)-(S.released.length : ℤ)*lam|≤C at hbalance
  have hthird : |(S.released.length : ℤ)*lam-(S.history.length : ℤ)*lam| ≤
      ((Fintype.card V-1 : ℕ) : ℤ)*|lam| := by
    rw [hlen']
    have he : (S.released.length : ℤ)*lam -
        ((S.released.length : ℤ)+(S.stack.tail.length : ℤ))*lam =
      -((S.stack.tail.length : ℤ)*lam) := by ring
    rw [he,abs_neg,abs_mul,abs_of_nonneg (by positivity : 0≤(S.stack.tail.length : ℤ))]
    exact mul_le_mul_of_nonneg_right hres' (abs_nonneg _)
  calc
    |(∑ g : V, actual g)-(S.history.length : ℤ)*lam| ≤
      |(∑ g : V, actual g)-(∑ g : V, released g)|+
      |(∑ g : V, released g)-(S.history.length : ℤ)*lam| := abs_sub_le _ _ _
    _ ≤ 4*(Fintype.card V : ℤ)*D+
      (|(∑ g : V, released g)-(S.released.length : ℤ)*lam|+
       |(S.released.length : ℤ)*lam-(S.history.length : ℤ)*lam|) := by
      exact add_le_add hsum (abs_sub_le _ _ _)
    _ ≤ _ := by linarith

end CycleReplay

#print axioms CycleReplay.collect_append
#print axioms CycleReplay.collect_length
#print axioms CycleReplay.collect_sum
#print axioms CycleReplay.length_conservation
#print axioms CycleReplay.global_replay_discrepancy
