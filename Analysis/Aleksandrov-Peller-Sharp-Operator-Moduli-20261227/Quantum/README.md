# Information leakage, quantum recovery and the search for codes

**28 December 2026 · Proposed theorems for independent evaluation**

[Channel paper](paper.pdf) · [Editable source](paper.tex) · [Variance threshold paper](Variance/paper.pdf) · [Explicit counterexample to universal descent](Variance/README.md) · [Research handoff](HANDOFF.md) · [Internal reports](reviews)

**Sharp dimension for three tests.** The [companion manuscript](Variance/paper.pdf) proposes that every trace-preserving channel with at most two Kraus operators has an exact code of dimension $\lceil n/4\rceil$. This would be sharp at every input dimension. It gives a proposed affirmative answer to [Sadhu's Problem 7.2](https://doi.org/10.5281/zenodo.25602759) via a proof for all three Hermitian observables. [Reviews and scope](Variance/README.md)

For rank three the [cyclic argument](Variance/cyclic.tex) with [affine persistence](Variance/cayley.tex) reaches $n\ge\lfloor5D/2\rfloor$ for $D\ge2$. This determines $c(2,12)=3$ for arbitrary pairs of errors, even without channel normalization. The algorithmic guarantees below use separate hypotheses. [Independent audit](Variance/reviews/cayley-audit.md)

**28 December 2026** · [Sharp star centers](Variance/Ranges/paper.pdf) proposes the exact rank forcing every higher-rank scalar reading of $m$ Hermitian matrices to see a full segment to each rank-$d$ reading. For complex matrices and $m,d\ge2$ it is $\min((m-1)d,md-\lceil m/2\rceil)$. This is also a sharp convexity threshold for [structured linear images of isometries](Variance/Ranges/README.md). The paper gives real and quaternionic versions and [open sets of ranges retracting onto a sphere](Variance/Ranges/holes.tex). [Supporting Lean proofs](Variance/Ranges/formal/README.md) · [Review and correction record](Variance/Ranges/reviews/README.md)

**28 December 2026** · [Sharp matrix targets and ambient dimension](Variance/Ranges/paper.pdf). For $m\ge3$ complex Hermitian tests and $d\ge2$, the proposed exact rank guaranteeing a scalar star center for arbitrary $d$-column matrix targets is $\min(md,(m+1)d-\lceil(m+1)/2\rceil)$. The least size guaranteeing a nonempty star-shaped scalar range in every larger or equal size is asymptotic to $(m^2-1)d$ uniformly in $m$. [Robust diagonal lower examples](Variance/Ranges/size.tex) · [Matrix proof](Variance/Ranges/matrix-sharp.tex) · [Sign correction and reviews](Variance/Ranges/reviews/README.md) · [Remaining two-test gap](Variance/Ranges/HANDOFF.md)

**28 December 2026** · For [two complex tests](Variance/Ranges/two.tex) the scalar rank needed as a center for matrix endpoints is now either $2d-1$ or $2d$. The lower example excludes the entire open segment and has a [Lean proof in quadratic-form coordinates](Variance/Ranges/formal/README.md). The lower value suffices for commuting pairs supported on two lines through the center. [Determinant criterion at the remaining rank](Variance/Ranges/determinant.tex) · [Independent review](Variance/Ranges/reviews/an-det.md)

**28 December 2026** · [Four observables on eleven levels](Variance/tubes.tex). A generic counterexample would need an odd component in the graph of top eigenvalue crossings or a nonzero integral class with an odd period on a compact twenty-dimensional manifold. Its products with the third and sixth powers of the plane class vanish modulo two and rationally, respectively. Both possibilities remain open. [Crossing review](Variance/reviews/tubes-audit.md) · [Integral argument](Variance/reviews/compact-audit.md) · [Next operations](Variance/HANDOFF.md)

**28 December 2026** · [A linear test for joining crossings](Variance/monodromy.tex). Given the monodromy, Theorem 31 computes the relative group using a 154-dimensional symplectic space. A [paired degeneration](Variance/vanishing.tex) gives integral dual cycles. Four linked circles show that the transfer test can fail for abstract integral transformations. Realization by the actual matrices remains open. [Manuscript](Variance/paper.pdf#page=44) · [Independent audit](Variance/reviews/pr-cycles.md) · [Computations](Variance/meridians.py)

**28 December 2026** · [An exact test for endpoint transport](Variance/dual.tex). For four observables on eleven levels, the remaining discrepancy along a generic path is one coordinate on a [four-dimensional quotient](Variance/tate.tex). Given the monodromy and that coordinate, agreement is equivalent to solvability of linear equations modulo two. Eight linked circles obstruct this test for abstract integral data. Whether actual matrices can do so remains open. [Paper](Variance/paper.pdf#page=48) · [Solver](Variance/transport.py) · [Review](Variance/reviews/pr-tate.md) · [Handoff](Variance/HANDOFF.md#exact-transport-test)

**28 December 2026** · [When linking numbers suffice](Variance/link.tex). For commuting actions on the smaller space the endpoint test reduces to one equation per compact component. A single common label still permits failure in an abstract example with two compatible quadratic refinements. [Independent proof](Variance/reviews/pr-link.md) · [Exact checks](Variance/link_check.py) · [Remaining geometric question](Variance/HANDOFF.md#linking-criterion)

The [scalar compression manuscript](Variance/paper.pdf) now includes a sharp [one-coordinate extension theorem](Variance/tensor.tex) for repeated, possibly noncommuting blocks in every rank, with arbitrary couplings. The general Weaver conjecture remains open.

## What the two papers ask

Noise sends some information about a quantum state into the environment. How well can we restore the original state if we know how much escaped? And if we can choose how to encode the state first, can a search for a protected subspace get stuck?

The first question has two answers because the same amount of leakage can lead to very different recovery errors. A very large environment can approach one extreme without any finite environment reaching it. The exact finite-dimensional equality problem leads to an arithmetic restriction on sums of projections. For the second question, there is an exact dimension boundary for one widely used test of a local minimum. Below the boundary we can build a single system which has both a perfect code and an inferior local minimum. Some of the examples persist under arbitrary small changes of the observables.

## Principal claims

Let $s$ be half the smallest diamond distance from the decoded channel to the identity. Let $t$ be half the smallest diamond distance from its complementary channel to a constant output, using the original channel before decoding. All spaces are finite dimensional. The channel, dimensions and decoder may vary unless specified.

* [Exact region across dimensions](tradeoff.tex). The attainable pairs $(t,s)$ are $(0,0)$ and $0<t<1,\ t^2\le s<2t-t^2$. Even environments that measure a basis and prepare a state achieve all these pairs. The non-strict inequalities already follow from Picozzi's fidelity identity. The work here addresses attainment, strictness and the intermediate values.
* [Fixed input dimension](finite.tex). For $n\ge2$ put $M=n^2$, $p_*=1-1/M$. Both errors are at most $p_*$. At any fixed $s$ the largest possible $t$ is $\sqrt{s}$ up to $s=(1-2/M)^2$, then $((M-2)s+2\sqrt{(M-1)s(1-s)})/M$. Depolarizing channels attain the entire curve.
* [Arithmetic of equality](equality.tex). In the other direction $s\le H_n(t)=2t-t^2-t/M$. Equality at $0\le t\le p_*$ is possible exactly when $n(1-t)=a/b$ in lowest terms and $a^2+b^2-nab\le1$. A projection with a prescribed scalar partial trace links the recovery problem to the classical sum-of-projections problem. For $n\ge3$ and every irrational $t$ with $Mt(1-t)\ge1$, the sharp supremum $H_n(t)$ is missing. Output dimensions must be allowed to vary for this failure of closedness.
* [Gaps in equality](gaps.tex). For $n=2$ and $0\le t\le1/4$ the entire range is $t^2\le s\le3t/2$. Secants joining consecutive equality points are attainable, and optimal in every gap under the commutation and input hypotheses in the paper. The general fixed-input upper envelope remains unresolved on other gaps.
* [Ordered square roots](ordered.tex). The first secant bound $s\le2(1-1/M)t$ holds if the complementary channel and a constant channel dominate a common completely positive map of trace $1-t$ on every state. The entire sequence of secants holds if the normalized Choi states commute and the uniform input witnesses the distance at a minimizing center. The optimizing **fidelity** input need not be uniform in this argument. [Proof review](reviews/ordered-review.md) · [Review of the gaps](reviews/gaps-review.md)
* [Qubit search](search.tex). With $e$ Kraus matrices, output dimension $b$ and $D=\dim_{\mathbb C}\operatorname{span}\{E_i^*E_j\}<n$, an encoding and decoder with **full** diamond error at most $\epsilon$ can be obtained in $O(\min(e,b)/\epsilon^2)$ linear-system steps. Soga and Liu obtained the sharp rank-two existence theorem. The search uses Liu's quaternionic variations.
* [Higher rank search](approximate.tex). For $k\ge2$ put $r=(Dk-n)_+$ and $u=\min(r,k)$. When $D>u(2r-u)$ there is an exact scalar compression and a deterministic approximate search with at most $\lceil 2^{32}\min(e,kb)^2 k^4/\epsilon^4\rceil$ iterations for a channel. The existence criterion already appears in Yu-Xuan Zhang and Sadhu. [Attribution update](Variance/reviews/three-prior.md). The algorithms have polynomial bit cost in the dense rational input length and $1/\epsilon$. These are mathematical algorithms. The checks implement selected steps. They give neither a finite exact search nor circuit complexity guarantees.
* [The sharp variance threshold](Variance/README.md) identifies precisely where the second-variation strategy for the frame loss ceases to be universal for $D\ge9,k\ge3$. The algorithm above uses a different homogeneous loss. Its dimension range overlaps but need not exhaust the sharp descent range.

## Evidence and attribution

Start with [the main audit and source comparison](reviews/channel-audit.md), [the second review of the equality proof](reviews/projection-review.md) and [the general search audit](reviews/approx-audit.md). These are separate internal research passes. The extension on equality was developed in the first review, then checked separately. The last subsection on gaps was added afterwards. Its qubit identity uses Hermiticity and the two equal diagonal norms forced by trace preservation. The commuting case uses the critical-point decomposition of a projection into scalar-marginal blocks. All channel theorems here have paper proofs only. There is no claim of external endorsement or conclusive priority.

The [handoff](HANDOFF.md) records the source landscape, potential falsifiers and the main remaining obstacle. The scalar projection classification was known. The proposed contribution is its exact appearance in this channel problem.

## Replay

From this directory use Python with NumPy and SymPy. The optional optimization check also needs CVXPY and SCS. The internal report gives tested versions. Floating-point residuals can vary by machine. The optimizer calculates half diamond distances directly and does not use the claimed fidelity identity.

~~~sh
python3 -B verify.py
python3 -B Variance/verify.py
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python3 -B check_channel_audit.py
latexmk -pdf -halt-on-error -outdir=/tmp/quantum-paper paper.tex
(cd Variance && latexmk -pdf -halt-on-error -outdir=/tmp/variance-paper paper.tex)
~~~

[Deterministic transcript](checks.txt) · [Optional direct optimization transcript](reviews/diamond-checks.txt) · [Linear algebra diagnostics](check_approximate.py) · [Variance certificate](Variance/certificate.txt)

A numerical solver returning a negative value of order $10^{-8}$ at an exact zero is a tolerance effect. None of the universal proofs uses numerical optimization.
