# Independent audit of the complex escape and Picard argument, 26 December 2026

I checked Multiplier/picard.tex against the outgoing-trajectory construction in analytic.tex and the Fourier obstruction in derivatives.tex. I looked in particular for a failure of analytic continuation between different escaping components, accumulation of finite-time singularities, cancellation at a first hit, and dependence on the type of singularity. I found no substantive gap under the stated single-valued extension hypothesis.

## Hypotheses and examples

The original real transform has a holomorphic germ near every real \(s>d\), since its Laplace argument is strictly positive there. The extension agrees with these germs. In particular \(\sigma\) and the real outgoing coordinates cannot be nonremovable singularities. Holomorphy at infinity gives \(\omega(s)=m+O(1/|s|)\) in all directions.

* At \(d>0\) with finite support, \(\omega(s)=m\sum_{k=1}^K p_k(1-d/s)^k\) with \(p_K>0\). The leading \(s^{-K}\) coefficient is nonzero, giving a pole at zero.
* For \(d=0\) with finite support, \(\omega(s)=m\sum_z p_z e^{-z/s}\) is single-valued off zero and holomorphic at infinity. It tends to zero along \(s\downarrow0\) and grows unboundedly along the negative real axis as \(s\uparrow0\). Hence zero is nonremovable. No rationality or integer condition on these finitely many positive costs is needed.
* For exponential deductions of mean \(b>0\) with exponential inputs, \(\omega(s)=ms/(s+b)\), with pole at \(-b\). For geometric deductions in positive lattice units, \(\mathbb P(Z=kd)=p(1-p)^{k-1}\) gives \(\omega(s)=mp(s-d)/(ps+(1-p)d)\), with pole at \(-(1-p)d/p\), including zero when \(p=1\). Both are regular at infinity. A nonconstant rational transform regular at infinity must have at least one finite pole. The geometric example refers to \(d>0\), as indicated by the lattice qualification.
* The argument applies whenever the stated extension exists. It does not infer this extension from the logarithmic moment alone. A finitely supported law only needs to be admissible at the spacing under consideration.

## Complex escape

At a finite stage \(j\) with \(|u_j|\ge R>0\), all preceding ordinary coordinates since the chosen start are nonzero. Let \(i\) be the last step through \(j\) such that \(|s_i|\le M\). The bounded initial point ensures that such a step exists, including the case \(i=j\). For \(1\le k\le j-i\), the ratio \(u_{j-k}/u_j\) is exactly the product of the \(k\) reciprocal multipliers at the last \(k\) first coordinates, all outside the disk of radius \(M\).

For \(r=(1+m)/2\), take \(M\) large so that \(|1/\omega|\le1/r\) and \(|1/\omega-1/m|\le C/M\) there. Telescoping each product gives a difference from \(m^{-k}\) at most \(C k r^{1-k}/M\). The sum in \(k\) is finite uniformly in the length of the segment. Since \(a\sum_{k=1}^{j-i}m^{-k}=1-m^{i-j}\), the ratio \(s_j/u_j\) equals this nonnegative real number plus \(s_i/u_j\) and an error bounded by \(C'/M\). This step rules out a possible complex cancellation between \(s_j\) and \(a u_j\). Choosing the error below \(a/4\) and \(M/R<a/4\) gives
\[
  |s_{j+1}|/|u_j|\ge a+1-m^{i-j}-a/4-M/R\ge a/2 .
\]
Thus \(|s_{j+1}|>M\), and \(|u_{j+1}|\ge r|u_j|\). The argument iterates with the same constants.

The deviations of the remaining normalized multipliers from one sum in absolute value to at most \(C''/R\), by the geometric lower bounds on \(|s_{j+k}|\). The product consequently differs from one by at most \(\exp(C''/R)-1\), proving both inequalities in the manuscript. To justify holomorphy at the exact threshold, choose the constants first for the initial bound \(B_0+1\) and for threshold \(R/2\), then use \(R\) for the test. All finite iterates through step \(j\) remain defined in a neighborhood of the initial point by continuity, and \(|u_j|\) there remains above \(R/2\). The subsequent convergence is uniform on this neighborhood, so the limiting energy is holomorphic even at the threshold. This argument does not require selecting the same last small index \(i\) for different nearby points.

## Countable deletion and continuation

Let \(V\) be any disk of finite radius centered at zero. The negative-time construction uses a uniform bound on \(|t|\), since the contraction for the reciprocal trial point is inside \(|u-j|\le C\log j\) for large \(j\) even on all of \(V\). The summable trial errors and weighted Lipschitz products remain uniform there. It suffices to stop this construction at a sufficiently negative index \(i_0\). The estimates give \(s_{i_0}\) uniformly near the regular point \(\sigma\) and \(u_{i_0}\) uniformly asymptotic to a positive constant times \(|i_0|^{-2}\), so both initial exclusions hold.

Define \(D_{i_0}=V\), and recursively let \(D_j\) be \(D_{j-1}\) with the inverse image \(s_j^{-1}(\Sigma)\) removed. At this stage \(s_j=s_{j-1}+a u_{j-1}\) is already holomorphic on \(D_{j-1}\). By induction \(D_{j-1}\) is open with countable complement relative to \(V\), and contains the real diameter. It is connected because the disk minus a countable set is joined by polygonal paths. Real strict ordering therefore makes \(s_j\) nonconstant on the whole domain. The inverse image of each point of \(\Sigma\) is discrete and closed relative to \(D_{j-1}\), hence countable. The new domain \(D_j\) is open, and \(V\setminus D_j\) is relatively closed and countable. Accumulation of later preimages at previously deleted points causes no problem for this induction.

The entire candidate \(f\) is positive on the real axis and its zeros are discrete. Hence \(V'=(\bigcap_{j\ge i_0}D_j)\setminus f^{-1}(0)\) has countable complement and includes zero. Two points of \(V'\) can be joined by two straight segments in \(V'\) by choosing the intermediate point in \(V\) outside the countable collection of lines from either endpoint through a deleted point. The lines have zero planar measure, and convexity keeps the segments inside \(V\). The argument does not need \(V'\) to be open or its complement to be relatively closed after the infinite union.

The crucial continuation takes place on a finite-stage open set. On the chosen compact path, \(\delta=\min |f|>0\). Choose one sufficiently large \(J\) so that \(2m^{-J}R<\delta\) and \(|u_J(0)|>R\). Let
\[
                  U_J=D_J\cap\{|u_J|>R\}.
\]
The escape estimate gives a single holomorphic limit of the normalized iterates on \(U_J\), locally uniformly. On the connected component containing zero this limit equals \(f\) by agreement on a real interval and the identity theorem. Up to a putative first crossing of \(|u_J|=R\), the path stays in that component. Every point of the path lies in \(D_J\), so there is no finite-stage domain failure before the crossing. At a crossing the local convergence at the threshold shows that the limit still agrees with \(f\), contradicting \(|f|\le2m^{-J}R<\delta\). Thus the entire path is in the component. This proves escape and equality at every point of \(V'\) individually. It does not assume that an arbitrary escaping set is connected. The selected \(J\) may depend on the path.

## First hits, zeros and Picard

For each fixed \(j\ge i_0\), the escape lower bound at step \(j\), wherever the threshold is reached, gives
\[
                 |u_j(t)|\le\max(R,2m^j|f(t)|),\quad t\in V'.
\]
This is a local bound around every point of \(V\), independent of the path and the later index used for continuation.

At a first singular hit for any given parameter, the preceding states are holomorphic on a neighborhood and \(u_{j-1}\ne0\), since a zero there would imply \(s_j=s_{j-1}\notin\Sigma\). Shrink the neighborhood to bound \(|u_{j-1}|\) below and keep \(s_j\) away from the other singular values. The nonconstant holomorphic map \(s_j\) sends every such neighborhood onto a set containing a neighborhood of the hit value. A nonremovable isolated singularity of \(\omega\) is unbounded on every punctured neighborhood by the removable singularity theorem. The product \(u_{j-1}\omega(s_j)\) is therefore arbitrarily large at points where it remains holomorphic. Openness of the strict large-value condition and density of \(V'\) contradict the fixed-step bound. This excludes poles and essential singularities alike.

At a first zero of \(u_j\), the multiplier vanishes at the corresponding \(s_j\). A small disk about that first-coordinate value has \(|\omega|<1/2\). On a parameter neighborhood the starting \(s_j\) lies in the concentric half-disk and \(2a|u_j|\) is smaller than half the radius. Inductively the total future displacement is bounded by \(a|u_j|\sum_{k\ge0}2^{-k}\), so the orbit stays bounded there. That neighborhood must meet \(V'\), contradicting escape. This also covers possible coincident zeros of the proposed entire \(f\) at the original parameter.

Finally the fixed-index states patch on overlapping disks via their real values, and the real time shift extends by the identity theorem. For \(\zeta\in\Sigma\) the quotient \((s_0(t+1)-\zeta)/(s_0(t)-\zeta)\) is entire and nonzero. It omits one because its numerator minus denominator is \(a u_0(t)\), which never vanishes. Little Picard makes it constant. Along the real axis as \(t\to-\infty\), both first coordinates tend to \(\sigma\ne\zeta\). Thus the constant would be one, a contradiction.

The relation between \(\mathcal H\) and \(m^{-t}f_m(t)\) is a real translation, reflection and multiplication by a positive constant. Finite Fourier support would therefore make \(f_m(t)\) an exponential times a trigonometric polynomial, an entire function. The established Fourier obstruction to local Gevrey order three then applies. The argument does not require a lower bound on the size of any individual oscillation.

## Build

The checked picard.tex had SHA-256 digest 8b3ffacc61b407ef8ea80df2e6abe653d07c3aa35356d7ca6e2e3c143caa2285. A two-pass standalone build in an isolated output directory produced 34 pages without unresolved references, duplicate labels, overfull boxes or TeX errors. One bibliography paragraph had an underfull box warning.
