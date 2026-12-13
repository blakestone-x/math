# Using the capacity of the reversed prefix

**13 December 2026 · Blake Stone math project with OpenAI Codex · Partial proof proposal**

[Ten-page manuscript](proof.pdf) · [Editable LaTeX](proof.tex) · [Exact checks](check.py) · [Recorded output](verification.txt) · [Previous result](../prefix-pairs/README.md)

For [Erdős Problem 614](https://www.erdosproblems.com/614) at $k=13$, set $g(n)=\binom n2-f(n,13)$. Equivalently, $g(n)$ is the maximum number of edges in a graph on $n$ vertices with no fifteen vertices inducing minimum degree at least two. We propose

$$
g(n)\le (n/2)^{6/5}+\frac{11}{20}n
-\frac4\rho\frac{2^{1/15}}{10}n^{14/15}+O(n^{13/15}).
$$

The factor $4/\rho=1.71145279759\ldots$ replaces $4(4/15)^{2/3}=1.65719\ldots$. This improves the negative correction by about 3.27%. **The limsup linear coefficient remains in $[2/5,11/20]$.** Neither a matching expansion nor exact values follow.

For $a>0$ let $w=\sqrt{1+a}-1$, $b=\max(1,a)$ and $Q(a)=(b^2-1)/4-(b-1)+(\log b)/2$. The constant $\rho$ is the unique positive solution of

$$
w^2+2w^3+\frac43w^4+\frac4{15}w^5-Q(a)=a.
$$

## The counting argument

In the split graph of the earlier proof, each heavy ordered pair has at least three clean five-edge paths, called branches. Two branches form an edge of an oriented graph if their ten-cycle is clean and has a second heavy opposite pair. The direction records which branch supplies the vertex two steps from the start in that second pair.

1. For a three-edge prefix $T$, the total outgoing count is at most the starting degree. The incoming counts are degrees in a quadrilateral-free incidence graph between branches at $T$ and branches at the reversed prefix. The reverse class size bounds a sum of ordered neighbor pairs.
2. Write $t=(d+d^{2/3})^{1/3}$ in terms of the original mean degree $d$, and normalize indegrees and outdegrees as $X=i/t$, $Y=o/t$. In the quadratic estimate at $T$, replace the normalized reverse class size by its maximum with one. This produces the larger quantity $X\sqrt Y+(\sqrt Y-X)_+^2/2$. The extra cost is paid at the reversed prefix by unused outgoing capacity and a penalty $(Y-1)_+^2/(2Y)$ interpreted as zero at zero. Empty and exceptional prefix classes are retained when reversing the sum.
3. At fixed $X+Y=a$, the new quantity has a convex part. Using the transitive tournament as a minimizer directly would require a new justification. Instead a line tangent at $X=w$ continues to $X=2w$, where it joins $X\sqrt Y$ from below. The resulting concave minorant, after subtracting the convex penalty, has integral equal to the left side of the defining equation above. Dividing that integral by $a$ gives a strictly convex increasing function $h$. Its tangent at $\rho$ converts the estimate into a bound on edges.
4. Completing a partial orientation costs a controlled fraction of the integral. Missing edges from cycles with one heavy pair fit the existing slack. The unused outgoing capacity costs a multiple of the slack divided by $t$ before the tournament conversion. The final division in Section 07 keeps this cost below the new correction.

## An obstruction to a stronger conclusion

A natural attempt was to show that pairing the tournaments, reversing their branches and excluding quadrilaterals at every prefix already forces a bounded ratio of type-two cycles to branches. Sections 08–09 disprove that implication in a specified relaxation. The cyclic construction uses $m=2q-1$ positions for odd primes $q$. It groups edges in fours, retains endpoint labels, identifies a branch uniquely by its two prefix classes, and gives quadrilateral-free incidence graphs on both sides of every grouping. Labels can be reused between copies at the correct order of magnitude without repeating endpoint or prefix pairs.

In this relaxation $C_2/S=(q-1)/4$ is unbounded, while the loss multiplier on the abstract arc budget $P$ satisfies

$$
\frac{2\mathcal L}{P}=\frac32-2^{4/3}d_0^{-1/3}+O(d_0^{-2/3}).
$$

Thus the order of the saving cannot be improved from those data alone. The construction **cannot be realized as specified by paths in a graph**. For a fixed prefix $(x,a,b,c)$ the reverse branch must begin with $(y,p,c,b)$, ending its prefix at the same $b$ regardless of $y$. The constructed terminal prefix label varies with $y$. There is no lower-bound claim for $g(n)$ from this example.

**Next question.** Does requiring the two prefixes to traverse the very same middle edge in opposite directions force $C_2=O(S+C_1)+o(nd^4)$? Here $C_j$ counts clean ten-cycles with $j$ heavy opposite pairs and $S$ counts oriented heavy branches. By Section 02 this would improve the linear coefficient.

## Sources and dependencies

- [Ma and Tang, Lemma 4.2 and Theorem 4.5](https://github.com/QuanyuTang/erdos-614-turan-reduction/blob/0172ee80066af1a822f4f1cb59324348fce63bd3/erdos614_note.pdf) give the finite-family reduction. Complementary degrees on the fifteen vertices add to fourteen.
- [Shmalo, v1, Section 3](https://github.com/yspennstate/erdos614/blob/a122a23fdf0e7046beb768b16292589263094e1e/erdos614.tex) gives the order $n^{6/5}$ here. [Benson, Theorem 2](https://doi.org/10.4153/CJM-1966-109-8) gives the regular incidence graphs of girth twelve yielding the lower coefficient $2/5$ on a subsequence.
- The [linear-error manuscript](https://github.com/blakestone-x/math/blob/0b75f9369cc8531149a7b925a4ff241bd64ee208/Erdos-614-fifteen-vertices/linear-error/proof.tex) supplies the short-cycle reduction, split graph, path facts, walk and moment bounds. Its preliminary edge estimate precedes the endpoint and variance estimates. The [incidence manuscript](https://github.com/blakestone-x/math/blob/f501a744680efd5113e7ffe0d66624b040ba7435/Erdos-614-fifteen-vertices/incidence-saving/proof.tex) supplies the slack and quadrilateral exclusion. The [prefix-pair manuscript](https://github.com/blakestone-x/math/blob/5272466c6c101a50e9b380f69bfb5a692427ec16/Erdos-614-fifteen-vertices/prefix-pairs/proof.tex) introduced the preceding tournament moment and the single-prefix example. The present proof rederives the needed incidence and score estimates. None of the earlier results requires the new bound.

## Reproduction and audit

Run **python3 -B check.py** with Python 3.10 or later, assertions enabled and the standard library. Compare with [verification.txt](verification.txt). Compile **proof.tex** twice with pdfLaTeX.

- Exact shifts and degree-eight interpolation check the convexity polynomial. Rational bounds with 24 logarithm terms enclose $\rho$ and $4/\rho$.
- All 33,866 tournaments of orders two through six are tested at $t=1,2,3$ against the transitive sum of the concave minorant. Rational square-root enclosures separate the sums.
- Of 74,963 binary incidence matrices with zero through four rows and columns, 23,327 avoid quadrilaterals. Testing all outgoing lists within the two capacities at $t=1,2$ covers 4,876,037,834 combinations by reusing sorted degree lists and checking the two sides separately.
- For $q=3,5,7$ the code constructs every edge group of the abstract example. It verifies the incidence graphs, endpoint translations, class-pair injectivity, loss accounting, and the failed overlap condition. It checks the scaling by modular arithmetic without materializing the large collection of copies.

An independent reader should check the exchange of prefix sums before discarding exceptional starts, the join of the two parts of the minorant, the treatment of missing edges for unbounded multiplicities, and the scope of the obstruction. The unbounded result rests on the argument in the manuscript. No formal verification, external review or priority claim is implied.
