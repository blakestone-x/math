import Periodic
namespace CycleReplay
open Finset
open scoped BigOperators
variable {V C : Type*} [DecidableEq V] [Fintype V] [Fintype C]

theorem grouped_periodic_bound (p : C → List ℤ) (m ell : C → ℕ) (lam : ℤ)
    (D : C → ℤ) (hp : ∀ c, 0<(p c).length) (hD : ∀ c, 0≤D c)
    (hbal : ∀ c, (p c).sum=((p c).length : ℤ)*((ell c : ℤ)*lam))
    (hbound : ∀ c x, x∈p c → |x-(ell c : ℤ)*lam|≤D c) :
    |(∑ c : C, (periodicPrefix (p c) (m c)).sum) -
      ((∑ c : C, (m c : ℤ)*(ell c : ℤ))*lam)|≤
      ∑ c : C, ((p c).length : ℤ)*D c := by
  rw [sum_mul,←sum_sub_distrib]
  calc
    |∑ c : C, ((periodicPrefix (p c) (m c)).sum-(m c : ℤ)*(ell c : ℤ)*lam)| ≤
        ∑ c : C, |(periodicPrefix (p c) (m c)).sum-(m c : ℤ)*(ell c : ℤ)*lam| :=
      abs_sum_le_sum_abs ..
    _ ≤ _ := by
      apply sum_le_sum
      intro c _
      simpa [mul_assoc] using balanced_period_discrepancy (p c) (m c) ((ell c : ℤ)*lam) (D c)
        (hp c) (hD c) (hbal c) (hbound c)

theorem finite_cycle_replay_bound {S : State V} {x : V}
    (h : Inv S x) (D lam : ℤ) (dummy : V → ℤ) (rec : V → List ℤ)
    (hr : ∀ g, (rec g).length=S.released.count g)
    (hD : 0≤D) (hd : ∀ g, |dummy g|≤D)
    (hrec : ∀ g z, z∈rec g → |z|≤D)
    (p : C → List ℤ) (m ell : C → ℕ) (B : C → ℤ)
    (hp : ∀ c, 0<(p c).length) (hB : ∀ c, 0≤B c)
    (hbal : ∀ c, (p c).sum=((p c).length : ℤ)*((ell c : ℤ)*lam))
    (hbound : ∀ c z, z∈p c → |z-(ell c : ℤ)*lam|≤B c)
    (hledger : ∑ g : V, (rec g).sum = ∑ c : C, (periodicPrefix (p c) (m c)).sum)
    (hslots : (S.released.length : ℤ) = ∑ c : C, (m c : ℤ)*(ell c : ℤ)) :
    |(∑ g : V, (ReplayActions (dummy g) (rec g) (S.history.count g)).sum)-
        (S.history.length : ℤ)*lam| ≤
      4*(Fintype.card V : ℤ)*D+((Fintype.card V-1 : ℕ) : ℤ)*|lam|+
      ∑ c : C, ((p c).length : ℤ)*B c := by
  apply global_replay_discrepancy h D lam _ dummy rec hr hD hd hrec
  rw [hledger,hslots]
  exact grouped_periodic_bound p m ell lam B hp hB hbal hbound

end CycleReplay

#print axioms CycleReplay.grouped_periodic_bound
#print axioms CycleReplay.finite_cycle_replay_bound
