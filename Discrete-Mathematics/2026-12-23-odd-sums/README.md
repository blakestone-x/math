# What an improvement on √2 − 1 would require

23 December 2026 · [Two-page brief](../2026-12-23-paired-circulants/brief.pdf) · [Proof and constants](proof.md) · [Obstruction to a proposed 4/9 construction](columns.md) · [Experiments and prior work](notes.md) · [Lean transcript](verification.txt) · [Kernel replay](kernel.txt)

**FAILED** No higher coefficient was obtained for ordinary undirected diameter two, $m=1$. The [existing lower bound](../2026-12-23-parity/README.md) remains $\sqrt2-1$. The results below constrain the search.

**LEAN-VERIFIED** Fix $\varepsilon>0$ and put $c=\sqrt2-1+\varepsilon$. Suppose some coefficient **strictly larger than** $c$ works through all sufficiently large exact degrees. Then a coefficient strictly larger than $c$ also works with even order and the following additional property. More than

$$\frac{\varepsilon^2(D+1)^2}{16}$$

even targets **require two odd jumps**. They cannot be reached by two even jumps, by a single jump, or by staying at zero. The conclusion allows a change of coefficient and of graphs. See [`witnesses`](lean/Essential.lean).

## Source and formal comparison

| Source | Lean 4 with Mathlib |
| --- | --- |
| [Bevan, Erskine and Lewis, p. 2](https://arxiv.org/pdf/1506.04962#page=2) “CC(d, k) is the largest order of an undirected circulant graph with degree d and diameter k.” We specialize to $k=2$. | [`Rates.lean`](lean/Rates.lean) defines `Ordinary c` as `∃ u : ℝ, c < u ∧ ∃ D₀ : ℕ, ∀ D ≥ D₀, ∃ N : ℕ, u * (D : ℝ)^2 < (N : ℝ) ∧ ExactTwo N D`. [`ExactTwo`](../2026-12-23-frontiers/circulants/lean/Graph.lean) specifies a zero-free symmetric jump set of size $D$, two-step coverage with zero padding, and a target outside the closed neighborhood of zero. |
| The source asks for the asymptotics. We give a finite criterion for a strict improvement at any specified positive gap. | [`Hunt.lean`](lean/Hunt.lean) proves `theorem finite_test (ε : ℝ) (hε : 0 < ε) : Ordinary (Real.sqrt 2-1+ε) ↔ Certificate ε`. |

## A single finite test

**LEAN-VERIFIED** Write $S=-S\subseteq\mathbb Z_{2w}$, $d=|S|$, $A=\{i\in\mathbb Z_w:2i\in S\}$, and $h=|\mathbb Z_w\setminus(A+A)|$. For this test $S$ is an additive basis and may contain zero. The strict improvement above is equivalent to the existence of **one** such $S$, $w>0$ and an integer $r\ge0$ satisfying

$$S+S=\mathbb Z_{2w},\qquad 3d+1\le r^2,\qquad c(d+4r)^2<2w,\qquad (\varepsilon d)^2<16h.$$

The [earlier finite criterion](../2026-12-23-exact-degrees/circulants/lean/Criterion.lean) lets one search for a high ratio. The extra inequality lets one restrict the search to sets where odd-plus-odd sums make a quantifiable contribution. A finite set failing that inequality could still give an improvement. In the regime of [`improve`](lean/Essential.lean) it yields a stronger family by compression.

**Expert check first.** In [`ParitySplit.lean`](lean/ParitySplit.lean), count the holes **after** adjoining zero when passing from a graph to an additive basis. In [`Essential.lean`](lean/Essential.lean), check how iteration changes the guaranteed coefficient. In [`AnyOrder.lean`](lean/AnyOrder.lean), check why the half-order group can be odd. The [separate negative theorem](columns.md) applies only to a specified placement of labels with a restriction on pair sums.

Run `./verify.sh` and `./kernel.sh` in this directory with Git and Elan. The first script accepts an optional absolute path to a clean Mathlib checkout at the pinned revision. Priority is unconfirmed.
