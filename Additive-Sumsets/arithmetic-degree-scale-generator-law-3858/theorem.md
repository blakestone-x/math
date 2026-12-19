# Prime factorization in rare, high-generator projective monomial curves

December 19, 2026 UTC. Independently cold-audited. Choose \(0<p<q<b\) uniformly with \(\gcd(p,q,b)=1\), and write \(G_b\) for the minimal number of equations of the corresponding four-mark projective monomial curve. The universal fixed-count law does not extend to thresholds proportional to \(b\). Set \(P_b=\prod_{\ell\mid b,\ \ell\ {\rm prime}}(1-\ell^{-2})\) and \(A_b=\prod_{\ell\mid b,\ \ell\ {\rm prime}}\ell/(\ell+1)\). For \(1/4<t<1\),
\[
 b\,\Pr(G_b>tb)=
 A_b\left[(1-t)+\tfrac43(1-2t)_++(1-3t)_+\right]+O_t(b^{-1/2}).
\]
For example at \(t=3/5\), the limits are \(2/5\) along prime degrees and \(4/15\) along powers of two. Below we give the full arithmetic tail away from flat-level thresholds, a uniform shifted-threshold bracket, and an arithmetic leading term for every moment of order \(r>1\). In particular, for prime degrees \(\operatorname{Var}(G_b)\sim C_2 b\), with \(0.6569339<C_2<0.656954\). These are separate from [the exact fixed-count law](../exact-entire-four-mark-generator-law-3856/theorem.md) and [the logarithmic finite-degree mean](../exact-finite-degree-mean-3850/theorem.md).

## Uniformly removing the complementary generators

Use the determinant-\(b\) congruence lattice of 3850 and its shortest vector \(v\), of norm \(O(\sqrt b)\). Let \(B_b\) be the strict-split count relative to this vector in [3844](../finite-degree-logarithmic-mean-3844/theorem.md). For a full-support complementary component-tree edge of transverse coefficient \(m\ge2\), the 3850 companion vector \(z\) has two distinct integral lifted coordinates of absolute value \(O(\sqrt b/m)\). The two forms are independent at strict weights, so at least one coordinate is a nonzero integer: \(z\ne0\) since its own transverse coefficient is at least one. Hence \(m=O(\sqrt b)\) uniformly. The twelve-per-\(m\) bound of 3850 then gives \(O(\sqrt b)\) higher-transverse edges.

The incomplete-support and transverse-zero edges and ordinary nonsplit transverse-one edges are uniformly bounded by 3844. Its exceptional axis singleton also has a uniform bound as an **edge count**, rather than a count of difference labels. For the first axis choose \(v=(g,0)\) and the transverse sign positive. Every exceptional edge has lift singleton positive at the second interior variable, with exponent \(b/g\) from the determinant. Thus all such edges are in the same bidegree (the bidegree of that pure power). In this degree at most four graph components occur, since disjoint components have disjoint nonempty variable supports. Consequently a component tree has at most three such edges. In fact the full-support opposite endpoints all use the same other three variables and are in one component, giving at most one. Reflect for the other axis. So
\[
 0\le R_b:=G_b-B_b=O(\sqrt b),\qquad \mathbb E R_b=O(\log b)
\]
uniformly along all integer degrees, the expectation from 3844. Axes have \(B_b=0\), so they contribute nothing at any positive fixed degree-scale threshold for large \(b\).

## Finite arithmetic profile

Let \(v_0=(a,c)\) range over primitive unoriented ambient directions with \(ac\ne0\). On the sorted unit triangle \(0<x<y<1\), let \(K_v(x,y)\) be the exact strict-split function from 3844. To compute it, use reflection \((x,y)\mapsto(1-y,1-x)\) and overall sign to move \(v_0\) to \((A,\pm B)\) with \(A\ge B\ge1\), applying the corresponding weight reflection. For equal signs write \(D=A+B\), \(T=Ax+By\) and use \(K_v=(y-x)/(T(D-T))\); for opposite signs write \(T=Ax-By\) and use \(K_v=1/(AB)\) on \(T<0\), zero otherwise. Use zero on sign walls. In all cases \(0\le K_v\le1/|ac|\). If \(g v_0\) is selected shortest, \(g\) is the exact order of \(ap+cq\bmod b\), and \(B_b=bK_v(p/b,q/b)/g^2+O(1)\).

For \(g\mid b\) the possible levels are \(v_0\cdot(x,y)=h/g\), \(h\in\mathbb Z,\ (h,g)=1\) (including zero when \(g=1\)). Give each line measure \(d\lambda\) under \((x,y)=(h/g)w+\lambda e\), where \(a w_1+c w_2=1\) and \(e=(-c,a)\). This measure is independent of the choice of the integral \(w\). In the following sums write
\[
 {\cal S}_{b}(f)=\frac{2}{P_b}\sum_{g\mid b}\frac{\varphi(b/g)}{b/g}
 \sum_{v_0}\ \sum_{(h,g)=1}
 \int_{\substack{0<x<y<1\\ v_0\cdot(x,y)=h/g}}
       f\bigl(K_v(x,y)/g^2\bigr)\,d\lambda .
\]
The tests used have \(f(0)=0\); axes are not included. We claim, for \(t>0\) outside the values of positive constant opposite-sign pieces,
\[
 b\Pr(G_b>tb)={\cal S}_b(\mathbf1_{(t,\infty)})+O_t(b^{-1/2}).
\]
It is sufficient to exclude numbers \(t=1/j\) with \(j\) a positive integer; the actual exclusions are only positive opposite-sign plateaus. For \(r>1\) there is no restriction:
\[
 b\mathbb E[(G_b/b)^r]={\cal S}_b(s\mapsto s^r)+o(A_b).
\]

For the tail there are finitely many possibly relevant \((g,v_0)\), since \(g^2|ac|\le 2/t\) suffices to contain all contributors for large \(b\) by the uniform error. On each such fixed line the order condition forces \((p,q)=(bh/g)w+j e\), \(j\in\mathbb Z\). The two columns \(w,e\) are unimodular, so primitivity is exactly \(\gcd(j,b/g)=1\). For any interval of \(\lambda\)-length \(W\), inclusion-exclusion gives \(bW\varphi(b/g)/(b/g)+O(\tau(b/g))\) eligible weights. Here the integer step in \(j\) corresponds to \(1/b\), not \(g/b\). Each such short direction is uniquely selected for all sufficiently large \(b\): an independent lattice vector of length at most \(g\|v_0\|\) would have determinant at most \(g^2\|v_0\|^2<b\) with it, while any dependent vector is a multiple of the order-selected generator. Thus fixed candidate directions do not double count. Away from flat thresholds the uniform \(O(b^{-1/2})\) uncertainty of \(G_b/b\) cuts out only \(O(\sqrt b)\) possible weights on each of finitely many lines. This follows because like-sign \(K_v\) is affine of nonzero slope on its eligible segment, and opposite-sign \(K_v\) is constant on each level (including exactly zero on its sign wall). Finally the primitive sorted-pair count is \(b^2P_b/2+O(b)\), by counting all modular primitive pairs and removing axes and the diagonal. This proves the tail claim since \(\tau(b)\le2\sqrt b\).

For the moments, use the stronger normalization by \(A_b\). On each fixed level the weighted Riemann sum follows by bounded variation and partial summation with error \(O(\tau(b/g))\) times the fixed variation bound. Over all residue pairs on any qualifying affine circle there are exactly \(g\varphi(b/g)\) primitive pairs. Dividing the order-\(g\) probability bound by \(A_b/b\) therefore gives at most \(Cg\), since
\[
 \frac{\varphi(b/g)/(b/g)}{\varphi(b)/b}
 =\prod_{\ell\mid b,\ \ell\nmid b/g}(1-\ell^{-1})^{-1}\le g/\varphi(g).
\]
For the continuous sum, the total line measure in the square is \(\varphi(g)\), since each residue gives a primitive torus circle of normalized measure one; the triangle only lowers that mass. Both scaled tails are thus dominated by summable \(g^{1-2r}|ac|^{-r}\). Fixed-term counting errors vanish even after dividing by \(A_b\), since
\(1/A_b=\prod_{\ell\mid b}(1+1/\ell)\le\sum_{d\le b}1/d\le 1+\log b\).
Rounding and the remainder have vanishing \(r\)-norm for the measure of mass \(b/A_b\); for the latter,
\[
 (b/A_b)\mathbb E[(R_b/b)^r]\le C_r A_b^{-1}b^{-(r-1)/2}\mathbb E R_b=o(1).
\]
Minkowski finishes the comparison. The \(g=1,(a,c)=(1,1)\) segment alone contributes \(A_b/(r+1)\) to the series, and the normalized domination gives an upper bound \(O_r(A_b)\). Since \((\mathbb EG_b)^2=O(\log^2 b)=o(b A_b)\) by 3850, it follows that
\[
 \operatorname{Var}(G_b)\sim b\,{\cal S}_b(s\mapsto s^2),\qquad
 \operatorname{Var}(G_b)=\Theta(b A_b).
\]
For example the variance coefficient tends to zero along squarefree primorial degrees, where \(A_b\to0\). In contrast it has the positive limit below along primes.

The same counting proves a uniform two-sided bound at mesoscopic thresholds. Write \(S_b(t)={\cal S}_b(\mathbf1_{(t,\infty)})\). There exist absolute \(c_0,C>0\) such that for \(t\ge c_0/\sqrt b\),
\[
 S_b(t+C/\sqrt b)-O\!\left(\frac{\tau(b)}{b t^2}\right)
 \ \le\ b\Pr(G_b>tb)\ \le\
 S_b(t-C/\sqrt b)+O\!\left(\frac{\tau(b)}{b t^2}\right).
\]
Choose \(c_0>2C\) with room for the shortest-vector test. All relevant pairs satisfy \(g^2AB\le2/t\) and hence \(g\|v_0\|\le2\sqrt2/t<\sqrt b\), forcing uniqueness. For each \(g\) the number of levels in this list is \(O(g X^2)\) for \(X=2/(g^2t)\ge1\): sum \(O(g(A+B))\) over \(A\ge B,\ AB\le X\), using \(\sum_{B\ge1}(X/B)^2=O(X^2)\). Summing over \(g\) gives \(O(t^{-2})\) levels. Count on the indicated shifted segments with \(O(\tau(b))\) error per level, and normalize. The normalization contributes at most \(O(1/(bt^2))\) under the same crude level count. This is a bracket, not a narrow asymptotic at jumps or a matching law below the square-root scale.

## The explicit upper tail and the prime variance constant

For \(1/4<t<1\), the nonzero terms require \(g=1\) and \((A,B)=(1,1),(2,1),(3,1)\). The opposite-sign range is \(-1<T<0\) with \(T\) integral and contributes nothing. The first same-sign line is \(p+q=b\), with count cutoff \(p<b(1-t)/2\). For \(A=2,3\), the level \(T=1\) has cutoff \(p<b(1-At)/(A+1)\) and occurs with its reflected line; levels \(T\ge2\) give \(K_v\le1/4\) (at level \(h\ge2\) the largest value is \(1/(Ah)\)). Counting units below each cutoff or using the displayed profile gives the first stated formula. The three summands correspond respectively to one, two, and two lines; some vanish depending on \(t\). The argument also works uniformly on closed intervals inside \((1/4,1)\).

For prime \(b\), the \(g=1\) coefficient tends to two and large orders disappear by domination. Thus
\[
 C_r=2\sum_{v_0}\sum_{h\in\mathbb Z}\int_{v_0\cdot(x,y)=h,\ 0<x<y<1}
                 K_v(x,y)^r\,d\lambda .
\]
This gives the full prime degree-scale measure away from zero by the same test and the tail at its continuity thresholds. For computation, sum over coprime \(A\ge B\ge1\), multiplying by \(4\) for \(A>B\) and \(2\) for \(A=B\), for each sign class. The factors count coordinate orientations and sorting. At a like-sign level \(1\le h<D=A+B\), let \(x_0=\max(0,(h-B)/A)\), \(x_1=h/D\), \(W=(x_1-x_0)/B\) and \(H=(h-Dx_0)/(B h(D-h))\). The integrand \(K_v\) decreases linearly from \(H\) to zero along the segment, giving moment \(WH^r/(r+1)\) and tail \(W(1-t/H)_+\). For opposite signs the levels \(-1,\ldots,-(B-1)\) together have mass \((B-1)/(2A)\) and \(K_v=1/(AB)\), as follows by summing each \(x\)-interval length \((B-j)/A\) and dividing by \(B\). For instance a positive atom occurs at \(1/6\) from \((A,B)=(3,2)\); no tail claim is made exactly at such a flat threshold.

For a sharp numerical enclosure on \(C_2\), before the factor \(1/3\) the summands \(WH^2\) simplify to
\[
 \frac{h}{B^3D(D-h)^2}\ (h\le B),\qquad
 \frac{D-h}{A^3D h^2}\ (h>B).
\]
The sum of each group is at most \(1/(A^3B)\), by \(D-h\ge A\) for the first and \(\sum_{h>B} h^{-2}\le1/B\) for the second. The opposite-sign contribution before orientation weight is at most \(1/(2A^3B)\). Thus the omitted tail at \(A>N\) is at most
\[
 \frac{14}{3}\int_N^\infty (1+\log x)x^{-3}\,dx
   =\frac{14}{3 N^2}\left(\frac34+\frac{\log N}2\right).
\]
At \(N=1000\), exact outward fixed-point arithmetic for the finite prefix and \(\log1000<7\) give the stated interval. No numerical fitting is used.

See [Li–Patil–Roberts](https://doi.org/10.1080/00927872.2010.526678) for the finite generator framework and [Roberts's seminar](https://mast.queensu.ca/~ggsmith/Seminar/Winter2015/roberts.pdf) for the fixed-count and logarithmic-mean predictions. A targeted search did not find this degree-scale profile; no priority is asserted. The separate [2021 all-degrees median upper-bound prediction](https://siddhartha-gadgil.github.io/DeptWeb/slides/2021-07-PatilFest/slides-Roberts.pdf) is not settled by these results or by the eventual median proof.

Run **node check-axis-levels.cjs** for exact small fibers and primitive level charts (5,884 axis curves and 308,484 congruence replays) and **node check-prime-variance.cjs** for the 304,192-pair exact outward enclosure.
