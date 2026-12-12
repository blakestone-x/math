# A direct proof for five-dimensional subspaces over the ternary field

December 12, 2026 · An elementary derivation of a previously announced value

The value 13 for the ternary case $m=5$ is already claimed in [Yi Yu's abstract, aiXiv:2612.01467](https://aixiv.online/abs/2612.01467) ([Zenodo record](https://zenodo.org/records/24765926)). The argument here proves the result directly, including the least ambient dimension needed. It makes no claim of priority. This is a projective restriction of [Erdős problem 616](https://www.erdosproblems.com/616).

Let $V=\mathbb F_3^n$, $n\ge5$. For a subspace $E$ denote its set of one-dimensional subspaces by $\mathbb P(E)$. All dimensions below are vector-space dimensions. Each five-space gives an edge of $r=(3^5-1)/2=121$ projective points. A family is admissible if each nonempty subfamily with union of at most $3r-3=360$ points has a common point. A transversal is a point set meeting every edge.

**Theorem.** The maximum transversal number of an admissible family is one for $n=5,6$ and thirteen for every $n\ge7$.

## The upper bounds

Every pair of edges meets by admissibility. If three edges had no common point, their union would have at most $3r-3$ points by inclusion-exclusion, a contradiction. Hence every triple meets. The points of any pair intersection therefore give a transversal. If some pair intersects in dimension at most three this yields at most thirteen points. Otherwise, inside one edge choose the four points of any two-dimensional subspace. They suffice since $2+4>5$.

For $n=5$ there is only one possible edge. For $n=6$ the edges are hyperplanes. If the total intersection were trivial, the normals would contain a basis of the dual. The corresponding six coordinate hyperplanes have no common projective point and their union has

$$
(3^6-2^6-1)/2=332
$$

points. This violates admissibility.

## A family in dimension seven

Set $n=7$. On the dual $V^*$ choose the alternating bilinear form

$$
\omega(x,y)=\sum_{i=1}^3 (x_{2i-1}y_{2i}-x_{2i}y_{2i-1}).
$$

Its radical $R$ is the seventh coordinate axis. Use all two-spaces $H\le V^*$ on which $\omega$ vanishes identically and which do not contain $R$. The corresponding edges are $\mathbb P(H^\perp)$, where $H^\perp$ denotes the annihilator in $V$ for the usual evaluation pairing. Each such space has dimension five.

### Why small unions have a common point

A subfamily has no common projective point exactly when its dual two-spaces span $V^*$. Take an inclusion-minimal spanning collection $H_1,\ldots,H_k$. It suffices to prove that the corresponding edges already have union larger than 360. We have $4\le k\le6$, since each space adds at most two dimensions, and by minimality each adds at least one after the first.

**Four spaces.** Among the six pairs, at most one can have nontrivial intersection. Indeed, the addition map $\bigoplus_i H_i\to V^*$ has a one-dimensional kernel. Each intersecting pair gives a nonzero relation supported on that pair, and different supports are impossible in this kernel. Thus at most one primal pair intersection has dimension four and the others have dimension three. Subtracting the pair overlaps already gives a union of at least

$$
4\cdot121-40-5\cdot13=379>360.
$$

**Five or six spaces.** For each $i$ choose a primal vector $p_i$ annihilating all $H_j$ with $j\ne i$ but not $H_i$. Minimality ensures existence. Choose $e_i\in H_i$ with $e_i(p_i)=1$. Then $e_i(p_j)=0$ for $j\ne i$, so the $p_i$ are independent. Put

$$
W=\{x\in V^*:x(p_i)=0\ \text{for all }i\}.
$$

We have $\dim W=7-k$ and $H_i=\langle e_i,w_i\rangle$ with $0\ne w_i\in W$. The $e_i$ are independent modulo $W$, and the $w_i$ span $W$ since the $H_i$ span $V^*$.

If $k=6$, all six spaces contain the line $W$. This line cannot equal $R$. For $0\ne w\in W$, isotropy puts every $H_i$ in the proper hyperplane $\ker\omega(w,\cdot)$, contradicting spanning.

If $k=5$, $W$ has dimension two. Let $m_1,\ldots,m_4$ be the multiplicities of its four one-dimensional subspaces among the $\langle w_i\rangle$. Their sum is five and at least two are positive. Regard primal vectors as functionals on $V^*$. A functional belongs to the union of the primal five-spaces if it vanishes on both $w_i$ and $e_i$ for some $i$.

For a functional zero on $W$ this means at least one of the five free coordinates on the $e_i$ vanishes. This contributes $(3^5-2^5-1)/2=105$ projective points. Each of the four possible kernel directions for a nonzero restriction to $W$ has a unique restriction up to scalar. Fixing one representative normalizes the projective point. A direction of multiplicity $m$ contributes

$$
f(m)=3^5-2^m3^{5-m}
$$

choices for the five free coordinates. Thus the union has size $105+\sum_j f(m_j)$. The increments $f(m+1)-f(m)=2^m3^{4-m}$ decrease with $m$, so moving units from a smaller positive part to a larger one can only decrease the sum. Keeping at least two parts positive, the minimum occurs at $(4,1,0,0)$. This gives

$$
105+195+81=381>360.
$$

This proves admissibility.

### Why twelve points cannot meet all edges

Fix a set $S$ of twelve primal projective points. For each dual projective point $[x]$ let $t_x$ count the points of $S$ on $\ker x$. A point imposes one independent linear condition and a pair of distinct points imposes two. Therefore

$$
\sum_{[x]}1=1093,\quad
\sum_{[x]} t_x=12\cdot364,\quad
\sum_{[x]}t_x(t_x-1)=12\cdot11\cdot121.
$$

It follows that

$$
\sum_{[x]}(t_x-4)(t_x-12)
=12\cdot11\cdot121-15\cdot12\cdot364+48\cdot1093
=2916.
$$

Only the points with $t_x\le3$ contribute positively, and their contribution is at most 48 each. At least 61 dual points therefore satisfy $t_x\le3$.

Let $\phi:V^*\to V$ be defined by $y(\phi(x))=\omega(x,y)$. Its kernel is $R$, so every primal projective point in its image has three projective preimages outside $R$. At most $1+3\cdot12=37$ dual points are radical or map into $S$. We can consequently choose $[x]$ with $t_x\le3$, $x\notin R$, and $[\phi(x)]\notin S$.

The space $U=\ker\omega(x,\cdot)$ has dimension six. Each point $[z]\in S$ with $x(z)=0$ excludes the hyperplane $y(z)=0$ inside $U$. This hyperplane is proper since $[z]\ne[\phi(x)]$. At most three such hyperplanes exclude at most $3^5+2(3^5-3^4)$ vectors, since each additional hyperplane intersects the first in dimension at least four. There remain at least

$$
3^6-3^5-2(3^5-3^4)=162
$$

choices for $y$. Avoid also the nine vectors of $\langle x,R\rangle$. Then $H=\langle x,y\rangle$ is an isotropic two-space missing $R$, and no point of $S$ is annihilated by both generators. Its edge misses $S$. This proves the lower bound thirteen.

Embedding the example in any larger vector space preserves its edges and their unions. Points outside the embedded space meet none of the edges. This completes the proof.

## Checks

Run `python3 -B check_ternary.py`. The [verifier](check_ternary.py) reconstructs all 32,760 dual two-spaces by their projective points, checks the alternating map's fibers and enumerates every five-part assignment to the four directions of $W$ in the union count. It also verifies the incidence and avoidance bounds. [Recorded output](ternary-checks.txt). The proof covers all twelve-point sets by the two incidence moments, without enumerating those sets.
