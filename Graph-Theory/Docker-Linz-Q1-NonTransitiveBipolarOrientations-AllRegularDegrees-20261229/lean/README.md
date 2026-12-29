**Lean-checked complete one-step mathematical prism reduction.** [Reproducible formal proof](lean/README.md), 44 declarations/88 reports, two fresh pinned replays. Actual graph rigidity, designated and relaxed orientation equivalences, degree increase, connectedness and vertex doubling. Fixed-k iteration, cited cubic hardness and NP-completeness inference remain prose.

# Döcker–Linz Q1 prism exact graph formalization


Two fresh pinned replays, author and director, passed with identical source hashes. Use `bash build.sh` with Lean on PATH and the pinned built dependencies, optionally set CLONECHAIN_DEPS. No warnings or admissions; source and checked signatures below.

Actual mathematical scope: literal Mathlib SimpleGraph on V×Bool, exact oriented arc relation and adjacency coverage/asymmetry, acyclicity via TransGen irrefl and NonTrans via absence of arc with concatenated two nonempty paths (in DAG this is precisely alternative directed path). Full sixteen-case square proof, actual finite sign-class source by well-founded minimal element, global uniform direction and matching horizontal layers under unique-source hypothesis, downward restriction orientation/goodness, literal upward product lift with same-layer path projection and vertical path impossibility, designated and relaxed bipolar iff, distinct endpoints for no-isolate base, actual degree+1, connectedness and vertex count doubling. This is the complete one-step graph reduction used iteratively for all fixed higher regular degrees. Fixed-k repeated application, source cubic NP-hardness and NP-complexity inference are prose, not formally proved. No external acceptance or priority claim.

Exact frozen hashes and final checked signatures:
cd7d476b952b2068006475007b4ccd9188130787a81fbaccf9c3cfd235c06ede  CheckPrism.lean
44fdf0cd55a93ad57d2cd94e6b1298d05c3ff443d6453a86f5c59f35212699cc  Connected.lean
d9369fb233317940406ce276b364dc9607cf27ecced247b541041932f90d29b2  Degree.lean
4486d46b91159f2ff3b31aaee02003b30c616889011949888074dc81fb89feca  Equivalence.lean
528f3f519bcad2453f07865fa443ecad18f890cd6577f4a3ab31479c7143c925  Extension.lean
85f5ff82b8d4c2d83179c0e8722772923e4293087305223895e45143ec78d2e9  Product.lean
a1ce0056123fc8033c80450cf2a3a27b06eaf790c46cc3d9b3219859f154ae0c  Rigidity.lean
70ed2d56718976a7428d350c296c4c9f67512edbab4b421bef0c0de699ecaf1c  Vertical.lean
75f63e841d6d1c5e494d26d0e7c2010d18d485dd5e06d6aed171a924c1b555a8  build.sh
'PrismNT.prism_regular' depends on axioms: [propext, Classical.choice, Quot.sound]
'PrismNT.lift_reachable' depends on axioms: [propext]
'PrismNT.prism_connected' depends on axioms: [propext]
'PrismNT.prism_vertex_count' depends on axioms: [propext, Classical.choice, Quot.sound]
PrismNT.product_rigidity.{u_1} {V : Type u_1} {G : SimpleGraph V} {R : V × Bool → V × Bool → Prop} [Finite V]
  (ho : PrismNT.Orientation (PrismNT.prism G) R) (hg : PrismNT.Good R) {s : V × Bool} (hs : PrismNT.Source R s)
  (hu : ∀ (z : V × Bool), PrismNT.Source R z → z = s) :
  (∀ (x : V), PrismNT.Tail R x s.2) ∧
    (∀ (u v : V), R (u, s.2) (v, s.2) ↔ R (u, !s.2) (v, !s.2)) ∧
      PrismNT.Orientation G (PrismNT.layer R s.2) ∧ PrismNT.Good (PrismNT.layer R s.2)
PrismNT.designated_prism_equiv.{u_1} {V : Type u_1} [Finite V] (G : SimpleGraph V) (s t : V) :
  PrismNT.HasBipolar G s t ↔ PrismNT.HasBipolar (PrismNT.prism G) (s, false) (t, true)
PrismNT.relaxed_prism_distinct_equiv.{u_1} {V : Type u_1} [Finite V] (G : SimpleGraph V)
  (hn : ∀ (x : V), ∃ y, G.Adj x y) :
  (∃ s t, s ≠ t ∧ PrismNT.HasBipolar G s t) ↔ ∃ s t, s ≠ t ∧ PrismNT.HasBipolar (PrismNT.prism G) s t
PrismNT.prism_regular.{u_1} {V : Type u_1} [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj]
  [DecidableRel (PrismNT.prism G).Adj] {k : ℕ} (h : ∀ (x : V), G.degree x = k) (z : V × Bool) :
  (PrismNT.prism G).degree z = k + 1
PrismNT.prism_connected.{u_1} {V : Type u_1} {G : SimpleGraph V} (hG : G.Connected) : (PrismNT.prism G).Connected
PASS proof module and standalone importer.
