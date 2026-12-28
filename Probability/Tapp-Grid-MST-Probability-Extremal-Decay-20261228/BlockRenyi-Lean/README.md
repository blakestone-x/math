# Finite block-forest entropy support theorem — actual Lean

Source: Kristopher Tapp, *On the minimum spanning tree distribution in grids*, arXiv:2401.17947v3. This formalizes the complete finite numerical entropy and finite edge-set support mechanism (all nonnegative Rényi orders) of the independently audited companion `Tapp-LyonsPeres-RandomMinimumSpanningForests-AllPeriodicLattices-AllFolnerShapes-Exact-FullUniformRenyiEntropySpectrum-ComputableRate-ExponentialAEP-BlockSupportCoupling-Companion-20261229.md` (18,978 B). Independent cold receipt: `Tapp-LyonsPeres-MSF-UniformRenyiEntropy-Folner-AEP-FormalLane-ColdAudit-20261229.md`. The graph Kruskal monotonicity and finite rank characterization are classical prior, and no external priority/peer-review claim is made.

## Actual statements checked

* All entropies are defined mathematically, not via assumed inequalities. `Ent` is log of the actual finite real-power sum divided by 1−α, with α>0, α≠1 in all claims. `Shannon` is finite sum of Mathlib's real negMulLog; `EntZero` is log of the positive-atom cardinality; `EntInf` is negative log of the actually attained finite peak. `Order` unifies the exact four cases.
* `row_power_bounds` verifies both directions in the finite real exponent α≤1 and α≥1 cases, including an actual zero-mass row case. Positive rows are normalized; Jensen on the actual positive support proves the sharp support-size factor. Power monotonicity gives the opposite bound. No positivity of every entry and no conditional Rényi chain rule is assumed.
* `joint_entropy_support_comparison` uses exact row/column marginals of a normalized nonnegative finite joint array. If the number of positive column entries given a row is ≤DY and positive row entries given a column ≤DX, then −log DY ≤ Hα(row)−Hα(column) ≤ log DX. The corresponding literal theorem is proved for Shannon by negMulLog product and Jensen, order zero by actual support cardinality count, and infinity by exact attained maxima. `entropy_support_comparison` combines all orders. `entropy_product` proves exact additivity of independent normalized product arrays for every order.
* `BlockRelation cross X Y` states that X minus crossing edges is a subset of Y, Y has no crossing edges, and the local deletion deficit is at most |cross|. `block_relation_from_cardinalities` derives this deficit and the exact cardinality equation from source forest-size identities |X|=V−cG, |Y|=V−cL, cG≤cL≤V and the internal inclusion. The exact equation is |Y\\X|+cL=|X∩cross|+cG.
* `budgetSets` models all at-most-B subsets of the actual finite edge universe; its exact cardinality is Σ_{j≤B} choose(E,j), from disjoint size fibers. `block_row_support` and `block_col_support` prove the source conditional-support bound by genuine injective reconstructions of Y from X and the extra edges, and of X from Y, the deleted local edges, and the crossing subset. The bounds are S(E,B) and S(E,B)·2^B, respectively.
* `block_entropy_all_orders` now proves the source finite uniform entropy discrepancy for an actual normalized joint law on finite edge sets satisfying that relation on every positive-probability pair:
  |Hα(global)−Hα(local union)| ≤ B log 2 + log Σ_{j≤B} choose(E,j).
  `log_budget_bound` proves the analytic estimate log S(E,B)≤B[1+log(E/B)] using the positive weighted binomial expansion and log(1+z)≤z. Consequently `block_entropy_explicit_bound` is the source literal B log(2eE/B) for B>0; `block_entropy_no_cross` proves exact equality at B=0.
* `entropy_embed` proves invariance under an actual injective finite encoding with zero mass outside its range, in all four orders. `entropy_encoded_product` and `entropy_disjoint_union` prove exact independent-product entropy for actual disjoint edge-block unions, without imposing an entropy identity. `unionEncoding` proves injectivity of the union of two subsets of disjoint edge sets, an exact outcome model. Repeated binary products and disjoint union give the finite many-block entropy sum; the repetition itself is not a separate checked induction here.

## Scope

These are complete finite joint-law/entropy/support theorems, covering all nonnegative real Rényi orders including exact Shannon, zero and infinity, and exact numerical constants. The remaining graph/probability bridge from a common sample of independent atomless edge weights to the Kruskal-local forest inclusion, the graph forest-size theorem and connectivity monotonicity, and independence of local forest laws on disjoint edge sets remain prose (finite counting hypotheses are explicit). The infinite periodic/Følner shape-independent entropy limit, continuity of the limiting order spectrum, free/wired MSFs and exponential AEP are the audited mathematical manuscript's prose, not claimed machine-checked here. No full LDP, negative orders, or asymptotic CLT asserted.

## Replay

Lean 4.30.0-rc1, commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. The wrapper verifies all nine pinned dependency git hashes and uses prebuilt library cache directories. Materialize files to BlockRenyi.lean, Check.lean, build.sh in one isolated source directory, then run:

```sh
BLOCKRENYI_DEPS=/path/to/pinned/.lake/packages LEAN_BIN=/path/to/lean-4.30.0-rc1/bin/lean bash build.sh
```

Author fresh object and standalone importer EXIT0 in /tmp/block-renyi-build.I2OjZQ. 78 distinct declaration reports from the module and again on independent import, 156 total; all standard propext, Classical.choice, Quot.sound, no warnings, errors, admissions or custom axioms. Root independent replay pending. Actual log SHA256 BlockRenyi.log 07adb5ab90dfba7e2939df3319cee5a0b72c65920795396d11052bb4761c7114; Check.log 93e3094f8f1fbd24088546bc53b77fa59f4117b2cba62f629135e220c02e9c03.

Exact SHA256 BlockRenyi.lean 0a0320a43adc6b6e80f0084fae2bf24ce9867d7f01e04f99a664efbaee5700de (48,351 B); Check.lean 23aee7bf3f0d7e868d523e6df60aaa6b1a9f474d903566a5593245c92ab42495 (6,117 B); build.sh dabcfd15f01fc30b1c35188d01c9accc473857cb680350d2d4e1c72db7f99af7 (1,632 B).

Independent fresh root source and importer replay passed, 156 standard-only axiom reports, no warnings/errors. [Replay log](root-replay.log), SHA256 `01ef5d1d719a4f43c6121b9e1f02ee868c745aeb29e49ca7d05dcf7c98513125`.
