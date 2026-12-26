# PecaComb author direct Lean elaboration PASS (2026-12-26 UTC)

Exact 11312 B source frozen source SHA256 9fd398af7b72b0c54d4241500d5eedf7ad9d02ff15c8f67f7cfd3b1cc66102ae; exact Check same basename -Check-20261226.lean 1174 B SHA256 93bbb44901c5b92c023ef86df7ac24a7fcfcdf97c3935c0c8637b4b243e77d9d; wrapper same basename -Build-20261226.sh 1627 B SHA256 2e46abc428155b133cc94ce53842431c6ffc59914890b33bd1e90325e94ff062. 

This formalizes the exact all-q integer core of Peca-Medlin Conjecture 2 candidate disproof, including 4 teeth with initial sorted corner/inner residual vectors and 8q odd capacities. The explicit maximum-selection recurrence and general eight-step lemma prove all-q leftovers (2,1,0,0) corner and (1,0,0,0) inner by induction. The multiset relation GreedyStep permits arbitrary selection of any maximal remaining component, and uniqueness + run equivalence proves every legal tie choice has the same nonzero residual multiset, including reflected/reordered starts via common bag. Capacity partition independently constructs exact multisets of all odd capacities 1,3,...,16q−1 summing per bin 16q²,16q²−1,16q²,16q²+1 for all q≥1; induction adds four complementary pairs from new eight odd capacities. Exact odd-capacity sum r² and strict high-tail demand inequality show the arithmetic lower-bound obstruction for b≤8q. Thus all central integer calculations are kernel-checked; not only finite base-case simulation. The actual comb graph geometry, ball covering and legal ignition mapping, and algorithm source-to-capacity conversion remain prose; no complete graph burning formal claim. Source manuscript frozen source No external peer-review or novelty assertion, no public replay yet.

Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a direct exact source elaborated EXIT0 twice, no warnings. Independent root fresh wrapper still pending; 16 axiom reports (three only propext and Quot.sound, thirteen all three standard propext/Classical.choice/Quot.sound). No sorryAx. Actual direct signature output (EXIT 0, 6.758750941s):

```
'PecaComb.run_add' depends on axioms: [propext, Quot.sound]
'PecaComb.eight_step_block' depends on axioms: [propext, Quot.sound]
'PecaComb.block_reduces' depends on axioms: [propext, Classical.choice, Quot.sound]
'PecaComb.corner_reduces' depends on axioms: [propext, Classical.choice, Quot.sound]
'PecaComb.inner_reduces' depends on axioms: [propext, Classical.choice, Quot.sound]
'PecaComb.corner_final' depends on axioms: [propext, Classical.choice, Quot.sound]
'PecaComb.inner_final' depends on axioms: [propext, Classical.choice, Quot.sound]
'PecaComb.greedyStep_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'PecaComb.step_realizes_greedy' depends on axioms: [propext, Classical.choice, Quot.sound]
'PecaComb.greedyRun_bag_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'PecaComb.all_corner_greedy_fail' depends on axioms: [propext, Classical.choice, Quot.sound]
'PecaComb.all_inner_greedy_fail' depends on axioms: [propext, Classical.choice, Quot.sound]
'PecaComb.odds_next' depends on axioms: [propext, Quot.sound]
'PecaComb.capacity_partition' depends on axioms: [propext, Classical.choice, Quot.sound]
'PecaComb.odd_capacity_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'PecaComb.insufficient_capacity' depends on axioms: [propext, Classical.choice, Quot.sound]
PecaComb.run_add (n m r : ℕ) (x : PecaComb.Quad) :
  PecaComb.run (n + m) r x = PecaComb.run m (r - 2 * n) (PecaComb.run n r x)
PecaComb.eight_step_block (L r a b c d : ℕ) (hr : 31 ≤ r) (hL : 2 * r ≤ L) (hab : b ≤ a) (hbc : c ≤ b) (hcd : d ≤ c)
  (hab' : a ≤ b + 1) (hbc' : b ≤ c + 1) (hcd' : c ≤ d + 1) :
  PecaComb.run 8 r { a := L + a, b := L + b, c := L + c, d := L + d } =
    { a := L + a - (2 * r - 14), b := L + b - (2 * r - 14), c := L + c - (2 * r - 14), d := L + d - (2 * r - 14) }
PecaComb.block_reduces (q a b c d : ℕ) (hq : 1 ≤ q) (hab : b ≤ a) (hbc : c ≤ b) (hcd : d ≤ c) (hab' : a ≤ b + 1)
  (hbc' : b ≤ c + 1) (hcd' : c ≤ d + 1) :
  PecaComb.run 8 (16 * (q + 1) - 1)
      { a := 16 * (q + 1) * (q + 1) - 1 + a, b := 16 * (q + 1) * (q + 1) - 1 + b, c := 16 * (q + 1) * (q + 1) - 1 + c,
        d := 16 * (q + 1) * (q + 1) - 1 + d } =
    { a := 16 * q * q - 1 + a, b := 16 * q * q - 1 + b, c := 16 * q * q - 1 + c, d := 16 * q * q - 1 + d }
PecaComb.corner_reduces (q : ℕ) (hq : 1 ≤ q) :
  PecaComb.run 8 (16 * (q + 1) - 1) (PecaComb.corner (q + 1)) = PecaComb.corner q
PecaComb.inner_reduces (q : ℕ) (hq : 1 ≤ q) :
  PecaComb.run 8 (16 * (q + 1) - 1) (PecaComb.inner (q + 1)) = PecaComb.inner q
PecaComb.corner_final (q : ℕ) (hq : 1 ≤ q) :
  PecaComb.run (8 * q) (16 * q - 1) (PecaComb.corner q) = { a := 2, b := 1, c := 0, d := 0 }
PecaComb.inner_final (q : ℕ) (hq : 1 ≤ q) :
  PecaComb.run (8 * q) (16 * q - 1) (PecaComb.inner q) = { a := 1, b := 0, c := 0, d := 0 }
PecaComb.greedyStep_unique {r : ℕ} {X Y Z : Multiset ℕ} (hy : PecaComb.GreedyStep r X Y)
  (hz : PecaComb.GreedyStep r X Z) : Y = Z
PecaComb.step_realizes_greedy (r : ℕ) (x : PecaComb.Quad) :
  PecaComb.GreedyStep r (PecaComb.bag x) (PecaComb.bag (PecaComb.step r x))
PecaComb.greedyRun_bag_unique (n r : ℕ) (x : PecaComb.Quad) (Y : Multiset ℕ)
  (h : PecaComb.GreedyRun n r (PecaComb.bag x) Y) : Y = PecaComb.bag (PecaComb.run n r x)
PecaComb.all_corner_greedy_fail (q : ℕ) (hq : 1 ≤ q) (Y : Multiset ℕ)
  (h : PecaComb.GreedyRun (8 * q) (16 * q - 1) (PecaComb.bag (PecaComb.corner q)) Y) :
  Y = PecaComb.bag { a := 2, b := 1, c := 0, d := 0 }
PecaComb.all_inner_greedy_fail (q : ℕ) (hq : 1 ≤ q) (Y : Multiset ℕ)
  (h : PecaComb.GreedyRun (8 * q) (16 * q - 1) (PecaComb.bag (PecaComb.inner q)) Y) :
  Y = PecaComb.bag { a := 1, b := 0, c := 0, d := 0 }
PecaComb.odds_next (q : ℕ) :
  PecaComb.odds (q + 1) =
    PecaComb.odds q +
      ({16 * q + 1} + {16 * q + 3} + {16 * q + 5} + {16 * q + 7} + {16 * q + 9} + {16 * q + 11} + {16 * q + 13} +
        {16 * q + 15})
PecaComb.capacity_partition (q : ℕ) (hq : 1 ≤ q) :
  ∃ A B C D,
    A + B + C + D = PecaComb.odds q ∧
      A.sum = 16 * q * q ∧ B.sum = 16 * q * q - 1 ∧ C.sum = 16 * q * q ∧ D.sum = 16 * q * q + 1
PecaComb.odd_capacity_sum (r : ℕ) : ∑ i ∈ Finset.range r, (2 * i + 1) = r * r
PecaComb.insufficient_capacity (q : ℕ) (hq : 1 ≤ q) :
  ∑ i ∈ Finset.range (8 * q), (2 * i + 1) < 4 * (16 * q * q + 8 * q - (8 * q - 1))

```

