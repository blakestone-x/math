# The sharp unconditional tail of the four-mark generator law

December 19, 2026 UTC. Independently cold-audited. Let \(G\) be the limiting number of minimal equations of a primitive four-mark projective monomial curve, in the all-integer fixed-degree model of [3835](../fixed-degree-monomial-curve-betti-law-3835/README.md). The normalized weights \(0<x<y<1\) have ordered-uniform law and are independent of the Haar lattice \(L\). Then
\[
             \lim_{N\to\infty}N\,\mathbb P(G\ge N)=\frac{2}{\zeta(2)}
             =\frac{12}{\pi^2}.
\]
[3841](../sharp-conditional-generator-tail-3841/theorem.md) gave the conditional equivalent at fixed weights and over compact weight windows. This argument controls the weight-degenerating regions and supplies the matching unconditional upper bound. It concerns the **limiting law**, not a two-parameter finite-degree probability or a logarithmic rate of growth of the finite-degree mean.

## Coordinates and the main sign count

Use the four linear forms
\[
 T(z)=\bigl(-(1-x)z_1-(1-y)z_2,\ z_1,\ z_2,\ -xz_1-yz_2\bigr),
 \qquad f_i(z)=(Tz)_i .
\]
Up to Haar-null exceptions for each weight pair, a generator corresponds to one pair \(\pm u\) with \(u\in L\setminus\{0\}\) whose fiber contains exactly the two points \(T(u)^+\) and \(T(u)^-\). This is the first Betti specialization of the squarefree divisor complex argument in 3835. Every such \(u\) is primitive in \(L\): an integer submultiple would give an intermediate fiber point. Null exceptions can be discarded jointly by Fubini.

Choose a shortest primitive basis vector \(v=r e\), \(\theta=\arg(e)\in[0,\pi)\), and the other basis vector \(w=r^{-1}Je+\tau v\), \(\tau\in[-1/2,1/2)\), where \(J\) is the positive quarter turn. Shortest-vector reduction gives \(r^4\le1/(1-\tau^2)\le4/3\) by comparing \(v\) with \(w\). Except on null ties these are standard modular reduced coordinates: the bound suffices, since vectors of transverse coefficient at least two have perpendicular length at least \(2/r>r\), and those of coefficient one are minimized in the reduced shear interval by \(w\) up to sign. All \(\tau\) are allowed for \(r<1\). The Haar measure is \(r\,dr\,d\theta\,d\tau/\zeta(2)\), using the normalized determinant-slice measure of [3830](../four-mark-cohen-macaulay-density-3830/theorem.md).

Write \(u=mw+n v\) with \(m\ge0\), choosing \(n>0\) when \(m=0\), and set \(U=T(u)\), \(V=T(v)\). Except at finitely many directions for each weight, every \(f_i(e)\ne0\). When \(m=1\) and each sign group of \(U\) contains both signs of \(V\), the fiber is exactly two points: for \(i\ge1\), \(U^++iU+jV\) fails on a negative coordinate of \(U\) for every \(j\), and for \(i\le-2\) it fails on a positive one. At \(i=0,-1\) the opposite \(V\) signs on the tight coordinates require \(j=0\). Let \(B\) count all of these split-sign generators. The permitted range of \((n+\tau)r^2\) is an open interval or empty, of length \(\ell(\theta;x,y)\) as in 3841. Therefore
\[
 \left|B-\frac{\ell(\theta;x,y)}{r^2}\right|\le 2
\]
uniformly, without a weight-separation assumption. The angular calculation in 3841 gives
\[
 \int_0^\pi \ell(\theta;x,y)\,d\theta
     =2\log\frac{y(1-x)}{x(1-y)} .
\]
Its mean over the ordered-uniform weights is 4: the mean of \(\log(y/x)\) is 1 by integrating \(x\) uniformly over \((0,y)\), and reflection gives the other 1 inside the logarithm.

## An integrable bound for all other generators

Put \(E=G-B\ge0\), and let \(\delta=\min(x,y-x,1-y)\). There is a uniform bound \(m\le C/\delta\) for any generator in the reduced coordinates, with absolute \(C\). Indeed, the lifted covering radius is \(O(1/r)\) using the basis above and the uniform operator bound for \(T\). The midpoint height estimate of [3835](../fixed-degree-monomial-curve-betti-law-3835/review.md) uses the inverse of a two-coordinate system whose determinant is a difference of weights from \((0,x,y,1)\), at least \(\delta\). It bounds the height by \(O(1/(r\delta))\). In a two-point fiber the height bounds \(\lVert T(u)\rVert_\infty\), hence bounds \(\lVert u\rVert\) up to the absolute norm comparison from the two interior coordinates. The component along \(Je\) is \(m/r\), proving the uniform bound. This argument applies across the entire reduced domain since \(r\) is bounded above.

At \(m=0\), primitivity contributes at most one. At \(m=1\) a generator not counted in \(B\) has an unsplit sign group. If \(|U_i|>|V_i|\) for every \(i\), moving from the endpoint with that tight group by the suitable \(\pm V\) makes every coordinate positive. Therefore in this case some \(|U_i|\le|V_i|\), which for each \(i\) restricts \(n\) to a closed interval of length 2, at most three integers. These counts contribute at most 13 to \(E\).

For \(m\ge2\), primitivity says \(\gcd(m,n)=1\). Choose \(a\in[1,m/2]\) with \(an\equiv\pm1\bmod m\), by taking the smaller of a modular inverse and its negative representative. The point \(U^+-aU/m\) has every coordinate at least \(a|U_i|/m\). Approximate its shift \(-au/m\) by the lattice shift
\[
          -a w-\operatorname{round}(an/m)\,v .
\]
The absolute coordinate errors after lifting are \(|V_i|/m\), since the distance of \(an/m\) to its nearest integer is \(1/m\). If all \(a|U_i|>|V_i|\), this produces a strictly positive third point, impossible. Thus for one coordinate \(i\)
\[
 \left|n+m\tau+\frac{m f_i(Je)}{r^2 f_i(e)}\right|\le\frac1a .
\]
For fixed \(r,\theta,x,y,m\) and a fixed residue class \(n=j\bmod m\), integrating its number of hits over a full unit shear interval gives exactly \(2/(ma)\): the intervals covered by \(n+m\tau\) as \(n=j+km\) tile the real line, up to null endpoints. Restriction to the reduced subinterval(s) only decreases this integral. Each \(a\le m/2\) occurs for at most two unit residues, by inversion modulo \(m\). Summing over four possible coordinates gives an upper bound \(O((1+\log m)/m)\) on the shear-integrated count for each \(m\). Summing to \(C/\delta\) bounds the shear-integrated \(E\) by \(O(1+\log^2(1/\delta))\), uniformly in angle and radius. The remaining measure \(r\,dr\,d\theta\) is finite in the reduced domain, and \(\mathbb P(\delta\le t)=O(t)\) under the ordered-uniform weights by their bounded density on the simplex. Thus \(\mathbb E E<\infty\). For every fixed \(\epsilon>0\),
\[
 N\,\mathbb P(E\ge\epsilon N)
 \le \epsilon^{-1}\mathbb E\bigl[E\,1_{\{E\ge\epsilon N\}}\bigr]\longrightarrow0 .
\]

## Tail integration

First take \(X=\ell/r^2\). For \(0<r<1\), the radial integral of \(1_{\{X\ge N\}}\) against \(r\,dr\) is \(\tfrac12\min(1,\ell/N)\). After multiplication by \(N\), integration over the independent weights and angles and normalization by \(\zeta(2)\) give \(2/\zeta(2)\) by monotone convergence and the angular integral above. On the reduced region \(r\ge1\), \(X\le\ell\), so its scaled tail contribution tends to zero by the integrability of \(\ell\), using the same truncated-expectation argument as for \(E\). The bounded discrepancy between \(B\) and \(X\) does not affect the equivalent. Finally, for \(0<\epsilon<1\),
\[
 \mathbb P(B\ge N)\le\mathbb P(G\ge N)
 \le\mathbb P(B\ge(1-\epsilon)N)+\mathbb P(E\ge\epsilon N).
\]
Multiply by \(N\), take limits and let \(\epsilon\downarrow0\).

## Checks and scope

Run **node check-modular-shear.cjs**: exact integer arithmetic verifies 27,428 modular rounding identities and 41,142 shear-tiling integrals. The main split-sign count also has a separate exact checker in 3841. Neither finite replay is used in place of the analytic integrability proof. The proof has passed adversarial internal review, not external review. No claim is made about an asymptotic with both \(b\) and \(N\) growing, or about the higher-dimensional tails.
