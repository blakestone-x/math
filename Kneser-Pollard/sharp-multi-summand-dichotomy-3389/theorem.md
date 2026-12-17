# A sharp dichotomy for popular sums of three or more sets

**Scope.** This is an extension of the [two-summand Kneser–Pollard theorem][Pair] to representations by ordered tuples, with no distinctness constraint. It is not a claim to solve a separately identified published \(k\)-summand conjecture. The result distinguishes the case where the popular level is the whole sumset from the case where some represented sums have low multiplicity. Both bounds are attained. The proof uses [the symmetric trial model][Pair] and the [periodic intersection lemma][Grid] but does not depend on any computation.

## 1. Statement

Let \(k\ge3,\ t\ge1\) be integers. Let \(A_1,\ldots,A_k\) be finite sets of sizes \(a_i\ge t\) in an abelian group \(G\). Define
\[
 r(z)=\#\{(x_1,\ldots,x_k)\in A_1\times\cdots\times A_k:\ \sum_i x_i=z\},\qquad
 S_j=\{z:r(z)\ge j\}.
\]
Write \(S=S_1,\ X=S_t\), and
\[
 D=t\left(\sum_i a_i-(k-1)t\right)-\sum_z\min(t,r(z)).
\]

**Theorem.** Suppose \(D>0\). Then \(X\ne\varnothing,\ S_t=S_{t+1}\), and \(H=\operatorname{Stab}(X)\) has finite order \(h>t\).

* If \(X=S\), then
\[
 D\le (k-1)t(h-t).
\]
Equality is equivalent to all the \(A_i\) being \(H\)-periodic and the quotient sumset having size \(\sum_i |A_i/H|-(k-1)\).
* If \(X\ne S\), let \(R=\max_{z\in S\setminus X}r(z)\), the **largest** subthreshold multiplicity. Then \(h>(k-1)t\), and
\[
 \boxed{\quad D\le (t-1)\bigl(h-(k-1)t\bigr)-(R-1)(h-t).\quad} \tag{1}
\]
In particular \(D\le(t-1)(h-(k-1)t)\). If equality holds in (1), the low sums \(S\setminus X\) form a single \(H\)-coset and every one has multiplicity \(R\).

The second bound is sharp for every \(k,t,h,R\) with \(1\le R<t\) for which its right side is positive. The assumption of at least three summands matters; for two summands the top period can be smaller than the threshold.

## 2. Elementary bounds and the whole sumset

For \(m\ge2\) finite nonempty summands \(B_1,\ldots,B_m\) with sumset \(P\), every represented point has at least
\[
 \sum_j |B_j|-|P|-(m-2) \tag{2}
\]
representations. For two sets this is the Kemperman–Scherk bound, an immediate consequence of [Kneser's theorem, see Proposition 1.4][GW]. Indeed with \(K=\operatorname{Stab}(B_1+B_2)\), any one representation supplies \(|K|\) paired translates, minus at most \(|B_1+K|-|B_1|+|B_2+K|-|B_2|\) holes. For more summands, first count representations by the sumset of the first \(m-1\) sets and the last set. Each contributes at least one tuple, and expanding just one of them by induction gives (2). In particular the presence of a uniquely represented point implies \(|P|\ge\sum_j|B_j|-(m-1)\).

If \(X\) were empty, the truncated sum would be \(\prod_i a_i\), at least \(t(\sum_i a_i-(k-1)t)\) by expanding \(\prod_i(t+(a_i-t))\) and using \(k\ge3\). Thus \(X\ne\varnothing\), and its stabilizer is finite.

If \(X=S\), we have \(D=t(\sum_i a_i-|S|-(k-1)t)\). The positivity and (2) imply \(\min_{z\in S}r(z)>(k-1)t-(k-2)\ge t\), so \(S_{t+1}=X\). In the quotient by \(H\) every partial sumset of the images is aperiodic, since any of its periods stabilizes the whole sumset. Iterated Kneser gives \(|S|\ge\sum_i |A_i+H|-(k-1)h\). This proves the first bound and its equality characterization, as well as \(h>t\). It is sharp by taking all \(A_i=H\).

## 3. The three-set models of complementary sums

It remains to consider \(X\ne S\), so \(1\le R<t\). Work first in finite \(G\) of order \(N\). Define
\[
 C=-(G\setminus X),\qquad T=\sum_{z\notin X}r(z),
\qquad P_i=\sum_{j\ne i}A_j,\quad p_i=|P_i|.
\]
Let \(r_i(y)\) count the \((k-1)\)-tuples of the other summands with sum \(y\). Write
\[
 \delta_i=p_i-\sum_{j\ne i}a_j+(k-2)t,\qquad
 b_i=\max\{1,(k-2)t-(k-3)-\delta_i\}.
\]
By (2), \(r_i(y)\ge b_i\) for every \(y\in P_i\). Projecting any representation of a point of multiplicity \(R\) gives \(b_i\le R\). In particular
\[
 \delta_i\ge (k-2)t-(k-3)-R\ge1. \tag{3}
\]

Let \(T_i\) be the number of zero-sum triples from \(P_i,A_i,C\), using the **set** \(P_i\) and not its representation weights. We have \(T\ge b_i T_i\). For \(\sigma_i=p_i+a_i-|X|\), the trial defect is
\[
 F_i=t(\sigma_i-t)-T_i=D+t\delta_i+(T-T_i)>t\delta_i .
\]
The sizes \(p_i,a_i\) are at least \(t\). Also \(c=|C|>t\): the pair representation count on negatives of elements of \(C\) is at most the original count, hence below \(t\). Thus \(p_i+a_i-N<t\), or \(\sigma_i-t<c\). If \(c\le t\), pigeonholing gives \(T_i\ge c(\sigma_i-c)\), implying
\(F_i\le(t-c)(\sigma_i-t-c)\le0\), a contradiction.

Apply [Theorem 2 of the two-summand proof][Pair] to \(P_i,A_i,C\) at \(t\). Denote its model by \(V_i,U_i,C_i\), with period \(H_i\) of order \(h_i\), model parameter \(M_i\), total outliers \(L_i\), and holes \(E_i\). Put
\[
 \alpha_i=M_i+L_i,\qquad g_i=M_i+h_i-E_i.
\]
The model gives
\[
 \alpha_i<t<g_i,\quad \sigma_i=\alpha_i+g_i,\qquad
 F_i\le(t-\alpha_i)(g_i-t),
\]
or equivalently \(T_i\ge\alpha_i g_i\). On the other hand
\[
 T=t(\sigma_i-t-\delta_i)-D<t g_i.
\]
Since \(T\ge b_iT_i\), this gives \(b_i\alpha_i<t\).

In fact \(M_i=0\). Otherwise \(M_i\) is a positive multiple of \(h_i\) and \(0<t-M_i<h_i\), so \(\alpha_i\ge M_i>t/2\). Therefore \(b_i=1\), forcing \(\delta_i\ge(k-2)(t-1)\ge t-1\). But \(F_i>t(t-1)\) is impossible since the model bounds \(F_i\le (t-M_i)(h_i-(t-M_i))\le h_i^2/4<t(t-1)\) for \(t\ge2\) and \(h_i<t\).

Consequently \(g_i=h_i-E_i>t\). The model's degree gaps imply
\[
 X_i:=\{z:r_{P_i,A_i}(z)\ge t\}=U_i+V_i=-(G\setminus C_i)
 \ \subseteq X,\qquad C\subseteq C_i. \tag{4}
\]
Every point of \(X_i\) has at least \(g_i\) original representations. Also \(T_i\ge L_i g_i\), and there are no \(C\)-outliers.

## 4. The union of periodic levels

Set
\[
 Y=\bigcup_i X_i,\qquad K=\bigcap_i H_i,\qquad g=\min_i g_i>t.
\]
By [the periodic intersection lemma, §2][Grid], applied to the \(C_i\), we have
\[
 \operatorname{Stab}(Y)=K,\qquad |K|\ge\min_i(h_i-|C_i\setminus C|)\ge g.
\]
Indeed the intersection contains \(C\) and the setwise holes are bounded by \(E_i\). The same lemma on each pair gives, writing \(e_i=|U_i\setminus A_i|\),
\[
 |H_i\cap H_j|\ge\min(h_i-|C_i\setminus C|,h_j-|C_j\setminus C|)
 \ge t+1+\min(e_i,e_j). \tag{5}
\]

**Claim.** Any sum using \(U_i\) in place of \(A_i\) for **at least two** indices, with the remaining terms from their actual sets, belongs to \(Y\).

For exactly two indices \(i,j\), suppose \(u_i+u_j+s\notin Y\), where \(s\) is the sum of the remaining terms. For each \(v\in H_i\cap H_j\), the shifted points \(u_i+v,u_j-v\) stay in their model sets. Whenever \(u_j-v\in A_j\), the element \(u_j-v+s\) belongs to \(P_i\) but not \(V_i\), as otherwise the given sum would belong to \(X_i\). These points are distinct, so
\[
 |H_i\cap H_j|\le e_j+|P_i\setminus V_i|\le e_j+t-1.
\]
Interchanging the indices contradicts (5). For three or more replaced coordinates, induct on their number. If a sum lies outside \(Y\), the same shift on any two replaced coordinates can never put the second into its actual set: that would reduce the number of replacements. Thus \(|H_i\cap H_j|\le e_j\) and likewise \(\le e_i\), again impossible. This proves the claim.

## 5. Exceptional representations and injective charging

We first show that in **every** original tuple of sum \(z\notin Y\), at least one complementary sum \(z-x_i\) is outside \(V_i\). Otherwise every \(x_i\) is outside \(U_i\), by (4). Work modulo \(K\) and use bars for images. Form the \(k\) sets
\[
 B_i=\overline{U_i}\cup\{\bar x_i\}.
\]
The sum \(\bar z\) has exactly one representation by these sets. A representation using at least two model entries would lie in \(\bar Y\) by the claim. A representation using exactly one, say \(u_i\), lies in \(\overline{X_i}\) because \(z-x_i\in V_i\). Both are impossible since \(Y\) is \(K\)-periodic. The same argument shows that every other sum of the \(B_i\) lies in \(\bar Y\). Hence (2) gives
\[
 |\bar Y|+1\ge \left|\sum_i B_i\right|\ge\sum_i|B_i|-(k-1)
 =\sum_i |\overline{U_i}|+1.
\]
Thus \(|X|\ge |Y|\ge\sum_i |U_i|\). Write \(\ell_i=|A_i\setminus U_i|\le L_i<t\). For any chosen index \(i\), we have \(T\ge T_i\ge g_i L_i\ge t\ell_i\); therefore
\[
 D=t\left(\sum_i a_i-|X|-(k-1)t\right)-T
 \le t\left(\sum_{j\ne i}\ell_j-(k-1)t\right)<0,
\]
a contradiction.

Now let \(W_i\) count the **ordered complementary tuples**, not just their distinct sums, whose sums lie outside \(V_i\). Each such tuple has at least \(g_i\) completions by \(x_i\in A_i\cap U_i\) to an original tuple of sum outside \(X\): the model degree at its complementary sum is at least \(h_i\) against \(U_i,C_i\), and deleting the holes in these two coordinates loses at most \(E_i\). For fixed \(i\), different complementary tuples give disjoint sets of completions. For different indices these sets of completions are also disjoint: a tuple counted for both would use two model entries and hence have sum in \(Y\subseteq X\). Thus
\[
 T\ \ge\ \sum_i g_i W_i\ \ge\ g\sum_i W_i. \tag{6}
\]
At each fixed \(z\notin Y\), assign each representation to the first index with complementary sum outside \(V_i\), which exists by the preceding argument. For that index deletion of \(x_i\) is injective, since its value is determined by \(z\) and the remaining tuple. Therefore
\[
 r(z)\le\sum_i W_i\le T/g<t.
\]
Here the last inequality follows from §3 for an index minimizing \(g_i\). This proves \(X=Y\). By (4), \(S_{t+1}=X\), and \(h=|K|\ge g>t\). Also \(\sum_iW_i\ge R\) by applying the charge to a point of largest subthreshold multiplicity.

## 6. The sharp low-multiplicity bound

Choose an index \(i\) with \(g_i=g\). Write \(b=b_i,\ L=L_i\). We have
\[
 T\ge gR\quad\text{by (6)},\qquad T\ge bT_i\ge gbL,\qquad
 \delta_i\ge(k-2)t-(k-3)-b.
\]
Using \(\sigma_i=g+L\) and \(D=t(\sigma_i-t-\delta_i)-T\),
\[
 D\le t\bigl(g-(k-1)t+(k-3)+b+L\bigr)-g\max(R,bL).
\]
We have \(1\le b\le R\), and \(L\ge1\) since \(X_i\subseteq X\ne S=P_i+A_i\), so the pair cannot be contained in its two model sets. Hence \(b+L\le bL+1\). Since \(g>t\),
\[
 t(b+L)-g\max(R,bL)\le t(R+1)-gR.
\]
This gives
\[
 D\le (t-R)g-(k-1)t^2+(k-2+R)t
 \le (t-R)h-(k-1)t^2+(k-2+R)t,
\]
which is (1). Its positivity forces \(h>(k-1)t\).

## 7. Rigidity at equality in (1)

Suppose equality holds. Since \(t-R>0\), §6 forces \(g=h\). By §4 and \(X=Y\),
\[
 h\ \ge\ \min_i(h_i-|C_i\setminus C|)\ \ge\ g=h.
\]
Choose an index attaining this middle minimum. Then \(g_i=h\) and \(E_i=|C_i\setminus C|=h_i-h\), so **all** its model holes are in the third coordinate: \(U_i\subseteq A_i,\ V_i\subseteq P_i\). Repeat §6 at this index. Equality requires \(bL=R\): otherwise \(t(bL+1)-g\max(R,bL)<t(R+1)-gR\). Also
\[
 T=hR=bT_i,\qquad T_i=hL.
\]
Thus every unweighted pair from \(P_i,A_i\) summing outside \(X\) has weight exactly \(b\), since each has weight at least \(b\).

Fix \(z_*\in S\setminus X\) with \(r(z_*)=R\). Its \(L\) unweighted pairs each use an outlier, because \(V_i+U_i\subseteq X\). For this fixed sum, each tagged outlier occurs in at most one pair. There are just \(L\) outliers, so every one appears, always paired with a member of the opposite core.

For each outlier, the model sum labels formed with the opposite core and lying in \(-C_i\) number at least \(h_i\), by the outside degree bound. They form a union of \(H_i\)-cosets. At most \(h_i-h\) labels are lost on restricting to \(-C=G\setminus X\), so at least \(h\) survive. The pairs counted this way are disjoint for different outliers since each uses the opposite core. As \(T_i=hL\), this exhausts all pairs outside \(X\) and every outlier has exactly \(h\) surviving labels. Its model labels must therefore number exactly \(h_i\), forming a single \(H_i\)-coset. This coset contains \(z_*\) for every outlier. Since \(H\le H_i\) and \(X\) is \(H\)-periodic, the surviving labels include \(z_*+H\) and thus equal it. Each label has \(L\) unweighted pairs, hence multiplicity \(bL=R\), proving the asserted rigidity.

## 8. Arbitrary groups and sharpness

The reduction from an arbitrary abelian group uses only preservation of the tuple counts and the period of \(X\). Restrict to the finitely generated subgroup spanned by the summands, containing \(H\subseteq X-X\). If it is infinite, reduce its free coordinates modulo a sufficiently large integer to be injective on
\[
 \bigcup_i A_i\ \cup\ (S+H)\ \cup\ (X-X)\ \cup\ (X+X-X).
\]
All nonzero tuple counts are preserved, and every period of the finite image of \(X\) lifts to a member of \(X-X\) that is a period upstairs by injectivity on \(X+X-X\). Injectivity on \(S+H\) also lifts the single-coset conclusion in the equality case.

For the sharpness of (1), let \(1\le R<t\) and suppose its right side is positive, hence \(h>(k-1)t\). Let \(H\) be any abelian group of order \(h\) and \(G=H\times\mathbb Z/k\mathbb Z\), identifying \(H\) with the zero slice. Take
\[
 A_1=H\cup B,\quad B\subseteq H\times\{1\},\quad |B|=R,\qquad
 A_i=H\cup\{(0,1)\}\quad(2\le i\le k-1),\qquad A_k=H.
\]
The sums in slices \(0,\ldots,k-2\) have at least \(h\) representations each: one may choose the indicated number of nonzero-slice terms, leaving at least two freely varying \(H\)-terms. Slice \(k-1\) requires every one of the first \(k-1\) summands to contribute in slice one, giving exactly \(R\) representations at each point. Thus \(X\) omits precisely this last slice, has stabilizer \(H\), and \(T=hR\). From \(\sum_i a_i=kh+R+k-2\) one obtains equality in (1). \(\square\)

[Pair]: https://github.com/blakestone-x/math/blob/5711ee61626fb2d21e7cd56475da82e34e6433d1/Kneser-Pollard/all-thresholds-3381/theorem.md
[Grid]: https://github.com/blakestone-x/math/blob/5711ee61626fb2d21e7cd56475da82e34e6433d1/Kneser-Pollard/all-thresholds-3381/proper-transform.md
[GW]: https://arxiv.org/html/2601.17922v1
