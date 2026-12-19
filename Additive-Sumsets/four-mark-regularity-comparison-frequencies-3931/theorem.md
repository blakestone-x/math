# Exact comparison frequencies for sumset and curve regularity

December 19, 2026 UTC. Independently internally audited.

Choose uniformly from \(0<p<q<b\) with \(\gcd(p,q,b)=1\), with \(b\) running through all integers. For \(A=\{0,p,q,b\}\) let \(\sigma\) be sumset regularity with the middle interval required, and let \(\mathrm{reg}\) be Castelnuovo–Mumford regularity of the coordinate ring of its projective monomial curve. Then
\[
\begin{aligned}
\lim\Pr(\sigma>\mathrm{reg})&=1-9/\pi^2,\\
\lim\Pr(\sigma=\mathrm{reg})&=1-3/\pi^2,\\
\lim\Pr(\mathrm{reg}=\sigma+1)&=12/\pi^2-1.
\end{aligned}
\]
These are approximately 8.81%, 69.60%, and 21.59%, respectively. On the positive-gap event the conditional law of \((\sigma-\mathrm{reg})/\sqrt b\) converges to the strictly positive random chart variable described below. It is not a universal constant or a uniform positive lower bound.

Use the conventions and deterministic results of [Chaudhary–Khandelwal, Definition 2.2, Proposition 2.6 and Theorem A](https://arxiv.org/html/2610.24121v1). Their theorem gives exact equality on non-Cohen–Macaulay four-mark curves and supplies the ACM defect formula; their counterexamples and unbounded-gap constructions are prior work. [Batch 3828](../random-permanent-onset-and-regularity-3828/theorem.md) gave the scaled joint law in the interval-sampling model; such a law alone does not decide the probabilities of exact comparisons. The [fixed-degree Haar chart of 3830](../four-mark-cohen-macaulay-density-3830/theorem.md), based on [Lee–Marklof](https://arxiv.org/abs/1609.00525), has limiting ACM mass \(3/\pi^2\).

## Integer corners and transfer of exact signs

In the strict signed basis \((a,-w),(-c,d)\), use integer parameters first. A representative of each residue in the nonnegative orthant lies in the half-open L shape
\[
[0,a)\times[0,d)\ \setminus\big([a-c,a)\times[d-w,d)\big).
\]
Set \(x=p/b,\ y=q/b,\ l(i,j)=xi+yj,\ u(i,j)=(1-x)i+(1-y)j\). On the strict ACM chart the L shape minimizes both costs simultaneously in each residue. All of \(l,u,l+u\) have positive coordinate coefficients, so their maxima over its integer points occur among the two upper corners
\[
 V=(a-1,d-w-1),\qquad W=(a-c-1,d-1).
\]
By the ACM formula, the defect is \(E=b(\max l+\max u-\max(l+u))\) and
\[
 \sigma-\mathrm{reg}=\left\lceil(E+2)/b\right\rceil-2.
\]
Here \(\max(l+u)=\mathrm{reg}\). In particular a common maximizing corner gives \(E=0\) and \(\sigma=\mathrm{reg}-1\) exactly. The two differences between corner costs are \(xc-yw\) and \((1-x)c-(1-y)w\). They have opposite signs exactly if \(x/y<w/c<(1-x)/(1-y)\). In that case \(E/b\) is the smaller of their absolute values, by subtracting the maximum of the combined costs from the sum of their maxima.

Now divide the basis coordinates by \(\sqrt b\). At a generic limiting lattice and interior weights, the chart and its lifted basis are stable over local neighborhoods of the lattice quotient. The strict ACM inequalities or one of their strict reversals, and the two corner signs, persist eventually under convergence within such a chart; the equality walls have joint Haar-and-weight probability zero. For straddling corners the ceiling changes the gap by a bounded additive amount relative to \(E/b\). Thus along a coupled convergent sequence its scaled gap tends to the minimum of the two absolute cost differences evaluated in the normalized chart, which is strictly positive. On strict nonstraddling ACM charts the opposite comparison holds exactly already in the discrete problem; outside ACM use the exact non-ACM equality. Joint weak convergence, coupled in these local coordinates, and bounded convergence of the comparison indicators now give the unscaled event probabilities. The same argument with bounded continuous tests and the straddle indicator gives the stated conditional scaled law.

## Haar volume

Write \(A_0=x/y,\ B_0=(1-y)/(1-x),\ P=A_0B_0\). With \(r=w/a,\ s=c/d,\ z=a/d\), the ACM range is \(0<r<A_0,\ 0<s<B_0,\ s<z<1/r\); the density is \((2\zeta(2)z(1-rs)^2)^{-1}\). Straddling adds \(sA_0/r<z<s/(rB_0)\), strictly inside the full \(z\) interval. Its logarithmic width is \(-\log P\). Integrating \((1-rs)^{-2}\) over the ACM rectangle gives \(-\log(1-P)\). The conditional straddle probability in the joint limiting law is therefore \(\log P\log(1-P)/(2\zeta(2))\).

Ordered uniform weights have density 2 on the triangle. The substitution \(x=Py/[1-(1-P)y]\) yields the density
\[
 2\int_0^1\frac{y(1-y)}{[1-(1-P)y]^2}\,dy
 =2\sum_{m\ge1}\frac{m(1-P)^{m-1}}{(m+1)(m+2)}.
\]
Differentiating the beta integral once in each parameter at \((1,m)\) gives
\(\int_0^1(1-P)^{m-1}\log P\log(1-P)\,dP=H_m/m^2-(\zeta(2)-H_m^{(2)})/m\).
The series for the density can be integrated termwise against the nonnegative log product. The two resulting positive sums, before the factor 2, are
\[
 \sum_{m\ge1}\frac{H_m}{m(m+1)(m+2)}=\frac{\zeta(2)-1}{2},\qquad
 \sum_{m\ge1}\frac{\zeta(2)-H_m^{(2)}}{(m+1)(m+2)}=1-\frac{\zeta(2)}{2}.
\]
Indeed summing the first denominator from \(m=j\) gives \(1/[2j(j+1)]\); summing the second denominator from \(m=1\) to \(j-1\) gives \(1/2-1/(j+1)\). Use \(\sum_{j\ge1}[j^2(j+1)]^{-1}=\zeta(2)-1\) in both. Thus the expected log product is \(2\zeta(2)-3\) and the straddle mass is \(1-9/\pi^2\). Subtract it from the ACM mass \(3/\pi^2\) for the common-corner probability. The remaining \(1-3/\pi^2\) is exact equality in the limit. No effective rate, priority, or external peer-review claim.

## Exact replay

Run `node check.cjs` for 8,378 strict charts through degree 80, plus the separate positive-gap witness \(\{0,375,548,1056\}\), whose \((\mathrm{reg},\sigma)\) is \((55,56)\). The checker independently enumerates residues and both costs through 18,248,260 interior-exponent cells including the witness. The proof of the asymptotic law is analytical.
