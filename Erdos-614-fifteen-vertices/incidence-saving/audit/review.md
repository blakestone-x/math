# Independent referee report on the incidence saving for Erdős #614

12 December 2026 · Internal AI-assisted mathematical review

**PASS. No blocking defect found.** The proof supports the one-sided estimate

$$
g(n)\le (n/2)^{6/5}+\frac{11}{20}n
-\frac{2^{1/15}}{10}n^{14/15}+O(n^{13/15}).
$$

This is a sublinear improvement. The interval $[2/5,11/20]$ for the limsup linear coefficient is unchanged. The review covers the proof and its mathematical dependencies, with separate finite diagnostics. External review and formal verification remain outstanding.

## The most vulnerable step

I tried to construct a quadrilateral in the incidence graph by allowing different copies of a vertex to project to the same original label, or by making the new ten-cycle fail cleanliness. Neither possibility defeats the argument.

- Fix the prefix $T=(x,a,b,c)$. An incoming incidence determines the two branches $A=(x,a,b,c,p,y)$ and $B=(c,b,a,x,u,v)$. Given the branches, the missing three-edge path from $v$ to $y$ is unique by girth. Distinct choices on one side of the incidence graph must have different terminal copies. Otherwise clean branches of one pair would share the interior of their common prefix.
- Two left vertices with a common right vertex produce distinct clean five-edge paths from $v$ to $c$ through $y_1$ and $y_2$. Each came from a clean ten-cycle. Hence they are internally disjoint and give the four-edge arc $y_1p_1cp_2y_2$ with a six-edge complement through $v$. A second common right vertex changes $v$. For each $j$ it therefore changes the clean five-edge path from $x$ to $y_j$ through $v$. These alternative paths of the same pair have disjoint projected interiors, so their last edges differ. Both end edges of the six-edge complement change.
- The contradiction works even if a newly assembled ten-cycle is dirty. Two six-edge complements differing at both ends cannot meet internally. A meeting would give either prefixes or suffixes of total length at most six, hence identical by girth. Each complement avoids the interior of the fixed arc. This gives a theta graph with path lengths $4,6,6$ and fifteen vertices in the split graph.
- As an independent check on projection, any two vertices of this theta graph lie on a cycle of length at most twelve. Their distance is therefore at most six. A path of that length in the split graph cannot repeat an original label, because edges lift uniquely and a repeated label would produce a closed trail of length at most six in the original graph. Thus all fifteen labels are distinct. This argument needs no admissibility assumption on the split graph.

For an outgoing incidence the extensions of the arc $u x a b c$ correspond to $\{v,c\}$ and $\{u,p\}$. Neither is heavy when $\{x,y\}$ and $\{b,w\}$ are heavy. If two clean cycles used this arc, their complements would share an end edge, forcing one of those extensions to be heavy. The arc and its unique clean cycle recover the ordered branches. Thus the bound by $D_x$ counts each outgoing incidence.

## Counting and exponents

I checked the inputs against the [earlier manuscript at the cited revision](https://github.com/blakestone-x/math/blob/0b75f9369cc8531149a7b925a4ff241bd64ee208/Erdos-614-fifteen-vertices/linear-error/proof.tex). Its preliminary bound on induced edge counts and the variance estimate use the older, weaker path-excess bound. There is no circular dependence on the new saving.

1. A heavy pair contributes $m-1$ to excess and $4\binom m2/(m-1)=2m$ in the slack count before removing dirty cycles. The per-pair slack exceeds $4/(m-1)$ by $2/[m(m-1)]$. A dirty cycle can lose at most five excess units and ten slack units. The $15J$ allowance suffices.
2. Each clean cycle with two heavy pairs gives four oriented graph edges. A clean cycle with a single heavy pair accounts for two missing edges. The dirty cycles add at most $10J$ missing edges. In the partial tournament argument the gap between twice the class-size bound plus $m/2+2f$ and $\binom m2$ is exactly $(2r-m)^2/2$. Substitution gives the stated coefficients $3/2$ on $Z$ and $7/8$ on $S$.
3. The absence of quadrilaterals implies $e_T^2\le b_0(a_0^2+e_T)$. Averaging the two resulting bounds uses $(a_0\sqrt{b_0}+b_0\sqrt{a_0})/2\le s_T^{3/2}$. Summing over **all** oriented prefixes, including those with empty sides, gives $\sum_T s_T=S$. The exceptional starts number $O(nd^{-1/3})$ by variance. Their total contribution is $O(nd^{11/3})$ before division by $A_d+1$.
4. Writing $t=d^{1/3}$, one has $A_d=3t/2+31/8$ and $(3/2)A_d/(A_d+1)=3/2-1/(t+13/4)$. The exception cost drops to $O(nd^{10/3})$, strictly smaller than the $nd^{11/3}$ saving. Since $N\ge n$, discarding the divisor $(N/n)^2$ on the combined positive correction preserves the upper bound.
5. With $D=(n/2)^{1/5}$, substituting $D+11/10-D^{-1/3}/5$ for $d$ cancels the $D^4$ and $D^{11/3}$ terms in $d^5-D^5-(11/2)d^4+D^{11/3}$. Replacing $d^{11/3}$ by $D^{11/3}$ costs $O(D^{8/3})$. The fifth-power comparison leaves $O(D^{-2/3})$ in mean degree. Multiplication by $n/2$ gives exactly the claimed coefficient and exponent. Short-cycle deletion costs $O(n^{4/5})$, below the final remainder. The linear term minus the saving is increasing on integer orders including zero, so the vertex deletion step preserves the bound.

## Stress test of the local obstruction

The possibility of simultaneously large multiplicities on a single cycle is genuine. Start with four corners joined cyclically by paths of lengths $2,3,2,3$. Join each opposite pair of corners by arbitrarily many five-edge paths. Use fresh interiors everywhere. The shortest cycle has length ten, so every path of length four is clean. The original ten-cycle has two opposite pairs of unbounded multiplicity.

To test the fifteen-set condition, any subgraph of minimum degree two must take entire segments whenever it uses their interiors. On two corners the only possibility has $2+4r$ vertices from $r$ diagonal paths. On three corners both available sides are forced, yielding $6+4r$. On four corners the count is $4+s+4r$, with $s$ the sum of a subset of $1,2,1,2$. Reaching fifteen forces $s=3,r=2$. The two selected sides must be adjacent. If the diagonals join different pairs, the corner missed by the sides has degree one. If both join the same pair, at least one of the two opposite corners missed by those diagonals has degree at most one. Thus the graph is admissible. A local uniform cap on simultaneous multiplicities would be false.

## Lower construction and checks

The [problem statement](https://www.erdosproblems.com/614) gives the fifteen-vertex complement condition directly. [Benson's Theorem 2](https://doi.org/10.4153/CJM-1966-109-8) gives the bipartite girth-twelve construction at $2M$ vertices, $M=1+q+\cdots+q^5$. A fifteen-vertex subgraph of minimum degree two would contain a cycle of length twelve or fourteen. The remaining forest would force a path of length at most four between attachments on the cycle, closing a cycle of length at most eleven. Hence the construction is admissible. Its edge count $M(q+1)=M^{6/5}+(4/5)M+O(M^{4/5})$ leaves a positive linear gap to the proposed upper bound.

I rebuilt the seven-page PDF in a fresh directory with two passes of pdfLaTeX and compared the layout-preserving text to the supplied PDF. They agreed. Running `python3 -B check.py` reproduced `verification.txt` byte for byte, including 59,805 partial tournaments, 74,963 binary matrices and all 512 prefix examples. Acceptance by the diagnostic tests only the configured local conditions. It does not certify all accepted examples as admissible. Independently I checked the rational and polynomial identities above and computed the diameter-six bound on all 105 pairs of the theta graph. The proof of the unbounded claim rests on the counting argument.

Reviewed source SHA-256 values

- `proof.tex` · `0948be628be8032ef475f34d53eb1f5cab905e790efd09084c88340bae0a33c9`
- `check.py` · `0b1e79d4d16f71613d22b8300ec8dc1cee337c43d89a44a4c144491842dbf7c4`
