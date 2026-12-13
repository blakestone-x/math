# Extracting a large common family of rotations at a fixed index scale

This is the motion lemma used in [the inverse theorem](theorem.md). Suppose $P,Q$ are two successive sublists of a strictly concave cap as in §1 there, with all row sites earlier than all column sites. There are at most $n$ sites and at most $Cn$ distinct positive distances among them. Each side of the bipartite graph consists of all forward index pairs from its list with index difference at most $d$ within the list. The edge rule is exactly
$$
                        |x-y|^2=|x'-y'|^2,                          \tag{M1}
$$
where $(x,x')$ is the row vertex and $(y,y')$ the column vertex.

**Motion lemma.** Assume at least $an^2d$ edges for some fixed $0<a\le1$. For all sufficiently large integers $d$ in terms of $a,C$, and then all sufficiently large $n$ in terms of $a,C,d$, either a circle contains $\gg_{a,C,d} n$ sites or there are $O_1,O_2$ in the plane and $E\subset\mathbb R/(2\pi\mathbb Z)$ with
$$
         |E|\asymp_a d,\qquad |E-E-E|\ll_a d                         \tag{M2}
$$
such that every motion $z\mapsto O_2+R_\alpha(z-O_1)$, $\alpha\in E$, works on $\gg_a n$ row vertices. Working on a vertex means sending its first point to its second. The centers need not be equal.

## 1. Complete rectangles at positive density

For any dimension $k$ and density $0<\eta\le1$, a dot-product-zero graph on two nonempty finite lists $U,V$ of vectors in $\mathbb R^k$ of edge density at least $\eta$ contains a complete rectangle with at least a $\tau_k(\eta)>0$ fraction of each list. Repetitions are counted by labels. In dimension zero this is immediate. If at least an $\eta/2$ fraction of $V$ are zero, take those and all $U$. Otherwise delete the zero vectors of $V$, leaving $V_0$ and density at least $\eta/2$. Averaging over $v\in V_0$,
$$
 \frac{1}{|V_0|}\sum_{v\in V_0} e(N(v),V_0)
   =\frac{\sum_{u\in U}\deg_{V_0}(u)^2}{|V_0|}
   \ \ge\ (\eta/2)^2|U||V_0|.
$$
Here $e$ counts graph edges and $N(v)$ is the set of neighbors. Choose $v$ attaining the bound. The subproblem on $N(v),V_0$ has density at least $(\eta/2)^2$, with $|N(v)|\ge(\eta/2)^2|U|$. Project $V_0$ onto $v^\perp$, retaining all labels. Orthogonality to the rows in $N(v)$ is unchanged; induction in dimension $k-1$ proves the assertion.

For (M1) use the six-dimensional row and column vectors
$$
 \big(|x|^2-|x'|^2,\,1,\,-2x,\,2x'\big),\qquad
 \big(1,\,|y|^2-|y'|^2,\,y,\,y'\big).
$$
Crucially the assertion applies to any **induced** subgraph on remaining vertices.

## 2. Rigidity on one complete rectangle

Suppose both sides of such a rectangle have size $\gg_{a,d} n$. Fix one column vertex. Strict monotonicity of distance to each of its two sites along $P$ shows that among the row vertices first and second coordinates determine each other uniquely and in increasing order. In particular the row input sites are distinct and so are the row outputs. Fixing a row gives the analogous fact on the column side. Every three sites in any of these four lists are noncollinear.

Subtract (M1) at a fixed row and two different columns $j,0$ to obtain
$$
 2x'\cdot(y'_j-y'_0)=2x\cdot(y_j-y_0)
 +|y'_j|^2-|y'_0|^2-|y_j|^2+|y_0|^2.
$$
Two such equations from three columns determine $x'=Kx+u$ for an invertible real matrix $K$. Subtracting across rows similarly gives $y'=Ly+v$ with $L$ invertible (here $L$ denotes a matrix). The mixed difference across two rows and two columns gives
$$
     (x_1-x_0)\cdot(y_1-y_0)
     =(K(x_1-x_0))\cdot(L(y_1-y_0)).
$$
Both sets of differences span the plane, so $K^{\mathsf T}L=I$.

If $K$ is not orthogonal, fix a column and use the polynomial
$$
                        |x-y|^2-|Kx+u-y'|^2 .
$$
Its nonzero quadratic part is $I-K^{\mathsf T}K$ in matrix notation. The zero locus contains all row inputs. If it contains a line, the polynomial factors into real linear factors and at most four cap points can lie on it. If it contains a circle, it is that circle: after moving and scaling the circle to the unit circle, setting $x=(\cos t,\sin t)$ and equating harmonics gives a multiple of $|x|^2-1$. This yields the first alternative of the lemma. In every other case, [Pach and de Zeeuw, *Distinct distances on algebraic curves in the plane*, Theorem 1.1](https://arxiv.org/pdf/1308.0177#page=2) gives $\gg m^{4/3}$ distinct distances for $m$ sites on that quadratic curve, with an absolute constant for degree two. Since $m\gg_{a,d}n$ and $d$ is fixed, this contradicts the assumed $Cn$ upper bound for large enough $n$.

If $K$ is orthogonal, then $L=K$. Now (M1) reads $|x-y|^2=|K(x-y)+u-v|^2$. Variation in $x$ spans the plane, forcing $u=v$. The resulting isometry $g$ preserves orientation: any three row inputs in order have their outputs also in order, and the two increasing triples have the same nonzero orientation on the cap. Thus $g$ is a direct Euclidean motion working on every vertex of the rectangle.

## 3. Peeling with uniform surviving richness

Start with the full graph and continue while at least $an^2d/2$ edges remain. Both remaining sides have size at least $an/2$ since the other side has at most $nd$ vertices. Density is at least $a/(2d)$, so §1 gives a complete rectangle of size $\gg_{a,d}n$ on each side with constants valid at every stage. Stop if §2 gives a circle. Otherwise for its motion $g$ delete **all** remaining row and column vertices on which $g$ works. Denote the deleted counts by $r_g,s_g$. These two sets induce a complete rectangle. Any unmatched column $(y,y')$ can have at most two edges into the deleted rows: the row source must satisfy
$$
                          |x-y|=|x-g^{-1}y'|,
$$
a nontrivial perpendicular-bisector condition with at most two solutions on the cap, each determining its row output. The same argument applies to unmatched rows. At most $4nd$ edges are therefore lost outside the deleted rectangle in one step. Only vertices are deleted, so the induced graph hypothesis persists.

No motion repeats, and the number of steps is $O_{a,d}(1)$ since each step removes $\gg_{a,d}n$ row vertices. The total loss outside the counted rectangles is $O_{a,d}(n)$, negligible at the chosen fixed $d$. Hence
$$
   \sum_g r_gs_g\ge an^2d/3,\qquad
   \sum_g r_g\le nd,\qquad \sum_g s_g\le nd.
$$
Set $\delta=a/20$. Discard the motions with $r_g<\delta n$ or $s_g<\delta n$. The lost product sum is at most $2\delta n^2d$, and every count is at most $n$ since the motion is a function on distinct source sites. This leaves a set $G$ of distinct direct motions with
$$
           ad/5\le |G|\le d/\delta,\qquad r_g\ge\delta n\quad(g\in G).      \tag{M3}
$$
This is the step that removes dependence on the possibly very small rectangle fraction. No uniform-in-$d$ complete-rectangle theorem has been assumed.

## 4. Rich quotients and rotation parts

On the single list $P$, let $D_g$ be all source sites sent by $g$ to a site at forward index displacement in $[1,d]$. Then $|D_g|\ge\delta n$. By counting intersections and Cauchy–Schwarz,
$$
           \sum_{g,h\in G}|D_g\cap D_h|\ge\delta^2 n|G|^2.
$$
For at least $\delta^2 |G|^2/2$ ordered pairs the intersection has size at least $\lambda n$, where $\lambda=\delta^2/2$. Each such quotient $g h^{-1}$ sends at least $\lambda n$ sites of $P$ to sites of $P$ with absolute index displacement at most $2d$ (use $h$ of the common sources).

There are $O_\lambda(d)$ direct motions with this property. Indeed list the matched pairs by increasing source index. Their target indices are cyclically increasing: every increasing source triple has the orientation of an increasing cap triple, and its target triple must have that orientation too. Starting at the first target and reading in the induced cyclic order therefore orders all the remaining targets increasingly along the cycle. Among consecutive matched pairs, omit the at most one wrap in target indices. The sum of all remaining source gaps is at most $n$, and so is the sum of all remaining target gaps. For $K=\lceil 8/\lambda\rceil$, at least $\lambda n/2$ consecutive matches have both gaps between $1$ and $K$ when $n$ is large. Each such witness is determined by the first source index, its target index within $2d$, and the two gaps. There are at most $n(4d+1)K^2$ possible witnesses in total. Two distinct sources and their ordered images determine at most one direct motion, proving the claimed count.

We also need that each rotation part occurs in $G$ only $O_\delta(1)$ times. A fixed nonzero translation matches at most one ordered pair on our strictly concave cap. For a horizontal displacement $s>0$, the vertical displacement over $[x,x+s]$ is strictly decreasing among possible distinct starting sites: the piecewise-linear interpolant has decreasing slopes, with a strict drop at each internal site. Comparing $x_1<x_2$, the integrals of slopes over these two intervals therefore differ strictly (the second starting site is an internal corner, and for a positive interval of offsets the first slope is taken before this corner and the second after it). Reverse negative displacements; a vertical displacement cannot occur. Thus for two different motions of the same rotation part, their common sources number at most one, by looking at the fixed nonzero translation between their two images. If $t$ motions share one rotation part, Cauchy–Schwarz on their domains gives
$$
                         t^2\delta^2 n\le tn+t(t-1),
$$
so $t\le2/\delta^2$ once $n\ge2/\delta^2$.

## 5. The bounded-product step

We use [Tao, *Product set estimates for non-commutative groups*, Theorem 5.4(ii) to (iv)](https://arxiv.org/pdf/math/0601431#page=17) with the discrete topology and counting measure on the subgroup generated by $G$ in the direct Euclidean group. This is a countable discrete unimodular group; all sets used as inputs are finite. In this setting the implication says that when a fixed positive fraction of the pairs in $A\times B$ have products in a set of size $O(\sqrt{|A||B|})$, there is a symmetric approximate group $H$ of size $O(\sqrt{|A||B|})$ with a left translate containing a positive fraction of $A$. The approximation parameter and fractions depend only on the input constants. By [Definition 3.8 there](https://arxiv.org/pdf/math/0601431#page=7), $HH\subset XH$ with $|X|=O(1)$, hence $|H^j|\le |X|^{j-1}|H|$.

Apply this with $A=G,\ B=G^{-1}$. The pairs from §4 give a fixed positive fraction, and their products lie in a set of size $O_\lambda(d)=O_a(|G|)$ by (M3). We obtain
$$
          |G\cap xH|\gg_a d,\qquad |H^j|\ll_{a,j}d\quad(j\ge1).          \tag{M4}
$$
Write $\pi$ for the rotation angle homomorphism into $\mathbb R/(2\pi\mathbb Z)$. The rotation multiplicity bound in §4 gives $|\pi(H)|\gg_a d$.

If two elements of $H$ fail to commute, their commutator is a nonidentity translation in $H^4$, since its rotation part is zero. Conjugating by elements of $H$ rotates that nonzero translation vector through every angle in $\pi(H)$, giving at least $|\pi(H)|$ distinct translations in $H^6$. Multiply these on the right by one representative in $H$ per rotation angle. All $|\pi(H)|^2$ products in $H^7$ are distinct, first by their rotation part and then by cancellation. This contradicts (M4) for all sufficiently large $d$ in terms of $a$ alone.

So $H$ commutes elementwise and contains a motion with nonzero rotation angle. This motion fixes exactly one point $O_1$ in the plane; every commuting motion must fix it too. In particular $H$ consists of rotations about $O_1$. The motions of $G\cap xH$ therefore have the indicated form with $O_2=x(O_1)$ and distinct angles $E=\pi(G\cap xH)$. Finally, $E-E-E\subset -\pi(x)+\pi(H^3)$ since $H$ is symmetric, giving (M2). Their row richness is (M3), which proves the lemma.
