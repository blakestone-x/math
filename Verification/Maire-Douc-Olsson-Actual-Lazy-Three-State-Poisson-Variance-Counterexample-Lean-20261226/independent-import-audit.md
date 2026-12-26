# MDO finite rational witness independent fresh standalone PASS

Root-built fresh directory <fresh build directory> root confirmed full source compilation and importer. Independently invoked official pinned Lean 4.30.0-rc1 with exact Check.lean -j1 --root=<fresh directory> and LEAN_PATH fresh object then pinned restored Mathlib dependency paths. Actual independent import exit0, 32 axiom reports, each exactly [propext, Classical.choice, Quot.sound]. Exact staged source MDO.lean 11922 B SHA2a3802e123afa5e870b68c08624a31827b3683b36e211bef892860f4a3c66ab6; Check.lean 1402 B SHAe8acb965aeddc7fc3e330f65fc41a3a24bd730ce69a1cdb5b72635d46495ea88; actual object MDO.olean 4190416 B SHA25c4d7d2ee79f82b8d51c84b98eec31037970a92ea5559d78d28f33d31567354. Exact source read in full.

Semantic scope PASS. State index and cyclic phase each Fin3, rational arithmetic literal tuples. Schedule P=(A,B,C), Q=(A',B,C), A'=A−ee^T/20, e=(1,−1,0), uniform π and observable f=(19,12,−31) centered. Actual positive entries, row sums1, strict laziness diagonal>1/2, reversibility and stationarity separately proved. Peskun order P≤Q all off-diagonal entries, changes exclusively 0↔1 in phase0, both strict. Forward equations g_p=f+K_p g_{p+1}, backward h_p=f+K_{p−1} h_{p−1}; centered in each phase. Exact witness g/h values prove existence; uniqueness on centered functions by maximum argument: positive row convex average at global max forces next-phase values all max; centering gives max0, every entry≤0 and each phase centered => all zero. Works for arbitrary function n selecting next phase and every positive row stochastic schedule (not relying on P,Q). Variance(g) literal rational formula 2*(phase average π f g)−π f²; exact P 3221236678/1483401, Q 5171573426/2381337, difference 222368207780/1177492562379>0. Opposite exact g/h gradients also separately certified. Final exact_strictly_lazy_rational_counterexample includes all hypotheses and strict comparison for every centered forward solution, not merely supplied g values. This is exact finite counterexample to the formula ordering; identification of formula with asymptotic stochastic variance, convergence and any general source property remain separately established in prose. No claim entire stochastic Peskun theory or source article formalized.

Transcript:
```
MDO.centered_homogeneous_zero (K : MDO.Sched) (n : MDO.Ix → MDO.Ix) (z : MDO.PhaseVec) (hrows : MDO.Rows K)
  (hpos : MDO.Positive K) (hc : MDO.Centered z) (he : ∀ (p i : MDO.Ix), z p i = ∑ j, K p i j * z (n p) j) : z = 0
MDO.forward_unique (K : MDO.Sched) (hr : MDO.Rows K) (hp : MDO.Positive K) (x y : MDO.PhaseVec) (hx : MDO.Centered x)
  (hy : MDO.Centered y) (hxf : MDO.Forward K x) (hyf : MDO.Forward K y) : x = y
MDO.backward_unique (K : MDO.Sched) (hr : MDO.Rows K) (hp : MDO.Positive K) (x y : MDO.PhaseVec) (hx : MDO.Centered x)
  (hy : MDO.Centered y) (hxf : MDO.Backward K x) (hyf : MDO.Backward K y) : x = y
MDO.P_exact_solution : ∃! x, MDO.Centered x ∧ MDO.Forward MDO.P x
MDO.Q_exact_solution : ∃! x, MDO.Centered x ∧ MDO.Forward MDO.Q x
MDO.exact_P_variance : MDO.Variance MDO.gP = 3221236678 / 1483401
MDO.exact_Q_variance : MDO.Variance MDO.gQ = 5171573426 / 2381337
MDO.exact_variance_difference : MDO.Variance MDO.gQ - MDO.Variance MDO.gP = 222368207780 / 1177492562379
MDO.exact_strictly_lazy_rational_counterexample :
  (MDO.Rows MDO.P ∧ MDO.Positive MDO.P ∧ MDO.Lazy MDO.P ∧ MDO.Reversible MDO.P ∧ MDO.Stationary MDO.P) ∧
    (MDO.Rows MDO.Q ∧ MDO.Positive MDO.Q ∧ MDO.Lazy MDO.Q ∧ MDO.Reversible MDO.Q ∧ MDO.Stationary MDO.Q) ∧
      (∀ (i : MDO.Ix), 0 < MDO.pi i) ∧
        ∑ i, MDO.pi i = 1 ∧
          MDO.Mean MDO.f = 0 ∧
            MDO.Peskun MDO.P MDO.Q ∧
              MDO.P 0 0 1 < MDO.Q 0 0 1 ∧
                (MDO.Centered MDO.gP ∧ MDO.Forward MDO.P MDO.gP) ∧
                  (MDO.Centered MDO.gQ ∧ MDO.Forward MDO.Q MDO.gQ) ∧
                    MDO.Variance MDO.gP = 3221236678 / 1483401 ∧
                      MDO.Variance MDO.gQ = 5171573426 / 2381337 ∧
                        ∀ (x y : MDO.PhaseVec),
                          MDO.Centered x →
                            MDO.Forward MDO.P x → MDO.Centered y → MDO.Forward MDO.Q y → MDO.Variance x < MDO.Variance y
'MDO.pi_probability' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.f_center' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.P_rows' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.Q_rows' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.P_positive' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.Q_positive' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.P_lazy' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.Q_lazy' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.P_reversible' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.Q_reversible' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.P_stationary' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.Q_stationary' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.strict_peskun' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.only_one_pair' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.P_centered_forward' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.Q_centered_forward' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.P_centered_backward' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.Q_centered_backward' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.exact_P_variance' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.exact_Q_variance' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.exact_variance_difference' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.exact_reverse_variance' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.exact_P_gradients' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.opposite_gradients' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.centered_homogeneous_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.forward_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.backward_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.P_exact_solution' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.Q_exact_solution' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.P_exact_backward' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.Q_exact_backward' depends on axioms: [propext, Classical.choice, Quot.sound]
'MDO.exact_strictly_lazy_rational_counterexample' depends on axioms: [propext, Classical.choice, Quot.sound]

```
