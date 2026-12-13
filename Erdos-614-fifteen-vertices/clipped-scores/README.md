# Clipping tournament scores at paired prefixes

**13 December 2026 · Blake Stone math project with OpenAI Codex · Partial proof proposal**

[Ten-page manuscript](proof.pdf) · [Editable LaTeX](proof.tex) · [Exact checks](check.py) · [Recorded output](verification.txt) · [Previous result](../reverse-capacity/README.md)

For [Erdős Problem 614](https://www.erdosproblems.com/614), let $g(n)=\binom n2-f(n,13)$. This maximizes the number of edges on $n$ vertices with no fifteen vertices inducing minimum degree at least two. We propose

$$
g(n)\le (n/2)^{6/5}+\frac{11}{20}n
-\frac{47}{25}\frac{2^{1/15}}{10}n^{14/15}+O(n^{13/15}).
$$

The multiplier $47/25=1.88$ improves $1.71145279759\ldots$ by about 9.85%. **The limsup linear coefficient remains in $[2/5,11/20]$.** No matching expansion, priority or formal verification is claimed.

## A subset bound for the incidence graph

After splitting high degrees, a clean five-edge path is called a branch. An ordered pair of endpoints is heavy when it has at least three branches. Its branches form a partially filled tournament. An edge represents a clean ten-cycle with a second heavy pair, with direction determined by the position of that pair. Write $i,o$ for the two scores and $S$ for the number of oriented heavy branches.

For a three-edge prefix $T$ starting at $x$, the sum of the outdegrees of the branches at $T$ is at most the split degree $D_x$. The indegrees are realized in a bipartite graph between the branches beginning with $T$ and those beginning with its reverse. There is no quadrilateral. If $R$ is **any subset** on the opposite side and $i_R$ counts neighbors in $R$, the sum of $i_R(i_R-1)$ over this side is at most $|R|(|R|-1)$.

Set $t=(d+d^{2/3})^{1/3}$ for original mean degree $d$, and $X=i/t$, $Y=o/t$. Choose $R$ to be the branches of indegree greater than $t$. For $D_x\le t^3$, Cauchy–Schwarz bounds the contribution to $\sum X\min(1,\sqrt Y)$ from $R$ by its size plus $\sum\sqrt Y/t$. Pay for the other incidences individually. After reversal the total cost before errors is $\sum\min(1,X)$. At each exceptional start, the total incoming and outgoing counts agree after summing over all its prefixes. Thus for $B=nd^4$,

$$
\sum_A G(X,Y)\le S/(2t)+O(B/t^2),\qquad
G(x,y)=x\min(1,\sqrt y)-\min(1,x).
$$

Reversing a whole branch exchanges its two scores. Consequently the summand may be averaged with $G(Y,X)$. This symmetric score fails midpoint concavity at $x+y=2$. The manuscript constructs a concave minorant on each such line, so that a transitive tournament minimizes its sum. On $x+y=a$ the integral average of the minorant is at least $(7/17)(a-100/47)$, certified by three polynomial shifts and two elementary ranges. For multiplicities $m>100t$ we count small scores directly, avoiding a cubic error from completing large partial tournaments. The resulting edge estimate gives the multiplier $4/(100/47)=47/25$.

## What the common middle edge forces

Section 08 gives a further necessary condition for actual paths. For each center $c$ form a directed graph $D(c)$ on vertices at distance two. Every oriented heavy branch $(x,a,b,c,p,y)$ puts $y\to a$ of color $x$ in $D(c)$. Its reverse puts $x\to p$ of color $y$ in $D(b)$. Each unordered pair supports at most one edge with one color. The graphs are coupled across the same middle edge $bc$.

The partially filled tournament of $(c,v)$ embeds in $D(c)$ by taking each branch's vertex two steps from $c$. All edges entering a given vertex of this embedded tournament have a common color there. Let $N_c(a,x)$ be the in-neighbors of $a$ in color $x$, $U$ the number of transitive triangles in the ordered-pair graphs, and $f_{cv}$ the number of missing edges among $m_{cv}$ branches. Then

$$
\sum_{c,a,x} e\big(D(c)[N_c(a,x)]\big)
\ge U \ge \sum_A \binom{i(A)}2
-\sum_{(c,v)\ \mathrm{heavy}}(m_{cv}-2)f_{cv}.
$$

Two transitive triangles with the same embedded predecessors, head and incoming color would give a quadrilateral at one prefix. Bounding each induced edge count by all possible pairs loses the adjacency requirement and returns to the earlier pair count.

The numerical gain above uses only the incidence constraints and reversal. The [paired-tournament example](../reverse-capacity/README.md) still rules out an improvement in the order of the saving from those data alone. It fails the overlap requirement of real paths and supplies no graph lower bound.

**Next question.** Can the coupled graphs and their color constraints force $C_2=O(S+C_1)+o(nd^4)$, where $C_j$ counts clean ten-cycles with $j$ heavy opposite pairs? The arc slack in Section 02 would then give a fixed improvement of the linear coefficient.

## Sources and checks

The [linear-error manuscript](https://github.com/blakestone-x/math/blob/0b75f9369cc8531149a7b925a4ff241bd64ee208/Erdos-614-fifteen-vertices/linear-error/proof.tex) supplies the short-cycle deletion, split-graph, walk, endpoint and variance estimates. The [incidence](../incidence-saving/proof.tex), [prefix](../prefix-pairs/proof.tex) and [reverse-capacity](../reverse-capacity/proof.tex) manuscripts give the earlier arc and incidence arguments, rederived here. [Ma and Tang](https://github.com/QuanyuTang/erdos-614-turan-reduction/blob/0172ee80066af1a822f4f1cb59324348fce63bd3/erdos614_note.pdf) give the finite-family reduction. [Shmalo](https://github.com/yspennstate/erdos614/blob/a122a23fdf0e7046beb768b16292589263094e1e/erdos614.tex) gives the order of growth at $k=13$. [Benson, Theorem 2](https://doi.org/10.4153/CJM-1966-109-8) gives the lower construction of girth twelve.

Run **python3 -B check.py** with Python 3.10 or later, assertions enabled and the standard library. Compare with [verification.txt](verification.txt). Compile **proof.tex** twice with pdfLaTeX.

- Rational polynomial evaluation and shifts reproduce the certificate for the integral lower bound.
- Of 74,963 binary matrices with zero through four rows and columns, 23,327 are quadrilateral-free. The script checks all 350,775 choices of an opposite subset in those matrices. Reusing degree data gives 1,245,474 tests of the local clipped estimate for all allowed outgoing lists at $t=1,2,3$.
- All 21,684 sorted score lists passing the tournament inequalities at orders 2 through 12 give 151,788 comparisons of the symmetric score sum with the transitive minorant sum at seven scales. Rational square-root bounds and exact cancellation resolve the comparisons.
- To test the path arguments, start with four internally disjoint five-edge paths between common endpoints. For each pair of paths either add no more edges or add a fresh five-edge path between one of the two possible secondary pairs. The 729 resulting labeled graphs have 10,206 ten-cycles in total. The code checks bipartiteness, girth at least ten, the six-edge complement property and the arc, incidence, embedding and triangle inequalities. By [the prefix manuscript, Section 06](../prefix-pairs/proof.tex) the first three properties ensure admissibility here. In 412 of the graphs the transitive-triangle count is positive.

The finite graph and score tests supplement the unbounded argument. They do not establish the theorem.
