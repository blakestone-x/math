# The numerical Kneser–Pollard inequality at threshold four

This extends the [threshold-three argument][Three] to the numerical question (2.42) of [Grynkiewicz and Wang][GW] at \(t=4\). The proof is by a symmetric trial-trio induction. The exceptional period changes from two to three, and an arbitrary trial trio, unlike a pair with the exact maximizing third set, can now have a hole in its small-period model. No all-threshold conclusion or novelty claim is intended.

## 1. Result and finite-group formulation

For finite \(A,B\) of sizes \(a,b\ge4\) in an abelian group, let \(r(z)=r_{A,B}(z)\) count representations as \(x+y\) with \((x,y)\in A\times B\). Set
\[
S_i=\{z:r(z)\ge i\},\quad X=S_4,\quad
D=4(a+b-4)-\sum_z\min(4,r(z)).
\]

**Theorem 1.** If \(D>0\), then \(X\ne\varnothing,\ S_4=S_5\), and for \(H=\operatorname{Stab}(X),\ h=|H|,\ 4=mh+u,\ 1\le u\le h\),
\[
D\le u(h-u).
\]
More precisely:

* If \(h>4\), there are \(H\)-periodic \(U,V\) such that \(X=U+V,\ |X|=|U|+|V|-h\). For \(\ell=|A\setminus U|+|B\setminus V|,\ \rho=|U\setminus A|+|V\setminus B|\), we have \(\ell<4<h-\rho\) and \(D\le(4-\ell)(h-\rho-4)\).
* Otherwise \(h=3,\ D=2\) or \(1\). There are \(H\)-periodic supersets \(U\supseteq A,V\supseteq B\) with \(\rho=2-D\) holes in total. Here \(|X|=|U|+|V|-9\), and \(r_{U,V}\) is at least six on \(X\), at most three off it.

For example take \(G=\mathbb Z/9\mathbb Z\), \(K=\{0,3,6\}\), \(A=B=\{0,1\}+K\). The representation counts on the three cosets are \(3,6,3\), giving \(D=2,\ h=3\). Removing one point of \(A\) gives \(D=1\) with the same \(X\).

Throughout §§2–7 let \(G\) be finite of order \(N\). We use [Three, §2] verbatim for the following notions. For subsets \(A,B,C\), write \(a,b,c\) for their sizes, \(\sigma=a+b+c-N\), \(T\) for their number of zero-sum triples and \(F_j=j(\sigma-j)-T\). The degree of a point of any coordinate (present or absent) is the representation count of its negative by the other two sets. If all sizes are at least \(j>0\) and \(F_j>0\), all sizes exceed both \(j\) and \(\sigma-j>0\). For a fixed pair the maximum \(D_j\) of \(F_j\) over the third set includes exactly the degrees below \(j\), with arbitrary choices at degree \(j\).

## 2. Strong assertion

A **model** is a triple of nonempty periodic sets \(A_0,B_0,C_0\), with common exact stabilizer \(H\) of order \(h\), and parameter \(M\) a nonnegative multiple of \(h\), having
\[
\sigma_0=2M+h,\qquad T_0=M(M+h).
\]
All degrees for this model are at most \(M\) inside the model coordinate in question, and at least \(M+h\) outside it. Let \(L\) be the total outliers of \(A,B,C\) from the respective model sets, and \(E\) the total holes. Then \(\sigma=2M+h+L-E\); for the actual sets the same inside and outside degree bounds hold with \(M+L\) and \(M+h-E\), respectively. A model with \(M=0\) is precisely a critical core as in [Three].

**Theorem 2.** Suppose \(a,b,c\ge4,\ F_4>0\). There is a model, with \(4=M+u\), satisfying
\[
 L<u<h-E,\qquad F_4\le(u-L)(h-E-u).
\]
There are two possibilities:

1. \(h>4,\ M=0\).
2. \(h=3,\ M=3,\ L=0,\ E\le1\). Here \(F_4=2-E\); if \(E=1\), the missing point has degree three in the model.

Indeed the residue inequalities give only these choices. In the second case \(F_4=2\) without holes. A single hole lowers \(F_4\) by four minus the missing model degree, which is at most three; positivity forces equality.

We record a local bound from [Three]. If all three sizes are at least two, all included degrees at most three, and \(T>0\), then
\[
3\sigma\le T+10. \tag{1}
\]
If one size is two, then \(T\le6\) by the degree bound and \(T\ge2(\sigma-2)\) by pigeonholing the opposite pair. This gives \(3\sigma\le 3T/2+6\le T+9\). For sizes at least three and \(F_3\le0\) the result is immediate. Otherwise [Three, Theorem 3] applies. Its critical core would have no outliers, since every outlier has degree at least four, contrary to \(T>0\). Its other alternative has \(\sigma=6,\ T=8\), proving (1).

## 3. Reducing to strict best responses

Induct on \(N\), then descending \(F_4\), then ascending \(s=\sigma-4\), then descending \(a^2+b^2+c^2\); all domains are finite for fixed \(N\). By [Three, Lemma 2] at \(j=4\), any pair with \(D_4>2\) gives alternative 1. If \(s\le3\), use \(F_s=F_4>0\). When \(s\le2\) the same lemma at \(s\) gives alternative 1. When \(s=3\), apply [Three, Theorem 3]: the period-two exception requires \(\sigma=6\), whereas here \(\sigma=7\). In the critical case its estimate \(F_3\le(3-L)(h-E-3)\) also holds at four with 3 replaced by 4, because the two quadratics have equal leading and linear coefficients. Hence \(L<4<h-E\). For \(s\ge10\), \(F_5=F_4+(s-5)>5\), giving alternative 1 by [Three, Lemma 2] at five. Thus we can assume
\[
4\le s\le9,\qquad 8\le\sigma\le13,\qquad F_4\in\{1,2\},\qquad T\le4\sigma-17.
\]

If one coordinate, say \(C\), is not a maximizing response, a single beneficial edit makes it one: the total possible gain is at most one. This keeps all sizes at least four, so induction at the larger defect applies. For the resulting model the edited set must equal \(C_0\), since actual degrees inside are strictly below four and outside strictly above four. Returning to the original set by adding a point outside \(C_0\) costs at least \(h-E-u\) units of defect, and deleting an inside point costs at least \(u-L\), by the degree bounds in §2. This proves the same product estimate with the corresponding count \(L\) or \(E\) increased by one, and its positivity preserves the strict inequalities.

We can therefore suppose each coordinate is a maximizing response. No included point has degree four: deleting it preserves the defect and lowers \(s\), whereas the resulting inductive model precludes degree four anywhere, even at the deleted point whose degree is unchanged. Thus each coordinate equals the set of degrees below four for the opposite pair. In particular if any set has a period, all three have that period. Their common stabilizer order \(k\) satisfies \(k\mid\sigma\) and \(k^2\mid T\), by quotienting. If any set has a period of order three, then among \(8\le\sigma\le13,\ T=4(\sigma-4)-F_4,\ F_4=1,2\), only \((\sigma,T)=(9,18)\) is possible. The common stabilizer has order exactly three, and all excluded degrees are at least six by divisibility. This is alternative 2 with no holes.

## 4. Small coordinates

We may assume all sizes are at least eight. Otherwise suppose \(5\le a\le7\) and set \(j=a-4\). Complement \(B,C\) simultaneously, writing \(P=A,\ Q=G\setminus B,\ R=G\setminus C\). Then
\[
\sigma'=2a-\sigma,\qquad T'=a(N-b-c)+T,\qquad F'_j=F_4>0.
\]
All three sizes exceed \(j\) since \(b,c>s\). Use [Three, Lemma 2] for \(j\le2\) or [Three, Theorem 3] for \(j=3\); in the latter case \(a=7\) is odd so the period-two alternative is impossible. We obtain a critical core \(P_0,Q_0,R_0\) with period \(H\), order \(h\), outlier and hole counts \(\lambda_i,\eta_i\) in each coordinate, totals \(L',E'\), and
\[
L'<j<h-E',\qquad F'_j\le(j-L')(h-E'-j).
\]
Undo the complementations on the cores. These sets form a model with \(M=|P_0|-h\): indeed \(\sigma_0=2|P_0|-h\), and the new zero-sum count is \(|P_0|(N-|Q_0|-|R_0|)=M(M+h)\). The new degree for the first coordinate is its previous degree plus \(M\), and for either other coordinate it is \(|P_0|\) minus its previous degree. These give exactly the model bounds. With \(u=4-M=h-j+\lambda_P-\eta_P\), outliers and holes interchange in the last two coordinates, so
\[
u-L=h-E'-j,\qquad h-E-u=j-L',
\]
proving the assertion.

## 5. Proper transform and the period-three case

If two sets admit an intersection, after translation, of size at least four but smaller than both sizes, translate them and compensate with the third coordinate so the three translations sum to zero. Relabel as \(A,B,C\). Put
\[
P=A\cup B,\quad Q=A\cap B,\quad
r_{A,B}=r_{P,Q}+r_{A\setminus B,B\setminus A}.
\]
The trio \(P,Q,C\) has unchanged \(\sigma\), no smaller defect and strictly larger sum of squared sizes, so induction applies.

Suppose its model has period three. If \(C\) is unchanged from its model, §3 finishes the proof. Otherwise \(C\) omits one point, \(P,Q\) are exactly their model sets, and the transformed defect is one. Thus the original defect is also one: no triple through \(C\) can pair an \(A\)-only point with a \(B\)-only point.

In each period-three coset of \(P\setminus Q\) every point has exactly one color, \(A\)-only or \(B\)-only. If cosets \(D,E\) in this difference can pair through \(C\), there are at least two labels \(w\in C\cap(-D-E)\), since only one point is omitted. For every such \(w\), each \(x\in D\) and \(-w-x\in E\) must have the same color. Composing the two matchings gives a nonzero translation in the order-three subgroup, so \(D\) is monochromatic, also if \(D=E\). If \(D\) has no such partner, the degrees of each point there against \(A,C\) and \(B,C\) equal its degree against \(Q,C\), at most three because \(D\subseteq P\) and \(C\) lies in its model. This would force the point into both \(A,B\), impossible. Thus \(A,B\) are 3-periodic and §3 applies.

## 6. Large-period transform and localization

Suppose instead the transformed model is a critical core \(P_0,Q_0,C_0\) with period \(H\) of order \(h>4\). Write \(g=h-E=\sigma-L\ge5\). A \(P\)-outlier would have at least \(g\) neighbors through \(Q,C\), impossible since \(Q\) belongs to both original sets; a \(C\)-outlier is forbidden by the representation inequality in §5. Also \(Q_0\subseteq P_0\) since every coset of \(Q_0\) meets \(Q\subseteq P_0\). All outliers therefore belong to \(W=Q\setminus Q_0\), with \(|W|=L\le3\). Every original triple uses first and second cosets within \(P_0\setminus Q_0\), by the critical-core identities.

If \(L>0\), each point of \(W\) has at least \(g\) neighbors through \(P,C\), and at most six since its two original degrees total at most six. Thus \(g\in\{5,6\}\), and the only possibilities are
\[
(\sigma,L,g)=(8,2,6),\ (8,3,5),\ (9,3,6).
\]
Define the excess \(b_*=T-gL\). It is nonnegative because the transformed triples are a subset in count of the original ones, and each \(W\)-element contributes at least \(g\) to the transformed count. The three cases give \(b_*\le3,0,1\), respectively. More generally, in any collection of matched coset pairs through \(C\) containing in total \(n\) points of \(W\) in the first two cosets, the original count in those two orientations is at most \(gn+b_*\): the remaining \(L-n\) points contribute at least \(g(L-n)\) transformed triples elsewhere. This comparison holds coset by coset if the two orientations are grouped together, by the same union/intersection identity as in §5, exchanging the first two entries when needed.

If \(L>0\), choose a point of \(W\) and one of its transformed neighbors; if \(L=0\), choose any original triple. Let \(D_1,D_2\subseteq P_0\setminus Q_0\) be the first two cosets involved, \(S=-D_1-D_2\subseteq C_0\), \(Z=C\cap S,\ z=|Z|\), and \(n=|W\cap(D_1\cup D_2)|\). Use coordinates in \(H\) with the three origins summing to zero, choosing the same origin for coincident first two cosets. We have \(h<N\), since the nonempty critical core cannot have period \(G\).

**Distinct cosets.** Let \(D_1,D_2\) have \(\alpha,\beta\) points missing from \(P\). Write \(U=A\cap D_1,\ P'=B\cap D_1,\ V=A\cap D_2,\ Q'=B\cap D_2\). For the two orientations \((U,Q',Z)\) and \((P',V,Z)\) write \(d_i,T_i\) for their respective size excesses over \(h\) and their counts. Then
\[
z-\alpha-\beta\ge g,\qquad d_1+d_2=2z-\alpha-\beta+n\ge z+g+n.
\]
Both colors occur at least twice in each coset. Indeed a participating \(A\)-point sees at least \(g\) points of \(P\) opposite it through \(Z\), at most three belonging to \(B\), hence at least two \(A\)-only. Likewise a participating \(B\)-point sees at least two \(B\)-only. Repeating across the pair gives the claim. When \(L>0\), the selected point of \(W\) has both colors, so both orientations are positive.

If both orientations are positive, (1) gives
\[
3(2g+n)\le 3(d_1+d_2)\le T_1+T_2+20.
\]
For \(L>0\) this implies \(3(2g+n)\le gn+23\), impossible for \(g=5,6\) and \(1\le n\le3\). For \(L=0\) it implies \(6\sigma\le 4\sigma+3\), also impossible.

It remains that \(L=0,\ T_1=0,\ T_2>0\) after relabeling. By (1),
\[
d_1\ge z+\sigma-(T+10)/3\ge z+(7-\sigma)/3
\ge \alpha+\beta+(2\sigma+7)/3.
\]
Apply Kneser to \(U+Q'\), which avoids \(-Z\), to obtain \(K=\operatorname{Stab}_H(U+Q')\) with \(|K|\ge d_1\). No \(P'\)-point is in \(U+K\), since all its possible partners through \(Z\) would avoid \(Q'+K\), leaving at least \(z-\beta>3\) partners in \(V\). Likewise no \(V\)-point belongs to \(Q'+K\). Thus \(P',V\) fill the complements of these two periodic hulls except for \(\alpha,\beta\) holes. Moving the entries of a second-orientation triple by \(k,-k\) for \(k\in K\) gives at least \(|K|-\alpha-\beta>3\) representations at its third entry, impossible.

**Equal cosets.** Now \(D_1=D_2=D_*\). Write \(\alpha=|D_*\setminus P|\). The local trio \((A\cap D_*,B\cap D_*,Z)\) has count \(T_*>0\) and size excess
\[
d=z-\alpha+n\ge g+n.
\]
For \(L=0\), both first sizes are at least \(g-3\ge5\) by the degree bound, and \(T_*\le T<4(d-4)\). For \(L>0\), every selected \(W\)-point sees at least \(g\) partners, hence at least \(g-3\) exclusive points of each color. Both first sizes are at least \(g-3+n\). If \(g=5,n=1\), (1) contradicts \(3d\ge18\) and \(T_*\le5\). In all remaining cases both sizes are at least four and
\[
T_*\le gn+b_*<4(g+n-4)\le4(d-4).
\]
Indeed for \((g,L)=(6,2),(5,3),(6,3)\), the difference \(4(g+n-4)-gn-b_*\) is at least \(5-2n,\ 4-n,\ 7-2n\), respectively.

Induct in the smaller group \(H\). Every included local degree is at most three, so a critical core could have no outliers and would give no triples. Thus the local model has period three, giving \((d,T_*)=(8,15)\) or \((9,18)\). We claim \(d=\sigma\) and \(n=L\). For \(L>0\), any \(n<L\) gives \(gn+b_*<15\). For \(L=0\) the second equality is automatic. Now \(d\ge g+L=\sigma\); the only possible strict inequality would have \(\sigma=8,d=9\), impossible since \(T\le15\) then. Consequently \(z-\alpha=h-E\). All holes of the transformed core are located in \(D_*\) and \(S\), and all doubled outliers in \(D_*\).

If \(Z\) equals its local model coordinate, \(C\) is globally periodic under the local order-three subgroup, and §3 applies. Otherwise \(Z\) omits a single point \(w_0\) of that coordinate. In this case \(d=\sigma=8\) and \(T=T_*=15\), so there are no other triples through the actual \(C\). The local degree at \(w_0\) is three. No further representations can occur at \(w_0\): other relevant first-two cosets \(D',E'\subseteq P_0\setminus Q_0\) pairing through \(S\) are both different from \(D_*\) since \(-S-D_*=D_*\). They are full and exclusively colored. The two other labels in the local order-three coset of \(w_0\) are in \(Z\), so their matchings preserve colors between \(D',E'\). Composing these two matchings and then one of them again yields the third matching (the third label is twice one minus the other). It preserves colors too, so gives no representation. A pair with an entry in \(Q_0\) is impossible through \(S\subseteq C_0\). Hence the excluded point \(w_0\) has degree three globally, contrary to §3.

## 7. No proper transform

Let \(a\ge b\ge c\ge8\). If §5 does not apply, all \(|A\cap(B+x)|\) are at most three or equal \(b\). Set \(J=\{x:B+x\subseteq A\}\), \(v=a-|J|\). Then
\[
ab\le3N+(b-3)|J|,\qquad
v\le\frac{3(b+c-\sigma)}{b-3}\le\frac{6b-24}{b-3}<6.
\]
Thus \(J\ne\varnothing\). Put \(A_0=J+B,\ K=\operatorname{Stab}(A_0),\ k=|K|\). Then \(J+K=J\) and Kneser gives \(|B+K|\le k+v\). In particular \(k\ge3\), so \(B\) meets at most two \(K\)-cosets. One slice of \(B\) therefore has at least four points. Fix a point \(y\) in that slice. Every \(x\in A_0-y\) puts the entire slice into \(A_0\subseteq A\) under translation, so belongs to \(J\). Hence \(|A_0|\le|J|\), forcing \(B\) into just one \(K\)-coset by Kneser and giving \(|A_0|=|J|\).

Put \(A_1=A\setminus A_0\). Every \(z\in A_0+B\) has \(z-B\subseteq A_0\), hence exactly \(b\) representations. This set has size \(|J|\); every other sum has at most \(v=|A_1|\) representations. If \(v\le4\) then \(F_4=D_4(A,B)=(4-v)(b-4)\) cannot equal one or two. Thus \(v=5\) and \(D_4(A_1,B)=D_4(A,B)>0\), by separating out the saturated sums. The level \(X_1=\{r_{A_1,B}\ge4\}\) is nonempty and belongs to a single \(K\)-coset, since only one slice of \(A_1\) can contain at least four points.

By [the dual-threshold theorem][Dual] on \(A_1,B\), whose parameter is at most \(5-4=1\), \(X_1\) has a nontrivial period group \(H'\). It lies in \(K\). Thus \((A_0+B)\cup X_1\) has period \(H'\), as does its negative complement \(C\), and hence all three coordinates by §3. In particular \(A_1=A\setminus A_0\) is also \(H'\)-periodic, forcing \(|H'|=5\). This is impossible: \(T\) would be a positive multiple of 25 at most 35, yet \(T=4(\sigma-4)-F_4\) is congruent to two or three modulo four. This proves Theorem 2. \(\square\)

## 8. Returning to pairs and arbitrary groups

For finite \(G\), put \(C=-(G\setminus X)\), so \(F_4=D\). When \(c\ge4\), apply Theorem 2. The strict model gaps force \(C=C_0\); the two alternatives give exactly Theorem 1. In particular the representation lower bound for actual pairs in the period-three case is at least \(6-\rho\ge5\) on \(X\).

For \(0<c<4\) the finite fourth row of [Dual] gives \(j=N-a-b+4=c-(a+b-|X|-4)>0\), with \(j<c\), and hence \(j\le2\). The dual-threshold theorem applies and gives the asserted pair estimates, including its filled representation bounds in §4. For \(h=3\) the bound becomes \(D\le2-\rho\), with no outliers and \(\rho\le1\). If \(\rho=0\) then \(h\mid a,b,|X|\) and all counts are multiples of three. Thus \(D=4(a+b-4)-\sum\min(4,r)\equiv2\pmod3\), since the truncated sum on \(X\) is \(4|X|\). This forces \(D=2\); if \(\rho=1\) then \(D=1\). If \(X=G\), take \(U=V=G\), using \(D=4(a+b-N-4)>0\).

Finally use the same finite quotient construction and injectivity set as in [Three, §7]. It preserves all nonzero counts and the exact stabilizer, and the filled cosets lift through summand points since fewer than \(h\) holes are present. Injectivity on \(A+B+H\) preserves the filled representation counts as well: the cosets lift bijectively and their pair sums distinguish all the corresponding sum points. This proves Theorem 1. \(\square\)

[GW]: https://arxiv.org/html/2601.17922v1
[Three]: https://github.com/blakestone-x/math/blob/7aeaddb279673a0d76e3fc738526d2139acd8f83/Kneser-Pollard/numerical-threshold-three-3371/theorem.md
[Dual]: https://github.com/blakestone-x/math/blob/b54537eef3008eb7d9754ff4506ff2ffae154df9/Kneser-Pollard/complement-interpolation-3365/theorem.md
