# Fixed-power composite spikes in four-mark generator counts

December 19, 2026 UTC. Independently internally audited. Sample primitive ordered marks \(0<p<q<b\) uniformly and let \(G_b\) be the ordinary number of minimal equations. For each fixed \(1/3<\theta<1\), there are infinitely many squarefree degrees \(b\), each a product of two primes, and integer labels \(N\asymp_\theta b^\theta\) at which
\[
   \Pr(G_b=N)\gg_\theta (bN)^{-1/2},
   \qquad N^2\Pr(G_b=N)\gg_\theta b^{(3\theta-1)/2}\to\infty.
\]
The point law also fails on some sequence \(N=\Theta(b^{1/3})\), with a sufficiently large constant in the scale, but no below-one-third point-law implication follows. This is a composite-degree mechanism distinct from the prime spikes below the square-root scale in [3885](https://github.com/blakestone-x/math/blob/8cc208becfa7681548085cc03eef77c763344a75/Additive-Sumsets/four-mark-sub-square-root-atom-spikes-3885/theorem.md).

Take distinct primes \(g,n\), with \(g\to\infty\) and \(n/g\to\infty\), and degree \(b=gn\). For every integer \(1\le h\le g-1\) take the line \(q-p=hn\) and all \(1\le p<b-hn\). The residue of \(p-q\) has exact additive order \(g\) modulo \(b\) because \(\gcd(h,g)=1\). Its associated vector is \(v=(g,-g)\), with normalized coordinates \(A=B=1\) and negative level. The primitive condition is exactly \(n\nmid p\), since \(\gcd(q-p,b)=n\). Each line has at most \(g\) exclusions of this kind.

In the exact opposite-sign theorem [3867](https://github.com/blakestone-x/math/blob/f3de5ff877c0b928230ce69a58b9db3e55033986/Additive-Sumsets/exact-plateau-generator-unit-window-3867/theorem.md), the guard is \(\min(p,q-p,b-q)\ge 16g^2\). Across all lines, failures of the first and third inequalities cost \(O(g^3)\) pairs; the middle inequality costs \(O(bg^2/n)\) pairs since it excludes \(O(g^2/n)\) positive levels. The raw count is \(b(g-1)/2-(g-1)\). Thus the primitive guarded population is \((1/2-o(1))gb\): each failure bound is \(o(gb)\) because \(n/g\to\infty\) and \(g\to\infty\).

For any such pair, the transverse-one determinant condition imposes \(u_1+u_2=n\). The congruence in the degree lattice then reads \(q n-h n u_1\equiv0\pmod{gn}\), or \(u_1\equiv qh^{-1}\pmod g\). Put \(\beta=(q h^{-1}\bmod g)/g\), using its least nonnegative residue. By the exact formula,
\[
 G_b=\left\lceil \frac{n}{g}-\beta\right\rceil +2+\mathbf1_{\beta>0}.
\]
Since \(n/g\) is not integral, only \(\lfloor n/g\rfloor+3\) and \(\lfloor n/g\rfloor+4\) can occur, including when \(\beta=0\). At least one label therefore has \((1/4-o(1))gb\) witnesses. Divide by at most \(\binom{b-1}{2}\) to get probability at least \((1/2-o(1))g/b\). Since both possible labels satisfy \(N\sim n/g\), this gives explicitly
\[
 N^2\Pr(G_b=N)\ge(1/2-o(1))\,n/g^2.
\]

For the fixed-power claim choose \(n\) by Bertrand's postulate between \(g^{(1+\theta)/(1-\theta)}\) and twice that number, with floors having no effect. Then \(N\asymp b^\theta\) and \(n/g^2\asymp b^{(3\theta-1)/2}\). For the order-\(b^{1/3}\) failure take \(K g^2<n<2K g^2\), with fixed \(K>24/\pi^2\); the normalized spike is bounded below by \(K/2-o(1)>12/\pi^2\). For \(\theta>1/3\) any integer window of width \(H\ge 1\) containing the spike and satisfying \(H=o(n/g^2)\) also violates the universal relative averaging prediction \(12H/(\pi^2N^2)\). Indeed it contains this single larger atom and \(H=o(N)\) automatically in that regime. This is an obstruction to narrower universal windows, not a sufficiency estimate for wider ones.

Run `node check.cjs`. Exact regression, with the independently established compressed Hilbert-sail evaluator from [3894](https://github.com/blakestone-x/math/blob/e27fc854494211feb0d7ebf705a351cfeb6a9530/Additive-Sumsets/four-mark-exact-logarithmic-sail-counts-3894/theorem.md), checked five two-prime fixtures, 34 levels, all 702,914 guarded pairs against the transverse integer interval formula, 59,876 zero-phase cases, and 5,526 exact sail counts. Analytic estimates, not the numerical fixtures, prove the asymptotic. No priority claim or external review asserted.

## Sharp polynomial averaging threshold at and above the square-root scale

Fix \(1/2\le\theta<1\) and put \(a(\theta)=(3\theta-1)/2\). At all degrees \(b\), for \(T\asymp b^\theta\), \(H=o(T)\), and \(H\ge b^{a(\theta)+\varepsilon}\) for any fixed \(\varepsilon>0\), the [3893 quantitative window theorem](https://github.com/blakestone-x/math/blob/5c681c190d37ec3320e76f4bbdbb78149a38f875/Additive-Sumsets/four-mark-quantitative-averaged-local-law-3893/theorem.md) gives the universal window equivalent \(12H/(\pi^2T^2)\). Indeed its three required absolute-width errors are, with arbitrarily small fixed exponent loss, \(b^{(3\theta-1)/2+o_{\rm power}(1)}\), \(b^{\theta/2}\log(2b)\), and \(b^{\theta-1/2+o_{\rm power}(1)}\); the first exponent is maximal when \(\theta\ge1/2\). Here \(o_{\rm power}(1)\) denotes the ability to take any fixed positive power loss, not a hidden limiting assertion. Conversely, the just-proved composite sequence and e.g. windows \(T=N-1\) show failure for every width \(1\le H=o(b^{a(\theta)})\). Thus \(a(\theta)\) is sharp at the level of powers, with no statement about the logarithmic transition at equality. For \(1/3<\theta<1/2\), the lower exponent \(a(\theta)\) still holds but does not match the current upper \(\theta/2\).
