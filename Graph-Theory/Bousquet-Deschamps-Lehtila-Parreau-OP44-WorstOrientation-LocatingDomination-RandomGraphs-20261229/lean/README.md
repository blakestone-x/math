# Full deterministic OP44 logarithmic locating-domination theorem — exact Lean verification

Final fresh pinned author replay and separate director replay PASS. Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2; all eight other pins checked by build script. 12 proof modules plus standalone importer, 92 theorem declarations, 184 axiom reports: 168 [propext, Classical.choice, Quot.sound], 10 [propext, Quot.sound], 4 [propext], 2 no axioms. Zero warnings/errors/admissions, no sorryAx/native_decide. Exact source proposition:

OP44.deterministic_log_bound.{u} {V : Type u} [DecidableEq V] [Fintype V] {G : SimpleGraph V} [DecidableRel G.Adj]
  (D : Orientation G) [DecidableRel D.arc] (L : ℕ) (hL : 0 < L) (β : ℝ) (hβ : 0 < β) (hβmax : β ≤ 32)
  (hprop : PairConflictProperty L β) : ∃ S, locDom D S ∧ #S ≤ largeCount β (Fintype.card V) + smallCount β L + 3 * L + 1

Here largeCount β n = nat ceil[(64/β) log(n+1)], smallCount β L = nat ceil[128 L/(β log2)]. PairConflictProperty is literally uniform for every finite index type E and injective endpoint map E×Bool→V, and every A,B⊆E of cardinal ≥L, ordered cross-conflict count ≥β|A||B|; conflict is distinct member pairs with exactly one underlying undirected cross edge. Orientation D is actual arc relation satisfying adjacency iff one direction arc, and antisymmetry. locDom is actual directed in-neighbor traces (selected in-neighbors), nonempty and pairwise distinct for every outside vertex. Complete deterministic existence proof, no surrogate: exact unique-cross-edge separation, weighted sum charge and max endpoint score, finite integer-layer cake density bound, maximal within-class matching constructed via equivalence to finite index, actual cardinal split and score-potential decline, large contraction factor 1−β/32; actual entropy bound and small-step drop β log2 L/4 (weaker constant factor2 than manuscript, still same O(L)), true in-neighbor trace refinement, both terminating loops, at most 3t+1 terminal cleanup, explicit log/ceil step counts. The coding_lower theorem proves actual n−s≤2^s−1 for every locDom. Arbitrary finite orientations because decidable relation instances available classically.

No formalization of probabilistic Erdős–Rényi uniform density property/Chernoff union bound or asymptotic probability statement; those are ordinary paper proof. No formal complexity or effective algorithm runtime claim (Lean constructions may be noncomputable), no independent research priority/external review assertion. This is exact complete deterministic implication, explicit logarithmic bound whenever L=O(log n), and coding lower inequality.

Run `bash build.sh` with the exact pinned dependency checkouts at `.lake/packages` and Lean on PATH. To use an existing dependency checkout, set `CLONECHAIN_DEPS` to its path. All dependency caches must be built; the script uses a fresh temporary directory for the proof itself.
Exact SHA256:
690ac28ea4ef7207635fffb6e2921a20870e6a2a76e0715ca3231c4963b175c2 Conflict.lean 4389B
385388b6ad4ffa0df2d94cc9cd17ccf48738fa83a360b9122c1fa40a49dfa954 Charge.lean 3082B
c917e52fa958da349148dbd3a213efcd2ccb5273685b64a98317278281e34bd2 Layers.lean 6852B
adc5cddff710c790bac25bd457747f8c3ed23ee94522640e9cf9fa42e03889d3 Potential.lean 6175B
0a33864873d887d64ba1e83e886d917157e97bad58eb3219456d026685366234 Large.lean 6095B
1e3a0a020346b4e2022bf92d7048436bf1e708cb6e17d533d3ed823618d128fd Entropy.lean 7616B
dabf4b02d1b72bd3ff67d5515d0f6c502e8486cc27c5a1d750a75c974117adce Matching.lean 2863B
07c100aa886dfaf5add8adc0dafea59cfc2b3d1372ca40aedf7d963fdcc24b55 Refinement.lean 4138B
8fc9207f0e0c59731f496971bc9cfa3089d858d9193ba12f29e2dfeb3d5d685d Cleanup.lean 5789B
c924bebbe9c97ab79abc09857b94215b6c094c5118b78fc9df7826bdf449a83a TraceStep.lean 5695B
6e5bb69c8e5ef068aacc76f56dabc179fe493b3943ccb7cf163d546864fedd22 Iteration.lean 4286B
2e328abd3be563ce8965d97d874e17137064af69cbbf7fee276a9825c0cae63f LogBound.lean 3750B
5c2587a3726976c65940ac115c03e7ed2c4db66000bb011f23684fd37e3cd9a1 CheckOP44.lean 3896B
b43257374e67ff0894cfe5b852e9d0b4d43940a5f6f3ce574b738f413a99d575 build.sh 1730B
