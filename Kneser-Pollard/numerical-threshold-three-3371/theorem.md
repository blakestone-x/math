# The numerical Kneser–Pollard inequality at threshold three

**Claim and scope.** We prove the numerical bound (2.42) of [Grynkiewicz and Wang][GW] for \(t=3\), for arbitrary abelian groups. The main ingredient is a symmetric trichotomy for zero-sum triples: either the defect is nonpositive, or there is a critical periodic core, or all three sets are exactly 2-periodic with eight triples. The exceptional case is necessary. This does not assert all the proposed structural identities at the reduced threshold in their Conjecture 2.2. No result for every \(t\) is claimed.

## 1. The result

For finite sets \(A,B\) of sizes \(a,b\ge3\) in an abelian group, let \(r(z)\) count the representations \(z=x+y\) with \((x,y)\in A\times B\), put \(S_i=\{z:r(z)\ge i\}\), and put
\[
D=3(a+b-3)-\sum_z\min(3,r(z)).
\]
Suppose \(D>0\), so \(X=S_3\) is nonempty. Write \(H=\operatorname{Stab}(X)\), \(h=|H|\) and \(3=mh+u\), with \(1\le u\le h\).

**Theorem 1.** We have \(S_3=S_4\) and
\[
D\le u(h-u).
\]
In fact there are two alternatives:

* \(h>3\). There are finite \(H\)-periodic \(U,V\) with \(U+V=X,\ |X|=|U|+|V|-h\). Writing \(\ell=|A\setminus U|+|B\setminus V|\), \(\rho=|U\setminus A|+|V\setminus B|\), we have \(\ell<3<h-\rho\) and \(D\le(3-\ell)(h-\rho-3)\).
* \(h=2,\ D=1\), and \(A,B\) are \(H\)-periodic.

In the second alternative the filled sets \(U=A,V=B\) give zero outliers and holes, so the corresponding numerical estimate with \(u=1\) holds as well. For an example in the cyclic group of order 12, let \(K=\{0,6\}\) and \(A=B=\{0,1,2\}+K\). On the quotient by \(K\) the six values of \(r\) are \(2,4,6,4,2,0\), so \(D=1\) and \(H=K\).

## 2. Trial trios and the large-defect input

Until §7 the group \(G\) is finite, of order \(N\). For any ordered triple of subsets \(A,B,C\) with sizes \(a,b,c\), set
\[
\sigma=a+b+c-N,\quad T=\#\{(x,y,z)\in A\times B\times C:x+y+z=0\},\quad
F_j=j(\sigma-j)-T.
\]
These quantities are symmetric in the three sets. For \(P,Q,R\) any permutation of the trio, of sizes \(p,q,r_0\), take \(Y=-(G\setminus R)\). Then
\[
F_j=\sum_{y\in Y}(r_{P,Q}(y)-j)-(p-j)(q-j).
\]
Maximizing over \(R\) gives \(D_j(P,Q)=j(p+q-j)-\sum_y\min(j,r_{P,Q}(y))\); a maximizer includes every element with degree below \(j\) and excludes every element with degree above \(j\). Here an element of any coordinate, whether included or not, has **degree** equal to the number of representations of its negative by the other two coordinates. If all three sizes are at least \(j>0\) and \(F_j>0\), then they are strictly greater than both \(j\) and \(\sigma-j>0\). Indeed equality of a size to \(j\) is impossible in the displayed identity. Bounding \(r_{P,Q}\le p\) gives \(0<F_j\le(p-j)(|Y|-q+j)\), hence \(p>\sigma-j\); use symmetry. No coordinate can be all of \(G\) since then \(F_j\) is the negative product of the other two sizes minus \(j\) in each factor.

A **critical core** consists of three nonempty \(H\)-periodic sets \(P_0,Q_0,R_0\) of total size \(N+h\), where \(h=|H|\). Each pair sums to the negative complement of the third and each set has stabilizer \(H\). Write \(L\) for the total number of outliers (actual points outside their core sets), and \(E\) for the total number of holes (core points absent from their actual sets). Then
\[
\sigma=h+L-E.
\]
Every element in its core has actual degree at most \(L\); every element outside its core has degree at least \(h-E\). This follows since a core representation gives a full coset of paired representations, and each hole can destroy at most one for that element.

**Lemma 2 (input).** Let all three sizes be at least \(j\), \(F_j>0\), and suppose for some pair \(P,Q\)
\[
D_j(P,Q)>\max(0,\lfloor j(j-2)/3\rfloor).
\]
Then there is a critical core with \(L<j<h-E\) and
\[
 F_i\le (i-L)(h-E-i)\quad\text{for every integer }i.
\]
In particular \(L<i<h-E\) whenever \(F_i>0\).

*Proof.* Use [Grynkiewicz and Wang, Theorem 1.8 and (1.8)][GW] for \(j\ge2\), and Kneser's theorem for \(j=1\). In the notation of [the dual-threshold proof, §3, (1)][Dual], these give the following pair statement. For \(Z=\{r_{P,Q}\ge j\}\), \(H=\operatorname{Stab}(Z)\), there are filled periodic cores \(P_0,Q_0\) with total outliers \(\lambda\) and holes \(\eta\), such that \(g=h-\eta\) satisfies
\[
\lambda<j<g,\quad Z=P_0+Q_0,\quad |Z|=|P_0|+|Q_0|-h,\quad
D_j(P,Q)\le (j-\lambda)(g-j).
\]
The degrees \(r_{P,Q}\) are at least \(g\) on \(Z\) and at most \(\lambda\) elsewhere.

Set \(R_0=-(G\setminus Z)\), \(d=|R\setminus R_0|,\ f=|R_0\setminus R|\). Each mismatch from the maximizing set costs at least the corresponding degree gap. Hence
\[
0<F_j\le(j-\lambda)(g-j)-d(g-j)-f(j-\lambda)
=(j-\lambda-d)(g-f-j)-df.
\]
The first inequality on the right separately gives \(d<j-\lambda\) and \(f<g-j\). In particular \(R_0\ne\varnothing\) since \(|R|\ge j\). The other two cores are nonempty as \(\lambda<j\). They form a critical core: each of \(P_0,Q_0\) has stabilizer exactly \(H\) since any period stabilizes \(Z\). If a point outside \(P_0\) could be added without creating a zero-sum triple, adjoining its entire \(H\)-coset would leave \(Z\) unchanged, contradicting Kneser's lower bound and the displayed exact size. The same holds for \(Q_0\); this proves the remaining pair identities. Finally \(L=\lambda+d,\ E=\eta+f\), and the two quadratic polynomials in the claim have the same linear and quadratic coefficients, so the inequality at \(j\) holds for all \(i\). \(\square\)

**Consequence at two.** If all three sizes are at least two, all included elements have degree at most two and \(T>0\), then \(F_2\le0\). Otherwise Lemma 2 would give no outliers, forcing \(T=0\).

## 3. The classification and reduction to strict local optima

**Theorem 3.** Suppose \(a,b,c\ge3\) and \(F_3>0\). One of the following holds.

1. There is a critical core with \(L<3<h-E\) and \(F_3\le(3-L)(h-E-3)\).
2. We have \(\sigma=6,\ T=8\); the three coordinates have the same stabilizer of order two, and all their included elements have degree at most two and all excluded elements have degree at least four.

*Proof.* Induct lexicographically on \(N,\ s=\sigma-3,\ -(a^2+b^2+c^2)\). This is well founded because \(s>0\) and there are only finitely many sets for fixed \(N\). Lemma 2 gives alternative 1 if any pair has \(D_3>1\). Thus we may assume \(F_3=1\), all three coordinates are maximizers for their respective pairs, and
\[
T=3s-1.
\]
If \(s\le2\), use \(F_s=1\) in Lemma 2. If \(s\ge6\), use \(F_4=1+(s-4)>2\) there. In either case all sizes exceed the test threshold by §2 and \(F_3>0\) gives alternative 1. Hence
\[
3\le s\le5,\qquad 6\le\sigma\le8.
\]

There cannot be an included element of degree three. If \(s>3\), delete it: this preserves \(F_3\), lowers \(s\) and leaves all sizes at least three. The inductive alternatives both forbid degree three anywhere, even at the deleted element whose degree has not changed. If \(s=3\), then \(F_2=0\), and deleting this element increases \(F_2\) by one. Apply Lemma 2 to the modified trio at two. Its conclusion has \(L<2<h-E\); the modified trio has \(F_3=1\) as well, so \(h-E>3\), again forbidding degree three at that element.

Thus all included degrees are at most two, while excluded degrees are at least three. In particular each coordinate is the exact set of degrees less than three for the other pair. We will repeatedly use the following observation:

> If any coordinate is periodic under a subgroup \(K\) of order two, all three are \(K\)-periodic, since the degrees deciding membership of the other coordinates are invariant under \(K\). More generally their stabilizers coincide by this argument. The square of the order of their common stabilizer divides \(T\), by counting triples on the quotient. Among the possibilities \(8,11,14\) for \(T\), only \(8\) is divisible by four, and no larger subgroup containing \(K\) has order whose square divides \(8\). All degrees are even. This gives alternative 2.

We may assume \(a,b,c\ge6\). Indeed, if one size is at most five, use it as a summand in [the dual-threshold theorem][Dual] at three. Its parameter \(k\) is at most two, and \(X=S_3\) for the pair is the negative complement of the third coordinate. That theorem gives a period of size \(h\) and a residue \(u\) with \(1\le u<h,\ 3=mh+u\). If \(h=2\) the observation applies. Otherwise \(h>3,\ m=0\), and the resulting filled pair \(U,V\) has \(U+V=X\): the proof in §4 of [Dual] gives filled representation counts at least \(h\) on \(X\) and at most zero off \(X\). The size identity \(|X|=|U|+|V|-h\) and the argument in Lemma 2 make these a critical core together with the unchanged third set. The outlier count is zero by the included-degree bound, contradicting \(T>0\).

## 4. A proper Dyson transform

Suppose some two sets, after translating one by \(z\) and the third by \(-z\), have intersection of size at least three but smaller than both sizes. Relabel the translated sets as \(A,B,C\). Translation preserves the hypotheses and conclusions. Set
\[
P=A\cup B,\qquad Q=A\cap B.
\]
The transformed trio \(P,Q,C\) has unchanged \(\sigma\) and no more triples, since
\[
r_{A,B}=r_{P,Q}+r_{A\setminus B,B\setminus A}.
\]
Its sum of squared sizes increases by \(2|A\setminus B|\,|B\setminus A|>0\), so induction applies. Alternative 2 for the transform makes \(C\) 2-periodic, giving the desired result by §3. Suppose therefore that the transform has a critical core \(P_0,Q_0,C_0\) of period \(H\), with \(L<3<h-E\).

There are no outliers of \(P\), since a point outside \(P_0\) has at least \(h-E\) neighbors in \(Q,C\), and \(Q\) lies in both original summands. There are no outliers of \(C\), by the representation inequality above. We have \(Q_0\subseteq P_0\): every \(H\)-coset of \(Q_0\) contains a point of \(Q\subseteq P\subseteq P_0\). Write \(W=Q\setminus Q_0\), so \(|W|=L\). For \(w\in W\), its two original degrees, in \(A\) and in \(B\), total at most four, and together count at least all its neighbors in \(P,C\). Hence if \(W\ne\varnothing\),
\[
4\ge h-E=\sigma-L\ge6-2=4.
\]
This forces \(\sigma=6,\ L=2,\ h-E=4\). Every \(w\in W\) then has exactly four neighbors in \(P,C\), two with their \(P\)-entry in \(A\setminus B\) and two in \(B\setminus A\), none in \(Q\). These eight triples involving \(W\) exhaust all \(T=8\) original triples: they are distinct since none uses two points of \(Q\).

If \(W=\varnothing\), no original triple uses a point of \(Q_0\), by the critical-core identities. The same is true when \(W\ne\varnothing\): an actual point of \(P\) belonging to \(Q_0\) cannot pair with a point of \(P\subseteq P_0\) and \(C\subseteq C_0\) to give a triple. Thus for every original triple the first two points belong to cosets within \(P_0\setminus Q_0\). Fix such a triple. Let its first two cosets be \(D_1,D_2\), its third \(D_3=-D_1-D_2\subseteq C_0\), and put \(M=C\cap D_3,\ m_0=|M|\). In a coset \(D_i\) for \(i=1,2\), each point is either absent from \(P\), belongs to \(A\) alone or \(B\) alone, or belongs to both (a point of \(W\)). All local calculations below are in \(H\), by choosing origins of \(D_1,D_2,D_3\) summing to zero, taking the same origin for equal first two cosets. The order \(h\) is strictly less than \(N\), since nonempty critical cores cannot have period \(G\).

## 5. Localizing to one coset

**Distinct first two cosets.** Suppose \(D_1\ne D_2\), with \(\alpha,\beta\) points absent from \(P\) respectively, and \(n=|W\cap(D_1\cup D_2)|\). Set
\[
U=A\cap D_1,\quad P'=B\cap D_1,\quad V=A\cap D_2,\quad Q'=B\cap D_2.
\]
There are two orientations \((U,Q',M)\), \((P',V,M)\). Write \(T_i\) for their triple counts and \(d_i\) for their sums of sizes minus \(h\), respectively. Then
\[
m_0-\alpha-\beta\ge h-E=\sigma-L,\qquad
d_1+d_2=2m_0-\alpha-\beta+n,\qquad T_1+T_2\le T.
\]
The last bound holds since the two orientations count disjoint original triples.

Both colors occur in each coset, each at least twice. To see this, take a participating \(A\)-point in \(D_1\) and \(B\)-point in \(D_2\). The \(A\)-point sees at least \(m_0-\beta\ge4\) points of \(P\) in \(D_2\) through \(M\), at most two of them in \(B\); hence at least two are \(A\)-only. The participating \(B\)-point likewise sees at least two \(B\)-only points in \(D_1\). Applying the same reasoning to these latter colors gives at least two of each color in both cosets. Thus the consequence at two in §2 gives
\[
T_i>0\quad\Longrightarrow\quad 2(d_i-2)\le T_i.
\]

If \(L=2\), the selected triple involves a point of \(W\). All four of that point's neighbors lie in the indicated other coset through \(M\): there are already at least \(m_0-\alpha-\beta\ge4\) there. Thus \(n\ge1\) and both orientations have positive counts. But then
\[
8\ge T_1+T_2\ge 2(d_1+d_2-4)\ge 2(m_0+n)\ge10,
\]
a contradiction.

If \(L=0\), both orientations cannot be positive either, since then
\[
3\sigma-10=T\ge 2(d_1+d_2-4)\ge4\sigma-8.
\]
Relabel so \(T_1=0,\ T_2>0\). We have \(d_2\le2+T/2\), whence
\[
d_1\ge m_0+\sigma-2-T/2
=m_0+3-\sigma/2\ge\alpha+\beta+3+\sigma/2.
\]
Now \(U+Q'\) avoids \(-M\). With \(K=\operatorname{Stab}_H(U+Q')\), Kneser's theorem gives \(|K|\ge d_1\). Put \(U_0=U+K,\ Q'_0=Q'+K\), so \(U_0+Q'_0=U+Q'\). No point of \(P'\) can belong to \(U_0\): all its \(m_0\) potential partners through \(M\) would avoid \(Q'_0\), so at least \(m_0-\beta>2\) of them would be in \(V\). Likewise \(V\cap Q'_0=\varnothing\). Consequently the complementary cosets of \(U_0\) and \(Q'_0\) are filled by \(P'\) and \(V\), up to \(\alpha,\beta\) holes. Take a triple in the second orientation. Moving its first two entries by \(k,-k\) for \(k\in K\) gives at least \(|K|-\alpha-\beta>2\) representations at its third entry, impossible.

**Equal first two cosets.** Thus \(D_1=D_2=D_*\). Write \(\alpha=|D_*\setminus P|\), \(n=|D_*\cap W|\). For the local trio \((A\cap D_*,B\cap D_*,M)\), the sum of sizes minus \(h\) is
\[
d=m_0-\alpha+n\ge\sigma-L+n.
\]
If \(L=0\), both first sizes are at least \(m_0-\alpha-2\ge4\), by looking at the partners of each point of the selected triple; the local count \(T_*\) satisfies \(0<T_*\le T<3(d-3)\).

If \(L=2\), then \(n\ge1\). Each local point of \(W\) already sees at least \(m_0-\alpha\ge4\) neighbors through \(M\), so sees exactly four there, split two of each exclusive color. Thus the first two sizes are at least \(2+n\ge3\). We have \(T_*=4n\) since the triples involving \(W\) exhaust the original triples, and \(3(d-3)-T_*\ge3-n>0\).

In both cases induction applies in the smaller group \(H\). All included local degrees are at most two, excluding alternative 1: it would force no outliers and hence no triple. Thus alternative 2 gives \(d=6,\ T_*=8\) and a common local period of order two. If \(L=0\) this forces \(\sigma=6,\ m_0-\alpha=h-E\); if \(L=2\) it forces \(n=2,\ m_0-\alpha=4=h-E\). Either way all holes are accounted for by \(\alpha\) and \(h-m_0\). In particular \(C\) is a union of full \(H\)-cosets outside \(D_3\), and on \(D_3\) has the local period of order two. This is a period of \(C\) globally. The observation in §3 finishes the proper-transform case.

## 6. No proper transform

Relabel so \(a\ge b\ge c\ge6\). If §4 does not apply, every \(|A\cap(B+z)|\) is at most two or is \(b\). For \(J=\{z:B+z\subseteq A\}\) this gives
\[
ab\le2N+(b-2)|J|,\qquad
a-|J|\le\frac{2(b+c-\sigma)}{b-2}\le\frac{4b-12}{b-2}<4.
\]
In particular \(J\ne\varnothing\). Let \(K=\operatorname{Stab}(J+B)\), \(k=|K|\). Since \(J+B\subseteq A\), we have \(J+K=J\) by definition of \(J\). Kneser gives
\[
|B+K|\le a-|J|+k\le k+3.
\]
If \(B\) meets at least two \(K\)-cosets, then \(k\le3\) and \(6\le b\le k+3\), forcing \(k=3,\ b=6,\ A=J+B\) by equality. Here \(B=B+K\) because \(6=b\le|B+K|\le k+3=6\). Both \(A\) and \(B\) are therefore \(K\)-periodic, so each representation extends to a full orbit of three by adding a member of \(K\) to the first entry and subtracting it from the second. Thus \(r_{A,B}\) is a multiple of three everywhere; all degrees on \(C\) are at most two, contrary to \(T>0\).

Otherwise \(B\) lies in a single \(K\)-coset and \(A_0=J+B\) has size \(|J|\). Put \(v=a-|J|\le3\). As \(A_0\) is \(K\)-periodic and \(B\) lies in one \(K\)-coset, every \(z\in A_0+B\) has \(z-B\subseteq A_0\). Such sums have exactly \(b\) representations, all from \(A_0\), and all other sums have at most \(v\) representations. Since \(C\) is a maximizer, we obtain
\[
1=D_3(A,B)=3(a+b-3)-3|J|-vb=(3-v)(b-3),
\]
impossible for \(b\ge6\). This completes the induction and proves Theorem 3. \(\square\)

## 7. Deduction of Theorem 1

For finite \(G\) with \(\varnothing\ne X\ne G\), set \(C=-(G\setminus X)\). This gives \(F_3=D>0\), and \(C\) is the exact set of degrees below three. If \(c\ge3\), Theorem 3 applies. In alternative 1, the gap \(L<3<h-E\) forces \(C=C_0\); hence \(H=\operatorname{Stab}(X)\) is the core period and the two other core sets give the asserted bounds. In alternative 2 we obtain exactly the second case of Theorem 1. Both give \(S_3=S_4\).

If \(0<c<3\), use the finite fourth row of [Dual]: \(N-a-b+3=c-s\) where \(s=a+b-|X|-3>0\). This row's parameter is positive by the pigeonhole bound, so it is at most two. The dual-threshold theorem gives the assertion, including the core sum identity when \(h>3\) by its filled representation bounds as in §3. When \(h=2\), both hole and outlier counts must vanish. If \(X=G\), use \(U=V=G\): \(D=3(a+b-N-3)>0\), which gives the required gap and size identity.

For arbitrary \(G\), use the finitely generated subgroup and sufficiently large finite quotient construction in [Dual, §5]. Explicitly, the subgroup generated by \(A\cup B\) contains \(\operatorname{Stab}(X)\) since \(X\ne\varnothing\). If infinite, reduce its free coordinates modulo a sufficiently large integer to be injective on
\[
A\cup B\cup(A+B)\cup(X-X)\cup\bigl(X+(X-X)\bigr)
\cup(A+H)\cup(B+H)\cup(A+B+H).
\]
All nonzero representation counts are preserved and every period downstairs lifts to a period upstairs by testing its representative from \(X-X\). In the first case every filled coset meets the corresponding summand since there are fewer than \(h\) holes. Thus all filled cosets lift through points of \(A,B\); the last three sets in the injectivity list also preserve their sizes, intersections with the summands, and the sum identity. In the second case periodicity of \(A,B\) lifts by the same injectivity. \(\square\)

[GW]: https://arxiv.org/html/2601.17922v1
[Dual]: https://github.com/blakestone-x/math/blob/b54537eef3008eb7d9754ff4506ff2ffae154df9/Kneser-Pollard/complement-interpolation-3365/theorem.md
