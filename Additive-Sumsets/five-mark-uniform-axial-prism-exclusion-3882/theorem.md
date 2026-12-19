# A uniform axial exclusion for the five-mark critical determinant

December 19, 2026 UTC. Independently internally audited. In the determinant-one sheared coordinates \((X,Y,Z)\) of the [five-mark problem](../five-mark-diameter-bounds-3827/theorem.md), for each \(0\le s\le1/2\), an admissible lattice containing \(L e_Z\), \(1\le L\le101/100\), has determinant strictly larger than \(3/10\). Consequently an admissible lattice containing any \(b\) with \(N_s(b-e_Z)\le1/100\), or its reflection around \(-e_Z\), has determinant strictly larger than \(7/25\). This excludes those axial neighborhoods uniformly, not the global five-mark optimum.

## Reduction to a planar lattice with phases

An admissible lattice has no nonzero point of gauge less than one. The vector \(L e_Z\) is primitive since \(N_s(e_Z)=1\) and \(L/2<1\). It extends to a lattice basis, so projection onto \(XY\) gives a planar lattice \(P\) of covolume \(d=\Delta/L\). The \(Z\)-coordinates of lifts of \(p\in P\) are one coset modulo \(L\); their phase divided by \(L\) gives an additive character of \(P\) into \(\mathbb R/\mathbb Z\). Choose a lift of minimal \(|Z|=L\,\mathrm{dist}(\mathrm{phase}(p),\mathbb Z)\). With \(H=\max(|X|+|Y|/2,|Y|)\), the gauge is bounded by
\[
 N_s(X,Y,Z)\le \max\{H+|Z|, |X|+3|Y|/4\}.
\]
Indeed the terms \(|Y|, |Z|+(2-s)|Y|/2, |X|+|Z|+|Y|/2\) are at most \(H+|Z|\), and the remaining term \(|X|+(1+s)|Y|/2\) is at most the second expression. In coordinates \((a,b)=(X-Y/2,Y)\) the planar norm is \(\max(|a|,|b|,|a+b|)\) and its unit hexagon has area three.

Assume \(\Delta\le3/10\). A shortest nonzero planar vector \(u\) has \(r=H(u)\le\sqrt{4d/3}\le\sqrt{2/5}<21/32\) by Minkowski. Because \(|X|+3|Y|/4\le5H/4\), the latter gauge bound is less than one on \(u\); it follows that \(r+L/2\ge1\), or \(r\ge99/200\). Permuting the three signed forms \((a,b,-a-b)\) and negating them together acts transitively on half-edges of the hexagon, so in canonical coordinates choose \(u=(r,-k)\), \(0\le k\le r/2\). This normalizes the planar geometry only, not the three-dimensional body. The primitive \(u\) has a positively oriented completion \(v=(x,y)\); translate it by an integer multiple of \(u\) so that \(|x|\le r/2\). Then \(d=ry+kx\), hence \(d/r-r/4\le y\le d/r+r/4\). With \(\Delta\ge1/4\) by the volume bound in 3827 and \(L\le101/100\), the first expression is greater than \(27/128\), using \((1/4)(100/101)(32/21)-21/128\); the second is less than \(51/64\), using \((3/10)(200/99)+21/128\).

Reflection of \(Z\) preserves the body and permits phases \(\alpha\in[0,1/2]\), \(\beta\in[-1/2,1/2]\) for \(u,v\), with \(r+L\alpha\ge1\). Thus \(\alpha>43/128\). In the chosen planar coordinates the three possibilities for \((|Y|,2|X|)\) are
\[
 (|a|,|2b+a|),\qquad(|b|,|2a+b|),\qquad(|a+b|,|a-b|).
\]
The signed form defining \(Y\) is one of the three; the difference of the other two gives \(2|X|\) in magnitude. No extra symmetry of \(K_s\) is used.

## Exact branch-and-bound certificate

The initial closed dyadic box for \((r,k,x,y,\alpha,\beta)\) is
\[
 [63/128,21/32]\times [0,21/64]\times[-21/64,21/64]\times
 [27/128,51/64]\times[43/128,1/2]\times[-1/2,1/2].
\]
For each orientation the verifier splits this box along a largest interval, with closed children covering their parent. A terminal box must (i) violate \(2k\le r,\ |x|\le r/2,\ r+(101/100)\alpha\ge1\); (ii) have minimum determinant \(ry+kx>3/10\); (iii) contain a fixed tested combination \(nu+mv\) whose upper bounds for both gauge terms are strictly below one throughout the box; or (iv) have a fixed tested nonzero projection strictly shorter than the recorded lower bound for \(r\). For (iii) and (iv), use \(0\le m\le3,\ -3\le n\le3\), requiring \(n>0\) if \(m=0\). The planar forms are \(nr+mx,-nk+my,n(r-k)+m(x+y)\), with coordinate bounds by interval endpoints. The phase routine is exact: an interval containing a half-integer has maximum distance \(1/2\) to the nearest integer, otherwise the maximum is attained at an endpoint. If \(H_{\mathrm{up}}\) and \(f_{\mathrm{up}}\) are the upper bounds for \(H\) and that phase distance, the first gauge test is \(100H_{\mathrm{up}}+101f_{\mathrm{up}}<100\); the second is \(2(2|X|_{\mathrm{up}})+3|Y|_{\mathrm{up}}<4\).

Run the attached verifier with Node.js. All box endpoints and comparison quantities are integer numerators in mesh \(2^{-20}\); additions and integer products have magnitude below \(2^{53}\). Divisions for the phase test and the bisection use powers of two, with floors or ceilings as required. The runs visit 328,841, 269,839, and 236,291 boxes, respectively, for 834,971 boxes total, max depth 55. The program errors rather than accepting an unclassified box (including on reaching the limit).

## Transfer to a neighborhood of the axis

Set \(\delta=N_s(b-e_Z)\le1/100\); let \(T\) fix \(e_X,e_Y\) and send \(e_Z\) to \(b\). Since \(N_s(w)\ge|Z(w)|\), we have \(\det T\ge1-\delta>0\) and \(N_s(Tw)\le(1+\delta)N_s(w)\). The lattice \((1+\delta)T^{-1}\Lambda\) is therefore admissible and contains \((1+\delta)e_Z\). Its determinant is at most \((101/100)^3/(99/100)\) times \(\Delta\), strictly below \(3/10\) when \(\Delta\le7/25\). This contradicts the axial result. Central symmetry handles \(-e_Z\).

The geometric reduction and exact covering tests were checked independently; the widened box was rerun separately. For contact-method context see [Betke–Henk](https://arxiv.org/abs/math/9909172); no external peer review or new global optimum is claimed.
