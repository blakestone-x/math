# Effective weighted lower and full sign counts; explicit all-degree interval

Use \(P_{n,\lambda}(X)=\sum_k A(n,k)\lambda^{n-k}E_k(X)\) in descent-plus-one indexing.

**Theorems.**
1. For every \(n\ge1121\) and every \(\lambda\in[999/1000,1001/1000]\), all the zeros of \(P_{n,\lambda}\) are simple real, one at zero and the remaining \(n-1\) negative.
2. In every degree \(n\ge1\) the same conclusion holds for the explicit fixed interval \(|\lambda-1|\le2^{-57\,817\,819}\). This very small radius is a rigorous bound, not a numerical claim about the true width. The conclusion is not asserted for all positive weights or for all degrees across the entire interval in statement 1.

This note checks the weighted negative side and the weighted lower cut index. Its other modules are the [weighted high and annular count](weighted-upper-annular.md) and the [weighted positive ladder](weighted-positive-ladder.md), both proved on the wider \([2/3,3/2]\). For the explicit small-degree radius the other input is the [ordinary all-degree theorem](https://github.com/blakestone-x/math/blob/f7ae413c69a14e39e2288e5605fd3c23d0a7aa76/Eulerian-matrix-powers/stability-lift/ordinary-eulerian-square-all-rows.md).

## 1. Weighted exact lower-cut index

Use the weighted cut selection established in the weighted upper/annular companion for all \(\lambda\in[2/3,3/2]\): with \(s=\sqrt{n/3}\), \(H\in[s-2,s]\), \(479H/500<I<H\), \(v=(n+1-I)/H\) and \(n/I=v+\log(H/\lambda)\), the chosen \(H\) has fractional part in \([.525,.875]\) and \(|I-1-j_0|\le.35\) for some integer \(j_0\). The old estimates \(56.9<v<2\sqrt n,\ (n+1)/v^2<2/5,\ I>16,\ n-s-4>1090\) are unchanged, and the required upper curvature bound is
\[
 \frac n{I^2}\le 3\left[\frac{19}{(479/500)\cdot17}\right]^2<\frac{41}{10}.
\]
The ordinary lower bound \(n/I^2\ge3\) also persists.

In the [ordinary winding and phase-index proof](https://github.com/blakestone-x/math/blob/cec9757bbff0b764803c2bd242eec516ecab44bf/Eulerian-matrix-powers/stability-lift/effective-lower-cut.md), replace \(T=v/(1+e^v)\) with \(T=\lambda v/(1+e^v)\) and the factorial pole argument by \(\lambda(u+iy)/(1+e^{-u})\). The normalized log ratio of the comparison weights \(w_j=(n-j)!(j+1)^nT^j\) becomes
\[
 \ell(x)= nD(x+3/2)-v-\log((n-x)/v)+\log\lambda-\log(1+e^{-v})
       = n(D(x+3/2)-1/I)+\log\frac{n+1-I}{n-x}-\log(1+e^{-v}).
\]
The last expression is **exactly** the ordinary one after its saddle substitution, not a perturbation estimate. The central Eulerian entry comparison depends only on \(j_0+1\le s+.35\) and \(n\). The far factorial tail uses only \(L=\log(n/T)\ge v\), which holds here since \(v<2\sqrt n,\ \lambda\le3/2\). Thus every closed coefficient-envelope and Rouché bound in the linked proof holds unchanged. The normalized complex evaluation remains \(w=-1+i\pi/v\) because the factor \(\lambda\) is in both the pole input and \(T\). In particular, for the continuous unwrapped weighted nearest pole phase \(\Theta\), the ordinary bound
\[
 \left|-\Theta(-v)/\pi-(n+1-j_0-H)\right|<11/100
\]
still applies with the identical log-radius/argument bound. The fractional part of \(n+1-j_0-H\) stays in \([1/8,19/40]\), so the exact lower phase label is \(M=n-N_I-N_H\), with \(N_I=j_0,\ N_H=\lfloor H-1/2\rfloor\). Neither this transfer nor its original proof requires the sign at the cut itself.

## 2. Outer negative side, on [2/3,3/2]

For \(12\le v\le2\sqrt n\), put \(T=\lambda v/(1+e^v)\), \(L=\log(n/T)\), and \(\omega=\sqrt n\). We transfer the [ordinary outer negative modulus proof](https://github.com/blakestone-x/math/blob/87262df8e04b4ab2c945a22fc1dac3c35889a455/Eulerian-matrix-powers/stability-lift/effective-negative-window-12.md). The adjusted bounds are
\[
 L>16.1,\quad L/\omega<2.1,\quad (L-v)/\omega<.22,\quad L-.2>15.9.
\]
The first uses \(12+\log(1121/18)>16.1\). For the second maximize in \(v\) at \(2\omega\), then use the decreasing \(\log(3\omega/4)/\omega\), with \(\omega\ge33\) and \(\log(99/4)<3.22\). The small \(e^{-2\omega}\) contribution is \(<.001\) in the numerator, so this is less than \(2.1\). For the third use \(L-v<\log n\) by \(v\ge12,\ \lambda\ge2/3\), then the decreasing \(\log n/\sqrt n\). All of these elementary comparisons follow with the same positive \(v\)-derivatives as in the linked proof.

The zero of the continued log ratio is still below \(n/15\), with \(R=r+1\le n/(L-.2)\) and \(\sigma=R/\omega>.44\). In the local derivative comparison the only changed bound is \(2/n\le .008/\sigma^2\), still valid because \(2/(15.9)^2<.008\). In the Eulerian lower core bounds, the previous upper error \(1.001v e^{1.12-.874v}\) is multiplied by at most \(3/2\); at \(v=12\) it is still \(<1/500\), and decreases thereafter. The far \(j>n/2\) factorial tail uses \(1+\log(2L)-.43L<-2\), still valid starting at \(L=16.1\) and decreasing, and \(j-j_0>.43n\), still a consequence of \(R/n\le1/15.9\). All variance-envelope, Poisson and fixed lattice replay inequalities in the original proof therefore remain
\[
 V<3n/(L-.2)^2,\qquad \eta<(53/50)n/(L-.2).
\]

In the relative pole formula \(\beta_i/v=\alpha_i/T\) with \(\beta_i=(1+e^v)\alpha_i/\lambda\); all shape functions are otherwise unchanged. The number of suppressing factors \(M_0=n-1-5\eta\) is \(>.665n\), by \(L-.2>15.9\). If the pole index \(b\) is odd and \(b\pi\le v/2\), the inherited log bound follows with the same coefficient \(9/20\):
\[
 \frac{11}{25}\frac{.665\, (3.14)^2}{5/4}
 - \frac{27}{2}\frac{11}{80} > \frac9{20}.
\]
Here \(L-.2\ge v\). Summation gives near mass \(<.50\), exactly as before. For the far poles \(b\pi>v/2\), the following four comparisons are all checked in the new exact replay, representing suppressing log magnitude minus positive-cost log magnitude, each divided by \(n\).

* If \(v\ge20\), then \(L-.2>v+2.2\) because \(n/(\lambda v)\ge \sqrt{1121}/3 > e^{2.4}\). As a result \(M_0>.76n\). The loss is at least \((11/25)(19/25)(9/50)\) and the gain is at most \((27/4)(3.82)/(22.2)^2\). This uses the decreasing \(\log(1+v^2/9)/(v+2.2)^2\) for \(v\ge20\); its derivative has the sign of \(v(v+2.2)/(v^2+9)-\log(1+v^2/9)<0\).
* For \(12\le v\le20,\ b\ge5\), the loss is at least \((11/25)(.665)\,24(3.14)^2/[400+25(3.14)^2]\) and the gain is at most \((27/4)(3.82)/(15.9)^2\).
* For \(b=3,\ 12\le v\le16\) or \(16\le v\le20\), the loss uses the corresponding upper \(v\) endpoint and \(M_0>.665n\). The gain uses \((27/2)(1.1)/(15.9)^2\) or \((27/2)(1.1)/(19.5)^2\), respectively, since \(\log(1121/24)>3.7\).

Each difference is \(>.005\). The prefactor integral bound gives the far relative mass at most \((2\sqrt n+1)e^{-n/200}<.26\), verified at the smallest \(n\) and decreasing. Thus the total remote mass stays below .76, sufficient for the integer phase signs.

## 3. Central negative side, on [999/1000,1001/1000]

Transfer the [ordinary central negative proof](https://github.com/blakestone-x/math/blob/20762bc923848c3a641ca56051a3395e448be565/Eulerian-matrix-powers/stability-lift/effective-central-negative.md) with \(T=\lambda v/(1+e^v)\). For \(1\le v\le12\) the original strict bounds
\[
 T<.28,\quad L>8.29,\quad L/\omega<.501,\quad (L-v)/\omega<.222
\]
hold on the stated narrower interval. The elementary unweighted maximum of \(v/(1+e^v)\) is \(v-1\) at the solution of \((v-1)e^v=1\), which is \(<.279\) since \(e^{1.279}>1000/279\); hence the weighted maximum is \(<.28\). For the upper bounds on \(L\) and \(L-v\), add \(<.00101\) to the original numerators at \(\omega=33\) and retain the same decreasing functions in \(\omega\). In \(1\le v\le4\) this also preserves \(L/\omega<.3\). All leading Gaussian slope and factorial tail bounds thus stay numerically unchanged. On \(4\le v\le12\) the original core Eulerian error has the extra factor at most 1.001 from \(T\); the exact checker still bounds it by .28 at \(v=4\). For \(1\le v\le4\) the bound \(T e^{.066v}<.32\) remains: use \(T<.28\) for \(v\le2\), and \(1.001v e^{-.934v}\) for \(v\ge2\), whose maximum there is at 2. The improved left-half error needs only \(T<.28\). Thus every original mean and variance bound persists.

For the 22 closed half-unit intervals \([a,b]\) in \([1,12]\), take the common lower tilt parameter \(B_*=\max(8.09,\,a+\log(1121/a)-.201)\) in place of the old \(B_*\); this covers the additive \(-\log\lambda\ge-.001\). The replay recomputes the same loss-minus-gain lower bound over each full interval using only rational log enclosures. Every bound exceeds .009; the smallest has lower millionths 9333. The prefactor sum thus gives the same upper mass \(<.001\) after the original \((8/9)\) factor. For \(0<v\le1\), weighted \(T\) is still increasing and below \(T(1)\), so the same \(\eta(T)<.133n,\ V\le\eta,\ M_0>.33n\) and loss/gain estimates apply. This gives the same mass \(<.31\); at \(v=0\) take the dominated limit as in the linked proof.

The companion JavaScript verifies the new arithmetic, including all 22 parameter cells, with rational Taylor bounds for exponential and logarithm. It is independent of the Eulerian finite rows; unchanged arithmetic inequalities are those certified by the linked ordinary modules.

## 4. Complete count, and explicit radius including finite degrees

For the interval in statement 1 and every \(n\ge1121\), §1 gives the lower-cut phase index \(M=n-N_I-N_H\). §§2–3 prove nearest-pair dominance all the way from that cut to \(u=0\), and the weighted positive module continues the alternating signs down to label 1. The ordinary splice proof applies because the weighted phase is strictly monotone and the positive overlap is certified. Hence there are at least \(M-1=n-N_I-N_H-1\) distinct sign-changing roots strictly below the first cut in log modulus. The weighted annular and upper modules together give at least \(N_I+N_H-1\) sign-changing negative roots strictly above this cut, in disjoint intervals. The \(n-2\) distinct nonzero sign-changing roots and the simple zero at the origin leave at most one more degree. Real conjugation and the nonnegative coefficients then force all \(n\) roots to be simple and real, as in the ordinary all-degree proof. This proves statement 1.

For statement 2, use the [weight-one neighborhood determinant argument](weighted-square-weight-one-neighborhood.md) with the now quantified weighted threshold \(N=1121\), choosing the new eventual interval \([.999,1.001]\). For \(n<N\) the ordinary theorem at \(\lambda=1\) makes the quotient discriminant a nonzero integer there; on \(|\lambda-1|=1\) the bound \(B=N^N(2^N(N!)^2)^{2N}\) bounds it uniformly. Since \(N<2^{11}\) and \(N!\le N^N\),
\[
 B\le 2^{11N+46N^2}=2^{57\,817\,817}.
\]
Consequently the radius \(2^{-57\,817\,819}\) is no larger than \(1/[2(B+1)]\) and lies below .001. The Taylor/Cauchy argument prevents a discriminant zero for every smaller degree in that interval, with no need to run another finite-row census. The origin remains simple because the quotient constant coefficient is strictly positive and the quotient is monic of fixed degree. This proves statement 2.
