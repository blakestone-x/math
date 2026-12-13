# A sublinear saving for fifteen-vertex windows

**12 December 2026 · Blake Stone math project with OpenAI Codex · Proof proposal for review**

[Seven-page manuscript](proof.pdf) · [Editable LaTeX](proof.tex) · [Exact diagnostics](check.py) · [Reference output](verification.txt) · [Previous bound](../linear-error/README.md)

For [Erdős Problem 614](https://www.erdosproblems.com/614) with $k=13$, write $g(n)=\binom n2-f(n,13)$. The proposed upper bound is

$$
g(n)\le(n/2)^{6/5}+\frac{11}{20}n-\frac{2^{1/15}}{10}n^{14/15}+O(n^{13/15}).
$$

The negative correction dominates the previous $O(n^{4/5})$ remainder. **The interval for the limsup linear coefficient is unchanged at $[2/5,11/20]$.** The result gives no matching expansion, exact value of $g(n)$, or solution for general $k$.

## Counting the cycles together

The previous argument bounds the loss from repeated five-edge paths by charging four-edge paths. A ten-cycle with two nonconsecutive heavy opposite pairs can approach the worst local ratio $3/2$ when both multiplicities grow. Forbidding this pattern on one ten-cycle fails. Instead the new proof controls how often the pattern can occur across cycles.

1. For each ordered heavy pair, use its clean five-edge paths as vertices of an oriented graph. Two paths give an edge if their cycle is clean and has a second heavy pair. Direct the edge from the path supplying the vertex at distance two to the path supplying the vertex at distance three. In a nearly complete oriented graph, the sum of the smaller directed degrees is at least quadratic in the order, up to the cost of missing edges.
2. Regroup the paths by their three-edge prefix $T=(x,a,b,c)$. Across this group, outgoing edges use distinct arcs $(u,x,a,b,c)$ and so number at most the degree of $x$. Incoming edges form a simple bipartite graph on heavy branches starting with $T$ and its reverse. A quadrilateral in this graph gives two six-edge complements to a fixed four-edge arc differing at both ends. The resulting paths of lengths $4,6,6$ would have fifteen distinct vertices in their union and minimum degree two.
3. If the two part sizes average $s$, the number of incidences is at most $s^{3/2}+s$. Combining the two bounds costs order $d^{1/3}s$ for mean degree $d$. The old degree variance estimate handles the exceptions. Reversal makes the sum of the $s$ exactly the number of oriented heavy branches. No regularity of the incidence graphs or distribution of their sizes is assumed.
4. The accounting in Sections 02–05 gives a saving of $1/(d^{1/3}+13/4)$ on the former multiplier $3/2$ for ordered four-edge paths, up to $O(nd^{10/3})$ walks. This yields the negative term of order $n^{14/15}$. Returning to general graphs costs only $O(n^{4/5})$ edges after low degrees have been discarded.

## Proof dependencies and sources

The upper estimate uses the [earlier linear-error proof at the reviewed revision](https://github.com/blakestone-x/math/blob/0b75f9369cc8531149a7b925a4ff241bd64ee208/Erdos-614-fifteen-vertices/linear-error/proof.tex). Its Section 01 handles short cycles. Sections 02–03 give the split graph and the path intersection properties. The preliminary order bound in Section 04 uses the old multiplier $3/2$ and the independent walk lower bound. That preliminary bound supplies the induced edge estimate for Section 05. The degree variance and fourth moment in Section 06 use the old multiplier and are available before the new incidence argument. This order avoids using the strengthened conclusion as an input.

- [Ma and Tang, Lemma 4.2 and Theorem 4.5](https://github.com/QuanyuTang/erdos-614-turan-reduction/blob/0172ee80066af1a822f4f1cb59324348fce63bd3/erdos614_note.pdf) give the finite forbidden family. Complementary degrees add to fourteen on a fifteen-set.
- [Shmalo, Section 3](https://github.com/yspennstate/erdos614/blob/a122a23fdf0e7046beb768b16292589263094e1e/erdos614.tex) gives the order $n^{6/5}$ since $l(13)=L(5)=5$.
- [Benson, Theorem 2](https://doi.org/10.4153/CJM-1966-109-8) gives a bipartite graph of girth twelve and degree $q+1$ on $2M$ vertices for primes $q$, where $M=1+q+\cdots+q^5$. Its $M(q+1)$ edges yield the lower coefficient $2/5$ along this sequence, as in Section 07 of the preceding proof.

## Verification

Run **python3 -B check.py** with Python 3.10 or later, the standard library and assertions enabled. Compare with [verification.txt](verification.txt). Compile **proof.tex** twice with pdfLaTeX. The finite diagnostics are independent of the asymptotic argument.

- All 59,805 partial tournaments on three through five labeled vertices satisfy the smaller-degree bound. Of 74,963 binary matrices with up to four rows and four columns, 23,327 avoid a quadrilateral. The tests check their incidence bounds by integer and rational arithmetic.
- The script builds a subdivided graph for every three-by-three matrix. It recovers the prescribed incidence graph from paths when the matrix is quadrilateral-free, checking all 334 such examples. In each of the other 178 examples it finds fifteen vertices and checks their minimum degree directly.
- A separate family realizes the 64 orientations on four branches. The script computes paths and ten-cycles independently, checks the arc assignments, and exercises positive sums of smaller degrees. A single ten-cycle and two ten-cycles sharing arcs with an eight-cycle test the zero-heavy and contaminated cases.

These tests do not certify the full fifteen-set condition in every positive example or formally verify the proof. No priority claim is made.

## Next question

In the notation of the manuscript, can the shared paths between different prefixes be used to prove $Z=O(S)+o(nd^4)$? Here $S$ counts oriented heavy branches and $Z$ sums their smaller directed degrees. This would give a fixed improvement of the linear coefficient. A bound on the incidence graph of a single prefix via quadrilateral exclusion alone still allows the factor $d^{1/3}$.
