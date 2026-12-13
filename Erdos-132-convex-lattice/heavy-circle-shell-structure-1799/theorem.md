# From a heavy circle to finitely many concentric shells

Let $P$ be a set of $n$ distinct points in the Euclidean plane. Write $D$ for the number of distinct **positive** distances and $K$ for the number of these occurring on at most $n$ **unordered** pairs. Equality with the threshold counts as rare. Put $D_0=D+1$ to include zero.

**Theorem.** Fix $C\ge1$ and $0<\delta<1/4$. Suppose $D\le Cn$ and some positive-radius circle about $o$ contains at least $n^{3/4+\delta}$ sites of $P$. For all sufficiently large $n$ depending on $C,\delta$, the sites other than $o$ lie on just $k=O_C(1)$ occupied positive-radius circles about $o$. Writing their populations in decreasing order as $m_1,\ldots,m_k$, and $n'=\sum_i m_i=n-\mathbf1_{o\in P}$, we have
$$
\begin{aligned}
0\le D-K&=O_C(n^{2/3}),\\
K&\ge \frac{k+1}{4}n'
  +\frac14\sum_{i<j}(m_i-m_j)-O_C(n^{2/3}).
\end{aligned}
\tag{1}
$$
More precisely, the distance sets from any two **different unordered shell pairs**, allowing repetition of a shell, intersect in $O_C(n^{2/3})$ values.

In particular, for every fixed $c_*<1/2$, if $K\le c_* n$ then every circle carries fewer than $n^{3/4+\delta}$ sites eventually. Indeed $D\le K+n/2$ by counting pairs at nonrare lengths, so (1) would give a contradiction. This also excludes such a heavy circle when $D=o(n)$. No exponent $3/4$ without the positive addition is asserted.

The leading lower bound $(k+1)n/4$ for fixed $k$ is sharp, including for unrestricted residue classes of $n$; see §5. The theorem does not assert a classification of extremizers.

**Context.** [Sheffer, Zahl and de Zeeuw, Theorem 1.5 and §4](https://arxiv.org/pdf/1308.5620#page=3) exclude circles with $\Omega(n^{5/6})$ sites under $D=o(n)$. Their circle-to-arbitrary-set comparison is a starting point. See also [the earlier rare-distance manuscript, Appendix A](../rare-distance-four-elevenths-manuscript-1703/rare-distances.pdf), including its credits for the angular method. Here we allow a linear distance budget, use a four-dimensional family with a different incidence theorem, and count twice to force a linear-size shell. The full distance-set overlap estimate then uses additive control of angular differences, not just a comparison of individual pins. No priority, external review or formal verification claim is made.

## 1. Unmatched comparisons

Translate $o$ to zero. Write $h=m_1$ for the largest shell size about this center. Fix two target radii $a,b>0$, possibly equal. Use all ordered pins $p,q\in P\setminus\{o\}$, possibly coincident. Write $X,Y$ for unit directions of targets, with $aX,bY\in P$. Consider
$$
|aX-p|=|bY-q|.
\tag{2}
$$
Call a comparison matched if the multisets $\{a,|p|\}$ and $\{b,|q|\}$ coincide. The number of **unmatched** comparisons for these two ordered target radii is
$$
O_\varepsilon\big(h^{4/3}n^{4/3}+h n^{7/4+2\varepsilon}+h^2+n^2\big)
\tag{3}
$$
for each fixed $\varepsilon>0$, uniformly in the radii.

Use angular variables $x,y$ for $X,Y$ and $\psi,\phi$ for the pins. The equation is
$$
\cos(y-\phi)=\lambda\cos(x-\psi)+\beta,\quad
\lambda=\frac{a|p|}{b|q|}>0,\quad
\beta=\frac{b^2+|q|^2-a^2-|p|^2}{2b|q|}.
\tag{4}
$$
The matched case is exactly $(\lambda,\beta)=(1,0)$: for positive radii the products and sums of squares determine the unordered pairs.

Use coordinates $t=\tan(x/2)$, $u=\tan(y/2)$ with axes chosen so that all target directions have finite coordinates. Clearing denominators by multiplying by $(1+t^2)(1+u^2)$ in
$$
2a p\cdot X-2b q\cdot Y=a^2-b^2+|p|^2-|q|^2
\tag{5}
$$
gives polynomials of degree at most four in a fixed projective linear system of dimension four. Indeed the functions $1,\cos x,\sin x,\cos y,\sin y$ are independent, and the half-angle parametrization uses $(1-t^2,2t)/(1+t^2)$ and its analogue in $u$.

**Irreducibility.** Over $\mathbb C$ put $z=e^{\mathrm i(x-\psi)}$, $w=e^{\mathrm i(y-\phi)}$. The Laurent equation is
$$
w+w^{-1}=\lambda(z+z^{-1})+2\beta .
\tag{6}
$$
As a quadratic in $w$ after multiplying by $w$, its discriminant times $z^2$ is
$$
(\lambda z^2+2(\beta-1)z+\lambda)
(\lambda z^2+2(\beta+1)z+\lambda).
$$
These factors have no common root: their difference is $4z$ and neither vanishes at zero. For the product to be a square in $\mathbb C(z)$ each factor must have a double root. That would give $(\beta-1)^2=(\beta+1)^2=\lambda^2$, precisely the matched case. Otherwise the quadratic is irreducible over that field, and being monic with constant term one it gives an irreducible Laurent polynomial up to units.

The changes $z=e^{-\mathrm i\psi}(1+\mathrm it)/(1-\mathrm it)$ and similarly for $w,u$ are invertible fractional-linear maps. Off their zeros and poles the equation remains irreducible: these charts identify the affine parameters there with the two nonzero complex coordinates excluding one further constant each, and (6) is not vertical or horizontal. Clearing denominators introduces no components on $t=\pm\mathrm i$ or $u=\pm\mathrm i$: for instance at $t=\pm\mathrm i$ the numerator in (5) reduces to a nonzero multiple of $(p_1\pm\mathrm i p_2)(1+u^2)$ since $p$ is real and nonzero. The same argument uses $q$ for $u$. Thus the affine polynomial is irreducible even over $\mathbb C$ in every unmatched case.

**Multiplicity.** Proportional coefficient vectors in (5) require the new pins to be $(v p,v q)$ for one real $v\ne0$. With $c_0=a^2-b^2$ and $e_0=|p|^2-|q|^2$, proportionality of constants says
$$
(v-1)(v e_0-c_0)=0 .
$$
The case $c_0=e_0=0$ is matched. Hence at most two ordered pin pairs give any one projective polynomial, including when one of $c_0,e_0$ vanishes separately.

Apply [Sharir and Zahl, Theorem 1.3 and Definition 3.1](https://arxiv.org/pdf/1604.07877v1#page=13) to at most $h^2$ points in the $(t,u)$ plane and at most $n^2$ distinct curves, restoring the factor two. The curves have bounded degree, lie in the fixed linear system, and no two distinct projective polynomials share an irreducible component. Empty real curves cost nothing; curves with only isolated real points can also be charged $O(1)$ each, since isolated real points are singular and a nonzero first partial has no common component with the irreducible polynomial. For a dimension-four family the estimate with $M$ points and $N$ curves is
$$
O_\varepsilon\big((MN)^{2/3}+M^{1/2}N^{7/8+\varepsilon}+M+N\big).
$$
This proves (3). Take $\varepsilon=\delta/4$. Dividing the four terms in (3) by $nh^2$ gives respective factors
$$
(n/h^2)^{1/3},\qquad n^{3/4+2\varepsilon}/h,\qquad 1/n,\qquad n/h^2 .
$$
All tend to zero uniformly for $h\ge n^{3/4+\delta}$.

## 2. Forcing a linear shell

Put $c=C+1$, so $D_0\le cn$. For any target subset of $M$ noncentral sites, its $Mn'$ ordered target–pin pairs (including zero distances) give at least
$$
(Mn')^2/D_0\ge M^2n/(4c)
\tag{7}
$$
ordered pairs of equal lengths, by Cauchy–Schwarz. All pins here remain noncentral.

First take the largest shell alone. By §1 only $o(nh^2)$ comparisons are unmatched. A matched comparison requires equal pin radii. Given both pins and one target, there are at most two choices for the other target, by intersection with a circle about a noncentral pin, also allowing zero distance. Thus
$$
2h\sum_i m_i^2\ge nh^2/(8c)
$$
eventually. Call a shell large if $m_i\ge h/(32c)$. Other shells contribute at most $nh/(32c)$ to the sum of squares. Consequently the large shells together have $M\ge n/(32c)$ sites, and number at most $32cn/h$.

Now take all large shells as targets in (7). The unmatched count is $o_C(n^3)$ by (3) summed over at most $(32cn/h)^2$ ordered pairs of target radii. Matched comparisons with the same target radius twice cost at most $2M\sum_i m_i^2\le 2hn^2$. For distinct ordered target radii $a_i,a_j$, matching forces the pin radii to be $a_j,a_i$ in that order. There are $m_i m_j$ choices of pins, at most $h$ for the first target and at most two for the second. This costs at most another $2hn^2$ in total. By (7) we obtain $h\gg_C n$.

The second comparison is essential: a lower bound on $\sum_i m_i^2$ alone need not force one shell to have linear size.

## 3. Full support intersections

Represent shell $i$ by its angle set $A_i\subset[0,2\pi)$, and put $A=A_1$, so $|A|=h\gg_C n$. Work with real differences, not angles modulo a period. All $|A_i-A_j|\le4D_0$: for each pair of positive radii a distance determines the cosine of the real angle difference in $(-2\pi,2\pi)$, with at most four possibilities, including at the extrema.

We need the uniform estimate
$$
|A_i-A_j-A|\ll_C n.
\tag{8}
$$
First $|A-A-A|\ll_C h$ by the Plünnecke–Ruzsa inequality: apply [Petridis, Theorem 1.2, proof on p. 8](https://arxiv.org/pdf/1101.3507#page=8) with first set $A$, second set $-A$, $|A-A|/|A|=O_C(1)$, and two copies minus one copy of $-A$. For finite nonempty sets of reals use $|X-Z|\le |X-Y||Y-Z|/|Y|$: fix a representation of each element of $X-Z$ and encode it together with $y\in Y$ by $(x-y,y-z)$. With $Y=A$, first take $X=A-A,Z=A_j$, obtaining $|A-A-A_j|\ll_C n$. Next take $X=A_i,Z=A_j+A$. This proves (8) without assuming $k$ bounded.

Write $\Delta_{ij}$ for all distances using shell pair $\{i,j\}$, including zero if $i=j$. Compare two distinct unordered shell pairs. For each common distance choose a realizing difference $u\in A_i-A_j$ and one $v\in A_l-A_s$. The resulting points are distinct. By the cosine rule they lie on
$$
\cos v=\lambda\cos u+\beta,\qquad |u|,|v|<2\pi ,
$$
with the formula of (4) now for those two radius pairs. Distinct unordered pairs ensure $\lambda>0$, $(\lambda,\beta)\ne(1,0)$.

This locus consists of $O(1)$ exceptional points and $O(1)$ graphs with strictly monotone derivative, uniformly in the coefficients. Indeed split at $\sin v=0$, where there are only boundedly many solutions; on inverse-cosine branches
$$
v''=\lambda\,
\frac{-\lambda\beta\cos^2 u+(1-\lambda^2-\beta^2)\cos u-\lambda\beta}
{\sin^3 v}.
$$
The numerator is not identically zero. Its zeros subdivide the branches into the asserted graphs.

For each such graph containing $T$ chosen points, translate both graph and points by every vector of $(-A)\times(-A)$. The $h^2$ translates are distinct, and the translated points lie in
$$
(A_i-A_j-A)\times(A_l-A_s-A),
$$
a set of $O_C(n^2)$ points by (8). Any two translates intersect at most once, and any two distinct points lie on at most one translate. For both facts use that the difference of two distinct horizontal shifts of the function is strictly monotone on their common interval by the derivative condition. Equal horizontal shifts give parallel vertical translates; points with equal first coordinate cannot both lie on a graph.

For completeness, $N$ such translates and $M$ points give $O((MN)^{2/3}+M+N)$ incidences. Join consecutive incident points along each graph to obtain a simple drawing with at least $I-N$ edges and at most $N^2$ intersecting pairs of edge interiors. Intersecting interiors have disjoint endpoints, and no edge contains another vertex in its interior. Sample vertices independently with probability $p$ and take the induced drawing. Deleting one edge per crossing pair and applying the planar edge bound gives $p^2 E\le 3pM+p^4N^2$ in expectation, with $E$ the original edge count. Take $p=6M/E$ if $E>6M$, otherwise use that bound directly. This argument also allows several crossings at a single nonvertex point.

Therefore $Th^2\ll_C n^{8/3}$ and $T\ll_C n^{2/3}$. Adding the exceptional points and the bounded number of graphs gives
$$
|\Delta_{ij}\cap\Delta_{ls}|\ll_C n^{2/3}
\quad\text{if }\{i,j\}\ne\{l,s\}\text{ as multisets}.
\tag{9}
$$

## 4. Distances and rare distances

The $k$ lists $\Delta_{1j}$ each have at least $h/2$ entries: fix one pin on shell $j$, and at most two targets on shell 1 have any given distance from it. The assertion includes $j=1$ using zero. Since $h\gg_C n$, arbitrarily many lists would contradict $D_0\le cn$: choose a sufficiently large **fixed** number depending on $C$, sum their sizes and subtract pairwise overlaps (9), which together are $o_C(n)$ for that fixed number. Hence $k=O_C(1)$.

A positive length occurring for just one unordered pair of positive shells has at most $n$ unordered realizations there. For distinct shells it has at most $2\min(m_i,m_j)\le m_i+m_j\le n$ by pinning on the smaller one. For a single shell the graph at a positive chord length has degree at most two, hence at most $m_i$ edges. These bounds include antipodes and any periodic angular coincidences. The center, when present, introduces at most $k$ lengths at which the count may change. Thus every nonrare length either is one of these or belongs to a pairwise intersection in (9). This proves the first bound of (1).

In particular for $k=1$ at most the shell radius can be nonrare; for $k=2$ the three shell-pair lists are distinct as labels even when radii have special arithmetic relations. For every $i\le j$, pinning on shell $j$ gives $|\Delta_{ij}|\ge m_i/2$. Summing over shell pairs, subtracting the bounded number of pairwise overlaps and removing zero yields a lower bound for $D$, hence by the first part of (1)
$$
K\ge\frac12\sum_{i=1}^k(k-i+1)m_i-O_C(n^{2/3}).
$$
Expanding the coefficients gives (1). In particular the two-shell main term is $3n'/4+(m_1-m_2)/4$.

## 5. Sharpness of the leading coefficient

Fix $k$. For any sufficiently large $n$, with or without a prescribed site at the center, take $b=\lceil n'/k\rceil$. On each of $k$ distinct concentric circles take the aligned vertices of a regular $b$-gon and remove $kb-n'<k$ vertices in total, leaving each circle nonempty. Every shell-pair distance is determined by the cosine of an integral step of $2\pi/b$. There are at most $\lfloor b/2\rfloor+1$ possibilities per unordered shell pair and at most $k$ extra center lengths. Hence
$$
K\le D\le \binom{k+1}{2}(\lfloor b/2\rfloor+1)+k
=\frac{k+1}4 n+O_k(1).
$$
Conversely any sequence with fixed $k$ and $K=O_k(n)$ has $D=O_k(n)$ and $h\ge(n-1)/k$, so (1) supplies the matching leading lower bound. No claim about an exact finite minimum follows from this comparison.

**Replay.** Run `python3 -B verify.py` with assertions enabled for exact finite checks of the polynomial and radius degeneracies, counting conventions, and parameter inequalities. These diagnostics are not a substitute for the proof.
