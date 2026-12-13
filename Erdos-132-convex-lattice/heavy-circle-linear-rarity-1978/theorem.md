# A heavy circle forces concentric shells and linearly many rare distances

Let $S$ be a set of $n$ distinct points in the plane, let $L$ be its number of distinct positive distances, and let $\mathcal R$ count those realized on at most $n$ unordered pairs. A shell about $O$ is a circle of positive radius centered at $O$ that contains a point of $S$. We allow the center itself separately.

**Theorem A.** For any fixed $c>0$, if a circle centered at $O$ contains at least $cn$ sites, then for all sufficiently large $n$,
$$
                         \mathcal R\ge cn/4.                           \tag{1}
$$
Moreover, if $L\le Cn$ for a fixed $C\ge1$, the entire set lies on at most $\lfloor 2C/c\rfloor$ shells about $O$, plus possibly $O$ itself. No exceptional sites are omitted.

**Theorem B.** For every fixed $0<\epsilon<1/4$, the existence of a circle with at least $n^{3/4+\epsilon}$ sites implies $\mathcal R=\Omega(n)$. More precisely, for fixed $C\ge1$ and all sufficiently large $n$ (depending on $C,\epsilon$), if also $L\le Cn$ then the entire set lies on $O_C(1)$ shells about that center, plus possibly the center. The proof is in [the sublinear threshold supplement](threshold.md); it does not enter Theorem A.

These are sufficient hypotheses for linear rarity in the sense of [Erdős–Pach #132](https://www.erdosproblems.com/132). They do not assert that arbitrary sets have a heavy circle. For context, [Sheffer, Zahl and de Zeeuw, §4](https://arxiv.org/pdf/1308.5620#page=8) studied heavy circles under the stronger small-distance hypothesis $L=o(n)$. We use their split by equal radii in the supplement. The argument here concerns the linear scale $L=O(n)$, including the possibility of regular polygons. No assertion of historical priority is intended.

## 1. The angular overlap estimate

Use the angle group $\mathbb T=\mathbb R/(2\pi\mathbb Z)$. For radii $r,s>0$ write
$$
              f_{r,s}(x)=r^2+s^2-2rs\cos x ,
$$
the squared distance at angular difference $x$. The following bound is uniform in the radii, even if they approach one another or zero.

For a finite domain $X\subset\mathbb T$ suppose there are finite sets of shifts $P$ and destinations $V$ in $\mathbb T$, of sizes at most $K h$, such that for each $x\in X$,
$$
              |\{\alpha\in P:x-\alpha\in V\}|\ge \delta h .           \tag{2}
$$
Here $h\ge1$ and $K,\delta>0$. Allow another domain $Y$ with its own sets $Q,W$ satisfying the same bounds. If the unordered radius pairs (with repetitions) $\{r,s\}$ and $\{r',s'\}$ are different, then
$$
              |f_{r,s}(X)\cap f_{r',s'}(Y)|=O_{K,\delta}(h^{2/3}).   \tag{3}
$$

To see this, equality of a value from each list means
$$
                   \cos y=\lambda\cos x+\mu,\qquad
     \lambda=\frac{rs}{r's'}>0,\quad
     \mu=\frac{(r')^2+(s')^2-r^2-s^2}{2r's'} .
$$
Here $(\lambda,\mu)\ne(1,0)$, since the product and sum of squares determine the unordered pair of positive radii. For each shared value choose one representing pair $x,y$. By (2) it yields at least $\delta^2h^2$ incidences between points of $V\times W$ and the translated curves
$$
                   \cos(v+\beta)=\lambda\cos(u+\alpha)+\mu,
                            \qquad(\alpha,\beta)\in P\times Q.        \tag{4}
$$
Indeed take $(u,v)=(x-\alpha,y-\beta)$. An incidence with its shift label determines $x,y$, so different values never use the same incidence.

We prove that the incidence count is $O_K(h^{8/3})$.

### Intersections in both directions

Two translates of the same equation, with shift difference $(a,b)\ne(0,0)$, have at most four common angle pairs except for the possible difference $(\pi,\pi)$ when $\mu=0$. Work after translating the first equation to $\cos y=\lambda\cos x+\mu$.

If $\sin b=0$, substitute $\cos(y+b)=\pm\cos y$ in the second equation. The resulting linear trigonometric equation in $x$ has at most two roots unless it is an identity, giving at most four pairs. An identity requires $a=b=0$ or $a=b=\pi,\mu=0$ modulo $2\pi$.

If $\sin b\ne0$, solve both equations for the vector $(\cos y,\sin y)$ as an affine function
$$
                      A(\cos x,\sin x)^{\mathsf T}+d .
$$
Its first row is $(\lambda,0)$ with constant $\mu$. The condition of squared norm one is a trigonometric polynomial equation of degree at most two, so has at most four roots unless it is an identity (multiply the Laurent polynomial by $e^{2\mathrm i x}$). An identity would require $A^{\mathsf T}A$ scalar and $A^{\mathsf T}d=0$, from the second and first harmonics. The first row is nonzero, so $A$ would be invertible, $d=0$, and $A$ orthogonal by the norm condition. This would give $(\lambda,\mu)=(1,0)$, excluded.

Equation (4) is symmetric under exchanging the point coordinates $(u,v)$ with the shift coordinates $(\alpha,\beta)$. Thus exactly the same argument bounds the number of shift labels through two distinct points, apart from the same possible antipodal symmetry. Split the first coordinates of the points into two half-open semicircles; separately split those of the shifts in the same way. Count incidences in each of the four resulting problems. Neither exception can occur inside one such problem.

### The drawing estimate

Here is the crossing argument for completeness. It is the bounded-intersection method also used in [1962 §1](../low-diameter-matching-linear-rarity-1962/theorem.md), applied to the translates rather than to two circles. Choose angle seams avoiding the finite point coordinates and represent the torus by an open square of side $2\pi$ for counting purposes. For each curve (4) cut the axes at its at most two critical arguments of each cosine in the square. There are at most eight incidences on the cut lines per curve, since fixing one coordinate gives at most two choices of the other. In each of the at most nine open rectangles the curve is empty or one monotone graph arc: both cosines are strictly monotone, and the common range is an interval.

Make the data points vertices and join consecutive incident vertices on each open arc. For $b$ shift labels and $I$ incidences there are at least $I-17b$ edges counting repetitions. None passes through any data vertex without ending there. By the dual intersection bound each unordered vertex pair is used at most four times. Retain a simple graph with $e$ edges, so $I\le4e+17b$. Its crossing number is at most $4\binom b2$: edges of a curve have disjoint interiors, and each two different curves meet at most four times. At finitely many multiple intersections or tangencies one can replace the incident pieces locally by chords in general position, crossing at most once per pair present; at data vertices use noncrossing spokes.

For $v_0$ vertices and $e\ge4v_0>0$ the crossing number is at least $e^3/(64v_0^2)$. Indeed in a crossing-minimal drawing adjacent edges need not cross: exchange their initial arcs to the first mutual crossing along one edge and smooth, erasing loops if necessary. Keep vertices independently with probability $4v_0/e$. The induced graph has surviving edges minus surviving crossings at most three times its surviving vertex count, by deleting at most one edge per crossing and using planarity. The claimed inequality follows by expectation, since each crossing uses four endpoints. Thus $I=O(v_0^{2/3}b^{2/3}+v_0+b)$, including sparse and empty cases. Both $v_0,b$ are at most $K^2h^2$. Summing the four bounds proves the asserted incidence estimate and hence (3).

## 2. Applying the estimate to the entire set

Suppose $L\le Cn$ and a circle about $O$ contains at least $cn$ sites. Write $m$ for the largest number on one shell about $O$, $r$ for its radius and $A\subset\mathbb T$ for its angles. For every occupied radius $s$ choose one site there with angle $t_s$. Its squared distances to the largest shell form
$$
                           f_{r,s}(A-t_s).
$$
There are at least $(m-1)/2$ distinct **positive** values since each cosine has at most two preimages and at most one site can give zero. Each such domain admits (2) with shifts $A-t_s$, destinations $A-A$ and $h=n$: indeed $|A-A|\le2L+1$, using the squared chords within the shell. All $m\ge cn$ shifts work for every domain member. Thus for different radii these lists have pairwise intersections $O_{C,c}(n^{2/3})$.

If there were at least $K_0=\lfloor 2C/c\rfloor+1$ occupied radii, use exactly $K_0$ lists. Subtracting all pair overlaps from their total sizes gives
$$
                       L\ge K_0(m-1)/2-O_{C,c}(n^{2/3})>Cn
$$
for large $n$. This proves the entire-set shell bound.

Let the actual number of shells be $k$. For $k\ge2$ let $m'$ be the second largest population (allowing ties). We have $n\le m+(k-1)m'+1$. If $m'\ge m/4$, also use the list from a site on this second shell to its own shell. The unordered radius pair is new, and the same overlap estimate applies with $\delta=c/4$. Hence
$$
 \begin{aligned}
   L&\ge (km+m')/2-O_{C,c}(n^{2/3}),\\
   km+m'-n&\ge(k-1)(m-m')+m'-1\ge m-1.
 \end{aligned}
$$
If $m'<m/4$, the original $k$ lists give $L\ge km/2-O_{C,c}(n^{2/3})$ and $km-n\ge(k-1)(m-m')-1>3m/4-1$. Either way $L-n/2\ge m/4$ eventually. At most $\binom n2/(n+1)<n/2$ lengths can be nonrare.

For $k=1$ there is just a circle and possibly its center. Within the circle each positive distance has at most two neighbors per site, so occurs at most $m$ times. Adding the center affects only one length. There are at least $(m-1)/2$ distinct positive chords, leaving at least $(m-1)/2-1$ rare lengths. Finally, if $L>n$ the trivial bound $\mathcal R>L-n/2$ suffices without any structure. Applying the preceding proof with $C=1$ otherwise proves (1).

Run **python3 -IB verify.py** and compare **replay.txt** for finite diagnostics. They play no role in proving the incidence estimate.
