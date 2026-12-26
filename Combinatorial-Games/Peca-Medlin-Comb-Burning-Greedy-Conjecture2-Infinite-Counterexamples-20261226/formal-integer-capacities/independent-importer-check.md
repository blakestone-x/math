# PecaComb independent local object importer PASS (2026-12-26 UTC)

Actual root fresh local object directory fresh object directory independently inspected. Exact Check.lean imported against fresh object + pinned libraries only; EXIT0 3.522 s, all sixteen theorem signatures and axioms reports, three with propext/Quot.sound and thirteen standard propext/Classical.choice/Quot.sound. No sorryAx or warnings. Source/Check bytes as frozen, actual object and logs:
PecaComb.lean 11312 B SHA256 9fd398af7b72b0c54d4241500d5eedf7ad9d02ff15c8f67f7cfd3b1cc66102ae
Check.lean 1174 B SHA256 93bbb44901c5b92c023ef86df7ac24a7fcfcdf97c3935c0c8637b4b243e77d9d
PecaComb.olean 3544240 B SHA256 86d45b49be0c5e53d1ba393f38cd394a3dd825afd73bb53b777246a03294195e
PecaComb.log 1332 B SHA256 e37f9d9979e46c11f76a14275f584385ee7d32eba4168bf76f08ca729d291e33
Check.log 4405 B SHA256 d99048105190e5b76a797648cfc4da913c2d83d5c8bfbb0938062566e4370a30

Formal scope: actual all-q eight-step decreasing odd-capacity recurrence, exact corner/inner nonzero leftovers for every q≥1, arbitrary longest-component tie invariance as multiset relation, exact multiset capacity partition into target bins and strict high-tail numerical capacity deficit for 8q. Geometry of comb graph, ball realization, legal source ignition and algorithm reduction to recurrence remain prose. No full graph-burning formal theorem, no immutable public replay yet, no external peer review or priority guarantee. No GitHub writes.

Actual importer output:
```
total 3492
-rw-r--r-- 1 agent agent    1174 Dec 25 18:57 Check.lean
-rw-r--r-- 1 agent agent    4405 Dec 25 18:57 Check.log
-rw-r--r-- 1 agent agent   11312 Dec 25 18:57 PecaComb.lean
-rw-r--r-- 1 agent agent    1332 Dec 25 18:57 PecaComb.log
-rw-r--r-- 1 agent agent 3544240 Dec 25 18:57 PecaComb.olean
93bbb44901c5b92c023ef86df7ac24a7fcfcdf97c3935c0c8637b4b243e77d9d  fresh object directory
d99048105190e5b76a797648cfc4da913c2d83d5c8bfbb0938062566e4370a30  fresh object directory
9fd398af7b72b0c54d4241500d5eedf7ad9d02ff15c8f67f7cfd3b1cc66102ae  fresh object directory
e37f9d9979e46c11f76a14275f584385ee7d32eba4168bf76f08ca729d291e33  fresh object directory
86d45b49be0c5e53d1ba393f38cd394a3dd825afd73bb53b777246a03294195e  fresh object directory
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

```

