# Uniform exclusion at the vertical poles of the five-mark body

December 19, 2026 UTC. Independently internally audited. For \(0\le s\le1/2\), let \(N_s\) be the gauge in determinant-one sheared coordinates \((X,Y,Z)\) from [3827](https://github.com/blakestone-x/math/blob/7c565734abbfc54c41a88fe5cc19c92fcc1c2727/Additive-Sumsets/five-mark-diameter-bounds-3827/theorem.md). A lattice admissible for \(N_s\) and containing \(L e_Y\) for \(1\le L\le101/100\) must have determinant \(\Delta>3/10\). Consequently for \(\Delta\le7/25\) there is no lattice point within \(N_s\)-distance \(1/100\) of either vertical pole \(\pm e_Y\). The result applies to all admissible lattices, not only to Minkowski contact templates, and is distinct from the horizontal-axis exclusions. It does not settle the global five-mark optimum.

## Planar projection and two orientations

Pass to \((U,V,Y)=(X+Z,X-Z,Y)\), an absolute-determinant-two change, in which the gauge is
\[
 \max\big\{|Y|,\ |U|+|Y|/2,\ |V|+|Y|/2,\ (|U+V|+(1+s)|Y|)/2,\ (|U-V|+(2-s)|Y|)/2\big\}.
\]
The vector \(L e_Y\) is primitive since \(N_s(e_Y)=1\) and \(L/2<1\). Project to the UV plane to obtain a planar lattice of covolume \(d=2\Delta/L\) and an additive phase character modulo one whose nearest lift has \(|Y|=L\,\operatorname{dist}(\mathrm{phase},\mathbb Z)\). Let \(H=\max(|U|,|V|)\). The displayed gauge is no more than \(H+|Y|\). Hence a shortest nonzero projected vector has \(r=H(u)\ge1-L/2\ge99/200\), and Minkowski for the norm square gives \(r\le\sqrt d\). Assuming \(\Delta\le3/10\), the universal volume lower bound \(\Delta\ge1/4\) from 3827 yields \(50/101\le d\le3/5\), so \(r\le\sqrt{3/5}<25/32\).

Use a square isometry to make \(u=(r,k)\), \(0\le k\le r\). The primitive u can be extended by \(v=(x,y)\) with positive determinant, and translating v by u puts \(|x|\le r/2\). Then \(d=ry-kx\), so \(d/r-r/2\le y\le d/r+r/2\). The conservative bounds \(15/64\le y\le13/8\) follow from \(y\ge(50/101)(32/25)-25/64\) and \(y\le(3/5)(200/99)+25/64\). Reflect Y to choose phases \(\alpha\in[0,1/2]\) and \(\beta\in[-1/2,1/2]\), and \(\alpha\ge(1-r)/L>(1-25/32)(100/101)>27/128\). Reflecting or swapping the planar coordinates permutes the two forms \(|U+V|,|U-V|\) and preserves H. Consequently the two cases below cover all possible effects of the chosen square isometry; no symmetry of the full body in either horizontal coordinate alone is presumed.

## Exact certificate

Start with the closed box
\[
 [63/128,25/32]\times[0,25/32]\times[-25/64,25/64]\times[15/64,13/8]\times[27/128,1/2]\times[-1/2,1/2]
\]
in \((r,k,x,y,\alpha,\beta)\). Split dyadically along a widest interval. Reject a box if \(k\le r,\ |x|\le r/2,\ r+(101/100)\alpha\ge1\) is impossible, if every determinant exceeds \(3/5\), or if a fixed integer test vector is uniformly forbidden. To test the latter, scan combinations \(nu+mv\) with \(0\le m\le3,\ -3\le n\le3\), requiring \(n>0\) if \(m=0\). For each projected vector in the box compute its form upper bounds \(H_{\rm up},P_{\rm up},Q_{\rm up}\), where P,Q are the possible orders of \(|U+V|,|U-V|\), and the exact phase-distance upper bound \(f_{\rm up}\) (half a unit if the phase interval contains a half-integer, otherwise the larger endpoint distance). Write \(M=(101/100)f_{\rm up}\). All gauge terms are strictly below 1 if
\[
 H_{\rm up}+M/2<1,\qquad P_{\rm up}+3M/2<2,\qquad Q_{\rm up}+2M<2,
\]
using \(|Y|\le1.01/2<1\). Likewise a vector with \(H_{\rm up}<r_{\min}\) contradicts shortestness. These finite obstruction tests need not exhaust all lattice vectors; the full box cover shows some necessary condition fails everywhere. The checker visits 38,935 and 631,139 boxes in the two orientations, max depth 53. It asserts the full binary cover leaf relation, rejects only strict contradictions, and throws on unclassified cells. All operations are integer numerators or exact binary divisions with intermediates below \(2^{53}\).

## Transfer off the axis

For \(\delta=N_s(b-e_Y)\le1/100\), use \(T\) fixing X and Z and sending \(e_Y\) to b (in the determinant-one shear). Since \(N_s(w)\ge|Y(w)|\), we have \(\det T\ge1-\delta>0\) and \(N_s(Tw)\le(1+\delta)N_s(w)\). The lattice \((1+\delta)T^{-1}\Lambda\) is admissible, contains \((1+\delta)e_Y\), and has determinant at most \((101/100)^3/(99/100)\cdot\Delta<3/10\) when \(\Delta\le7/25\). This contradicts the pole assertion. Central symmetry handles the negative pole. The certificate is standalone and does not use the separate vertical-unit difference-template derivation.

## Exact verifier

Run `node check-vertical.cjs` for the exact two-orientation cover.
