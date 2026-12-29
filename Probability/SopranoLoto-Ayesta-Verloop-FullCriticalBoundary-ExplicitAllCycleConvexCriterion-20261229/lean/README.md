Reproduce with `bash build.sh` using pinned Lean and built dependencies (CLONECHAIN_DEPS if needed). Verified mathematical finite core only.

# Finite causal cycle replay scheduler: exact mathematical formalization



Actual formal scope: online reversed-path stack advance by exact index/take/drop, literal source-label partition, release of actual simple directed cycle with closing supported edge (self-loop allowed), finite path invariant arbitrary history, residual one per state and ≤M−1 edges, exact total source count conservation. Actual two-dummy delayed replay index k−2 available in OLD recommendation list when k≥2; prefix consistency under arbitrary appended recommendations, per-state discrepancy ≤4D, global 4M D+(M−1)|λ|+C. Actual chronological online state/step chooses action from old ledger BEFORE release of new labelled assignments, preserves ledger source label invariant and equality actual sum to grouped replay prefixes, exact periodic prefix balanced discrepancy and grouped per-cycle bound. online_actual_discrepancy takes integer scalar coordinate, explicit balanced period data and two ledger identities (released service totals grouped by cycle occurrence and slot counts) and yields uniform chronological actual sum discrepancy. safe_credit gives nonnegative queue and uniform upper credit. The canonical cycle ledger construction from finite rational LP action selections, proof of grouping identities for that construction, multidimensional vector bundling, stochastic stationary/Markov-policy conversion and full boundary characterization remain prose. No full queue theorem formally verified or external review claim.

Frozen hashes, report distribution and checked signatures:
     52 [propext, Classical.choice, Quot.sound]
     14 [propext, Quot.sound]
     10 [propext]
a2f15d418a06525754487dbed16ed0db2390ad5de79db4daa33abeb7bb20c3d3  Stack.lean
1f43a97ccd79685080b2691453c413da419dc3068c1e374a3290f200800f75d2  Release.lean
d4eba25732b86748cb505b6e39cf16f619bf7a27c4ad40a46edd3a14ee8855bc  Replay.lean
b004dfe857ebc4c0ada8feb9b21f92f3a245fe4142197abe09bf09b4c27b8828  Global.lean
12ef811059ab556625216fdbf524f1075fd5c38a2602790a0d612564023ad6ec  Periodic.lean
4bb34818d4c1e58727103cfb217adfd17a040e89423516d320518b7b1ecea935  Grouped.lean
4043afd17097af268d8d5d874c4843b71e05ba19cca7b029bf60ccb3778ec023  Online.lean
22daff0bd286fddea3c2a846d506f108b63ccf1a48f0602e90340cf32542d396  CheckReplay.lean
c279b0b59916125812a89424da1dd9b562f1ff7dad3e651f44e9e953cc65f7ff  build.sh
  (CycleReplay.advance s y).2.reverse.Nodup ∧
    List.IsChain E (CycleReplay.advance s y).2.reverse ∧
      (CycleReplay.advance s y).2.reverse.head? = some y ∧ (CycleReplay.advance s y).2.reverse.getLast? = some x ∧ E x y
CycleReplay.online_step_invariant.{u_1} {V : Type u_1} [DecidableEq V] [Fintype V] {S : CycleReplay.OnlineState V}
  {dummy : V → ℤ} {x y : V} {new : List (V × ℤ)} (h : CycleReplay.OnlineInv S dummy x)
  (hnew : List.map Prod.fst new = (CycleReplay.advance S.base.stack y).2) :
  CycleReplay.OnlineInv (CycleReplay.onlineStep S dummy x y new) dummy y
CycleReplay.online_action_available.{u_1} {V : Type u_1} [DecidableEq V] [Fintype V] {S : CycleReplay.OnlineState V}
  {dummy : V → ℤ} {x : V} (h : CycleReplay.OnlineInv S dummy x) (hk : 2 ≤ List.count x S.base.history) :
  List.count x S.base.history - 2 < (CycleReplay.collect x S.ledger).length
CycleReplay.online_actual_discrepancy.{u_1, u_2} {V : Type u_1} [DecidableEq V] [Fintype V] {C : Type u_2} [Fintype C]
  {S : CycleReplay.OnlineState V} {dummy : V → ℤ} {x : V} (h : CycleReplay.OnlineInv S dummy x) (D lam : ℤ) (hD : 0 ≤ D)
  (hd : ∀ (g : V), |dummy g| ≤ D) (hrec : ∀ (g : V), ∀ z ∈ CycleReplay.collect g S.ledger, |z| ≤ D) (p : C → List ℤ)
  (m ell : C → ℕ) (B : C → ℤ) (hp : ∀ (c : C), 0 < (p c).length) (hB : ∀ (c : C), 0 ≤ B c)
  (hbal : ∀ (c : C), (p c).sum = ↑(p c).length * (↑(ell c) * lam))
  (hbound : ∀ (c : C), ∀ z ∈ p c, |z - ↑(ell c) * lam| ≤ B c)
  (hledger : (List.map Prod.snd S.ledger).sum = ∑ c, (CycleReplay.periodicPrefix (p c) (m c)).sum)
  (hslots : ↑S.base.released.length = ∑ c, ↑(m c) * ↑(ell c)) :
  |S.actual.sum - ↑S.base.history.length * lam| ≤
    4 * ↑(Fintype.card V) * D + ↑(Fintype.card V - 1) * |lam| + ∑ c, ↑(p c).length * B c
CycleReplay.safe_credit (q B service slots lam : ℤ) (hq : B ≤ q) (h : |service - slots * lam| ≤ B) :
  0 ≤ q + slots * lam - service ∧ q + slots * lam - service ≤ q + B
PASS proof module and standalone importer, author and director fresh pinned replays. 38 declarations/76 reports.
