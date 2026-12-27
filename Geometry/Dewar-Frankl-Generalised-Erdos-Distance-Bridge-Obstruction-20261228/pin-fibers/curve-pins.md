# Low-degree curves, exterior pins and two rotations

27 December 2026 · Supplement to the [product and sparse grid notes](README.md) · Proposed proofs for review

Write $D_x(P)$ for the number of distinct positive distances from $x$ to $P$, $n=|P|$, and $L=\log(2n)$. Let $\mathcal C$ be the zero set in the plane of a nonzero polynomial of total degree $D\ge1$. The polynomial may vary with $n$ and may be reducible. A union of $D$ arbitrary lines is an example. There are two results at different scales.

* In an arithmetic box of near-linear size as specified in §2, if $P\subset\mathcal C$ and $D\le\sqrt n\exp(-C L/\log L)$ for a sufficiently large fixed $C$, **every pin in the plane except at most $2D^2$** sees at least $n/8$ distances for large $n$. The graph count is $\gg n^{v-1}$ even on arbitrary fixed-density drawing families. This includes a class of boxes with growing field degree. The proof uses no sieve or assumed ordinary-distance or graph theorem.
* In a possibly sparse rank-two rectangle as specified in §5, the sharp pinned scale with a growing gain follows under a different degree limit $\sqrt n\exp(-C_\gamma T^{1-\kappa_\gamma})$, where $T$ is the log of the inverse density. This uses the [sparse iteration](sparse-iteration.md). There is **no energy assumption** in this application. A pair of rotations controls the case where a whole line could be mapped onto another.

The following estimates show why the degree scale $\sqrt n$ arises. In the first result it suffices to take $D\le n^{1/2-\epsilon}$ for any fixed $\epsilon>0$. At $D=\sqrt n$ the whole square grid is an example with only $O(n/\sqrt{\log n})$ lengths.

## 1. Two geometric estimates

Factor the polynomial over $\mathbb C$ in two variables and discard repeated factors. Work with the resulting irreducible components $C_i$ in the complex affine plane, of degrees $d_i$ summing to at most $D$. We view real translations and rotations as affine maps of $\mathbb R^2$ extended to $\mathbb C^2$. In particular the use of complex numbers for real plane rotations below is just the usual two-dimensional real matrix representation. We use the elementary Bézout bound $d_i d_j$ on intersections of distinct irreducible curves.

Assign each point on the curve to one component containing it, preferring a real line when possible. A nonlinear irreducible curve is not invariant under any nonzero real translation. Otherwise iterating the translation at a point gives infinitely many zeros on one line, forcing a line factor. A complex line with no underlying real line has at most one real point and cannot be invariant under nonzero real translation, since a real direction and a real point would give a real line. Ignore components without real points.

**Translations.** For $P\subset\mathcal C$ let $q$ be the number of points assigned to components other than real lines. Then
$$
                        q(n-D)\le |P-P|D^2.                        \tag{1}
$$
For each such component $C_i$, there are at most $D$ real shifts $t$ taking it onto any component, by the absence of translation symmetry. Thus among pairs $x,y=x+t\in P$ with $x$ assigned to these components, at most $qD$ pairs arise from such shifts. For each fixed $t$ all remaining pairs number at most $\sum_i d_i D\le D^2$ by intersecting the translated components with the curve. Sum over $P-P$. This proves (1).

**Two rotations.** For any finite $X$ in the plane and $Y\subset\mathcal C$ finite, take distinct complex units $u,v$ with $u,v\ne1$ (here units means $|u|=|v|=1$). Then
$$
 \#\{(x,y)\in X\times Y:x+u(y-x),\ x+v(y-x)\in\mathcal C\}
                      \le (|X|+|Y|)D^2.                            \tag{2}
$$
Fix $x$ and the component assigned to $y$. If the rotation with multiplier $u$ about $x$ does not map that component onto a component, Bézout allows at most $d_i D$ points on it. Otherwise, if the second rotation fails to map the component onto one, use that rotation instead. Counting once per center and source component costs at most $|X|D^2$.

When both images are components, fix the ordered triple consisting of the original component and the two images. At most one center $x$ works. Indeed two centers differing by $h\ne0$ would give translation symmetries by $(1-u)h$ and $(1-v)h$ of the two image components. Thus they are real lines. Pull the directions back to the original line. Both $(1/u-1)h$ and $(1/v-1)h$ would be parallel to it, impossible since their ratio is nonreal. To see this last fact, the reciprocals of the coefficients are $u/(1-u)$ and $v/(1-v)$, both of real part $-1/2$ and distinct. For each $y$ there are at most $D^2$ ordered choices of the images, proving (2). A single rotation would leave a whole line of possible centers in the last argument.


## 2. A direct box theorem

Assume up to similarity that $P$ lies in a number field $K\subset\mathbb C$ of degree $d$, with the following data as in the volume normalization of [Price v1, Definition 1.2](https://hexagonmath.org/2612.03581v1). The proof here needs only the displayed assumptions. A nonzero fractional ideal $\mathfrak a$, numbers $R_\sigma>0$ for all embeddings, $T\ge1$, and positive rational integers $m_x$ satisfy
$$
     m_x\le e^T,\quad m_x x\in\mathfrak a,\quad
     |\sigma x|\le R_\sigma,\quad
     \prod_\sigma R_\sigma\le n e^T N\mathfrak a.
$$
Write $N$ for absolute ideal norm. Suppose for fixed $C_0,C_1>0$ that
$$
           d\le C_0(\log L)^{C_1},\qquad dT\le C_0 L/\log L.         \tag{3}
$$
No discriminant bound is needed. If $P\subset\mathcal C$ with $D\le\sqrt n\exp(-C L/\log L)$ for sufficiently large $C=C(C_0,C_1)$, the first conclusion in the introduction holds.

First,
$$
                        |P-P|\le n\exp(O_{C_0,C_1}(L/\log L)).
$$
Indeed fix the two denominators $m,m'$. Differences are in $(mm')^{-1}\mathfrak a$. Distinct differences have separation at least $(n e^T)^{-1/d}/(mm')$ in the norm $\max_\sigma |\sigma z|/R_\sigma$, by taking the product over embeddings of their nonzero difference. The elements of $K$ are viewed in the usual real embedding space of dimension $d$, allowing complex coordinates with their conjugate partners. All the differences have norm at most 2. Packing disjoint balls of half the separation costs at most $5^d n e^T(mm')^d$. Sum over the at most $e^{2T}$ choices. By (1), $q=o(n)$ when $C$ is sufficiently large. Discard these points. Assign any points on real lines as above, and discard also singleton groups, costing at most $D$ more points. We have $n'=n-o(n)$ retained points on at most $D$ distinct lines.

### A uniform comparison for two lines

On each retained line choose distinct points $a,b$ of its own group. Use the real parameter $t=(y-a)/(b-a)\in K$ for the points $y$ there. We claim that for a pin anywhere in the plane, two groups on lines at unequal perpendicular distances from the pin give at most
$$
                          \exp(O_{C_0,C_1}(L/\log L))              \tag{4}
$$
ordered target pairs at equal radii. The pin need not be algebraic.

For a nonzero $t$ both the log of the norm of its denominator ideal and $\sum_\sigma\log^+|\sigma t|$ are $O(L)$. Here $\log^+ x=\max(0,\log x)$. Indeed the integral ideal
$$
                  I=(m_a m_b(b-a))\mathfrak a^{-1}
$$
has log norm at most $L+O(dT+d)$, and $(t)I(m_y)$ is integral. Moreover
$$
           \prod_\sigma\max(1,|\sigma t|)
            \le \frac{\prod_\sigma 2R_\sigma}{|N_{K/\mathbb Q}(b-a)|}
            \le 2^d n e^T(m_a m_b)^d.
$$
Zero has denominator ideal one and contributes zero log height. The two bounds remain $O(L)$ under boundedly many additions, multiplications and divisions by nonzero elements by the ideal and archimedean inequalities and the product formula. They also persist in a quadratic extension, with at most constant changes, and for square roots there by squaring.

Let $t,s$ be the two line parameters. Equality of radii has the form
$$
                        A(t-t_0)^2-B(s-s_0)^2=J
$$
with $A,B>0$, $J\ne0$. For fewer than five solutions there is nothing to prove. Otherwise the rows $(t^2,s^2,t,s,1)$ at any five distinct solutions have rank four, since the projective conic is nonsingular and any independent quadratic could meet it at most four times. Signed minors of four independent rows give the equation over $K$, up to a common scalar. These minors are real since the parameters are real. Divide by the leading coefficient and complete squares. The resulting equation
$$
                   (t-t_0)^2-\lambda(s-s_0)^2=\rho
$$
has $\lambda>0,\rho\ne0$, and $t_0,s_0,\lambda,\rho$ all satisfy the preceding bounds. Work over $K'=K(\sqrt\lambda)$, of degree at most $2d$. The two factors
$$
                    f_\pm=(t-t_0)\pm\sqrt\lambda(s-s_0)
$$
are nonzero with product $\rho$.

Fix the two target denominators, costing at most $e^{2T}$ choices. In $K'$ the factors now have a **common clearing ideal** $\mathfrak b$ of log norm $O(L)$, uniform over all pairs with these denominators. Multiply the extensions of the two ideals $I(m_y)$ from the respective lines and the denominator ideals of $t_0,s_0,\sqrt\lambda$. This makes both $(f_\pm)\mathfrak b$ integral. Their product is the fixed integral ideal $(\rho)\mathfrak b^2$ of log norm $O(L)$.

For any such ideal the number of divisors is at most $\exp(O(L/\log L))$. Prime ideals of norm at most $\sqrt L$ number at most $2d\sqrt L$, each exponent costing $O(\log L)$ in log count. All larger primes have total exponent $O(L/\log L)$. Use (3). For each fixed first factor ideal, each $\log|\sigma f_+|$ lies in $[-O(L),O(L)]$ by the height bounds also applied to the inverse. Split into unit cubes, at most $\exp(O(d\log L))$ choices. Within a cube the ratios to one fixed generator are units with every absolute value at most $e$. Distinct such units are separated by at least one in the maximum embedding norm since their difference is a nonzero algebraic integer. Packing costs at most $(1+2e)^{2d}$. This argument controls the constants even when the degree grows. The first factor fixes the second, hence both parameters. Including $e^{2T}$ proves (4).

## 3. Counting pins and drawings

Use the equal-perpendicular-distance argument in [Exterior pins, §§2–3](../branching-and-pins/few-progressions.md). For each pair of supporting lines give each of their one or two bisectors the smaller group size as weight. Add weights on coincident bisectors. The total weight is at most $Dn'$ and no bisector has weight above $n'/2$, by uniqueness of reflection partners. At a point where the incident weight is at least $n'$, the sum of products over ordered pairs of different incident bisectors is at least $(n')^2/2$. Since two distinct lines meet at most once there are at most $2D^2$ such points in the entire plane. Let their set be $E$.

For any other pin, same-line equal-radius pairs among the retained targets cost at most $2n'$, and pairs at equal perpendicular distances on different lines cost at most $4n'$ by circle-line intersection. The remaining cost is $D^2\exp(O(L/\log L))=o(n)$ by (4), choosing the degree constant sufficiently large. Thus the squared radial multiplicities **on the retained targets** sum to at most $7n'$. Cauchy–Schwarz gives at least $n'/7-1\ge n/8$ positive distances to $P$ for large $n$.

Take a fixed connected simple graph on $v$ vertices and a family of at least $\eta n^v$ injective labeled drawings into $P$. Disallow all deleted targets and $E$ at all vertices at cost $o(n^v)$. Orient a spanning tree away from a root. For each allowed parent disallow children in any radius of retained multiplicity above $M_0$. This excludes at most $7n/M_0$ children per parent by the square bound. Taking $M_0$ sufficiently large in terms of $\eta,v$ leaves at least $\eta n^v/2$ drawings. Each labeled length record occurs at most $n M_0^{v-1}$ times. This proves $\gg_{\eta,v} n^{v-1}$ records. The same argument works for a prescribed root at any $x\notin E$ and a family of size at least $\eta n^{v-1}$ with the other vertices in $P$, keeping the prescribed position and dropping the leading $n$ from the multiplicity.

## 4. A separate additive version

The same line comparison (4) holds if the points on **each line separately** are in a real generalized arithmetic progression of fixed rank and polynomial coefficient size along the line. More explicitly their coordinates along the line are of the form $a_0+\sum_{\nu\le r} j_\nu a_\nu$ with real $a_\nu$ and $|j_\nu|\le n^{C_2}$ integral. Constants in (4) can depend on $r,C_2$. Indeed the conic count of [the progression proof, §1](progression-fibres.md) applies using the combined generator list for the two lines, with offsets in the conic. Injectivity is unnecessary there if one takes a single label per target and preserves distinctness on that finite list in the sampling. The quantitative bound follows by the same small and large prime divisor split used above. Thus (4) extends the earlier one-progression-per-line result. If all the points are on these lines there is no need to assume small differences.

In particular the curve and graph conclusions of §§2–3 hold with the box hypothesis replaced by $|P+P|\le K_0 n$ for fixed $K_0$. Indeed $|P-P|\le K_0^2 n$ by the difference triangle inequality. Apply (1), then [Green–Ruzsa, Theorem 1.1](https://arxiv.org/pdf/math/0505198#page=2) in the torsion-free plane, as in the [bounded doubling proof](../pinned-604-additive-sets/bounded-doubling.md), to cover $P$ by a bounded-rank progression of size $O_{K_0}(n)$. Orthogonal projection onto each supporting line gives exactly the preceding real label representation for its group. This application allows transcendental coordinates.

## 5. Sparse rectangles and a near-square-root degree threshold

Use the setting of [Sparse rectangles](sparse-pins.md), with ambient cardinality $N$, $K=N/n\to\infty$, $T=\log K$ and $L=\log(2n)$. Fix $0<\gamma<1/2$. For some $\kappa,c>0$ and sufficiently large $C$, depending only on $\gamma$, we obtain
$$
 \begin{gathered}
       T\le c\sqrt{\log N},\qquad
       P\subset\mathcal C,\qquad D\le\sqrt n\exp(-C T^{1-\kappa})\\
       {}\Longrightarrow\quad
       \sum_{x\in P} D_x(P)\gg_\gamma
                    n^2 T^{1/2-\gamma}/\sqrt L .                    \tag{5}
 \end{gathered}
$$
There is no assumption on the angle, additive energy or discriminant. To prove this, assume the small-count premise (2) of [the iteration note](sparse-iteration.md) and apply its strengthened conclusion for [the two-rotation alternative, §1](sparse-structure.md) with $\beta=\gamma/2$ and $\epsilon=1/10$. For $X=Y=P$ it gives a pair of distinct nonreal rotations on at least $n^2\exp(-C' T^{1-\kappa})$ input pairs, for $C'$ depending only on $\gamma$. The upper bound (2) here gives at most $2nD^2$. This is impossible for $2C>C'$ and $K$ sufficiently large. This argument uses the simultaneous frequency of two rotations.

For any fixed positive density, restricting to a subset increases $T$ by at most a constant. Taking slack in $c,C$ (for example halving $c$ and doubling $C$) gives the estimate for every such subset for sufficiently large $n,K$. It also suffices to have a fixed positive fraction of $P$ on a curve satisfying the bound to get the aggregate estimate with a density-dependent constant, by using just this fraction. When all of $P$ is on the curve the hereditary estimate gives the corresponding pinned lower bound for all but any prescribed fixed fraction of the pins. It gives the tree result by recursion and, with the additional bridgeless input of [the assembly argument](../pinned-604-additive-sets/extensions.md), at least a constant times
$$
                n^{v-1}\left(T^{1/2-\gamma}/\sqrt L\right)^k
$$
labeled records for a fixed connected graph on $v$ vertices with $k$ bridges. The conclusion here counts records on the full set.

In particular, a putative sequence violating the strong pinned estimate inside these sparse rectangles, with $T=o(\sqrt{\log N})$, must escape every such low-degree cover on each fixed positive fraction. Together with the energy conclusion in the iteration note this gives simultaneous geometric and additive conditions. Sets satisfying both conditions remain a gap. The estimate says nothing about arbitrary sets without a suitable ambient rectangle.

[Exact examples](check_curve_pins.py) · [Diagnostic output](curve-pins-results.txt)

