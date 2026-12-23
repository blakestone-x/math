# Paths that survive both kinds of failure

23 December 2026 · **LEAN-VERIFIED** · [Extremal problem](README.md) · [Proof](proof.md) · [Lean](lean/Mixed.lean) · [Build](verification.txt)

## Statement and significance

Choose any real $c<1/2$. For every sufficiently large $m$ and every exact degree $D\ge mK(c)$ there is a single undirected circulant on $N$ vertices with $mN>cD^2$ and diameter two. After any $f<m$ inverse jump types fail, **each pair still has at least $2(m-f)$ common neighbors**. Thus $b$ additional vertices can fail whenever

$$
2f+b<2m.
$$

Every pair of surviving endpoints still has a two-step path. For instance, with $m=2048$, losing 1,000 types leaves at least 2,096 choices of middle vertex and permits 2,095 additional vertex failures. The remaining graph after vertex failures may have diameter **at most** two. Exact diameter two is guaranteed after just the jump failures.

**LEAN-VERIFIED** The coefficient $1/2$ is sharp in this regime. At $f=0$, [`common_cap`](lean/PathCap.lean) gives $2mN\le D^2$ by counting ordered two-step walks. The diagonal $u=v$ is included. The result interpolates between two kinds of failures on the *same* graph.

## A fixed starting point

**LEAN-VERIFIED** [`uniform83` and `strict_improvement`](lean/FixedMultiplicity.lean) give a single positive degree factor $K$ that works for **every** $m\ge2048$ and $D\ge mK$ with

$$
\frac{mN}{D^2}>\frac{83}{200}=0.415>\sqrt2-1.
$$

More generally, fix $m>0$, a multiple $n$ of four with $n\ge 2m+296$, and an integer $R$ with $R^2\ge 2m$. [`fixed`](lean/FixedMultiplicity.lean) allows every nonnegative rational coefficient strictly below $mn/(n+4R)^2$ for all sufficiently large degrees. Taking $n$ as small as allowed and $R=\lceil\sqrt{2m}\rceil$ gives the following values, rounded down. Each entry describes a limiting guarantee for all sufficiently large degrees.

| $m$ | $n$ | $R$ | $mn/(n+4R)^2$ rounded down |
| ---: | ---: | ---: | ---: |
| 2,048 | 4,392 | 64 | 0.41635 |
| 10,000 | 20,296 | 142 | 0.46624 |
| 100,000 | 200,296 | 448 | 0.49044 |
| 1,000,000 | 2,000,296 | 1,415 | 0.49710 |

The fixed-$m$ degree threshold here depends on $m$. The separate amplification argument proves uniformity for each fixed coefficient below $1/2$ once $m$ is sufficiently large. Its thresholds are far beyond practical network sizes. The case $m=1$ gets no improvement from this construction.

## Source and formal strengthening

| [Earlier theorem and source](../2026-12-23-parity/robust.md) | This release |
| --- | --- |
| “Every two distinct vertices have at least $2m$ different common neighbors.” | [`Mixed`](lean/Mixed.lean) gives `∀ u v, 2*(m-F.card) ≤ (H.commonNeighbors u v).ncard` on the graph $H$ after jump deletion. Set $F=\varnothing$ for the earlier condition. |
| “After deletion of any $m-1$ inverse pairs of jumps, its diameter is still exactly two.” | `H.ediam = 2` is simultaneous with that remaining path count for every $F$ of size less than $m$. |
| “The theorem does not give a simultaneous budget of both kinds of failures.” | [`joint`](lean/Mixed.lean) explicitly produces a middle vertex outside the failed vertex set $B$ under `2*F.card+B.card < 2*m`. |

[`SharpTradeoff.lean`](lean/SharpTradeoff.lean) imports the [previous graph predicate](../2026-12-23-parity/lean/GraphTheorem.lean) unchanged.

```lean
theorem circulants (c : ℝ) (hc : c < 1/2) :
    ∃ K : ℕ, 0 < K ∧ ∀ m ≥ K, ∀ D ≥ m*K,
      ∃ (N : ℕ) (_ : NeZero N) (T : Finset (ZMod N)),
        c*(D : ℝ)^2 < (m : ℝ)*N ∧ 0 ∉ T ∧ (∀ x ∈ T, -x ∈ T) ∧ T.card = D ∧
        Guarantees N D m T ∧ Mixed N m T
```

**Expert check first.** A failed inverse pair can normally destroy four ordered paths. [`Paths`](lean/Rich.lean) requires that the first-step set and the second-step set each separately avoid their own negatives. [`residual`](lean/Loss.lean) then loses at most two paths per failure, even if the two sets intersect. Check this condition especially for the [quarter-turn repair](lean/Rectangles.lean).
