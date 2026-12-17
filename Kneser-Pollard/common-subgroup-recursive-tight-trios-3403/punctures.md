# The three one-point perturbations cannot obstruct a common slice

Here \((A,B,C)\) is an \(m\)-tight trio as in the [main note](theorem.md). Call a set **punctured-periodic** if it differs in exactly one point from a set with a nontrivial period. This includes either adding a point or deleting one.

**Lemma.** Suppose \(m\ge1,\ |A|,|B|,|C|\ge2m+1\) and all three coordinates are punctured-periodic. Then they have a common single-slice subgroup: some nontrivial proper subgroup has exactly one partially occupied coset in each coordinate.

## 1. Differences and the exceptional points

Write indicator functions as
\[
 1_A=1_{A_0}+\epsilon_A\delta_a,\qquad
 1_B=1_{B_0}+\epsilon_B\delta_b,\qquad
 1_C=1_{C_0}+\epsilon_C\delta_c ,
\]
where \(\epsilon_A,\epsilon_B,\epsilon_C\in\{1,-1\}\) and \(\delta_x\) is the point mass at \(x\). Choose the representations with the orders of the exact baseline periods
\[
 U=\operatorname{Stab}(A_0),\quad V=\operatorname{Stab}(B_0),\quad W=\operatorname{Stab}(C_0)
\]
individually maximal. They are nontrivial proper subgroups: each original coordinate and its complement have size at least \(2m+1\), the latter by the size identity. If two periods intersect nontrivially, the intersection works for both associated coordinates. Their convolution is constant on its cosets except possibly in the sum of the two partial cosets. The third coordinate, given by its exact degree response, therefore has at most one partial coset too, and aperiodicity forces exactly one. Assume henceforth that the three periods intersect trivially in pairs.

For every \(u\in U\) write \(\Delta_u f(x)=f(x+u)-f(x)\). We claim
\[
 x\longmapsto 1_B(x)+\epsilon_A 1_C(-a-x)\quad\text{is }U\text{-periodic}. \tag{1}
\]
Indeed the degree deciding membership in \(B\) has the form of a \(U\)-periodic integer function plus \(\epsilon_A1_C(-a-x)\). On a \(U\)-coset where \(B\) is partial, the threshold rule forces (1) to be constant there. On a coset where \(B\) is constant the corresponding reflected slice of \(C\) must also be constant, by the reverse degree rule. This proves (1), and cyclic versions hold.

If \(U=\{0,u\}\) has order two, the same set \(A\) can be represented by switching the whole exceptional coset's baseline status, changing the point \(a\) to \(a+u\) and the sign to \(-\epsilon_A\). The new baseline is still \(U\)-periodic and hence has exact period \(U\) by maximality. We may perform this switch independently on any order-two axis.

## 2. The three periods form a direct sum

Suppose instead \(0\ne u=v+w\), with \(u\in U,\ v\in V,\ w\in W\). Both \(v,w\) are nonzero. Apply \(\Delta_u\) in (1). The two baseline terms are orthogonal for the counting inner product: the derivative of \(1_{B_0}\) is its derivative along \(w\), with sum zero on each \(W\)-coset, whereas the derivative of \(x\mapsto1_{C_0}(-a-x)\) is \(W\)-periodic. Each derivative is nonzero by the exact periods. Their squared norms are at least \(2|V|\) and \(2|W|\), since positive and negative parts are nonempty unions of the respective period cosets.

Their signed sum is the negative of the two point-mass derivatives with signs. Each point-mass derivative has norm \(\sqrt2\), so
\[
 2|V|+2|W|\le8.
\]
Thus \(|V|=|W|=2\), and cycling the dependence gives \(|U|=2\) too. Equality in the triangle inequality requires the two point-mass derivatives to have identical supports. Hence \(s=a+b+c\in\{0,u\}\), and the corresponding conclusions for \(v,w\) force \(s=0\). Switching the representation on just the \(U\)-axis preserves the same periods but changes \(s\) to \(u\), a contradiction. Therefore \(U+V+W\) is direct.

Now apply \(\Delta_u\Delta_v\Delta_w\) to (1) for arbitrary nonzero \(u\in U,\ v\in V,\ w\in W\). The baseline terms vanish, and the two remaining derivatives must have the same support. These supports are translates by \(b\) and \(-a-c\) of
\[
 \{0,-u\}+\{0,-v\}+\{0,-w\},
\]
with eight distinct points by directness. Thus \(s\) stabilizes this product set for every choice. Its components vanish except possibly on axes of order two: a translation preserving every \(\{0,-u\}\) must be \(0\) or \(-u\) for every nonzero \(u\). Switch precisely the nonzero components to arrange \(s=0\). Now the two point masses coincide before taking differences and their common triple derivative is nonzero. Hence \(\epsilon_B+\epsilon_A\epsilon_C=0\).

There are either three deletions or one deletion. In the latter case complement both added coordinates and use the complement identity of [Dichotomy, §2][Dich]; this preserves tightness with the updated parameter and changes the two additions into deletions. Translate the three centers to zero, which is allowed since \(s=0\). These operations preserve the problem of finding a common single-slice subgroup.

From here \(m\) denotes the **current** parameter and \(t=m+1\). All three current sizes exceed \(t\). For the complemented case, if the retained size was \(a_*\) and the old parameter \(m_*\), then \(t=a_*-m_*\), and the two complemented sizes are at least \(a_*\) by the original lower bounds. In the unchanged case the claim follows immediately. Thus we now have
\[
 A=A_0\setminus\{0\},\qquad B=B_0\setminus\{0\},\qquad C=C_0\setminus\{0\}.
\]

## 3. Central counts

By (1), \(\Delta_u1_{B_0}\) is the same as \(\Delta_u1_{-C_0}\) for \(u\in U\), and is therefore invariant under \(V+W\). The analogous facts hold cyclically. In particular \(\Delta_v\Delta_w1_{A_0}=0\) for \(v\in V,\ w\in W\). Taking nonzero \(v,w\) and evaluating at zero shows that at least one of \(v,w\) belongs to \(A_0\), since \(1_{A_0}(0)=1\).

The function \(r_{B_0,C_0}\) is constant on \(V+W\). Its value at zero is at least \(t+1\): deleting the two centers removes just the pair \((0,0)\), and zero is absent from \(A\). At the negative of the nonzero point in \(A_0\cap(V+W)\) just found, the value is at most \(m+2=t+1\), since two deletions lose at most two pairs. Thus all three baseline opposite counts at zero equal \(t+1\). In particular, writing \(T\) for the zero-sum triple count of its arguments,
\[
 T(A_0,B,C)=t^2,\qquad T(A_0,B_0,C_0)=(t+1)^2 . \tag{2}
\]
The first identity adds \(t\) triples to \(m(m+1)\); the second adds \(3t+1\) to \(m(m+1)\), counting one deleted center or all three.

## 4. Perturbing one mirrored pair

Write \(u=|U|\). On a partial \(U\)-coset \(D\) of \(B\), (1) gives \(B\cap D=-(C\cap(-D))\); the partial cosets correspond both ways. Let \(k=|B\cap D|\), so \(1\le k<u\). The degree of \(B\) against \(A_0,C\) is constant and equal to \(t\) on \(D\): deleting zero from \(A_0\) lowers it by one on the occupied part and by zero on the unoccupied part, and both parts occur. The analogous degree on \(-D\) against \(A_0,B\) is also \(t\).

There are at least two such partial cosets. Indeed any nonzero \(u'\in U\) has \(\Delta_{u'}1_{B_0}\ne0\) by the exact period \(V\). The derivative is invariant under \(V+W\), so a witness of partial occupancy occurs throughout a translate of \(V+W\), in \(|V+W|\ge4\) distinct \(U\)-cosets by directness. Deleting zero spoils at most one.

Fill \(D\) in \(B\) to get \(B'\), empty \(-D\) in \(C\) to get \(C'\), and retain \(A_0\). All three sizes are at least \(t\). For the only possible issue, \(|C|-t\) is a positive multiple of \(u\): \(r_{B,C}(0)=t\) counts exactly the contribution to \(|C|\) of all partial cosets, plus a multiple of \(u\) from matched full cosets.

The original size excess for \(A_0,B,C\) is \(2t\). The new excess is \(2t+u-2k\). From (2) and the constant degrees just established, the new count is
\[
 t^2+t(u-2k)-k(u-k),
\]
since the \(u-k\) added points and \(k\) removed points all pair via \(U\subseteq A_0\). Hence the defect at \(t\) is exactly \(k(u-k)>0\).

Apply [Pair, Theorem 2][Pair] to this new trio. Write \(A^*,B^*,C^*\) for its model, \(H\) for the exact common period of order \(h\), and \(M,L,E\) for the usual parameter, outliers and holes. Put
\[
 \alpha=t-M-L,\qquad \beta=M+h-E-t .
\]
The model gives \(\alpha,\beta>0,\ \alpha\beta\ge k(u-k)\); the size identity gives \(\beta-\alpha=u-2k\). Thus \(\alpha\ge k,\ \beta\ge u-k\).

We have
\[
 A_0\subseteq A^*,\qquad B'\subseteq B^*,\qquad C^*\subseteq C'. \tag{3}
\]
Indeed away from zero each member of \(A_0\) had degree at most \(t-1\) against \(B,C\), which rises by at most \(u-k\); the central degree falls by \(k\). Thus none reaches \(t+\beta\), the outside-model lower bound. A member of \(B'\) had degree at most \(t\) against \(A_0,C\), including the newly filled points, and that degree cannot rise. Every point omitted from \(C'\) had degree at least \(t\) against \(A_0,B\), including the newly omitted points, and that degree cannot fall. These prove (3) by the model gap.

Also \(U\le H\): \(A_0\) is \(U\)-periodic and differs from \(A^*\) by fewer than \(h\) points. For any \(u'\in U\), \(A^*\setminus(A^*+u')\) has size less than \(h\) but is \(H\)-periodic, so is empty. The same observation applies to nested periodic sets in either inclusion direction.

Take another partial \(U\)-coset \(D'\) of \(B\). At its occupied points the new degree against \(A_0,C'\) equals \(t-k\,1_{\{D-D'\subseteq A_0\}}\); by (3) it is at most \(t-\alpha\). It follows that \(D-D'\subseteq A_0\) and \(\alpha=k,\ \beta=u-k\). This argument works for **every** choice of \(D,D'\).

Returning to the witness translate of \(V+W\), all but at most one of its \(|V+W|\ge4\) points represent partial cosets of \(B\). Their differences fill \(V+W\) by pigeonholing. Hence \(V+W\subseteq A_0\) and \(U+V+W\subseteq A_0\). The same argument with the roles cycled shows that \(B_0,C_0\) contain this subgroup too.

## 5. Saturation is impossible

Use §4 at the central coset \(D=U\), now known to be partial with \(k=u-1\). The modified trio is \(A_0,B_0,C_0\setminus U\). By (3) we have holes only in the first two coordinates and outliers only in the third. In addition to \(U\le H\), we get \(V\le H\) by the same nested-period argument. Both \(A_0\subseteq A^*\) and \(B_0\subseteq B^*\) must be strict: their respective exact periods \(U,V\) are disjoint and both nontrivial. Thus \(E>0\). Since \(\alpha+\beta=u\),
\[
 E+L+u=h,\qquad |C_0\setminus C^*|=L+u<h .
\]
Now \(W\le H\) by the nested-period argument as well.

Reinstate \(U\) in the third coordinate to recover the baseline trio. Its hole count is still \(E\); its outlier count is \(L_0=L+u\). We have
\[
 M+L_0=t+1=M+h-E .
\]
Starting from the model, each hole deletes at most \(M\) triples and each third-coordinate outlier adds at least \(M+h-E\) through the remaining two coordinates. Thus
\[
 T(A_0,B_0,C_0)\ge M(M+h)-ME+L_0(M+h-E)=(t+1)^2 .
\]
There is equality by (2). In particular no third-coordinate outlier can have a model neighbor pair using two holes: those two holes would delete only one pair for that outlier, making its gain strictly larger than \(M+h-E\).

Choose \(0\ne w\in W\). Since \(w\notin U\), there exists \(x\notin A_0\) with \(x+w\in A_0\). The identity \(\Delta_w1_{A_0}=\Delta_w1_{-B_0}\) gives \(-x\notin B_0\), \(-x-w\in B_0\). But \(w\in H\), so \(x\in A^*,\ -x\in B^*\). These are two model holes forming a pair for the outlier \(0\in C_0\setminus C^*\), the contradiction required. \(\square\)

[Dich]: https://github.com/blakestone-x/math/blob/9514fde985e107835b2e83d73b553347a9a2be4d/Kneser-Pollard/normalized-tight-trio-dichotomy-3396/theorem.md
[Pair]: https://github.com/blakestone-x/math/blob/5711ee61626fb2d21e7cd56475da82e34e6433d1/Kneser-Pollard/all-thresholds-3381/theorem.md