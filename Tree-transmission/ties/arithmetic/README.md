# Finitely many ties and a sharp gap exponent

**[Effective second stage](effective/README.md).** On any nonzero quadratic relation of coefficient height $H$, a tie obeys $K\le2^{3300}H^{356}$. The first Subspace-Theorem covering step remains ineffective.

13 December 2026 · AI-assisted proof proposal for independent review

[Six-page manuscript](proof.pdf) · [Editable source](proof.tex) · [Earlier tie analysis](../README.md) · [Tree project](../../README.md)

**The centered double-leaf tree can tie a unit-arm tripod at only finitely many orders.** In fact, the smallest absolute score difference eventually exceeds every fixed multiple of $n^{1/2-\varepsilon}$ for every $\varepsilon>0$. The exponent $1/2$ is sharp in each parity. The argument gives no effective last order.

The score $\mathcal A$ is the sum over unordered pairs of vertices of the absolute difference between their transmissions. Each transmission is the sum of the distances from one vertex. For $n=2m+e\ge5$ and $e\in\{0,1\}$, list arm lengths at a common branching vertex as

$$
B_n=(1,1,\lfloor(n-3)/2\rfloor,\lceil(n-3)/2\rceil),\qquad
T_i=(1,m-1-i,m-1+e+i),\qquad 0\le i\le m-2.
$$

Write $g(n)=\min_i|\mathcal A(T_i)-\mathcal A(B_n)|$. For each parity $e$, omitting the finitely many zeros,

$$
\liminf_{\substack{n\to\infty\\n\equiv e\pmod2}}
\frac{\log g(n)}{\log n}=\frac12 .
$$

A separate exact search finds only these ties through $2^{32768}$ vertices.

| Order | $i$ | Tripod | Double-leaf tree | Common score |
|---:|---:|---|---|---:|
| 27 | 4 | $(1,8,17)$ | $(1,1,12,12)$ | 21,246 |
| 86 | 7 | $(1,35,49)$ | $(1,1,41,42)$ | 2,267,292 |

## How the proof gains a power

At a small score difference $D$ the order satisfies $n=2k^2+\alpha k+\beta+L$ with $k=i+e/2$, $L=O(1/k)$ and algebraic $\alpha,\beta$. Let $P=p-\sqrt2 k$ and $U=u-\sqrt3 k$ be the bounded errors in the rounded square roots of the score formula. The integer $h=3n-6k^2+5k+12u-16p$ takes finitely many values. Eventually $-18\le h\le2$ if the two tripod cutoffs coincide and $-19\le h\le3$ if they differ by one. After fixing it, $U$ is affine in $P,L$.

The four forms $k,P,L,1$ give only a bounded product. This failed shortcut reflects a real obstruction. A rational grid argument produces infinitely many orders in each parity in the earlier one-sided strip $0<2k^2+\alpha k+\beta-n<20/k$.

The exact expansion is $3D=6k^2L+kQ+R$, where $Q$ is quadratic in $P,L,1$ and $R$ is bounded. Among the ten products of pairs of forms, replace $kL$ by $kL+Q/6$. At equality this corrected form is $O(1/k)$. The ten forms on the quadratic monomials remain independent. [Schmidt's Subspace Theorem](https://pub.math.leidenuniv.nl/~evertsejh/dio19-7.pdf) forces a rational quadratic relation on any infinite subsequence after further extraction. Its leading part must be a rational combination of $p^2-2k^2$ and $u^2-3k^2$. Since $\sqrt{2/3}$ is irrational, this forces $P$ within $O(1/k)$ of a fixed algebraic constant. Applying Schmidt again gives an impossible rational affine relation.

The same correction saves a positive power for every $|D|=O(n^{1/2-\varepsilon})$. The gap proof and finiteness proof use no finite enumeration.

## Reproduction

Use Python 3.10 or later with SymPy, C++17 with GMP and its C++ bindings, and Tectonic. Keep assertions enabled. The full parity sieve handles integers up to tens of thousands of bits and can take several minutes.

~~~sh
python3 -B check.py | diff -u check.txt -
g++ -O3 -std=c++17 -Wall -Wextra -pedantic search.cpp -lgmpxx -lgmp -o /tmp/tree-parity
/tmp/tree-parity | diff -u search.txt -
tectonic proof.tex
~~~

- [Exact algebra and small census](check.py) · [Output](check.txt). Checks the identities for all four parity and rounding cases, the 88 possible parameter triples, both determinants, and all 260,609 comparisons of orders 5 through 1,023 directly from arm distances. A separate grid scan for $16\le i<2^{20}$ reproduces the sieve counts for the smaller run compiled with `-DLAST=19`.
- [Parity search](search.cpp) · [Output](search.txt). Uses the explicit localization in the [earlier proof](../proof.pdf), pp. 4–6. It enumerates the two parity grids separately and checks the score by an integer sum of clipped squares. Counts include an extra dyadic block beyond the advertised cutoff.
- [Audit handoff](AUDIT.md) lists the highest-risk identities, the ineffective step, and independent replay suggestions.

## Remaining question

Are 27 and 86 the entire list? The obstruction is effectivity in both applications of Schmidt's theorem. An explicit bound on the number of exceptional subspaces alone would still leave their heights uncontrolled. A useful next target is a height bound for the integer quadruples in the first corrected product inequality that also satisfy the exact score equation.

The [earlier project manuscript](../proof.pdf) supplies the comparison, the rounded-square identity rederived here, and the explicit strip used only in the separate finite extension. The external theorem is [W. M. Schmidt, *Norm form equations*](https://doi.org/10.2307/1970824), in the maximum-norm formulation of [J.-H. Evertse, Theorem 7.1](https://pub.math.leidenuniv.nl/~evertsejh/dio19-7.pdf). External specialist review, formal verification and priority confirmation remain pending.
