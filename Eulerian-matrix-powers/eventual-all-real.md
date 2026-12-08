# Eventual full real-rootedness of the Eulerian square

Let \(P_n(x)=\sum_{k=1}^n A(n,k)E_k(x)\) be the ordinary Eulerian matrix-square row, \(Q_n(y)=y^nP_n(1/y)\), and \(H_n(z)=\sum_{j=0}^{n-1}(n-j)!A(n,j+1)z^j\). The [moving small edge](moving-small-edge.md) gives exact ranks at one end, and the [coupled saddle](coupled-saddle-gap.md) makes the entire other end real. We match both exterior counts to the correct integer labels of the bulk phase, rather than using an asymptotic count alone.

**Theorem.** For all sufficiently large \(n\), \(P_n\) has one simple zero at zero and \(n-1\) simple negative real zeros. This settles eventual real-rootedness, not the assertion in every degree of [the Mao–Wang conjecture](https://arxiv.org/abs/2607.01572v1): the argument below does not give an effective small cutoff to pair with the existing finite certificate. Qihang Xie’s [November 28, 2026 preprint](https://aixiv.online/abs/2611.03322), [Zenodo record](https://doi.org/10.5281/zenodo.24630779), independently claims every degree via its own quantitative gluing argument. The present proof is an independently developed qualitative endpoint match and makes no priority or all-degrees claim.

Use the unwrapped phase
\[
 \Theta(u)=-(n+1)\phi+\arg H_n(w),\qquad
 w=\frac{u+i\pi}{1+e^{-u}},\quad \phi=\arg(u+i\pi)\in(0,\pi),
\]
where the argument of \(H_n\) is the sum of the arguments of the linear factors as in [the square-rate paper](square-rate.tex). It is strictly increasing in \(u\). By [the explicit two-pole window](two-pole-barrier.md), for \(|u|\le4\sqrt n\) and \(\Theta(u)=k\pi\) the sign of \(P_n(-e^{-u})\) is \((-1)^k\) for large \(n\).

## 1. Tune the large-modulus cut to a known integer phase index

The annular theorem of [the coupled saddle](coupled-saddle-gap.md) in fact reaches \(v=-u\ge(399/100)\sqrt n=3.99\sqrt n\). To verify this slight change, the Taylor and tail estimates are unchanged. In the one-variable approximation of its \(F,G\) factors, replace \(8-o(1)\) by \((399/100)^2/2-o(1)>7.96-o(1)\): the omitted term opposite to the larger neighboring term has summed bound \(2e^{-7.96+o(1)}<0.00070\); all terms \(|a|\ge2\), together with up to two logarithmic derivatives, add less than \(0.00001\), as follows from \(\sum_{|a|\ge2}|a|^r2^{|a|}e^{-(7.96-o(1))(a^2-|a|)}\), \(0\le r\le2\). Thus the same \(0.001\) approximation and the same local root classification hold. In combination with the outer disk of [the moving large edge](moving-large-edge.md), all \(P_n\) zeros with \(|x|\ge\exp((399/100)\sqrt n)\) are simple negative.

Choose \(v\) in an interval of length \(n^{1/4}\) centered at \(v_c=(799/200)\sqrt n\). The smooth coupled saddle \((x_*,z_*)\) satisfies
\[
 n/(x_*+1)=v+\log(z_*+1),\qquad (n-x_*)/(z_*+1)=v.
\]
On this interval the saddle is unique in the box used in the coupled-saddle proof (the fixed-point map has derivative \(O(1/v^2)\) there), and it varies smoothly. Differentiating the equations gives the system
\[
 \begin{pmatrix}
 n/(x_*+1)^2 &1/(z_*+1)\\
 1/(z_*+1)&(n-x_*)/(z_*+1)^2
 \end{pmatrix}
 \binom{x_*'}{z_*'}=-\binom{1}{1}.
\]
Both derivatives are \(-(1+o(1))n/v_c^2\) uniformly, since the diagonal entries are \((1+o(1))v_c^2/n\) and the off-diagonal is \(o(1)\). We may therefore choose \(v\) with
\[
 |x_*-L|\le0.3,\qquad |z_*-M|\le0.3
 \tag{1}
\]
for their nearest integers \(L,M\). Indeed the bad set for either coordinate has measure at most \((0.4+o(1))n^{1/4}\): change variables to that coordinate, note that the bad set has length \(0.4\) on each complete period of length 1 and at most \(O(1)\) on the incomplete periods, and use the uniform derivative estimates. The union cannot cover the interval.

Use the factors \(F,G\) of the coupled-saddle expansion at this choice of \(v\). Condition (1) improves the linear-slope bounds from \(\kappa_A/2+o(1),\kappa_B/2+o(1)\) to \(0.3\kappa_A+o(1),0.3\kappa_B+o(1)\), by the same Taylor formulas. On \(|w|=1\) the absolute sums of every term except the constant in each of \(F,G\) are less than \(0.1\): \(\kappa_A,\kappa_B\ge(399/100)^2-o(1)\), so the neighboring-term sum is bounded by \(2\exp(-0.2(399/100)^2+o(1))<0.09\); For displacement |a| at least 2 in the model window the sum is bounded by 2 times the sum over h≥2 of exp(−(15.92−o(1))(h²/2−0.3h)+o(1)), less than 0.00001 for large n; the outer tails tend to zero. The same bound holds for the other coordinate. In the normalized expansion \(FG-\delta(DF)(DG)+O(\delta^2)\), the deviation from \(1\) is less than \(1\). Consequently Rouché gives \(N_-=L+M\) zeros of \(Q_n\) in \(|y|<e^{-v}\), and none on its boundary. They correspond to \(N_-\) simple negative \(P_n\) roots of modulus \(>e^v\) by the annular and moving-edge results. The sign of \(P_n(-e^v)\) is \((-1)^{n+L+M}\): the normalized coupled expression is real positive at \(w=-1\), the prefactor of \(Q_n\) has sign \((-1)^{L+M}\), and \(P_n(x)=x^nQ_n(1/x)\).

Next we match the lifted phase at this cut. Let \(t=|{-v+i\pi}|/(1+e^v)\). The monomial of index \(L\) dominates \(H_n\) on \(|w|=t\), with sum of competitor magnitudes less than \(0.1\) times its magnitude. Here are the details relating the positive \(H_n\) tilt to \(F\). For \(|a|\le\log n\), let \(U_j=(n-j)!(j+1)^n t^j\). The factorial ratio gives
\[
 \frac{U_{L+a}}{U_L}=
 \left(\frac{L+a+1}{L+1}\right)^n
 \left(\frac{t}{n-L}\right)^a(1+o(1))
 = A_a(1+o(1))
\]
uniformly, where \(A_a\) is the coefficient of \(w^a\) in \(F\). The first relative error follows from multiplying the \(O(\log n)\) neighboring factorial ratios, each \(1+O(\log n/n)\). The second holds because \(t/(n-L)=(e^{-v}/(M+1))(1+O(1/(M+1)))\) by the second saddle equation and rounding. In this neighborhood the Eulerian term is \((L+a+1)^n(1+o(n^{-D}))\) for any fixed \(D\), by inclusion–exclusion as in the coupled proof. Outside that neighborhood the envelope tails are negligible: the logarithmic consecutive-ratio derivative for \(U_j\) is \(1/(n-j)-n/((j+1)(j+2))\), which is negative up to \(j=n/2\), and is bounded above by a strictly negative constant for \(j\) within any fixed-factor interval about \(L\), e.g. \([L/2,2L]\). Its mode is at distance \(O(1)\) from \(L\), by the two ratio formulas just established there (or directly from the saddle equations); the resulting Gaussian bound on that interval gives a superpolynomial tail past \(\log n\), and monotonicity gives an \(e^{-\Omega(n)}\) bound from its ends to \(0,n/2\). For \(j>n/2\) compare the factorial ratio with \((2e/n)^{j-L}\), by the geometric mean bound on the largest factors of \((n-L)!\); the exponential factor \(t^{j-L}\) then gives \(e^{-\Omega(nv)}\). This is the same envelope tail estimate used in [the negative-log proof](negative-log-window.md). The two displacements of magnitude 1 have combined limiting upper bound \(2\exp(-0.2(399/100)^2)<0.09\), and the higher displacements cost less than \(0.00001\) by the same explicit quadratic sum as for \(F\). Hence the bound \(0.1\) holds for \(H_n\).

On the upper arc of the circle \(|w|=t\), the ratio to its \(L\)-th monomial stays in the disk of radius \(0.1\) about 1 and starts positive. Thus at \(w=(-v+i\pi)/(1+e^v)\) the *unwrapped* argument of \(H_n(w)\) differs from \(L\phi\) by at most \(\arcsin(0.1)\); this is not merely a relation modulo \(2\pi\). Since \(\phi=\pi-\arctan(\pi/v)\), we obtain
\[
 \frac{\Theta(-v)}{\pi}
 =-n+L+M+(z_*-M)+O(\arcsin(0.1)/\pi)+o(1).
\]
Here the phase error has absolute value at most \(\arcsin(0.1)/\pi\); expand the arctangent with error \(O(n/v^3)=o(1)\), and use \((n+1-L)/v=z_*+1+O(1/v)\). Therefore \(\Theta(-v)/\pi\) lies within \(1/2\) of the exact integer \(k_-=-n+N_-\), and the endpoint sign is \((-1)^{k_-}\).

## 2. Match the small-modulus cut by a gamma integral

Let \(j=\lfloor 3\sqrt n/10\rfloor\), \(g(t)=\log((t-1)/\log t)\) (continuous at 1), and \(u=(n+1)g'(j)\sim (10/3)\sqrt n\). By the moving-small-edge Rouché proof the disk \(|x|<e^{-u}\) contains exactly \(N_+=j\) roots, all simple nonpositive, with none on the circle. At \(x=-e^{-u}\) its \(j\)-th monomial determines the sign \((-1)^j\).

Put \(t=|u+i\pi|/(1+e^{-u})=u+O(1/u)\) and let \(S\) have positive density proportional to \(e^{-s}E_n(s/t)\) on \(s>0\). Since \(\int_0^\infty e^{-s}s^k\,ds=k!\),
\[
 H_n(t)=t^n\int_0^\infty e^{-s}E_n(s/t)\,ds,\qquad
 \mathbb E S=n+1-\frac{tH_n'(t)}{H_n(t)} .
 \tag{2}
\]
In fact this density is a mixture of gamma densities of shapes \(k+1\), with weights given by the \(k\)-terms of \(t^n\sum_k k!A(n,k)t^{-k}\). The positive tilt estimate for \(t=O(\sqrt n)\) from [the moving small edge](moving-small-edge.md), including its exponential bound beyond \(n-k=O(n/\log n)\), shows that the total mixture weight of \(k<3n/4\) is exponentially small. For shapes \(k+1\ge3n/4\), the left gamma tail \(s<n/2\) is exponentially small by the exponential-moment bound; for every shape \(k+1\le n+1\) the right tail \(s>2n\) is exponentially small in the same way. This remains negligible in the first moment by Cauchy–Schwarz since every gamma second moment is \(O(n^2)\). Thus we may restrict the saddle analysis to \([n/2,2n]\).

On that interval \(s/t\asymp\sqrt n\), the Eulerian sum–integral estimate in the moving-small-edge proof applies to real \(y=s/t\): \(E_n(y)=(1+o(1))n!m(y)^{n+1}\) uniformly, \(m(y)=(y-1)/\log y\). The model density on the interval is \(\exp(\Psi(s))\) with \(\Psi(s)=-s+(n+1)g(s/t)\). The identities \(yg'(y)\to1\) and \(-y^2g''(y)\to1\) proved there show that its unique stationary point \(s_*\) satisfies \(s_*\sim n\), and that \(-\Psi''(s)\asymp 1/n\) uniformly on \([n/2,2n]\). Moreover
\[
 \Psi(s_*+z\sqrt n)-\Psi(s_*)\longrightarrow-z^2/2
\]
locally uniformly for real \(z\), while the negative curvature bounds this difference above by \(-c z^2\) throughout the scaled interval. Dominated convergence for the zeroth and first centered moments (using the uniform positive \(1+o(1)\) factor of the actual density and the negligible tails) gives \(\mathbb E S=s_*+o(\sqrt n)\). Finally \(g'(s_*/t)=t/(n+1)\) and \(g'(j)=u/(n+1)\) differ by \(O(n^{-3/2})\). On the segment \(s_*/t,j\asymp\sqrt n\), \(-g''\asymp1/n\), so \(s_*/t=j+O(n^{-1/2})\). Hence \(\mathbb E S/u=j+o(1)\).

For each zero \(-\alpha\) of \(H_n\), set \(\rho=t/(t+\alpha)\). The argument of \(1-\rho+\rho e^{i\phi}\) is \(\rho\phi+O(\phi^3)\) uniformly in \(0\le\rho\le1\), by Taylor expansion at \(0\) and oddness. With \(\phi=\arctan(\pi/u)\) this gives the exact index asymptotic, using (2):
\[
 \frac{\Theta(u)}{\pi}
  =-\frac{(n+1-tH_n'(t)/H_n(t))\phi}{\pi}
       +O(n\phi^3)
  =-\frac{\mathbb E S}{u}+o(1)=-j+o(1).
\]
In the second equality \(\mathbb E S=O(n)\) and \(u\asymp\sqrt n\) make arctangent errors negligible. So the phase is within \(1/2\) of \(k_+=-j\) at this endpoint, and its actual sign is \((-1)^{k_+}\).

## 3. Count the middle roots without an error term

The phase is continuous and strictly increasing on \([-v,u]\). Since its endpoint values divided by \(\pi\) lie within \(1/2\) of \(k_-,k_+\), every integer index strictly between \(k_-\) and \(k_+\) supplies a point strictly between the cuts. The sign there is \((-1)^k\) by two-pole dominance. Append the two actual cut points, whose signs were proved above to be \((-1)^{k_-}\) and \((-1)^{k_+}\). This is an ordered alternating-sign list of \(k_+-k_-+1\) points, so it gives at least \(k_+-k_-=n-N_--N_+\) distinct negative real zeros in the open middle annulus. The exact disjoint exterior counts already provided \(N_-+N_+\) simple nonpositive roots and there are no zeros on the cuts. This accounts for the degree \(n\), proving simplicity and nonpositivity of every zero.
