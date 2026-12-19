# A quantitative averaged local law for four-mark generator counts

December 19, 2026 UTC. Independently internally audited. Use the primitive four-mark monomial-curve ensemble and first generator count G_b in 3858. Put c=12/π². For primes b, uniformly as real T→∞, T/b→0,
\[
 T\Pr(G_b>T)=c+O_\epsilon\left(\sqrt{T/b}\log(2b/T)+T^{-1/2}\log(2T)+b^{-1/2+\epsilon}\right).
\]
At every integer degree the first term can instead be taken as \(b^\epsilon(T/b)^{1/2-\epsilon}\), for any fixed small \(\epsilon>0\), with the other terms unchanged. In particular put E_b(T) equal to the sum of these three terms. For H=o(T) with \(T E_b(T)=o(H)\), the averaged local law
\[
 \Pr(T<G_b\le T+H)\sim c H/T^2
\]
holds. The relative error is \(O_\epsilon(H/T+T E_b(T)/H)\) once \(1\le H\le T/2\). Thus along all integer degrees, for every fixed \(0<a<1/2\) and \(b^a\le T\le b^{1-a}\), a single uniform window condition is \(H=o(T)\) and \(H/T\ge b^{-a/3}\). This is a window law, not a point law. Conversely, applying the [spike construction of 3885](../four-mark-sub-square-root-atom-spikes-3885/theorem.md) with its j-index and centering an integer window at that atom shows that H=o(2^{j/2}) cannot suffice for universally valid relative windows there: its mass is ≥ the atom and the predicted mass ≤ constant times H/T².

## Uniform quantitative continuum level estimate

Retain F_g(u) and Q_g(u)=uF_g(u) of [3859](https://github.com/blakestone-x/math/tree/main/Additive-Sumsets/universal-mesoscopic-generator-tail-3859). For X=1/u≥1 the bound is
\[
 Q_g(u)=1/\zeta(2)+O\bigl(X^{-1/2}\log(2X)\bigr)
\]
uniformly in g. The slice comparison in 3859 applies per direction with error O(1/A), where A≥B≥1 are the absolute coordinates arranged by its reflection convention. Sum over all pairs AB≤X, without angular truncation: for A≤√X the bound per A is O(1), and for A>√X it is O(X/A²). The total arithmetic-versus-continuous slice error is O(√X), uniform in g. Hence it suffices to quantify the primitive-vector Riemann comparison for triangle areas.

For each fixed pair of distinct normalized weights x<y in (0,1), a like-sign direction has strict-split form
\[
 K_v=(y-x)/[(Ax+By)(A(1-x)+B(1-y))]
\]
and the reflected coordinate direction gives its swapped-weight reflection, which has the same bounds. For the Riemann approximation it is convenient to work with all positive directions without ordering A and B: the displayed formula applies to the actual two absolute coordinates with their original order (see 3858, or expand the same-sign roots), since weight reflection interchanges the two denominator factors when it swaps the coordinates. For fixed weights the region K_v>1/X in the positive quadrant is a coordinatewise down-set. Its horizontal and vertical widths are at most \(\sqrt{X}\,D_x,\sqrt{X}\,D_y\), where \(D_x=[x(1-x)]^{-1/2}\) and \(D_y=[y(1-y)]^{-1/2}\). Counting positive integer grid points in a down-set differs from its area by at most a constant times the sum of its two widths plus one: use vertical column floor errors and the monotonicity of the section-length function when comparing the sum to the integral; strict inequalities at a vertical boundary change each column by at most one. Möbius inversion over common divisors d≤√X is legitimate because every contributing direction satisfies AB≤X. For the area tail after d>√X use \(\sum_{d>\sqrt X}d^{-2}=O(X^{-1/2})\) and the area bound \(X D_xD_y\). The accumulated count-comparison error is \(O(\sqrt X\log(2X)(1+D_x+D_y+D_xD_y))\), which is integrable over the weight triangle.

For opposite signs in the normalized \(A\ge B\) orientation, the triangle area is \(B/(2A)\) when AB<X and is zero otherwise: integrate the line slices \((B+H)/(AB)\) over \(-B<H<0\). Reflection gives the same value for the other orientation. The \(A=B\) diagonal has only the primitive pair (1,1); handle it as an O(1) correction to the doubled formula, and the continuum diagonal is null. For the unprimitive sum \(\sum_{A\ge B\ge1,AB<X}B/A\), first sum over B for each A. With \(m(A)=\min(A,X/A)\), the row differs from \(m(A)^2/(2A)\) by \(O(m(A)/A)\) when A≤X; this also covers an excluded endpoint under a strict inequality. The resulting row errors total O(√X) by splitting at √X. The omitted comparison rows A>X sum to O(1). The function m(A)^2/(2A) is increasing until √X and decreasing thereafter; its total variation and maximum are O(√X), so its sum differs from its integral by O(√X). This integral is homogeneous linear in X (its value is X/2). The weight B/A is homogeneous of degree zero; Möbius inversion with d≤√X again gives error \(O(\sqrt X\log(2X))\) and density factor \(1/\zeta(2)\). Constant multiplicities are the sign orientations as in 3859. The combined continuous integral has normalized value 1 by the polar calculation in 3859 (the angle/triangle integral of \(\ell\) equals 2 by 3841). This yields the claimed uniform rate.

## Quantitative transfer to actual degree and actual generators

Put t=T/b. The exact arithmetic profile in 3859 is \(t S_b(t)=2\mathbb E_{W_b}Q_g(g^2t)\). Along primes \(W_b(1)=b/(b+1)\), so the quantitative Q estimate gives a main coefficient \(c+O(\sqrt t\log(2/t)+b^{-1})\). For all degrees and any fixed \(0<\sigma<1\),
\[
 \mathbb E_{W_b} g^\sigma=b^{o(1)}.
\]
Indeed the independent local exponent law gives \(\mathbb E p^{\sigma J_p}\le1+C_\sigma p^{\sigma-1}\) by its geometric bound \(q_{p,j}=O(p^{-j})\). Split the sum of \(p^{\sigma-1}\) over p|b at \(M=\max(2,\log b)\). The small part is bounded by the sum over all integers up to M, \(O_\sigma(M^\sigma)\), and the large part by \(M^{\sigma-1}\log b/\log M=O(M^\sigma)\). Taking logarithms proves the claim. The Q error bound capped by a constant (also for \(g^2t>1\), when Q=0) is at most \(C_\sigma g^\sigma t^{\sigma/2}\). This proves the stated all-degree arithmetic-profile rate by taking σ=1−2ε and bounding \(b^{o(1)}\) by \(O_\epsilon(b^\epsilon)\).

Throughout, \(B_b\) means the number of transverse-unit strict-split differences relative to the selected shortest primitive vector of the degree-b congruence lattice, as defined in 3844. It is a subcount of equations, not a real length, and satisfies \(B_b=0\) on axes and \(B_b=bK_v/g^2+O(1)\) off-axis by the integer interval count of 3844. The finite strict-split count comparison in 3860 uses thresholds \(t\pm2/b\). After multiplying the tail probability by T, its integer-level counting error is \(O(\tau(b)/\sqrt b)=b^{-1/2+o(1)}\), uniformly. For the lower counting cap, a missing directional vector satisfies \(g^2 A^2\ge b/2\) and \(g^2 AB\le 1/(t+2/b)\), hence \(B/A\le C/T\). Write \(\theta=C/T\), \(X_g=1/(g^2(t+2/b))\). The three-range calculation in 3859 gives an explicit missing contribution to Q of \(O(\theta(1+\log(1/\theta))+\sqrt{\theta/X_g})\) for \(X_g\ge1\); for \(X_g<1\) it is zero. The error is therefore \(O(\log(2T)/T+b^{-1/2})\) along primes. On all degrees use \(\sqrt{\theta/X_g}\ll g/\sqrt b\) and, since \(X_g\ge1\), \(g/\sqrt b\ll1\). Bounding it by a constant times \((g/\sqrt b)^\sigma\) gives \(b^{-\sigma/2+o(1)}\), absorbed by the main profile-rate allowance. The substitutions \(t\pm2/b\) affect the outside scale ratio only by \(O(1/T)\). Thus the strict-split survival has the desired profile rate before considering the complementary count.

## Localize the complementary generators rather than optimizing a shift

Write \(G_b=B_b+R_b\), \(R_b\ge0\). In comparing \(\{G_b>T\}\) to \(\{B_b>T-C\}\), pairs with \(B_b\le T/2\) only contribute \(R_b>T/2\). By 3862 this costs \(O((1+\log T)/T+b^{-1/2+o(1)})\) after multiplying by T, including the empty range above \(C\sqrt b\).

When \(B_b>T/2\), there is a nonaxial selected direction with \(g^2 AB\le Cb/T\) and \(K_v>0\). Discard weights with \(\delta=\min(x,y-x,1-y)<T^{-1/2}\) or \(B/A<C_1 T^{-1/2}\). On the rest
\[
 \|gv\|^2 \le 2g^2 A^2 \le 2 C b/(T(B/A))\le \delta b/8
\]
on taking \(C_1\) large. The exact expanded interval lemmas [3874](https://github.com/blakestone-x/math/tree/main/Additive-Sumsets/exact-same-sign-and-moving-local-generator-atoms-3874) and [3867](https://github.com/blakestone-x/math/tree/main/Additive-Sumsets/exact-plateau-generator-unit-window-3867) then give \(G_b=bK_v/g^2+O(1)\), because the same-sign difference of the two central roots is exactly \(bK_v/g^2\) and the opposite-sign length is \(b/(g^2AB)\). The strict-split count differs from the same quantity by at most two, so \(G_b-B_b=O(1)\) here. Axis directions never have \(B_b>T/2\).

To bound each discarded contribution, apply the upper capped level count of 3860 with threshold \(T/2-2\). The absolute error after multiplying the probability by T is \(O(\tau(b)/\sqrt b)\), and still holds if only counting angular sectors or the union of the three weight strips of width \(\lambda=T^{-1/2}\). In the latter case, each line intersects the triangle and a strip in an interval, and its \(K_v\) superlevel cut is an interval or the entire/empty segment; the union costs at most three interval error terms. The upper count may use all capped directions whether or not selected. Removing the cap in the real arithmetic sum only increases it. Put \(t'\asymp t\) for the shifted threshold divided by b. For the discarded angular sector \(\theta=C_1T^{-1/2}\), the 3859 estimates used above give \(O((1+\log T)/\sqrt T+\sqrt{\theta}\,g\sqrt{t'})\) in each bounded-\(Q_g\) term, and the second error is absorbed by the same profile-rate allowance (it is capped, then averaged with \(\mathbb E g^\sigma\) at composite b).

For the weight strips the quantitative continuum comparison also applies. On every arithmetic slice intersection with one strip imposes just linear endpoints in the weight coordinate, so the positive slice length remains piecewise of bounded complexity and bounded variation \(O(1/A)\) (constant/linear/quadratic pieces from 3859 and the new linear constraints). For a fixed weight in the geometric Riemann comparison, the previous like-sign down-set proof is valid pointwise. For opposite signs in the \(A\ge B\) orientation, put \(c=x/y\in(0,1)\) in the corresponding possibly reflected weights. The row interval is
\[
 cA<B\le\min(A,X/A),\quad AB<X.
\]
It has \(A\)-width \(\le\sqrt{X/c}\); its section length is \((1-c)A\) below \(\sqrt X\) and \(X/A-cA\) thereafter until positive length ends. Comparing row counts to their lengths and then comparing the sum to the integral costs \(O(\sqrt{X/c})\). The area is \(\le O(X/c^{1/2})\) by that width times the bound \(\sqrt X\) for the section height. The Möbius inversion costs \(O(\sqrt{X/c}\log(2X))\); since \(c^{-1/2}\le x^{-1/2}\), this error is integrable in the weight triangle, hence uniformly bounded on every measurable weight restriction. Reflection handles the other orientation, and subtracting the primitive diagonal counted twice costs O(1). The combined continuum area over strips is exactly the restricted angular integral of 3841: \(\int_{\delta<\lambda}\log(1/P)\,dx\,dy\), where \(P=x(1-y)/(y(1-x))\). This is \(O(\lambda\log(2/\lambda))\): the integrand is at most \(|\log x|+|\log(1-y)|\); integrating across each endpoint strip gives the stated bound, and the diagonal strip contributes \(O(\lambda)\). Thus the restricted \(Q_g\) contribution is bounded by \(O((1+\log T)/\sqrt T)\) plus a profile-rate error. As in the unrestricted case, average the rate using \(g=1\) and the negligible nonunit order when b is prime, or \(\mathbb E g^\sigma\) at composite b (boxes with \(g^2t'>1\) contribute zero).

The two discarded contributions and the \(R_b>T/2\) term are now within the announced error. On all remaining pairs \(G_b>T\) implies \(B_b>T-C\), and \(G_b\ge B_b\) supplies the lower comparison. Compare the quantitative strict-split survival bound at T and T−C. The resulting rate for \(G_b\) has no optimized intermediate shift. In the displayed window law, subtract the estimates at T and T+H and use \(c/T-c/(T+H)=cH/[T(T+H)]\). No subtraction of unquantified equivalents is used.

Run `node check-window.cjs` for 69,034 exact opposite-sign weighted rows, 88,984 coprime-pair entries in Möbius comparisons, 1,942,334 same-sign cap/downward-closure evaluations, and 4,539,234 strict opposite-sign row tests across 2,553 exact rational weights. The tests illustrate the arithmetic and row bounds; the analytic proof gives the asymptotic estimate. The argument builds on [Li–Patil–Roberts](https://doi.org/10.1080/00927872.2010.526678) and the earlier strict-split and primitive-companion results, not any asserted new result about continued fractions or primes in short intervals. No external review or priority claim.

## Primorial local averaging even with a vanishing coefficient

For \(b=\prod_{p\le y}p\) and \(f=b/T\to\infty\) with \(f\le y^2\), put \(D_b(T)=\Pr_{W_b}(g<\sqrt f)\) and \(A_b=W_b(1)\). Then
\[
 T\Pr(G_b>T)=cD_b(T)+O(A_b),
 \qquad D_b(T)\sim \frac{A_b\log f}{2\zeta(2)}.
\]
Hence if \(H=o(T)\) and \(T=o(H\log f)\),
\[
 \Pr(T<G_b\le T+H)\sim c D_b(T)\frac H{T^2},
\]
a relative equivalent even when the coefficient \(D_b(T)\) tends to zero. For example \(f=\log y\) works, with admissible relative widths larger than \(1/\log\log y\) by a diverging factor and tending to zero.

To verify the sharper error, use the squarefree order weight \(W_b(g)=A_b/g\) for \(g\mid b\). For \(g<\sqrt f\), the quantitative error averaged in the profile is
\[
 O\left(\frac{A_b}{\sqrt f}\sum_{g\le\sqrt f}\log(2f/g^2)\right)=O(A_b).
\]
At equality the indicator endpoint and \(Q_g(1)\) cost at most \(O(A_b/\sqrt f)\); above the cutoff \(Q_g=0\). The log sum is \(O(\sqrt f)\) by comparison with the integral of the nonnegative decreasing log function, including the \(O(\log f)\) first term. This bound uses only \(W_b(g)=A_b/g\), not the inclusion of all squarefrees below the cutoff, so also holds under the harmless bounded shifts of T in the proof. The shifts change \(D_b\) by \(O(A_b/\sqrt f)\): the cutoff radius changes by \(O(\sqrt f/T)=o(1)\) in this regime, and each support integer in the changed interval has weight \(O(A_b/\sqrt f)\). Grid errors \(b^{-1/2+o(1)}\) and integer threshold shifts are \(o(A_b)\), since \(A_b\gg(1+\log\log b)^{-1}\). The lower-cap angular loss and the additional discarded angle/weight strips have error \(O(A_b)\) as well: their geometric main terms are at most \(C D_b(T')((1+\log T)/\sqrt T)\) (or the smaller \(C D_b(T')\log T/T\) for the lower cap), where \(T'\asymp T\) is the relevant threshold. Their profile-type errors are at most the \(O(A_b)\) bound just proved, since \(\sqrt{\theta}\,g\sqrt{t'}\le g\sqrt{t'}\). Finally the complementary remainder \(T\Pr(R_b>T/2)=o(A_b)\) on the same regime. This proves the stated quantitative survival bound.

Since \(f\le y^2\), every squarefree positive integer \(g<\sqrt f\) divides the primorial b. The elementary formula \(\sum_{g<U}\mu^2(g)/g=(\log U)/\zeta(2)+O(1)\) follows by expanding \(\mu^2(g)=\sum_{d^2\mid g}\mu(d)\) with the harmonic sum; this proves the estimate for \(D_b\). For \(T'=T+H\) the changed cutoff contains \(O(\sqrt f\,H/T+1)\) integers, each with weight \(O(A_b/\sqrt f)\). Thus \(D_b(T)-D_b(T')=O(A_b(H/T+1/\sqrt f))\). Subtract the quantitative survival estimates at T and \(T'\). The direct main term is \(cD_b(T)H/[T(T+H)]\). The remaining cutoff change is \(O(A_b(H/T+1/\sqrt f)/T)\), and the two survival errors are \(O(A_b/T)\). Both are \(o(D_b(T) H/T^2)\) exactly under \(H\log f/T\to\infty\). The existing relative but nonquantitative survival result [3864](https://github.com/blakestone-x/math/tree/main/Additive-Sumsets/sharp-relative-sublinear-generator-tail-3864) alone would not validate these moving windows.
