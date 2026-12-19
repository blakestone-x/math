# Exact critical determinant in the equatorial-axis subclass

December 19, 2026 UTC. Independently internally audited. For \(0\le s\le1/2\), let \(K_s\) have gauge
\[
 N_s(X,Y,Z)=\max\{|Y|,\ |X|+(1+s)|Y|/2,\ |Z|+(2-s)|Y|/2,\ |X|+|Z|+|Y|/2\},
\]
as in batch [3827](https://github.com/blakestone-x/math/blob/7c565734abbfc54c41a88fe5cc19c92fcc1c2727/Additive-Sumsets/five-mark-diameter-bounds-3827/theorem.md). Among admissible lattices containing the exact unit vector \(e_X\), the lowest determinant over this parameter interval is \(7/25\). Equality requires \(s=0\) and gives, up to body symmetries at the endpoint, the lattice of the existing witness \(W_0\). This is an axial subclass, not the global \(C_5\) theorem. Batch [3882](https://github.com/blakestone-x/math/blob/642482c7b2eff14fb5e366dbfcb64d28963108a1/Additive-Sumsets/five-mark-uniform-axial-prism-exclusion-3882/theorem.md) treats the other horizontal axis with a different bound. Betke–Henk's general contact methods provide context; below the reduction is planar and uses no exhaustive contact classification.

## Planar normalization and exact cover

Swap X and Z, so the contained vector is \(e_Z\) and the new parameter \(s'=1-s\in[1/2,1]\). The unit axial vector is primitive. Projecting onto XY gives a basis lattice with determinant \(d=\Delta\) and an additive phase character, by reducing Z coordinates modulo one. The closest lift of any nonzero projection has \(|Z|=\operatorname{dist}(\mathrm{phase},\mathbb Z)\). Its gauge is always no larger than
\[
 \max\{|X|+|Y|,\ |Z|+3|Y|/4,\ |X|+|Z|+|Y|/2\}.
\]
In the planar coordinates (a,b)=(X-Y/2,Y), let \(H=\max(|a|,|b|,|a+b|)\). Its hexagon has area 3. If \(d\le7/25\), the exact volume lower bound for \(K_s\) gives \(d\ge1/4\), and Minkowski gives a shortest nonzero vector of norm \(r\le\sqrt{4d/3}<5/8\). The first term in the above envelope is at most \(3H/2\); the other two are at most \(H+|Z|\). It follows that \(r+|Z|\ge1\) on its closest lift, hence \(r\ge1/2\).

Use the signed forms \((a,b,-a-b)\), their permutation and joint negation to orient a primitive shortest vector as \(u=(r,-k)\) with \(0\le k\le r/2\). Extend by \(v=(x,y)\) to a positively oriented basis, translating by u to have \(|x|\le r/2\). Then \(d=ry+kx\), so \(d/r-r/4\le y\le d/r+r/4\); in particular \(15/64\le y\le23/32\) by the bounds above. Reflect the axial coordinate so the phases \(\alpha\in[0,1/2]\), \(\beta\in[-1/2,1/2]\), and \(\alpha\ge1-r\ge3/8\).

As in 3882, the three possible orientations of the true coordinate forms are
\[
 (|Y|,2|X|)=(|a|,|2b+a|),\ (|b|,|2a+b|),\ (|a+b|,|a-b|).
\]
The attached exact dyadic cover checks all three at once by separate runs. For each box it uses the determinant and shortest-vector inequalities and tests the displayed gauge envelope for each \(nu+mv\), \(0\le m\le3,\ -3\le n\le3\), with \(n>0\) if \(m=0\). The phase maximum over a closed interval is one half if a half integer lies in it; otherwise it is the larger distance of its endpoints. All rejected boxes use strict comparisons appropriate for preserving equality. Every non-rejected box lies entirely in the middle orientation and the following closed neighborhood:
\[
 |r-1/2|,\ |k-1/5|,\ |x+1/10|,\ |y-3/5|,\ |\alpha-1/2|,\ ||\beta|-1/2|\ \le 1/100.
\]
The numbers of boxes visited are 9,323, 50,159, and 18,187, respectively, with maximum depth 50 and 236 retained boxes, all in the middle orientation. Leaf-count identities check a full binary cover. The starting intervals are larger than or equal to all bounds just proved; arithmetic uses integer mesh numerators with magnitudes \(<2^{53}\), and the phase divisions are powers of two. An unclassified box throws an error and is not accepted as a certificate.

## Local algebra, including equality

In the middle orientation independent coordinate reflections, true gauge symmetries, allow \(Y=b\), \(X=a+b/2\). These symbols a,b are the planar coordinates of a projected vector, not the projected basis. Write \(A=r-1/2,\ B=k-1/5,\ C=x+1/10,\ D=y-3/5\). The two lifts of u and v have minimum distances of phases to an integer at most \(1/2\). For u, the first two envelope terms are less than 1 throughout the neighborhood: \(|X|+|Y|<.63\), \(|Z|+.75|Y|<.66\); the last term equals \(r+|Z|\). For v, \(|X|+|Y|<.83\), \(|Z|+.75|Y|<.96\); the last term equals \(x+y+|Z|\). Thus \(r\ge1/2\), \(x+y\ge1/2\). The lifts of \(u+v\) and \(v-u\) have \(|Z|\le.02\), including both possible signs of beta. Their actual gauge terms \(|Y|\), \(|Z|+(2-s')|Y|/2\), and \(|X|+|Z|+|Y|/2\) are less than 1: the first two use \(|Y|\le.82\); the last uses \(r+x+y-k\le.84\) for the sum and \(r-x\le.62\) for the difference. Therefore their active term \(|X|+(1+s')|Y|/2\) must be at least 1. Using \(s'\le1\) gives four nonnegative slacks
\[
 a_1=A,\quad a_2=C+D,\quad
 a_3=A+C+\tfrac32(D-B),\quad
 a_4=A-C+\tfrac12(D+B).
\]
Here the symbols \(a_1,\dots,a_4\) denote slacks only. Their inverse relations include \(B=(-3a_3+a_4+2a_1+4a_2)/5\) and \(A=a_1\); the full map is invertible, since \(D=(a_3+3a_4-4a_1+2a_2)/5\) and \(C=a_2-D\).

The determinant difference from \(7/25\) is
\[
 \tfrac8{25}a_1+\tfrac6{25}a_2+\tfrac3{25}a_3+\tfrac4{25}a_4 + AD+BC .
\]
As \(|C|,|D|\le1/100\), the last two terms together are bounded below by
\[
 -a_1/100-(3a_3+a_4+2a_1+4a_2)/500.
\]
Each remaining linear coefficient is strictly positive. Thus \(d\ge7/25\), with equality only when all four slacks vanish. The u and v gauge conditions then force both phase distances equal to \(1/2\). The exact active term for the sum, whose \(|Y|=2/5\), forces \(s'=1\), or original \(s=0\).

Undoing the axis swap and s=0 shear gives basis vectors \((5,0,0),(3,-1,2),(1,3,1)\), divided by five. The hexagon symmetry \((x,y,z)\mapsto(x,-x-y,z)\) sends them to vectors with coefficients \((0,1,1),(0,1,0),(-1,1,0)\) in the \(W_0/5\) basis of 3827; this integer matrix is unimodular. Therefore the equality lattice is admissible by the existing direct \(W_0\) verification. Neither global uniqueness nor global optimality outside the named axis class is asserted.

## Exact verifier

Run `node check-equatorial.cjs` to reproduce the exact dyadic cover. No floating-point approximation enters the interval comparisons.

## Consequence: an open neighborhood of the equatorial axis

There is some positive uniform radius \(\epsilon\) such that the same weak determinant conclusion, and the same equality classification, hold if an admissible lattice has any vector of gauge-distance less than \(\epsilon\) from either \(\pm e_X\). The proof here is qualitative and does not supply a numerical radius.

Orientation must be checked: the symmetry \(T(x,y,z)=(x,-x-y,z)\) used above preserves \(N_0\) but need not preserve \(N_s\) for \(s>0\). Work in the unsheared original coordinates and write the candidate as \(T W_0\mathbb Z^3/5\). At fixed parameter we look at matrices \(TW\), with \(W\) near \(W_0\). As \(N_0(TW n)=N_0(W n)\), the six smooth active constraint forms at parameter zero, the strictly positive multipliers \((4,4,3,3,4,3)\), and the positive constrained Hessian in [3833](https://github.com/blakestone-x/math/blob/823a3404c56dbe342dfc1f070e28b0de7b22409e/Additive-Sumsets/five-mark-cone-bound-and-local-optimum-3833/theorem.md) are unchanged in the W variables. The six contact values stay smooth near zero: for the corresponding \(W_0n=(x,y,z)\) listed there, both \(z\) and \(y\) are nonzero, and after applying T the unsheared second argument contributing to the last absolute value at zero is \(x+(-x-y)=-y\). In that listed order the derivatives of \(N_s(TW_0n)\) are \((-1,0,0,0,-4,3)\), by the formula \(-\tfrac12(x+y)(\operatorname{sign}z+\operatorname{sign}y)\). Their weighted sum is \(-11\). The rank-six chart, positive Hessian and positive slack derivatives therefore give a locally minimizing branch for the relaxation to the six inequalities, with determinant \(7/25+(11/125)s+O(s^2)\); indeed differentiating the six equalities expresses its determinant derivative as the negative weighted sum divided by 125. We need no assertion that this relaxed branch is admissible. It already proves that in a neighborhood of the candidate, every admissible lattice has determinant at least \(7/25\), with equality only at parameter zero and at this lattice. This applies also to the transformed equality candidates obtained by sign reflections in sheared coordinates: those reflections are true symmetries of \(K_s\) for every parameter.

If the claimed axis-neighborhood implication failed, a sequence with determinant at most \(7/25\) would have vectors approaching \(e_X\) or \(-e_X\), but would not be equality candidates. Uniform norm comparisons and their admissibility give a uniform lower bound on the Euclidean shortest length, and the determinant bounds above and below give a Mahler-compact family. Pass to a subsequence of parameters and bases converging to an admissible limiting lattice, which contains the limiting unit vector (bounded vectors in a convergent lattice basis have bounded integer coordinates). The exact axis classification forces this limit to be one of the equality candidates at parameter zero. The local result just proved, using the exact fixed-coordinate sign reflections if needed and the continuous shear between coordinates, contradicts the chosen sequence. This argument excludes a whole open neighborhood, but it neither covers arbitrary off-axis lattices nor computes the largest allowable \(\epsilon\).
