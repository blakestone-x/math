Reproduce with `bash build.sh` using exact Lean 4.30.0-rc1 and pinned built dependencies (CLONECHAIN_DEPS if needed).

# Unary graph-order predicates: exact dense-ID certificate mathematics and eventual modular closure



Actual c=1 scope: arbitrary connected finite graph with injective IDs in Fin(card) (equivalent zero-based dense ID), arbitrary order predicate A:Set ℕ, actual min-ID neighbor parent candidates via ZMod3 BFS labels, exact two-state weight ZMod2 telescoping and finite cancellation for arbitrary parent assignments (including cyclic), actual Mathlib graph shortest walk BFS parent decrease and unique root, well-founded recursive subtree values, exact accepted certificate iff card∈A, exact certificate alphabet 6. Explicit radius-two view invariance across arbitrary graphs, malformed certificate parsing and encoding 3 bits remain prose. No graph-order oracle in the specified local protocol.

Actual c>1 numerical conclusion: arbitrary A:ℕ→Prop and fixed T>0, eventually one-step +T implication and all positive multiplier eventual closure iff eventual finite union of divisibility by positive divisors of T. Includes actual finite-residue stabilization, closure by any ZMod T element using large representative, principal ideal gcd arithmetic, and reverse pumping/multiplication. Source graph/Ramsey/pumping/gluing argument supplying closure, and full local certification algorithm for c>1, remain prose. No full OP3 or general edge-dependent graph-property characterization claim. No external review claim.

Frozen exact hashes, report distribution and final signatures:
     48 [propext, Classical.choice, Quot.sound]
     12 [propext, Quot.sound]
a6e55b53cdae21e2b0fda841a5d4580b512550192f2ac8303a3b43a521d37553  Aggregation.lean
e623fa1e38a95bb0d06998e5276da3a814792ac5f4706a6f8a55f4b467375ca0  Local.lean
75005b736eba0bae6821deb30ed9eb7f2efd9a09f9674bdc9e228d22ecefdcdf  BFS.lean
bdb51157031708022fb59b49d876e5ac96dee0d952400d7b3613d673809136c5  Complete.lean
dbd062c13e557a1345629fe7fd3cbfdef8410f3dd555157231716d459f96aec4  Modular.lean
deb21f8f040d4cdfc583efa8bec1e57da91d2e17e19f975ee361b22a8374b53f  Eventual.lean
43b7896f37b41238fe07cedf66d5bd7c856a6efe1e0fc95f0bffc04cf64625e6  DenseRelabel.lean
1003b965ce2d7ae2602d321afbf7d7b12c01559421e826ef9d16942979684fa3  CheckUnary.lean
54cfa87a013b6c27654d4866d7fd4947082cb85aa360fd9d69be7ae4383ca3fb  build.sh
'UnaryRadius.exact_arbitrary_order_predicate' depends on axioms: [propext, Classical.choice, Quot.sound]
'UnaryRadius.six_certificate_labels' depends on axioms: [propext, Classical.choice, Quot.sound]
UnaryRadius.exact_arbitrary_order_predicate.{u_1} {V : Type u_1} [Fintype V] [NeZero (Fintype.card V)]
  (G : SimpleGraph V) (hc : G.Connected) (id : V → Fin (Fintype.card V)) (hi : Function.Injective id) (A : Set ℕ) :
  (∃ d q,
      UnaryRadius.Accept (SimpleGraph.comap (⇑(UnaryRadius.denseIDEquiv id hi).symm) G) (UnaryRadius.indicator A) d q) ↔
    Fintype.card V ∈ A
UnaryRadius.eventual_divisibility_characterization (T : ℕ) [NeZero T] (A : ℕ → Prop) :
  ((∃ B, ∀ n > B, A n → A (n + T)) ∧ ∀ k > 0, ∃ D, ∀ n > D, A n → A (k * n)) ↔
    ∃ D ds, (∀ d ∈ ds, 0 < d ∧ d ∣ T) ∧ ∀ n > D, A n ↔ ∃ d ∈ ds, d ∣ n
UnaryRadius.six_certificate_labels : Fintype.card (ZMod 3 × ZMod 2) = 6
PASS proof module and standalone importer; separate author and director fresh replays, 30 declarations/60 reports.
