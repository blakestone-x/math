# A multidimensional Rio inequality and sharp constants on the line

**Research checkpoint and handoff · 26 December 2026**

[Manuscript](paper.pdf) · [Editable source](paper.tex) · [Literature comparison](prior.tex) · [Checks](verify.py) · [Lean counterexample](formal/README.md) · [Project index](../../README.md)

**27 December 2026** · [Gaussian width and sharp entropy thresholds for Whitney extension](Whitney/README.md) · [44-page paper](Whitney/paper.pdf) · [Arbitrary-rank normal tensors and Banach-valued jets](Whitney/normal.tex)

## Question and status

How far must probability mass travel if two distributions look similar to every sufficiently smooth measurement? Wasserstein distance measures the cost of moving the mass. Zolotarev distance measures how well a smooth test can distinguish the distributions. The order \(p\) sets both the penalty for long moves and the smoothness demanded of the test.

This is a proposed solution to the higher-dimensional comparison problem discussed by [Bobkov and Ledoux, pp. 2–3](https://www-users.cse.umn.edu/~bobko001/preprints/Fourier.for.Zolotarev-type.distance.5.pdf). The argument grew out of an estimate for [recovering a distribution from a short list of moments](../README.md). In that application a bound paid for every possible transport edge. The new argument removes dependence on the number of edges entirely. The statements here have received internal adversarial review. They await specialist evaluation and an independent priority assessment.

## Proposed results

Write \(m=\lceil p\rceil-1\), \(\alpha=p-m\). The test constraint is \([D^m g]_\alpha\le1\) in full multilinear operator norm. Use probabilities with finite \(p\)th moments and matching mixed moments through \(m\), unless indicated otherwise.

* In Euclidean dimension \(d\), the best \(K\) in \(W_p\le K Z_p^{1/p}\) is within absolute factors of \(p(1+d/p)^{(1/2-1/p)_+}\). This holds simultaneously in \(p\) and \(d\). A [bounded-cost version](paper.tex) works without any moment assumptions. The same dimensional order holds for periodic tests and geodesic cost on flat tori.
* On the real line the best \(K^p\) is \(4^{k-1}(k-1)!\) at every positive integer \(k\). It is \(2p\) on \(1<p\le2\) and \((p-1)2^{p+1}\) on \(2<p\le3\). For all remaining orders there is an exact [one-interval variational formula](line.tex). For \(p>1\), distinct admissible laws always give [strict inequality](strict.tex). With the additional lower derivative bounds in [Bobkov's metric on an interval](bob.tex), the optimal constants remain the same without moment matching.
* [Banach space criterion](banach.tex). For \(1<p\le2\) a finite constant exists exactly in spaces of martingale type \(p\). The rooted constants are comparable to the martingale type constant by absolute factors. For \(p>2\) every infinite-dimensional space fails.
* [Correction](lower.tex). Under the definitions in [Chatterjee, Maguluri and Mukherjee v1](https://arxiv.org/abs/2601.12197v1), the unrooted factor \(k\,2^{2k-2}\) in (2.3) is too small at every \(k\ge4\). The paper gives an explicit rational witness at order ten. A [separate argument](reviews/comparison.md) tests the stated numerical prefactor of Corollary 1 on an actual service law, using the specific coefficient choices in the preprint. The fixed-order asymptotic conclusion is compatible with the corrected comparison.

## What was already known

[Rio 2009](https://doi.org/10.1214/08-AIHP187) proved existence on the line, gave the two low-order upper constants, and proved a linear upper bound on the rooted constant at integer orders. [Bołbotowski and Bouchitté](https://arxiv.org/abs/2511.00232) gave the sharp quadratic inequality including strictness in every Euclidean dimension. [Bobkov](https://www-users.cse.umn.edu/~bobko001/preprints/Zolotarev-type.distances.2.pdf) studied the interval version and the associated problem of finding a monotone transition flat at its endpoints. The Chebyshev extremal polynomial, optimal splines for endpoint data, martingale renorming, and semiconvex insertion are established mathematics. Precise candidate contributions concern the transport comparison, its sharp constants and strictness, and the quantitative geometric criterion.

See the [higher-dimensional bibliography and comparisons](reviews/insertion.md) and the [line literature search](reviews/line-independent.md). Searches included optimal transport, ideal metrics, derivative conventions, Hölder insertion, smooth extension and spline extremals. In particular, the original full texts of Rio's 1998 announcement and Belili–Heinich 2000 were not obtained. The attribution of the constant used in the 2026 preprint to an earlier source has not been verified. The counterexample concerns the printed 2026 assertion.

## How to reconstruct the proof

1. Subtract a small slack from the lower Kantorovich potential. [Two power envelopes](insert.tex) give a positive local length with uniform Lipschitz constant. A nearby midpoint fits between the original obstacles with room for rounding.
2. Use a [cutoff](cutoff.tex) built by quadratic regularization and a radial kernel. Differentiating a high-dimensional kernel at every order would spend two unnecessary powers of the dimensional factor. The regularization supplies those two derivatives for free.
3. [Partition by dyadic lengths](construction.tex), then quantize midpoint values at each length. Only levels in a local oscillation range contribute derivatives. Subtract the midpoint at the point of differentiation before differentiating the partition. There is no overlap count depending on \(d\).
4. For [necessity](lower.tex), use products of separated moment-matched pairs in blocks of dimension close to \(p\). Transport feels simultaneous Euclidean displacement while smooth discrepancy is subadditive in the blocks.
5. On the line, the central issue is subinterval control by an optimal transition. A polynomial supporting functional forces successive upper and lower Hölder envelopes. Each integration reduces the number of monotonicity intervals of a scaled derivative. For necessity, a trace extension argument and adjacent plateaus force a stronger endpoint constraint than a single interval would give. In the even-\(m\) case the plateau values form a staircase. Alternating only two levels in that case would lose the constraint.
6. Strictness follows from the impossibility of a chain of saturated components. In the fractional case every tight partner near an endpoint must be its reflection across that endpoint. In the integer case the intervening polynomial must have all the prescribed Chebyshev roots.
7. For the Banach criterion, comparison to a point already detects martingale type. Conversely two optimizations over finite martingale trees construct a test satisfying a two-sided inequality on all centered increments.

## Verification and scope

From this directory use a TeX Live installation with latexmk and Python 3.

~~~sh
latexmk -pdf -halt-on-error -interaction=nonstopmode paper.tex
python3 -B verify.py | diff -u checks.txt -
~~~

The exact arithmetic checks cover 57 moment-matched pairs, 2,805 kernel coefficient estimates and 210 local insertion checks. See [recorded output](checks.txt). The [Lean proof](formal/README.md) uses a different scale for the order-ten witness, with a Taylor bound valid for every classical differentiable test and a cost bound valid for every transport matrix. All 18 axiom reports are recorded and were independently replayed. Its scope excludes the general analytic theorems, the service law example and the identification of arrays with Borel laws.

The review files record different stages of the draft. Line numbers and hashes refer to those stages. They are research-team checks, not external refereeing.

* Independent multidimensional derivations and checks include [local regularization](reviews/insertion.md), [product constructions](reviews/blocks.md), [line-by-line review](reviews/comparison.md) and [a second audit](reviews/upper.md).
* The line result was checked via [a different lower construction and strictness argument](reviews/line-independent.md), [simplex geometry](reviews/spline.md), [the trace argument](reviews/trace.md) and [the shape lemma](reviews/shape.md). The trace reviewer had seen the first part of the unfinished proof before independently deriving the later steps.
* [Martingale proof](reviews/martingale.md) records a separate derivation. The [Hilbert-space estimates](reviews/upper.md) improve the general constants but leave a gap at fractional orders.

## Next questions

The exact constant in dimensions \(d\ge2\) for \(1<p<2\) is still open in these notes. Test the candidate \(2p\) in the unrooted inequality by trying to insert between arbitrary finite dual potentials. Two levels alone permit a special transformation of a quadratic cutoff. For orders above two, examine how the two-derivative saving transfers to extension of arbitrary polynomial jets on closed subsets. The scalar-valued transition and kernel arguments already address fields with zero positive derivatives. A general polynomial field requires a local approximation that controls the Hessian relative to a varying polynomial.

## Follow-up · 26 December 2026

The midpoint method also gives a [Whitney extension theorem](Whitney/README.md) for scalar second-order jets on arbitrary Hilbert spaces and sharp dimension and order dependence for higher Euclidean jets. Additional reviews of the present study cover [the martingale criterion and strictness](reviews/followup.md) and [an optimal binary trace estimate](reviews/binary.md). The latter is a restricted result in the search for the sharp multidimensional constant below order two.
