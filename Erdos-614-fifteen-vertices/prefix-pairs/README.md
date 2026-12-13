# Pairing incidences at a common prefix

**12 December 2026 · Blake Stone math project with OpenAI Codex · AI-assisted proof proposal for review**

[Nine-page manuscript](proof.pdf) · [Editable LaTeX](proof.tex) · [Exact checks](check.py) · [Expected output](verification.txt) · [Previous incidence estimate](../incidence-saving/README.md)

For [Erdős Problem 614](https://www.erdosproblems.com/614) with $k=13$, write $g(n)=\binom n2-f(n,13)$. The proposed upper bound is

$$
g(n)\le(n/2)^{6/5}+\frac{11}{20}n
-\underbrace{4(4/15)^{2/3}}_{1.65719\ldots}\frac{2^{1/15}}{10}n^{14/15}
+O(n^{13/15}).
$$

The factor shown under the brace replaces $1$ in the preceding bound. The larger negative term dominates the remainder. **The interval for the limsup linear coefficient remains $[2/5,11/20]$.** This estimate does not assert an asymptotic expansion, determine exact values or settle the problem for general $k$.

## Why the saving improves

For each ordered pair of endpoints with at least three clean five-edge paths, form an oriented graph on its paths. Two paths give an edge when their clean ten-cycle has a second such endpoint pair at opposite vertices. Let $i,o$ be the in- and outdegrees of each path. The new proof sums $i\sqrt{o}$ in two ways.

- **Group by prefix.** Within a three-edge prefix $T$ the incoming edges give a quadrilateral-free incidence graph. Each pair of neighbors among the $K(\bar T)$ paths of the reversed prefix is used at most once. Hence the sum of $i(i-1)$ is at most $K(\bar T)(K(\bar T)-1)$. Outgoing edges use distinct four-edge arcs and their total is at most the starting degree $D_x$. Cauchy–Schwarz bounds the sum of $(i-1)_+\sqrt{o}$ by $K(\bar T)\sqrt{D_x}$. The cost of restoring the subtracted units fits the error.
- **Group by endpoints.** Among all tournaments on $m$ paths, the transitive orientation minimizes this sum by strict concavity of $(m-1-o)\sqrt{o}$. The minimum has leading term $(4/15)m^{5/2}$. Completing a partial orientation with $f$ missing edges costs at most $2m^{3/2}\sqrt f$. A tangent bound at $m=(15/4)^{2/3}d^{1/3}$, where $d$ is the original mean degree, converts this to a count of edges. A term $d^{1/3}f$ fits the existing slack for cycles with only one heavy pair and for discarded cycles.
- **Return to walks.** The multiplier on ordered four-edge paths becomes $3/2-4(4/15)^{2/3}d^{-1/3}$ up to $O(nd^{10/3})$ walks. The division in Section 05 of the manuscript is needed to reduce an intermediate $O(nd^{11/3})$ error. Comparing fifth powers and restoring the earlier short-cycle deletions gives the displayed bound.

## Why a uniform bound at one prefix fails

Sections 06–08 give a family of admissible graphs, even in the degree regime of the upper bound, with an ordinary starting vertex $x$ and a prefix $T$ for which

$$
\frac{\sum_{A\succ T} i(A)\sqrt{o(A)}}{K(\bar T)\sqrt{D_x}}\to1,\qquad
\frac{\sum_{A\succ T}\min(i(A),o(A))}{K(T)+K(\bar T)}\to\infty .
$$

Use a projective plane of prime order $q\ge3$ and subdivide its incidence edges. Spokes to two new vertices supply the common prefix and its reverse. Attach $q-2$ additional paths per point and one further path on each, so each of the $q^2+q+1$ branches at $T$ has $i=q+1$ and $o=q-2$. A classification of ten-cycles proves admissibility. Adding a disjoint Benson graph of parameter $q^3$ places the example at mean degree $q^3+1+o(1)$ with no splitting. The starting degree is exactly $q^3$.

The example rules out a constant bound on the second ratio at **every** prefix. It says nothing adverse about a global bound. The exceptional behavior demonstrated here is confined to a small component. A next question is whether compatibility between the two prefixes of the same branch can force $C_2=O(S+C_1)+o(nd^4)$ in aggregate. Here $C_h$ counts clean ten-cycles with $h$ heavy opposite pairs and $S$ counts oriented heavy branches. Such an estimate would improve the linear coefficient.

## Dependencies and references

The [linear-error proof](https://github.com/blakestone-x/math/blob/0b75f9369cc8531149a7b925a4ff241bd64ee208/Erdos-614-fifteen-vertices/linear-error/proof.tex) supplies the short-cycle reduction, splitting, path and walk estimates. Its preliminary order bound uses the old four-edge multiplier $3/2$ and the independent lower walk bound. The preliminary bound gives the induced edge estimate used in counting endpoints. The resulting variance and moment estimates are available before the new argument. Sections 02–04 of the [incidence proof](https://github.com/blakestone-x/math/blob/f501a744680efd5113e7ffe0d66624b040ba7435/Erdos-614-fifteen-vertices/incidence-saving/proof.tex) supply the slack counts and the quadrilateral exclusion, recalled here. Neither previous proof requires the new moment estimate or the local example.

- [Ma and Tang, Lemma 4.2 and Theorem 4.5](https://github.com/QuanyuTang/erdos-614-turan-reduction/blob/0172ee80066af1a822f4f1cb59324348fce63bd3/erdos614_note.pdf) give the finite forbidden family. At $k=13$ the complement forbids any fifteen vertices inducing minimum degree at least two.
- [Shmalo, Section 3](https://github.com/yspennstate/erdos614/blob/a122a23fdf0e7046beb768b16292589263094e1e/erdos614.tex) gives the order $n^{6/5}$ at $k=13$.
- [Benson, Theorem 2](https://doi.org/10.4153/CJM-1966-109-8) gives bipartite graphs of girth twelve, degree $q+1$ and order $2(1+q+\cdots+q^5)$ for prime powers $q$. These give the lower coefficient $2/5$ along a subsequence and the large component of the local example.

## Reproduction

Run **python3 -B check.py** with Python 3.10 or later and assertions enabled. Only the standard library is needed. Compare with [verification.txt](verification.txt). Compile **proof.tex** twice with pdfLaTeX.

1. All 33,866 tournaments of orders two through six are enumerated. Integer square-root enclosures separate the 872 labeled transitive minima from every other orientation. A fixed-seed test exercises completion costs and positive lower bounds in 96 partial tournaments through order 300.
2. Rational arithmetic checks the tangent identity on 501 inputs, the cube $1024/225$ of the new factor and the exponents in the final error.
3. At plane orders 3, 5 and 7 the script builds the actual small components, checks bipartiteness and girth, enumerates all 299, 2,046 and 7,353 ten-cycles, and tests every four-edge arc for the common-edge condition. It recovers both prefix lists and the directed degrees from simple paths. The squared local ratios are $16/27$, $108/125$ and $320/343$. A forbidden graph of three paths of lengths $4,6,6$ is rejected as a negative control. The large Benson component is included in degree checks through its exact parameters.

These are finite diagnostics. The unbounded claims rely on the manuscript's arguments. There is no formal verification or priority claim.
