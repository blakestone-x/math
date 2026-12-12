# Broad weighted central negative-coordinate Eulerian pole window

For every integer \(n\ge1121\) and \(\lambda\in[2/3,3/2]\), the sum of the positive remote pole magnitudes divided by the nearest positive pole magnitude stays strictly below one on the full interval \(-12\le u\le0\), where \(u=-\log(-X)\). This **replaces** the narrower \([999/1000,1001/1000]\) central-negative §3 of the [weighted effective-neighborhood note](weighted-effective-neighborhood.md). Its lower-cut index, outer negative window, positive ladder and upper/annular counts already hold throughout this broader weight interval. Consequently all \(n\) zeros are simple and real for \(n\ge1121\) on \([2/3,3/2]\). It does not extend this numerical weight band to all \(n<1121\); the much smaller explicit all-degree radius from the weighted effective-neighborhood proof continues to hold.

We retain the notation and pole estimates of the [ordinary central negative window proof](https://github.com/blakestone-x/math/blob/20762bc923848c3a641ca56051a3395e448be565/Eulerian-matrix-powers/stability-lift/effective-central-negative.md). The two changes are a three-term Eulerian lower bound on the tilted coefficient core and a varying upper variance bound across the same 22 half-unit intervals. The new exact rational checker handles these modifications and all the altered constants.

## 1. Broad-weight tilt slopes and tails

For \(1\le v=-u\le12\), set \(\omega=\sqrt n,\ T=\lambda v/(1+e^v),\ L=\log(n/T)\). The unweighted maximum of \(v/(1+e^v)\) is \(<.28\), so \(T<.42\) and \(L>7.88\). It is decreasing for \(v\ge1.5\). The bounds
\[
 L/\omega<.51,\qquad (L-v)/\omega<.235,\qquad
 L/\omega<.302\ \text{if }1\le v\le4
\]
follow from the original endpoint argument with \(\log(3/2)<.406\) added to the upper log load, and using \(\omega>33.4\) rather than \(\omega\ge33\). At \(\omega=33.4\), the relevant upper log bounds are \(\log(\omega^2/12)<4.54,\ \log(\omega^2/4)<5.64,\ \log\omega^2<7.02\), with the same \(e^{-12}<.001,\ e^{-4}<.019,\ \log(1+e^{-1})<.314\). The corresponding \(\omega\)-ratios decrease thereafter. For fixed \(n,\lambda\), the upper \(L\) on each indicated interval ending at 12 or 4 is attained at that right endpoint: the function \(v/(1+e^v)\) is unimodal and is smaller at the right endpoint than at 1.

The earlier conditioned weights and continued log-ratio \(\ell(x)=n\log(1+1/(x+1))-L+\log(n/(n-x))\) retain their form. Their continuous zero \(r\) now lies below \(n/7.5\), since at that point \(\ell<7.5-7.88+\log(15/13)<0\), and \(\ell\) is positive at zero and decreasing until \(n/2\). The log correction there is \(<.2\). Writing \(R=r+1,\ \sigma=R/\omega,\ m=r+1/2\), one gets the same \(n/L-1\le R\le n/(L-.2)\), and hence \(R/n<.131,\ \sigma>1.9\), and \(\sigma>3.28\) for \(1\le v\le4\).

The earlier Gaussian slope constants still hold. In the \(5\sigma+.5\) window, \(x+1<1.158R,\ x+2<1.174R\) from \(\omega>33.4,\sigma>1.9\); also \(1/(n-x)\le2/n\le[2/(7.68)^2]/\sigma^2\). Thus
\[
 -\ell'(x)\ge [1/(1.158\cdot1.174)-2/(7.68)^2]\,\sigma^{-2}> .7/\sigma^2.
\]
In the \(3\sigma+.5\) window, use \(x+1\ge R[1-(3+.5/1.9)/33.4]\) for the upper bound \(1.25/\sigma^2\). In the \(2\sigma+.5\) window for \(1\le v\le4\), use \(x+1\ge R[1-(2+.5/3.28)/33.4]\) for \(1.16/\sigma^2\), as before. All these windows fit in \(0<x<n/2\) from the \(R\) and \(\sigma\) bounds. If \(j_0\) is the nearest integer to \(m\), the original summation therefore bounds the comparison weights \(w_j/w_{j_0}\) above by \(e^{-.35(z^2-d^2)}\) for \(|z|\le5\) and at the first point beyond each boundary, for \(z=(j-m)/\sigma,\ d=(j_0-m)/\sigma\). The lower comparison envelopes remain \(e^{-.625(z^2-d^2)}\) on \(|z|\le3\), and \(e^{-.58(z^2-d^2)}\) on \(|z|\le2\) for \(v\le4\).

The original Gaussian-to-geometric tail gives \(<.009\sigma\) in the normalized upper second moment from the \(|z|>5\) tails extending through \(j=\lfloor n/2\rfloor\). For the remaining far right tail, the first integer after \(m+5\sigma\) is \(<.152n\), by \(R/n<.131\) and \(\omega>33.4\); this leaves \(>.347n\) geometric steps to \(\lfloor n/2\rfloor\), giving \(e^{-9\sqrt n}\) at the midpoint. The other endpoint \(n-1\) uses \(n-1-j_0>.865n\) and \(1+\log(2L)-.865L<-3\) at \(L\ge7.88\), so its upper weight is \(e^{-3n}\). The continued log-ratio is decreasing and then possibly increasing, exactly as in the original proof, and is negative at \(\lfloor n/2\rfloor\); its corresponding weights attain their maximum over the last half at one of these endpoints. This remaining tail again costs \(<.001\sigma\) in the second moment. All differentiations and geometric constants here reduce to the original formulas with the displayed numerical changes.

Use the original normalized upper lattice moment \(4.30\sigma\) and lower Gaussian masses \(2.23\sigma\) on the \(3\)-core, \(2.17\sigma\) on the \(2\)-core, and \(.81\sigma\) on its left half. The two small-core lower bounds originally used \(3.3\) for \(\sigma\); the exact checker recalculates the same endpoint and integral error bounds at \(3.28\) and retains both constants. Thus the upper normalized second-moment numerator about \(m\) is less than \([4.30 e^{.35/(4\cdot1.9^2)}+.01]\sigma<4.42\sigma\) in units of the central comparison weight, before dividing by the lower mass.

## 2. Improve the Eulerian core lower bound

For a core index \(j\) put \(k=j+1\) and \(x=(n+1)e^{-n/k}\). For \(1\le v\le4,\ |z|\le2\), the reciprocal estimate using \(j+1\le R+2\sigma+.5\) gives
\[
  n/k> L-.71-.066v
\]
because \(\rho=(2\sigma+.5)/R<2.153/\omega\), \((L-v)/\omega<.235\), and \(\omega>33.4\). On the left half \(j+1\le R+.5\), so the improved load is \(n/k>L-.247\), since \(L/\omega<.302\) and \(\sigma>3.28\). For \(4\le v\le12,\ |z|\le3\) the analogous \(\rho<3.264/\omega\) gives \(n/k>L-.968-.099v\).

In the \(2\)-core there is also a useful *lower* bound on \(k\), namely \(k-2>3\omega\). Indeed \(k\ge R-2\sigma-.5\); substituting \(R\ge\omega/.302-1\) makes \((k-2)/\omega\ge 1/.302-(2/.302+3.5)/\omega+2/\omega^2>3\). This allows an extra Bonferroni term when the first Eulerian alternating term alone is too wasteful. Let \(y=(n+1)(1-1/k)^n\le x\). In the exact Eulerian alternating formula divided by \(k^n\), the degree-two term is
\[
 \binom{n+1}{2}(1-2/k)^n
 =\tfrac12(1-1/(n+1)) y^2\left(1-\frac1{(k-1)^2}\right)^n
 > .44 y^2.
\]
For the inequality use \(\log(1-z)\ge-z/(1-z)\) and \(n/(k(k-2))<1/9\); the rational replay checks the endpoint coefficient. The third term is at most \(y^3/6\) by \(1-3/k\le(1-1/k)^3\). Successive absolute term ratios from the first term onward are at most \(x/(h+1)\) when advancing from term \(h\) to \(h+1\). All core \(x\) bounds fed into the checker satisfy \(x<1\). Thus retaining through degree three gives a valid lower bound, and it is at least
\[
 F(x)=1-x+.44x^2-x^3/6
\]
because this function is decreasing for nonnegative arguments. In the \(3\)-core for \(v\ge4\) retain just the bound \(1-x\).

## 3. Exact half-unit parameter boxes and conclusion

For each interval \([a,b]\subset[1,12]\) of width \(1/2\), use
\[
 B=\max(7.68,\ a+\log(1121/a)-.606)\le L-.2.
\]
Use the common upper \(T_*=.42\) for \(a=1\), and \(T_*=\min(.42,\,(3/2)a/(1+e^a))\) for \(a\ge1.5\), by monotonicity beyond the maximum. In the small core use the upper bounds
\[
 x_* =1.001 T_* e^{.71+.066b},\qquad x_{\rm left}=1.001T_*e^{.247}.
\]
In the larger-\(v\) core use \(x_*=1.001T_*e^{.968+.099b}\). The factor 1.001 covers \((n+1)/n\). Thus the normalized variance and tilt mean satisfy
\[
 V< K\sigma^2,\qquad \eta\le m+\sqrt K\,\sigma,
 \qquad
 K=\begin{cases}
 4.42/[2.17F(x_*)+.81(F(x_{\rm left})-F(x_*))],&a<4,\\
 4.42/[2.23(1-x_*)],&a\ge4 .
 \end{cases}
\]
In the first line, the left-half improvement applies on top of the lower mass available from the whole core. Here the upper moment about \(m\) bounds the variance about the actual mean, and also bounds its absolute displacement by Cauchy–Schwarz. The checker gives \(K<5.059571<5.3\) uniformly. It follows that \(\eta<1.07\,n/(L-.2)\), since \(\sqrt{5.3}/33.4<.07\).

The same positive-cost and negative-loss pole formula from the ordinary proof now gives the lower gap for each box:
\[
  \left(1-\frac1{1121}-\frac{5.35}{B}\right)
  \frac{4a^2}{9a^2+10}\frac1{1+b^2/(9(3.14)^2)}
  -\frac94\frac{K}{B^2}\log\!\left(1+\frac{b^2}{(3.14)^2}\right).
\]
The exact rational checker evaluates this with directed Taylor enclosures, including the \(B\), \(T_*\) and \(K\) bounds. All 22 gaps exceed .009, with minimum certified lower millionths 16898. Thus the original prefactor summation again bounds the relative remote mass by \(7e^{-.008n}<.001\) throughout \([1,12]\) in the \(v\) coordinate. For \(0<v\le1\), \(T\) is increasing, so \(\eta(T)\le\eta(T(1))<.14n\) by the mean bound and \(L-.2>7.68\). In particular \(M_0=n-1-5\eta>.29n\), \(V\le\eta\). The original small-\(v\) log-product comparison has nonpositive upper bound because \(.29(4/19)/(1+1/81)>(9/4)(.14)/9\), checked exactly. The prefactor bound yields remote mass \(<.31\); the limit at \(v=0\) follows as in the ordinary proof. This proves the claim uniformly on the full closed central interval. Combining the four broad weighted modules and the same parity/degree completion now proves \(n\ge1121\) on \([2/3,3/2]\).

**Replay.** The standalone arithmetic companion takes no weight, \(n\), or polynomial rows as inputs: its 22 boxes and endpoint constants are the entire replay. Run it with Node and compare its three recorded lines.
