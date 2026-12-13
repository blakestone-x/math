# Big Math Research — checkpoint 17

**13 December 2026 (US Central) · Six GPT-6.3 Astra / extra-high research tracks, six hostile reviews and one cross-package audit**

This checkpoint determines the exact limiting population of two-copy skips in the tenth greedy gap, discovers and classifies the first accumulation of sharp Shankar exponents, and proves strong arithmetic restrictions on any rational quadratic recurrence defect. Three other tracks give rigorous quantitative advances. Every result is an AI-assisted proof proposal awaiting external specialist review, formal verification and priority confirmation.

## Complete theorem-level results in their stated scope

### 1. Exact density and least period of two-copy skips

Let \(N_2(h)\) count skipped integers between the ninth and tenth greedy \(B_h\) terms whose minimum uncancelled collision multiplicity is exactly two. The [density package](../Greedy-Bh/tenth/cost/density/README.md) proves that on each of the 25 eventual two-copy order classes modulo 30, the fraction of skips with cost two tends to the same constant

\[
\rho=\frac{379419642840052466110916467576270914409}
{8056867684185347281884830321025157693440000000000000000000}
=4.70926987649\ldots\times10^{-20}.
\]

The five classes \(1,5,11,15,21\pmod {30}\) eventually contain no cost-two skips. The exact degree-nine count has least eventual quasipolynomial period **298,378,080,000** in \(h\), or **9,945,936,000** on each progression \(h=30n+r\). The proof is valid from the explicit conservative threshold \(h\ge10^{30}\); the sharp onset remains open.

The proof reduces the count to a nine-dimensional polytope with 100 vertices and a truncated layer with 122 vertices. Two pulling orders and 3,292/5,981 simplex triangulations reproduce the exact volumes. Two covers totaling 10,638,788 boxes independently prove tenth-step minimality in the stated range from the prior ninth-term theorem. The hostile reviewer reconstructed the facets, volumes, 175 period obstructions and large-order covers. A mutation exposed that one standalone period diagnostic is insufficient by itself, but the full verification rejected it.

### 2. The first accumulation of sharp Shankar exponents

The [accumulation package](../Shankar-lattice-words/log-concavity/accumulation/README.md) proves the checkpoint-16 candidate

\[
\log_{16/11}\!\left(\frac{2363320996}{1149644725}\right)
=1.923211822261425\ldots
\]

is sharp, with equality only at \((10,3)\). It then classifies **every finite rank** in the cumulative-removal hierarchy. From rank 27,104 onward the unique equalities occur consecutively at

\[
(k,j)=(2n,3n-4),\qquad n\ge26,638,
\]

and their sharp exponents increase to the first accumulation point

\[
\log_{4/3}\!\left(\frac{230151292}{131823465}\right)
=1.937114948126060\ldots .
\]

After removal of the union of all finite stages, the sharp exponent jumps to

\[
\log_{35/26}\!\left(\frac{3779767188659}{2125168589844}\right)
=1.937118017389784\ldots
\]

with equality only at \((12,4)\). Removing it gives strictness at \(31/16\). The proof checks 60,492 finite positions, 122,419 positive finite/edge differences, five leading cancellations, a 472-row exact rank table and 2,776,576 interval boxes. The reviewer regenerated all complete rows, independently reconstructed the rank merge and ran two altered interval covers. The value at \((19,4)\) is only the next upper candidate.

### 3. Arithmetic restrictions on rational quadratic defects

For a primitive residual quadratic \(K=az^2+bz+c\) with \(a>0\), \(c\ne0\), height \(B=\max(a,|b|,|c|)\), the [rational package](../Derangement-limits/transcendental/d-finite/equation/profile/compact/degree/locus/rational/README.md) proves

\[
\delta>0\Longrightarrow b^2\ne4ac,\quad \gcd(K,A)=1,
\quad B>32,768,\quad 1\le\delta\le16.
\]

Thus every rational double root and every rational quadratic sharing a root with the leading symbol has zero extra defect at every height. No primitive rational exception exists through height 32,768. If \(\delta\ge9\), then \(18,029,145,786,517\mid ac\), forcing \(B\ge4,246,075\); if \(\delta=16\), then \(110,608,256,359\mid b,c\).

The six-prime projective sieve checks 159,890 projective classes, 3,211,365,082 CRT lifts and 3,739 final primitive candidates. The hostile reviewer used a reversed-prime, transposed enumeration and independently checked all endpoint pencils and tangent forms. Existence of a separable coprime rational exception above the height box remains open; the least rational defect degree remains in \([2,20]\).

## Substantial partial theorems

### Tree-transmission ties

The [score-gap package](../Tree-transmission/ties/arithmetic/effective/windows/count/height/derivative/gaps/README.md) extends the exact census from \(2^{1,200,000}\) to **\(2^{50,000,000}\)**: only \((27,4)\) and \((86,7)\) tie. For every admissible pair on a quadratic relation of height \(H\), with score difference \(D\) and \(U=\max(1,|D|)\),

\[
K\le2^{78000}\min\!\left(H^{69}U^{19},H^{68969/2241}U^{970}\right).
\]

Every further tie requires every quadratic relation to satisfy both \(H>2^{809787}\) and \(H>K^{1/31}\). The full sieve examines 5,231,579,875 coefficient pairs and retains 550,308,825 candidates with no vanishing score residue. A reviewer found an omitted \(y=0\) case in one rationality sentence; the author replaced it with the correct residual-line argument and rebuilt the paper. The full replay and independent checks of all 88 shifts then passed. A global bounded-height covering relation, and hence the absolute last tie order, remains open.

### A369303

The [clearance package](../A369303/clearance/README.md) gives an earlier necessary test for the protected no-8 holes. Before the first singleton request for 8 answered at or above \(7T\), complete clearance by the output equal to \(8T\) requires at least

\[
731,727,551,258,172,315,670
\]

of the 762,499,536,049,318,910,019 protected no-8 holes to have disappeared—**95.9643274%**. Failure forces a protected survivor in the last hundred and therefore the sparse leading-8 alternative. The condition is necessary, not sufficient; the actual late-scale state and eventual bit remain unknown.

The reviewer found that the first draft omitted two possible suffix requests ending in 9. The corrected proof observes that six distinct required answers force at least four low-digit pairs, while the table needs only three. All 6,792 comparisons and the rebuilt PDF then passed. A true-seed computation at small scale demonstrates why the large-scale hypotheses cannot be discarded.

### Erdős Problem 614 at \(k=13\)

The [occupancy package](../Erdos-614-fifteen-vertices/occupancy/README.md) improves the nongood twelve-cycle fraction to

\[
\eta\ge14d^{-1/3}-O(d^{-2/5}).
\]

For genuine heavy branches in the rare-failure regime it also proves the average occupancy gap

\[
\left(\frac{h d^{1/3}}{B}\right)^3(1-\theta)
\ge\frac{128}{6075}-o(1).
\]

A constructed family shows that no analogous pointwise occupancy gap can hold, even in the correct order/degree regime. The hostile reviewer independently recomputed all 202,002 score samples and 59,808 partial orientations. The lower bound still tends to zero, so the linear interval \([2/5,11/20]\) is unchanged.

## Review record

Each package received an independent hostile review, followed by a seventh cross-package scope and link audit. The reviews forced two mathematical exposition repairs before publication: the tree residual-direction argument and the A369303 suffix count. Independent reviewers used reversed prime orders, alternate triangulations, regenerated rows, altered interval meshes, new modular witnesses, complete sieve replays and damaged-certificate tests.

No blocking mathematical error remained in the final packages. These are internal AI reviews, not external peer review; novelty and priority remain provisional.

## Sharpest next questions

1. Determine the first permanent order of the exact greedy cost-two quasipolynomial.
2. Prove or refute the next Shankar candidate at \((19,4)\) after the stage \(\omega+1\).
3. Decide whether a separable rational quadratic coprime to the leading symbol can have positive defect above height 32,768.
4. Force one tree relation of height at most \(K^{1/31}\) at every exact tie beyond the census.
5. Evaluate the A369303 protected-hole count at the actual late-scale singleton-8 event, or exclude the remaining shared-band requests.
6. Convert the Erdős average occupancy gap into a fixed positive nongood fraction or another linear saving.
