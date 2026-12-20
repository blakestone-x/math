# When one additional pole location changes the leading cost

**Proposed analytic theorem.** For a rational inner filter let $k$ be the maximum number of distinct determinant poles in the lower half-plane. Each location fixes both center and width. Let $d_k$ be the least determinant degree, counting multiplicities, for absolute power loss at most $\varepsilon$. Set $L=\log(1/\varepsilon)$.

The benchmark is the [global directional maximum](../2026-12-19-directional-maximum/README.md) of $0.37428424456118\ldots$ at heat $1.520925068455\ldots$, with $k_B=h=1$, lead temperatures 2 and 1, two floating probes and one mode per terminal. The same law holds with the heat imposed exactly or as an upper cap. Both particle and energy balances are exact at each probe. The upper construction achieves peak delay $O(1/\sqrt\varepsilon)$ as well.

[Brief](brief.pdf) · [Paper](paper.pdf) · [Lower bound](unified.md) · [Shared-pole design](critical-upper.md) · [Fixed counts](bounded.md) · [General pairing lemma](routing.md)

Write $k=12n+r$ where $0\le r<12$, and define
$$
 S=2n+\mathbf1_{\{r>0\}},\quad E=(L/2-\log L)/S,\quad
 a=E/S,\qquad b=\min(a,(\log 11)/2).
$$
For **every** $k\to\infty$ with $k=o(L)$,
$$
 d_k\sim \frac{kL}{4e}\exp(E)\,H_r(a),\qquad
 H_r(a)=
 \begin{cases}
 (e^b+11e^{-b})/12 & r=0,\\
 (13-r+(r-1)e^{-2a})/12 & r=1,\dots,11 .
 \end{cases}
$$

For fixed $k\ge1$ the order is $L^{1-1/S}\varepsilon^{-1/(2S)}$ up to constants depending on $k$. A single location and eleven locations have the same order $\varepsilon^{-1/2}$. Twelve reduce it to $L^{1/2}\varepsilon^{-1/4}$. Thirteen reduce it again to $L^{2/3}\varepsilon^{-1/6}$. The constants for bounded counts are open.

For growing $k=12n=o(\sqrt L)$ the sharp equivalent implies
$$
 \frac{d_{k+1}}{d_k}\sim
 \frac6{\sqrt{11}}\exp\left(-\frac{L/2-\log L}{2n(2n+1)}\right)\longrightarrow0.
$$
Above the square-root scale the residue dependence disappears at leading order, agreeing with the earlier [sparse law](../2026-12-19-polarization/sparse.md). See also the [logarithmic regime](../2026-12-19-polarization/transition.md) and [larger budgets](../2026-12-19-repeated-poles/README.md).

## Why twelve?

One pole can help all twelve boundaries. The proof isolates its effect before applying the weighted circle bound to the local poles. Pairing the boundaries into six interval gates permits a common pole without a spurious switch at infinity. A separate factorization works for arbitrary pairs of shortest adjacent-swap paths with common endpoints.

Run here with Python 3.11 or later, assertions enabled, and the [crossing order](../2026-12-19-directional-maximum/rank_cost.txt) in the adjacent project. Rebuilding the PDFs also uses Pandoc and pdfLaTeX.

~~~sh
python3 -B pair.py
python3 -B sorting.py
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

The [direct check](pair.txt) and [recursive construction](sorting.txt) verify two different factorizations of all thirteen permutations. The asymptotics require the analytic arguments. This AI-assisted draft was begun on 19 December and completed on 20 December 2026.
