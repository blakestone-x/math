# Cubic relations and effective denominators at the tree crossing

14 December 2026 · AI-assisted proof proposal for specialist review

[Ten-page proof](proof.pdf) · [Editable source](proof.tex) · [Exact checker](check.py) · [Transcript](check.txt) · [Audit and sources](AUDIT.md)

A transmission sums distances from one vertex. The score sums absolute differences of transmissions over unordered vertex pairs. At order $n=2m+e$, $e=0,1$, compare the two trees with arms

$$
(1,1,\lfloor(n-3)/2\rfloor,\lceil(n-3)/2\rceil),\qquad
(1,m-1-i,m-1+e+i),\quad 0\le i\le m-2 .
$$

Write $k=i+e/2$. Let $w(v)$ round $\sqrt v$ to the nearest member of $\mathbb Z+e/2$, breaking midpoints upwards. Set

$$
K=2k,\quad J=2w(n-1+(1-e)/4),\quad
(N\pm d)/2=w(n-2+(k\pm1/2)^2),\qquad
A=J^2-2K^2,\quad B=N^2-3K^2 .
$$

For a given degree bound, the $j$th minimum is the smallest maximum absolute coefficient allowing $j$ independent integer polynomial relations at $(K,J,N)$.

## Effective restrictions on any further tie

The [earlier census](../../README.md) found only $(n,i)=(27,4),(86,7)$ through order $2^{100\,000\,000}$. At any tie beyond that range the quadratic minima satisfy

$$
\lambda_1\lambda_2>2^{-20}K^{1/8},\qquad
\lambda_1\lambda_3>2^{-20}K^{1/4}.
$$

Thus $\lambda_2>2^{-10}K^{1/16}$ and $\lambda_3>2^{-10}K^{1/8}$. Two short rows can have the same leading offset equation. Three independent rows cannot. In the pair case we reduce the **exact score cubic** by both quadrics. Too small a product would put their degree-four intersection inside the score surface, contradicting the earlier degree bound of five.

The exact common denominator of $(J,N,A,B)/K$ exceeds $K^{442/625}$. Put $g=\gcd(K,J,N)$, so the denominator is $K/g$. For $h=3n-6k^2+5k-2(4J-3N)$, the constant term gives

$$
g\mid 2(h^2+6h-27e).
$$

This gives $g\le494$ in 81 shifts. In the remaining seven we obtain $g^{41}<2^{162000}K^{12}$ by constructing two integer polynomials with all terms below degree 41 cancelled modulo the score equation. The rank test on Taylor coefficients at the origin has 861 rows. A separate degree-36 resultant at the crossing ensures that at least one value is nonzero. Both parts use exact modular arithmetic and explicit height bounds.

## All nineteen cubic minima on the strip

Write $P=J-\sqrt2 K$, $U=N-\sqrt3 K$. For integer triples satisfying $P,U=O(1)$ and $4P-3U-\tau=O(1/K)$ with fixed bounds and $\tau$ in a fixed finite subset of $\mathbb Q(\sqrt2,\sqrt3)$, we obtain the following uniform exponents as $K\to+\infty$.

| Degree bound | Indices | Successive minima |
|---|---|---|
| [Two, earlier result](../README.md) | 1–5 | $K^{1/5+o(1)}$ |
| Two | 6–9 | $K^{1/4+o(1)}$ |
| Three | 1–15 | $K^{2/15+o(1)}$ |
| Three | 16–19 | $K^{1/4+o(1)}$ |

The cubic argument controls a subspace of varying coefficient vectors by its maximal minors. Weight at most one permits nine rational polynomial directions, one of which requires degree four. Seven generic evaluations leave just a cubic and a quartic with coprime top parts. This pencil rules out the last possible moving subspace below exponent $2/15$.

The strip theorem uses Schmidt's Subspace Theorem and gives no numerical threshold. A tie gives a bounded cubic relation, so an effective threshold even just for the 88 score cubics could settle the problem. **The absolute last tie remains open.** The exact denominator result leaves near coincidences untreated.

## Reproduction

Use Python 3.10 or later with NumPy and SymPy, assertions enabled, plus a TeX installation with Palatino and Courier.

~~~bash
set -eo pipefail
python3 -B check.py | diff -u check.txt -
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
~~~

The checker handles the certificate and numerical budgets on pages 3–5. The two-minimum arguments and the asymptotic theorem are mathematical proofs. The previous census and geometric exclusion are inherited.
