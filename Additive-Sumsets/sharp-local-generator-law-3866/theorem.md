# Sharp local probabilities for the limiting four-mark generator law

December 19, 2026 UTC. Independently cold-audited. For the limiting number \(G\) of minimal equations of the primitive four-mark projective monomial curve, let \(p_n=\Pr(G=n)\), as in [3835](../fixed-degree-monomial-curve-betti-law-3835/theorem.md). Then
\[
 p_n=\frac{12}{\pi^2 n^2}+O\!\left(\frac{\log n}{n^3}\right)\qquad(n\to\infty).
\]
This is a local statement about the limiting law, not a growing-index assertion at finite degree. Differencing a survival equivalent alone would not establish it.

## Unfolding the two endpoints

Use the path of \(n-3\) quadrangles for \(n\ge5\) and reflection in [3856](../exact-entire-four-mark-generator-law-3856/theorem.md). We count the endpoint with the first pair of ratios straddling one in expectation, not necessarily literally one such endpoint per path. The resulting mass is \(p_n\). Put \(D=n-4\). The second pair \((k,t)\), \(0<k<t\), splits at the mediant in precisely one depth-\(D\) Stern--Brocot interval. The density of that endpoint chart before division by \(\zeta(2)\) is
\[
 \rho(k,t)=\int_1^\infty\frac{\int_{t/s}^{(t+1)/(s-1)} K((t-k)/(s+k),v)\,dv}
 {(s+t)(s+k)^2}\,ds,\qquad
 K(u,v)=\int_0^1\frac{y(1-y)}{(uy+v(1-y))^2}\,dy.
\]
Indeed the chart measure from 3856 is \(ds\,dt\,du\,dv\,K(u,v)/(s+t)^2\); the other ratio \(h=(sv-t)/(1+v)\) lies in \((0,1)\) on the indicated \(v\)-range, and changing from \(u=(t-k)/(s+k)\) to \(k\) multiplies by \((s+t)/(s+k)^2\). Reflection exchanges the two endpoint types and preserves the law, so there is no factor of two or path-length factor in this chart.

## Density on bounded strips

For \(0<u<v\), splitting the \(y\) integral at \(1-y=u/v\) gives \(K(u,v)\ll v^{-2}(1+\log(v/u))\). Indeed if \(u/v\le1/2\), the denominator before squaring is at least \(u/2\) on the first short interval and at least \(v(1-y)\) on the other; when \(u/v>1/2\) it is at least \(v/2\). Set \(v_0=t/s\), \(v_1=(t+1)/(s-1)\); integration then gives an upper bound
\[
 v_0^{-1}\min(1,(v_1-v_0)/v_0)(1+\log(v_0/u))
\]
times an absolute constant. For \(s\ge2\) use \((v_1-v_0)/v_0=(s+t)/(t(s-1))\). The integrand in \(s\) is then at most
\[
 \frac{C}{t^2(s+k)^2}\left[1+\log\frac{t}{t-k}+\log(1+k/s)\right].
\]
For \(t\ge k\ge1\) its integral is \(O((1+\log(t/(t-k)))/(t^2 k))\) by \(s=kw\); the integral of \(\log(1+1/w)/(1+w)^2\) is finite. On \(1<s<2\) use the minimum bounded by 1; this part is at most \(C(1+\log(t/(t-k))+\log(1+k))/(t^2k^2)\). Thus the same bound controls all of \(\rho\). For \(0<k<t\le1\), using the minimum bounded by 1 at every \(s\ge1\) gives integrand \(O((1+\log(2t/(t-k)))/(t s^2))\), yielding \(\rho\ll t^{-1}(1+\log(2t/(t-k)))\). Under inversion \((k,t)\mapsto(1/t,1/k)\) the Jacobian is \(1/(k^2t^2)\) in the new coordinates, so the inverted density obeys the same large-coordinate bound up to an absolute factor and the harmless 2 in the logarithm.

Every non-extreme interval in the right half belongs to a unique root strip \((m,m+1)\), \(m\ge1\), entered at depth \(m+1\); inversion gives the corresponding left half. On either, the translated residual (ordinary unit-interval Stern--Brocot) depth is \(d=D-m-1\). The density on the strip is bounded by
\[
 \frac{C}{m^3}\bigl[1+\log(m+1)+\log(1/(t-k))\bigr].
\]

## A summable bound at every depth

For a unit-interval Stern--Brocot cell at depth \(d\), the endpoint denominators \(q,s\) give length \(1/(qs)\). With \(Q=q+s\), the split rectangle has area equal to the cell length divided by \(Q^2\). The average log singularity \(\log(1/(t-k))\) over the rectangle is at most \(1+2\log Q\): bound using the distance to the mediant of the coordinate on the longer child side, whose length is at least \(Q^{-2}\), and integrate its log.

We claim the sum of cell length times \((1+\log Q)/Q^2\) is \(O(\log(d+2)/(d+1)^3)\). Indeed \(Q\ge d+2\). For \(1\le M\le c d\) with fixed sufficiently small \(c>0\), cells with \(Q\le 2Md\) descend from midpoint-depth ancestors with a smaller denominator at most \(5M\): each remaining step increases \(Q\) by at least the ancestor's minimum denominator, which never decreases thereafter. The other ancestor denominator is \(\gg d\). Each reduced endpoint of denominator \(q\le5M\) belongs to at most two ancestors and there are \(O(q)\) such endpoints. Their total length is \(O(M/d)\) by summing \(O(q)/(qd)\). On a dyadic band \(Md\le Q<2Md\), its contribution is consequently \(O(\log(2Md)/(d^3 M))\). Summing dyadic \(M\) up to constant times \(d\) gives \(O(\log(d+2)/(d+1)^3)\). Above these bands \(Q\gg d^2\), so total cell length at most one gives \(O(\log(d+2)/(d+1)^4)\); increase the constant for small depths. This also bounds the log-free area. Convolving with \((1+\log(m+1))/m^3\) over \(m+d=D-1\) gives \(O(\log(D+2)/(D+1)^3)\) by splitting at the midpoint and using summability on either short side. Thus the whole interior mass is a lower-order correction.

## The two exact extreme cells

Set \(A=D+1\) and let \(V(a,d')\) be the continuous rational-log corner primitive of 3856:
\[
 V(a,d')=\frac{d'^2}{2(a-d')}\log(d'/a)
       +((a+d')/2-1)\log(1-d'/a),\quad
 V(a,0)=0,\quad V(1,1)=-1/2 .
\]
For the left cell \([0,1/A,1/(A-1)]\) its mass before division by \(\zeta(2)\), from the two rectangles, is
\[
 [A(V(1,1/A)-V((A+1)/A,1/A))+V(A,1)-V(A+1,1)]/(A+1).
\]
For the right cell \([A-1,A,\infty]\) the corresponding value is
\[
 \begin{aligned}
 &\bigl[V(A,1)+V(1,1/A)-V(A,1/A)\bigr]/A\\
 &\quad -V(A+1,1)/(A+1)-V((A+1)/A,1)/[A(A+1)].
 \end{aligned}
\]
Substitution of \(V\) and expansion of \(\log(A^2-1)=\log(A-1)+\log(A+1)\) cancel \(\log(A-1)\) in each. Both masses equal
\[
 E_D=\frac{\log(A+1)}A-\frac{A\log A}{A^2-1}
     =\frac{\log(1+1/A)}A-\frac{\log A}{A(A^2-1)}
     =\frac{1}{D^2}+O(\log(D+2)/(D+1)^3).
\]
Together with the interior bound and division by \(\zeta(2)\) this yields the theorem. The earlier survival coefficient is recovered by summation, not assumed.

**Verification and prior art.** Run `node check-local-extremes.cjs`: matches the two exact corner expressions to the original rectangle integrals and to \(E_D\) by prime-log coefficient arithmetic through depth 20. An independent audit rederived the chart normalization, each extreme mass and the split sum; a separate dominated-convergence calculation also gives each extreme's leading constant. Credit the finite-resolution and continued-fraction antecedents in 3856 and [Roberts's 2015 abstract](https://mast.queensu.ca/~ggsmith/Seminar/Winter2015/roberts.pdf). Targeted searches found the continued-fraction heuristic and finite computation, not this exact local law. No claim of priority, Lean verification or external review.
