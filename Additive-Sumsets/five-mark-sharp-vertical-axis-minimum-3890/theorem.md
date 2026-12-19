# Sharp critical determinant with an exact vertical pole: \(39/128\)

December 19, 2026 UTC. Independently internally audited. In the determinant-one coordinates of the five-mark family [3827](https://github.com/blakestone-x/math/blob/7c565734abbfc54c41a88fe5cc19c92fcc1c2727/Additive-Sumsets/five-mark-diameter-bounds-3827/theorem.md), every \(K_s\)-admissible lattice containing the exact unit vector \(e_Y\), \(0\le s\le1/2\), has determinant at least \(39/128\). Equality forces \(s=0\) and, up to the true coordinate symmetries, the explicit witness below. There is no contact-template restriction. This sharp exact-pole result does not replace the [uniform exclusion for \(L\in[1,1.01]\)](../five-mark-vertical-pole-exclusion-3888/theorem.md) at determinant \(0.30\), and neither closes the unrestricted five-mark conjecture.

## Global localization by a shared-parameter exact cover

In \((U,V,Y)=(X+Z,X-Z,Y)\) the gauge is
\[
 \max\{|Y|,\ |U|+|Y|/2,\ |V|+|Y|/2,\ (|U+V|+(1+s)|Y|)/2,\ (|U-V|+(2-s)|Y|)/2\}.
\]
The U,V projection of the lattice has covolume \(d=2\Delta\) and an additive phase character giving nearest axial phase lift, because \(e_Y\) is primitive. The square norm \(H=\max(|U|,|V|)\) bounds the gauge from above by \(H+|Y|\). A shortest planar vector can be normalized by a square isometry to \(u=(r,k)\), \(0\le k\le r\), and a positively oriented completion to \(v=(x,y)\), \(|x|\le r/2\), using an integer translate by u. Then \(d=ry-kx\). Closest lift gives \(r\ge1/2\); assuming \(d\le39/64\), Minkowski gives \(r\le\sqrt d<25/32\). The known \(d\ge1/2\), together with \(d/r-r/2\le y\le d/r+r/2\), gives \(15/64\le y\le13/8\). Phases are \(\alpha\in[0,1/2]\), \(\beta\in[-1/2,1/2]\), with \(\alpha\ge1-r>27/128\). The sign of alpha can be chosen by reflecting the axial Y coordinate, a true symmetry. The starting box in the checker is conservative for these bounds.

In canonical square coordinates (a,b), there are only two orientations of the forms P,Q carrying coefficients \(1+s,2-s\): respectively \((|a+b|,|a-b|)\), or \((|a-b|,|a+b|)\). This accounts for all square isometries without assuming they preserve the full body; square isometries preserving this pair of assignments are actual gauge symmetries. For each box and each integer combination \(nu+mv\) with \(0\le m\le3,\ -3\le n\le3\), \(n>0\) if \(m=0\), compute interval upper bounds \(H_{\rm up},P_{\rm up},Q_{\rm up}\) and the exact phase-distance upper bound f (half a unit if any half-integer lies in the phase interval, otherwise the larger endpoint distance). If \(H_{\rm up}+f/2<1\), that vector is forbidden throughout the box whenever
\[
 \frac{Q_{\rm up}+2f-2}{f}<s<\frac{2-P_{\rm up}-f}{f}.
\]
If \(f=0\) and both planar form bounds are less than 2 it forbids the entire box. Because one common s serves all vectors, the checker merges the open forbidden intervals exactly and rejects the box if their union covers the closed parameter interval \([0,1/2]\). This is substantially stronger than independently bounding both parameters' coefficients for each vector. Comparisons use integer numerator and denominator cross multiplication below \(2^{53}\); a zero gap between open intervals does not constitute coverage. It also rejects boxes violating the necessary normalized basis bounds, determinant cutoff or shortestness. For every surviving box, it asserts the second orientation and the following local chart:
\[
 \begin{gathered}
 |r-\tfrac58|,|k-\tfrac38|,|y-\tfrac98|\le1/20,\qquad |x-\tfrac14|\le1/10,\\
 \alpha\ge49/100,\quad|\beta|\le1/40 ,
 \end{gathered}
\]
Additionally, the exact linear interval tests give \(|P(v-u)|<5/4,\ |Q(v-u)|<1\) everywhere in each retained box. The checker throws on an unclassified box and checks full binary coverage. The maximum-depth-59 replay independently found 31,093 and 2,817,567 visited boxes, with all 59,140 unexcluded leaves passing the local test. The streamlined attached checker visits 31,093 and 1,173,105 boxes, with maximum depth 58 and 1,803 local leaves, all in the second orientation.

## Exact local determinant algebra

Put \(R=r-5/8,\ K=k-3/8,\ C=x-1/4,\ D=y-9/8\). Let \(a=1/2-\alpha\) and \(b=1/2-\operatorname{dist}(\beta-\alpha,\mathbb Z)=|\beta+a|\). We have \(0\le a\le1/100\). The phase distances of \(u,v-u,v-2u\) are \(1/2-a,\ 1/2-b,\ |\beta+2a|\le a+b\), respectively. Only the Q term can reach one for u: \(H\le27/40\) and \(P\le7/20\). Only the H term can reach one for \(v-u\), using the exact alternate facet guards above; here \(H=y-k\) since \(y-k\ge.65>|x-r|\) (the latter is at most .525). Only the H term can reach one for \(v-2u\): \(2r-x\in[.8,1.2]\), \(y-2k\in[.225,.525]\), phase at most .045, so the two other planar facet terms are strictly below one, and \(H=2r-x\). The axial term itself always remains below one.

Thus with \(L_1=R+K,L_2=D-K,L_3=2R-C\) the following are nonnegative:
\[
 h_1=L_1-2a-s(1/2-a),\qquad h_2=L_2-b/2,\qquad h_3=L_3+(a+b)/2.
\]
The linear determinant variation is exactly \(3L_1/8+5L_2/8+3L_3/8\). The quadratic term is
\[
 RD-KC=R^2+R(L_2-L_1-L_3)+L_1L_3
 \ge R^2-\tfrac1{20}(L_1+L_2)-\tfrac3{20}|L_3|,
\]
since \(L_1,L_2\ge0,\ |R|\le1/20,\ |L_1|\le1/10\). Substitute the nonnegative slacks and use \(|L_3|\le h_3+(a+b)/2\). The total determinant difference from \(39/64\) is bounded below by
\[
 R^2+\tfrac{13}{40}h_1+\tfrac{23}{40}h_2+\tfrac9{40}h_3
      +\tfrac{31}{80}a+\tfrac1{40}b+\tfrac{13}{40}s(1/2-a).
\]
All coefficients are strictly positive. Equality forces \(s=0\), all deviations and phase deviations zero, and the unique projected and lifted shape in this chart. Since \(\Delta=d/2\), the claimed lower bound follows.

## Equality lattice and direct admissibility

At s=0 in actual \((U,V,Y)\) coordinates take projected p=(3/8,3/4), q=(-5/8,3/8) and both phases \(1/2\), along with \(e_Y\). Reflect U to describe the second planar chart, then take the reflected q first and the sum of reflected p and q second, producing exactly the canonical chart point. The projected determinant is \(39/64\). Any possible violation must have \(|U|,|V|<1\). The inverse projected basis then forces both integer coefficients to have magnitude \(<2\) (bounds \(64/39\) and \(72/39\)). If both coefficients are nonzero, their projection is a sign of \(p+q\) or \(p-q\), outside the open square. If only one is nonzero its nearest axial lift has \(|Y|=1/2\): p meets \(H+|Y|/2=1\) and q meets \((|U-V|+2|Y|)/2=1\). If both vanish, nonzero axial vectors have \(|Y|\ge1\). Hence the witness is admissible without relying on contact-template sufficiency. Its equality was previously conjectured from that narrower template; the full shared-parameter cover removes the template restriction.

## Verifier

Run `node check-sharp-vertical.cjs` to reproduce the shared-parameter exact cover.
