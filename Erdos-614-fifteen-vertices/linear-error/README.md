# A linear upper coefficient for fifteen-vertex windows

**12 December 2026 · Blake Stone math project with OpenAI Codex · Proposed proof for review**

[Eight-page manuscript](proof.pdf) · [Editable LaTeX](proof.tex) · [Local checks](check.py) · [Reference output](verification.txt) · [Earlier leading-term result](../README.md)

For [Erdős Problem 614](https://www.erdosproblems.com/614), write $g(n)=\binom n2-f(n,13)$. The new proposed upper bound is

$$
g(n)\le(n/2)^{6/5}+\frac{11}{20}n+O(n^{4/5}).
$$

With Benson's generalized hexagons, this puts the linear correction in the interval

$$
\boxed{\frac25\le\limsup_{n\to\infty}\frac{g(n)-(n/2)^{6/5}}n\le\frac{11}{20}.}
$$

The estimate is one-sided. The lower construction reaches its coefficient along a subsequence. The proof leaves the best coefficient, exact values, and the general problem open. It does not require the earlier leading-term upper bound.

## How the proof controls the error

A graph is admissible if no fifteen vertices induce minimum degree at least two. For a graph with average degree $d$ near $(n/2)^{1/5}$ the ordered five-edge walk count starts at $nd^5$. A first-order loss $cnd^4$ in this count translates to $cn/10$ in the edge estimate. The proposed proof allows $c=4$ for immediate reversals and $c=3/2$ for repeated endpoints. Other losses cost $O(nd^3)$ walks.

1. **Removing short cycles.** After discarding low degrees, a maximal vertex-disjoint packing of cycles of any one length $j=3,4,5,6$ has total degree $O(n^{4/5})$. Paths of length $16-2j$ cannot link two packed cycles away from their other vertices. A random partition and two greedy path arguments exploit this restriction. The conclusion bounds the cost of deleting every edge at the packing, even when some vertices have high degree.
2. **Controlling eight-cycles.** Split degrees into blocks to bound the maximum degree. Two projected eight-cycles through the same vertex must meet elsewhere. A fixed reference cycle gives at most seven marked outgoing edges per copy. Outside $O(nd^2)$ exceptions, every vertex of a cycle can point along a marked edge of that cycle. Some directed five-edge segment uses at least three of these choices. The last three steps are forced by girth.
3. **Accounting for ten-cycles.** Discard five-edge paths containing a four-edge arc of an eight-cycle. On a ten-cycle free of those arcs, at most two of its five opposite pairs support three or more surviving paths. Each such pair, with multiplicity $m$, contributes $2/m$ to the loss on this cycle. Each of its four neighboring arcs contributes at least $1/(m-1)$ to the count of distinct four-edge paths. The remaining arcs occur only once. Comparing these weights gives the factor $3/2$.
4. **Counting endpoints.** Keep one path per pair and join those endpoints in a new graph. Too many triangles on an edge would require many four-step walks into a set of $O(d^4)$ vertices. A preliminary order bound gives an induced edge estimate. Iterating it four times reduces the exponent from $4$ to $5-(6/5)^4=1829/625<3$. Only $O(nd^3)$ edges need be deleted before a triangle deletion argument gives the required bound.
5. **Degree variation.** A stationary walk gives an entropy lower bound, with extra terms paying for the added copies and bounding the degree variance. This controls the fourth moment to the precision needed for the coefficient.

## Sources and normalization

The [original listing](https://www.erdosproblems.com/614) requires maximum degree at least $13$ in each induced graph on fifteen vertices. A vertex and its complementary degree on those vertices sum to $14$. Thus the complementary extremal problem forbids all fifteen-vertex subgraphs of minimum degree at least two, as in [Ma and Tang, Lemma 4.2 and Theorem 4.5](https://github.com/QuanyuTang/erdos-614-turan-reduction/blob/0172ee80066af1a822f4f1cb59324348fce63bd3/erdos614_note.pdf).

[Shmalo's v1 source, Section 3](https://github.com/yspennstate/erdos614/blob/a122a23fdf0e7046beb768b16292589263094e1e/erdos614.tex) gives the order $n^{6/5}$ here, with $l(13)=L(5)=5$. [Benson's Theorem 2](https://doi.org/10.4153/CJM-1966-109-8) supplies the bipartite graphs of girth twelve on $2M$ vertices, $M=1+q+\cdots+q^5$, of degree $q+1$. Their edge count is $M(q+1)$, so the excess is $(4/5+O(1/q))M$. Division by $2M$ gives the lower coefficient $2/5$. The [nine-vertex linear estimate](../../Erdos-614-nine-vertices/linear-error/README.md) motivated weighting shorter paths by cycle multiplicity. No priority claim is made.

## Checks

Run **python3 -B check.py** with Python 3.10 or later, the standard library, and assertions enabled. The output should match [verification.txt](verification.txt). These finite tests are independent of the proof.

- The linked cycle obstructions, two eights meeting once, and all 256 pointer patterns on an eight-cycle are checked directly.
- Up to relabeling the fresh vertices, there are 33, 208 and 1,545 distinct alternatives to a fixed path with the same endpoints for lengths four, five and six. The script checks their possible intersections at girth at least seven.
- For each placement of two extra internally fresh halves on a ten-cycle, all fifteen-vertex subsets are tested until an obstruction is found or none remain. Adjacent placements fail. The five nonadjacent placements survive. The script also counts paths and cycles independently in 54 examples, and tests the rational weights on 4,651 multiplicity assignments.
- Four hundred graph splits exercise the walk and fourth-moment inequalities, using exact rational arithmetic and the lower bound $e^x\ge1+x$. The neighborhood exponent and the triangle deletion sum receive separate checks.

## Remaining obstacle

A ten-cycle with extra paths at two nonadjacent opposite pairs need not yield a forbidden fifteen-set. Counting as though only one heavy pair were allowed would therefore be invalid. The local weight ratio can approach $3/2$ when both multiplicities grow. The next question is whether such cycles can account for a positive proportion of the four-edge paths in a near-extremal graph, or whether many repeated pairs force a compensating deficit of covered endpoints. The proof is AI-assisted and has no formal verification.

