# Independent objection review of the fifteen-vertex argument

**12 December 2026 · Internal AI-assisted review · Pass for the stated asymptotic theorem**

I audited the source with SHA-256 `1152fd7c61e9136bcf2a79488b47f0875dacaed1033a42d233a4c95a07a66c10`. No change to the proof was needed in this review. The argument gives a sharp leading constant and a one-sided linear error at $k=13$. Neither exact values nor a sharp linear coefficient follow.

## Statement and prior results

The [problem statement](https://www.erdosproblems.com/614) asks for the minimum edge count when every $(k+2)$-set induces a subgraph with maximum degree at least $k$. For $k=13$, degrees on that set sum to 14 across a graph and its complement. Failure therefore means a complementary induced minimum degree of at least two. Any subgraph with that property on the same fifteen vertices suffices, since additional edges can only raise degrees. This agrees with the [Ma–Tang reduction](https://www.erdosproblems.com/forum/thread/614).

[Shmalo's pinned source](https://github.com/yspennstate/erdos614/blob/a122a23fdf0e7046beb768b16292589263094e1e/erdos614.tex), theorem labelled `thm:orders`, takes $l(13)=\lfloor16/3\rfloor=5$ and $L(5)=5$. It gives order $n^{6/5}$ and uses generalized hexagons. Its explicit leading constants for other parameters do not give the matching upper constant here. I found no prior resolution of this particular leading constant in the sources checked. This is not a guarantee of priority.

## Reconstructing the upper bound

**Short-cycle deletion.** For $j=3,4,5,6$, the connecting paths have lengths $10,8,6,4$. In choosing the second cycle at most $t+j-1\le12$ other vertices are forbidden. A family of twenty cycles disjoint away from its center has a usable member. The linked cycles have $t+2j-1=15$ vertices and minimum degree two. In the bipartite graph of rich incidences a surviving minimum degree of $t+1$ permits each step while avoiding prior original labels, even if both copies of some labels are present. Returning to the rich side after even length is essential. Deleting rich incidences costs at most $2(10+8+6+4)n=56n$ edges. Every remaining vertex has a transversal for each length by maximality. For lengths three through five every hit is within two steps along the cycle. Each hit costs at most $1+12$ incident deletions by exclusion of $K_{2,13}$. This costs at most $13\cdot19(2+3+4)n=2223n$ more. The surviving six-cycle transversals still work, and at each vertex on an eight-cycle one such cycle meets every other eight-cycle through that vertex away from it. The union uses at most $95+7=102$ marks.

**Selected paths.** Two distinct paths with the same ordered ends cannot have identical edge sets. Their even-degree symmetric difference is nonempty with an even number of edges at most ten. Girth six permits only one simple cycle in a decomposition. A first divergence vertex belongs to both paths and to that cycle. Its marks miss every vertex of the cycle, excluding lengths six and eight. Length ten leaves no common edges and no extra internal intersections.

**Arc multiplicity.** An arc of length less than five can cross at most one junction of a witnessing division. That junction, or any vertex in a single half, sees no marked vertex on the arc. An alternative arc having disjoint interior closes a six- or eight-cycle for lengths three and four, so must hit the chosen witness's marks internally. All pieces in the resulting cuts still lie in the original arc sets. With $C_i$ bounding multiplicities for fixed ordered ends, one may take

$$
 C_1=C_2=1,\qquad C_3=1+104(1+1)=209,\qquad
 C_4=1+105(2C_3+1)=43996.
$$

The argument does not bound unrestricted ambient arcs. With $M=100 C_4^2$, excluding twenty internal labels removes at most $80 C_4^2$ five-arcs. Thus two consecutive heavy opposite pairs would supply two fresh five-arcs, the second avoiding at most fourteen labels. Their extensions and the four-arc have disjoint interiors, hence give $4+6+6-1=15$ vertices of minimum degree two.

**Charging.** A cyclic binary string of odd length cannot alternate. Since neighboring heavy pairs are impossible, neighboring light pairs exist. Fix the charged directed arc $v_1\cdots v_5$ and one complement. Every complementary path must meet its five internal vertices or produce a forbidden theta graph. Orient the new complement from $v_5$ to $v_1$. If the meeting is at position one, the remaining five-arc runs from $v_6$ to $v_1$. At position five the first five-arc runs from $v_5$ to $v_0$. The corresponding pair is light in the **new** charged cycle in both cases. Positions two, three, four cost at most $C_4,C_3^2,C_4$. A valid bound on charges per directed arc is therefore

$$
 K=5(2M+2C_4+C_3^2)=1{,}935{,}648{,}674{,}365.
$$

**Degree splitting.** The $R=N-n$ additional copies force at least $R$ full blocks. For $d\ge1$, the excess of $z\log z$ over its tangent at $d$ for a full block is at least $(4\log4-3)d>2d$. Isolates contribute zero to the degree-weighted sum and have stationary probability zero. Length-five walk probabilities cancel the starting degree and have four internal degree factors. Jensen therefore gives $W\ge nd^5\exp(4R/n)\ge nd^5(N/n)^2$. The extra factor is needed for the exact constant.

**Copied labels and collisions.** There are at most $30\cdot103NL^4$ rejected walks, testing both orders of each pair of positions. Distinct walks for fixed endpoints project to distinct selected paths since an original edge has one lift. Their simple ten-cycle lifts because the endpoints agree as copies. The charging bound applies in the original graph, and each cycle lifts at most once. A lifted cycle gives at most twenty ordered pairs of competing walks. Losing $r-1$ candidates from $r$ costs at most the count of ordered distinct pairs, hence total collision loss at most $20KNL^4$.

**Triangles.** At a fixed endpoint $s$, the three realizing paths of a triangle must have an extra coincidence of original labels, or they project to a fifteen-cycle. Some intersecting pair contains a path incident with $s$. Choose that path in at most $N$ ways, then one of its two ends for the join. The next path encounters one of five other labels at one of five positions, forcing that step even when the coincident copies differ. This gives at most $50NL^4$ triangles through $s$. For a maximum-degree vertex its neighborhood accounts for exactly these internal edges. Summing degrees outside contributes at most $(N-|X|)|X|\le N^2/4$. Doubling for ordered pairs gives $N^2/2+100NL^4$.

Combining and dividing by $N^2/n$ yields

$$
 d^5\le n/2+625(3090+20K+100)d^4.
$$

Thus $d\le (n/2)^{1/5}+625(3190+20K)$ by the difference of fifth powers. Restoring the deleted edges gives a deliberately loose explicit coefficient $12{,}097{,}804{,}215{,}780{,}404$ for the upper linear error. The case $d<1$ is immediate. This calculation checks that none of the constants depends on $n$.

## Construction and replay

[Benson's Theorem 2](https://doi.org/10.4153/CJM-1966-109-8) gives the required bipartite regular girth-twelve graph. A fifteen-vertex obstruction would have a cycle of length twelve or fourteen. A tree component among the one to three remaining vertices supplies a path between two cycle attachments of length at most four, using two leaves or two neighbors of a singleton. Coincident attachments give a short cycle directly, and distinct ones close with an arc of length at most seven. Both contradict girth twelve. Writing $M=1+q+\cdots+q^5$ gives $M^{1/5}=q+1/5+O(1/q)$ and linear excess $2/5+o(1)$ in units of $n_q=2M$. Prime density supplies the leading asymptotic at all orders, without a uniform lower linear error.

I read the README and `check.py` and ran `python3 -B check.py`. The output matched `verification.txt` byte for byte. Those checks test configurations, overlaps, degree splitting and the order-two construction. The general estimates above rely on the counting argument. This review is neither external peer review nor a formal proof.
