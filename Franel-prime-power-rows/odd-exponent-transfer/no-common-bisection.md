# No common symmetric root-of-unity bisection of two scaled signed binomial-power rows

Let \(a\ge2\) be an integer, \(T>a\) an **odd integer**, \(m\ge2\) an integer, and \(w_1,\dots,w_a\) arbitrary roots of unity with \(w_i=w_{a+1-i}\). For \(V=1,T\) define
\[
 S_V=\sum_{i=1}^a w_i\sum_{k=0}^{V-1}(-1)^k\binom{aV-1}{(i-1)V+k}^m .
\]
**Theorem.** \(S_1\) and \(S_T\) are never both zero. There is no prime or conductor bound, no asymptotic parameter, and no exceptional triple. At even \(a\), \(S_T\ne0\) by itself, and that statement needs only unit modulus and symmetry of the phases.

In particular, a genuine depth-one odd signed Franel equality has **nonzero** parent and child moments. By [the explicit large-prime separate-vanishing reduction](large-prime-first-depth.md) it follows that at every odd multiplier and every prime \(p\ge8a^2\) there are no signed higher integer roots at depth one. The theorem does not preclude equality of two nonzero normalized moments, or imply that arbitrary unit phases in the odd-multiplier case satisfy the same result.

## Odd multiplier: preparatory facts

Write \(a=2b+1,\ n_V=aV-1,\ b_V(k)=2^{-n_V}\binom{n_V}{k},\ x_V=b_V(n_V/2)\) and \(c_{V,i}=b_V(iV-1)\) for \(1\le i\le b\). At width 1 the center outweighs all other terms when \(m\ge a/2\): the ratio at offset \(r\) to the peak is at most \(e^{-2r^2/a}\), by summing \(2\operatorname{atanh}((2s-1)/a)\ge2(2s-1)/a\). Thus the normalized off-center total relative to the central \(m\)-th power is \(\le2\sum_{r\ge1}e^{-r^2}\le2e^{-1}/(1-e^{-3})<1\). We may assume \(m<a/2\), equivalently \(m\le b\).

At \(T>a\), each left outer alternating block \(B_i\) of normalized \(m\)-th powers is positive and between \(c_{T,i}^m/2\) and \(c_{T,i}^m\). Indeed the probabilities are increasing on such a block, and convex by the consecutive second-difference test \((n_T-2k)^2>n_T+2\) at each interior center \(k\); here \(n_T-2k\ge T\) and \(T^2>aT+1\) for odd \(T>a\). Positive powers preserve convexity; the odd alternating sum is at least half its final entry by pairing second differences, and at most that entry by monotonicity. Successive earlier tips have ratio \(\le(i/(a-i))^T<e^{-2}\), from the \(T\) backward ratios and \(a-2i\ge1,\ T>a\). Consequently \(B_i>\sum_{k<i}B_k\) even at \(m=2\).

If the child vanishes, normalize the central phase to 1. **All other phases are then real signs.** To see this independently of conductor, take any common order \(L=\prod_\ell\ell^{r_\ell}\) for the normalized roots. Products of the usual power bases for the coprime prime-power cyclotomic fields form a rational basis of \(\mathbb Q(\mu_L)\): they span the compositum and their number is \(\prod_\ell\varphi(\ell^{r_\ell})=\varphi(L)\). In each local factor every root has only \(0,\pm1\) coordinates: reduce an exponent \(\varphi(\ell^r)+s\), \(0\le s<\ell^{r-1}\), using \(-\sum_{k=0}^{\ell-2}\zeta_{\ell^r}^{s+k\ell^{r-1}}\). The same coordinate property holds in the product basis. At a zero the central block has only its constant coordinate. Every other coordinate gives a signed \(0,\pm1\) combination of the rational \(B_i\), with common factor 2 by reflection. Strict superincrease makes nontrivial cancellation impossible. Thus every phase has only a rational coordinate, hence is \(+1\) or \(-1\).

The global alternating reference, matching the normalized central phase, has local coefficient \(\sigma_i=(-1)^{b+i-1}\) for both odd widths. Its absolute normalized moment \(J_V\) is the convolution at \(\pi\) of \(m\) copies of \(\cos(\theta/2)^{n_V}\) on the circle with normalized Haar measure (centered binomial Fourier coefficients). It is positive, since near equal angles \(\pi/m\) the integrand is positive. If no sign differs from \(\sigma_i\), no zero is possible. Otherwise let \(j\le b\) be the last mismatch, put \(c_V=c_{V,j},\ t=(a-2j)/a\), \(D(t)=((1+t)\log(1+t)+(1-t)\log(1-t))/2\), \(R=e^{-D(t)},\ G=\cos(\pi/(2m)),\ \lambda=m\log(R/G)\). At a child zero, pairing the last mismatch gives \(4B_j\) in modulus, with earlier corrections \(\le4c_T^m/(e^{2m}-1)\), so
\[
                           c_T^m<J_T<5c_T^m .                       \tag{1}
\]
At a parent zero, simply
\[
 J_1\le 4\sum_{i=1}^j c_{1,i}^m\le
             \frac{4c_1^m}{1-e^{-2mt}},                             \tag{2}
\]
since earlier adjacent single-entry ratios are at most \((j-1)/(a-j+1)\le e^{-2t}\).

We use the exact binomial-tip bounds, valid also at \(V=1\),
\[
          R^{aV}e^{-2\operatorname{atanh}t}\le c_V/x_V
                       \le R^{aV}e^{-t}.
\]
Indeed \(-\log(c_V/x_V)=2\sum_{s=1,3,\ldots,K}\operatorname{atanh}(s/(aV))\), \(K=(a-2j)V\). Comparing this increasing odd-index sum with its integral gives a difference between 0 and \(2\operatorname{atanh}t\); the integral is \(aVD(t)\). Subtract the increasing linear part \(s/(aV)\) before bounding the remainder below: that linear part alone exceeds its integral by \((K+1/2)/(aV)>t\). See also [809](tilted-entropy-ceiling.md). For even \(n=n_V\), Wallis gives \(\sqrt{2/(\pi(n+1))}\le x_V\le\sqrt{2/(\pi n)}\).

## Explicit two-lift lower bound, with no asymptotic remainder

Let \(n\ge200\) be even with \(2\le m\le n/2\). In the ordinary alternating convolution, restricting to the two lifts with sum angles \(+\pi,-\pi\) gives
\[
 J\ge 2\alpha\,G^{mn}\left(\sqrt{2/(\pi n)}\right)^m
                        \sqrt{\pi n/(2m)}G^{m-1},                  \tag{3}
\]
where \(\alpha=3/5\) for \(m\ge8\) and \(\alpha=1/4\) for \(m\le7\). The lifts are disjoint when all angles are represented in the principal interval: their real sums differ by \(2\pi\), and the last principal angle is unique once the other angles are fixed. They contribute equally by reflection.

For details use the positive lift centered at \(\theta_0=\pi/m\) and \(\phi(\theta)=\log\cos(\theta/2)\). At \(\theta_0+y,\ |y|\le d_0\), Taylor's integral remainder yields
\[
 \phi(\theta_0+y)\ge\log G+\phi'(\theta_0)y-y^2/(8G^2)
                -K(\theta_0|y|^3/6+|y|^4/24),
\]
provided \(|\phi'''(s)|\le K|s|\) on that interval. For \(m\ge8\) take \(d_0=1/2,\ K=1/5\): here \(|s|<0.9\), \(\sec^2(s/2)<5/4\) by \(\cos(0.45)\ge1-0.45^2/2\), \(|\tan(s/2)|\le(5/4)|s/2|\), and \(|\phi'''(s)|=\sec^2(s/2)|\tan(s/2)|/4\). For \(m\le7\) take \(d_0=1/3,\ K=1\): \(|s|<2,\ \cos1>1/2\), and \(\tan u/u\le\tan1<2\) on \(0<u\le1\) by convexity of tangent.

On the slice \(\sum_i y_i=0\) the linear terms cancel. The integral of the Gaussian weight of variance \(v=4G^2/n\) in the first \(m-1\) coordinates is \((2\pi v)^{m/2}/\sqrt{2\pi m v}\), by the independent Gaussian sum density at zero. Its normalized conditioned marginals have variance \(\le4/n\). The expected total Taylor penalty is at most
\[
 K\big(7\pi/(3\sqrt n)+2m/n\big),
\]
using \(\mathbb E|y|^3\le\sqrt{\mathbb E y^2\,\mathbb E y^4}<14n^{-3/2}\), \(\mathbb E y^4\le48n^{-2}\) and \(m\theta_0=\pi\). The lost probability outside the cube is at most
\(m\sqrt{2/\pi}\,[2/(d_0\sqrt n)] e^{-n d_0^2/8}\) by the two-sided Mills bound.

For \(m\ge8\), the penalty is \(<(0.52+1)/5=0.304\) and the lost probability is at most \((8/5)\sqrt n\,e^{-n/32}<0.06\); the last expression decreases from \(n=200\), where \(\sqrt{200}<15,\ e^6>400\). For \(m\le7\) the penalty is \(<0.52+0.07=0.59\), and the lost probability is \(<(12/5)e^{-25/9}<0.16\) using \(e^{25/9}>15\). These simple exponential inequalities follow also by positive Taylor sums. Since \(e^{-z}\ge1-z\), the surviving penalized Gaussian weight is at least \(1-\text{penalty}-\text{lost probability}>\alpha\) in both cases. Multiplying by Haar measure \((2\pi)^{1-m}\) and accounting for both lifts proves (3).

## Child spectral cutoff and all large multipliers

Assume \(a\ge33\), so \(T\ge35,\ n_T>2mT\). In (3) for the child, compare with \(c_T/x_T\le R^{aT}\). If \(G\ge R\), this gives \(J_T/c_T^m\ge 2\alpha\sqrt{\pi n_T/(2m)}G^{-1}>5\), as \(2\alpha\ge1/2,\ \pi T>105\), contradicting (1). Thus \(G<R\). The elementary inequality \(D(t)>-\log\cos t\) follows by \(\operatorname{atanh}t>\tan t\) on \(0<t<1\) (compare derivatives using \(\sin t<t\)). Therefore \(mt<\pi/2\), so \(2m\operatorname{atanh}t<5\) by \(\operatorname{atanh}t/t\le\operatorname{atanh}(4/5)/(4/5)<3/2\).

For the upper bound use the [single-width Fourier estimate proved in 811](resonance-third-depth.md): for \(n/m>1\),
\(J\le3G^{mn}(\sqrt{2/(\pi n)})^m\sqrt{\pi n/(2m)}\), by the global Gaussian bound on every odd-angle-sum lift. Wallis gives \((\sqrt{2/(\pi n)}/x_T)^m<2\), and \(G^{-m}\le2\) by log concavity of cosine on \([0,\pi/4]\). Using the lower tip inequality and \(J_T>c_T^m\) yields \(e^{\lambda aT}<5000\sqrt{aT/m}\) (the needed constant is at most \(12e^5\sqrt{\pi/2}<5000\)). As \(a<T\),
\[
       0<\lambda a<(9+\log T)/T
         <\begin{cases}2/5 & (a\ge33),\\ 2/25 & (a\ge201).\end{cases}       \tag{4}
\]
The ratio in \(T\) decreases; at \(T=35,203\) use \(\log35<4,\ \log203<6\).

If \(a\ge201\), (4) forces \(mt>1\). Otherwise \(t\le1/2,\ m^2D(t)\le m^2t^2/[2(1-t^2)]\le2/3\) by the entropy series; but \(m^2(-\log G)\ge\pi^2/8\), so \(m^2\log(R/G)>1/3\), whereas \((m/a)\lambda a<1/25\). Now use (3) on the parent \(n=a-1\ge200\), retaining the exact \(e^{-t}\) in its upper tip. It gives
\[
       J_1/c_1^m\ge 2\alpha\sqrt{\pi n/(2m)}G^{-1}
                                     e^{mt-\lambda a}.
\]
At \(m\ge8\) this exceeds \((6/5)(17/10)(12/5)>14/3\), using \(n\ge2m,\sqrt\pi>17/10,\ e^{23/25}>12/5\). At \(m\le7\) it exceeds \((1/2)\cdot6\cdot(12/5)>14/3\). However (2) is \(<4/(1-e^{-2})<14/3\) since \(e^2>7\). This excludes every \(a\ge201\) and all odd \(T>a\), not just primes.

## Exact finite analytic edge, with no truncation of the widths

For \(33\le a\le199\) odd and \(2\le m\le b\), use (4) independently of \(T\). Put \(A=a^a,\ B_j=j^j(a-j)^{a-j}\), and \(g=1-y^2/2+y^4/24,\ y=157/(100m)\). Since \(\pi>3.14,\ 0<y<\pi/(2m)\), the alternating Taylor bound gives \(G<g\). A possible \(j\) must satisfy
\[
                (5m-2)A<5m(2g)^a B_j,
\]
because \(A/[B_j(2G)^a]=(R/G)^a<e^{(2/5)/m}\le5m/(5m-2)\). The predicate holds on an initial segment since \(R\) increases strictly with \(j\). The [BigInt checker](verify-no-common-bisection.cjs) finds its last \(j_0\) or uses 0 if empty. With \(h_i=\binom{a-1}{i}\), it proves by **exact integer comparison** for every one of the 4,746 \((a,m)\) profiles that
\[
        \left|\sum_{i=0}^{a-1}(-1)^i h_i^m\right|
                   >4\sum_{i=0}^{j_0-1} h_i^m .
\]
No eligible \(j\) can satisfy the parent necessary bound (2). There are 294,246 possible outer indices excluded by parent dominance and 28,034 discarded by the spectral cutoff. Finally for odd \(3\le a\le31\), the child phase argument already proved all normalized phases real with no restriction on \(T\) beyond \(T>a\). Direct enumeration of all symmetric real signs normalized at the center, for every \(2\le m\le b\), checks 851,972 nonzero parent numerators. This covers all odd multipliers.

## Even multipliers

When \(a\) is even, the child alone cannot vanish. Let \(n=aT-1\) be odd, \(x\) its central peak, and take the left half ending at \(k_0=aT/2-1\). The center-out globally alternating half moment \(H=\sum_{s=0}^{k_0}(-1)^s b_T(k_0-s)^m\) satisfies \(H\ge x^m/2\) for every odd row index, by the [folded Fourier half-row inequality](four-rational-complete-787.md#alternating-local-parity). Its proof is independent of the representation of \(n\): on the \(4\pi\) circle the even anti-periodic \(m\)-fold convolution \(F\) of \(\cos(\theta/2)^n\) is nonnegative on \([-\pi,\pi]\). Its integral against \(1/(2\cos(\theta/2))\) over that interval gives \(H\), and replacing this kernel by \(\cos(\theta/2)/2\) gives \(x^m/2\) by the half-integer Fourier coefficient.

Match the central half-block phase to the centered reference, up to a unit scalar. All earlier half-block errors have coefficients of modulus at most 2. The first preceding tip is \(T\) positions left of the peak: its ratio to \(x\) is \(\prod_{s=1}^T (aT-2s)/(aT+2s)\le e^{-2(T+1)/a}<e^{-2}\), as follows by summing \(2\operatorname{atanh}(2s/(aT))\ge4s/(aT)\). When \(a=2\) there is no earlier block. Other outer tip ratios are \(<e^{-2}\) by the same backward block comparison. Their local alternating moments are bounded above by their own tip powers. The entire replacement costs at most \(2x^m e^{-2m}/(1-e^{-2m})<x^m/2\), so the twisted left half is nonzero. Reflection doubles it; this part requires no cyclotomic integrality.

[Recorded exact replay](no-common-bisection.out). This is a binomial-row result; no historical priority, arbitrary phase result at odd multipliers, or unrestricted Franel root classification is asserted.