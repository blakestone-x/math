# The critical-window distribution of random iterated sumsets

18 December 2026. Independent cold audits verified the embedded lattice input and the exact composition-grid transfer. This concerns a uniform \(k\)-subset of an interval at the collision scale, not the ranking of the most frequent cardinalities or the full set of attainable sizes.

Fix \(k\ge3\), put \(d=k-1\), \(m=k-2\), and let \(A\) be uniformly sampled from the \(k\)-subsets of \([q]\). Suppose \(h/q^{1/m}\to\tau\in(0,\infty)\). Write \(T_h=\binom{h+d}{d}\), and let \(C_j(A,h)\) count the sums with exactly \(j\) representations by weak compositions of \(h\) on \(A\). Draw independent \(X,G\) with laws
\[
 \mathbb P(X\in dx)=k!(1-x_d)\mathbf1_{0<x_1<\cdots<x_d<1}\,dx,
 \qquad \mathbb P(G=g)=\frac1{\zeta(d)g^d}.
\]
Given \(X\), take the Haar probability law of covolume-one lattices \(M\) in \(X^\perp\), in an orthonormal frame, independently of \(G\) and the radial coordinate of \(X\). In dimension one this is the lattice of spacing one. Use
\[
 \mathcal L=\frac{(\|X\|/G)^{1/m}}{\tau}\,M,\qquad
 \Delta=\{y\in\mathbb R^d:y_i\ge0,\ \sum_i y_i\le1\},\qquad
 r_{\mathcal L}(y)=\#((y+\mathcal L)\cap\Delta).
\]

**Theorem.** Jointly, as \(q\to\infty\),
\[
 \left(\frac{C_j(A,h)}{T_h}\right)_{j\ge1}
 \ \Longrightarrow\
 \left(\frac{d!}{j}\operatorname{vol}_d\{y\in\Delta:r_{\mathcal L}(y)=j\}\right)_{j\ge1}
 \quad\text{in }\ell^1.
\]
The same assertion holds with both arrays multiplied entrywise by \(j\), giving the probability law seen from a uniform composition rather than a uniform sum. In particular,
\[
 \frac{|hA|}{T_h}\ \Longrightarrow\
 d!\int_\Delta\frac{dy}{r_{\mathcal L}(y)}.
\]
The exact probability of no collisions converges to \(\mathbb P(\mathcal L\cap(\Delta-\Delta)=\{0\})\). The [companion theorem](active-point-process-and-sharp-beta-regime.md) determines the full critical point process of the primitive active directions and the sharp joint range of the dilute beta law asked about in [Shin, Remark 11.13](https://arxiv.org/html/2609.01690v1).

## 1. Distribution of the embedded integer relation lattice

Write the positive increasing gap vector \(z=(a_2-a_1,\ldots,a_k-a_1)=gp\), with \(p\) primitive and \(g>0\). Each gap vector occurs for exactly \(q-z_d\) translations. The saturated orthogonal lattice \(\Lambda_p=p^\perp\cap\mathbb Z^d\) has covolume \(\|p\|\): append to a basis of its kernel an integer Bézout vector \(u\) with \(p\cdot u=1\). The resulting integral basis has determinant of magnitude one and perpendicular height \(1/\|p\|\).

We use the rank-\((d-1)\) case of [Horesh–Karasik, Theorem 3.2(3) and Lemma 2.5(2)](https://arxiv.org/pdf/2012.04508) for these oriented primitive hyperplane lattices. Give each lattice the orientation corresponding to its signed normal \(p/\|p\|\). The theorem for full homothety classes, not just rotationally identified shapes, gives spherical direction together with the Haar fiber of full covolume-one lattices. Radial interval differences from the covolume cutoffs supply the factor \(r^{d-1}dr\); the constant for signed primitive vectors is the Euclidean volume factor divided by \(\zeta(d)\). Equivalently the invariant fiber volume \(\prod_{i=2}^{d-1}\zeta(i)\) cancels all but \(\zeta(d)\) in their ambient constant. These facts also follow from their [primitive-vector theorem B(3)](https://arxiv.org/pdf/1903.01560). For \(d=2\) the rank-one fiber is deterministic and elementary primitive-vector Riemann sums suffice.

At each fixed \(g\), apply this convergence to \(p/(q/g)=z/q\) in the increasing cone, weighted by \(1-z_d/q\). Convergence on radial, direction and fiber rectangles with null boundaries gives this bounded weight by approximation; an origin cutoff can first be discarded using the elementary ball count. The \(g\)-th contribution divided by \(\binom qk\) tends to
\[
 \frac{k!}{\zeta(d)g^d}(1-x_d)\,dx
\]
times the Haar fiber probability. There is no escape in \(g\), since the probability of \(g>B\) is \(O_k(\sum_{g>B}g^{-d})\) by the count of multiples and their at most \(q\) translations. Hence \(X=z/q\), the gcd and the normalized embedded lattice have the joint limit stated above. Dividing the original lattice by \(h\) multiplies the normalized fiber by \(\|p\|^{1/m}/h\), which tends to \((\|X\|/G)^{1/m}/\tau\). Keeping the embedded rotations is important: the simplex is fixed in ambient coordinates.

## 2. Exact grid fibers and convergence of all representation counts

Delete the first weak-composition coordinate, which is determined by the others. Scaled compositions are exactly \(\Delta\cap h^{-1}\mathbb Z^d\). The fiber through grid point \(y\) is precisely the set \((y+h^{-1}\Lambda_p)\cap\Delta\), since the differences are integral before scaling and orthogonal to \(z\). Thus the number of fibers of size \(j\) is the sum of \(1_{\{r(y)=j\}}/j\) over grid points; summing \(1/r(y)\) gives the number of all fibers.

For any compact set of full lattices in this space of embedded hyperplanes and scales, their shortest vector lengths are bounded below. Only uniformly finitely many lattice vectors can meet the compact set \(\Delta-\Delta\). In a local frame, lattice bases can be chosen continuously, and coordinates of all vectors in a slightly larger fixed ball are uniformly bounded. Off finitely many translated simplex facets, the membership of each such translated point is stable under lattice convergence, giving continuity of all the relevant integrals by bounded convergence. For the grid, each possible translate adds only \(d+1\) affine hyperplanes of discontinuity, bounding the number of grid cells intersecting any discontinuity by \(O(h^{d-1})\) uniformly on that compact set. One way to see uniformity is to fix all grid coordinates except a largest-normal coordinate, leaving a bounded number of choices meeting the hyperplane. The normalization \(T_h\sim h^d/d!\) then gives \(O(1/h)\) normalized Riemann error. On the same compact sets only a uniformly bounded collection of \(j\)'s can occur, so the grid error and continuity also hold in \(\ell^1\) for the probability array multiplied by \(j\). Tightness of the lattice laws yields both claims. For the distinct-fiber array a universal tail bound is also available: all fibers larger than \(J\) use at least \(J+1\) compositions each, hence their normalized count sums to at most \(1/(J+1)\).

There is an exact finite expression for the limiting histogram as a function of the lattice. Put \(\mathcal V=(\mathcal L\cap(\Delta-\Delta))\setminus\{0\}\), and for \(S\subseteq\mathcal V\) write
\[
 H(S)=\sum_i\max_{v\in S\cup\{0\}}(-v_i)
          +\max_{v\in S\cup\{0\}}\sum_i v_i .
\]
Then
\[
 \sum_{j\ge1}d!\operatorname{vol}\{r_{\mathcal L}=j\}z^{j-1}
   =\sum_{S\subseteq\mathcal V}(z-1)^{|S|}\big(1-H(S)\big)_+^d .
\]
Indeed, expand the product of \(1+(z-1)\mathbf1_{\Delta-v}(y)\) over \(v\ne0\). The intersection with \(\Delta\) is a translated simplex of linear scale \(1-H(S)\) when nonempty. For the exact grid version with \(\mathcal L=h^{-1}\Lambda_p\), use \(\binom{h-hH(S)+d}{d}/T_h\) in its place when \(hH(S)\le h\), and zero otherwise. The thresholds and translation are integral at grid scale.

## 3. Exact collision probabilities and the three-point law

Define \(\rho(v)=\max(\sum_i v_i^+,\sum_i v_i^-)\), with \(v_i^-=\max(-v_i,0)\). Then \(\Delta-\Delta=\{\rho\le1\}\). A nonzero integral displacement of gauge at most \(h\) yields a collision by taking its positive and negative parts and padding the first composition coordinate; the converse is immediate. The indicator of no collision is continuous at lattices with no nonzero point of gauge exactly one, because short lattice vectors vary in local bases. Its discontinuity has probability zero: condition on \(G\), the direction of \(X\), and the Haar lattice in that plane. The remaining radial variable has a continuous density and a given nonzero vector lies on the boundary at at most one scale. This proves the no-collision probability without inferring atom convergence from the size ratio.

For \(k=3\), write gap pair \((a,b)\), \(0<a<b\), and \(B=b/\gcd(a,b)\). The sole primitive relation direction has degree \(B\). In each fiber the points along this direction are a contiguous arithmetic progression. The number of pairs of points \(j\) steps apart in the positive orientation is \(E_j=\binom{h-jB+2}{2}\) for \(h\ge jB\), and zero otherwise, by removing the displacement and padding. A fiber of size \(u\) contributes \((u-j)_+\). Therefore
\[
 |hA|=\binom{h+2}{2}-E_1,\qquad
 C_j=E_{j-1}-2E_j+E_{j+1}.
\]
This finite rank-one mechanism is also in [Shin, Theorem 11.9](https://arxiv.org/html/2609.01690v1); the joint critical limiting laws below use the gcd mixture. If \(R=X_2\), its density is \(6r(1-r)\) on \((0,1)\) and the limiting deficit fraction is \((1-R/(G\tau))_+^2\). The limiting histogram is the corresponding sequence of second differences of \((1-jR/(G\tau))_+^2\). For \(z\in[0,1)\), put \(s=\tau(1-\sqrt z)\), \(n=\lfloor1/s\rfloor\), and \(H_n^{(2)}=\sum_{i=1}^n i^{-2}\) (zero if \(n=0\)). The deficit survival function is
\[
 1-\frac{H_n^{(2)}-3ns^2+n(n+1)s^3}{\zeta(2)}.
\]
Indeed the conditional span threshold is \(\min(1,gs)\), with span CDF \(3r^2-2r^3\), and summing separately for \(g\le n\) gives the formula. At \(h/q\to1/2\) the collision probability is \(1-3/\pi^2\).

Run `node check.cjs` for 9,072 exact full-histogram replays and three weighted finite collision counts along \(h=q/2\). This finite check tests the exact three-point identities, not the equidistribution input. Literature context includes [Shin §11](https://arxiv.org/html/2609.01690v1) for fixed-order section and rank-one limits, and [Marklof](https://arxiv.org/abs/0902.3557) for an earlier use of random lattices in a different Frobenius statistic. Targeted literature check dated December 18, 2026. No claim of external peer review or priority.
