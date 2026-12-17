# A Kneser–Pollard bound for popular sums at every threshold

**Research manuscript.** We give a proof of the numerical bound (2.42) proposed by Grynkiewicz and Wang, and the outlier-and-hole refinement (2.43) with the period taken at the top level. The proposed equality between two stabilizers is false; replacing it by inclusion gives a structural statement valid at all thresholds. The proof reduces to a symmetric assertion about zero-sum triples. A [companion lemma](proper-transform.md) handles the proper Dyson transform by localizing to cosets, charging the two orientations of each matching together, and intersecting the resulting periodic sets. The argument is not computer-assisted.

## 1. Main statement and distinction from the original conjecture

Let \(G\) be any abelian group, \(A,B\) finite nonempty subsets of sizes \(a,b\), and \(1\le t\le\min(a,b)\) an integer. Write
\[
 r(z)=|\{(x,y)\in A\times B:x+y=z\}|,\quad
 S_i=\{z:r(z)\ge i\},\quad X=S_t,\quad
 D=t(a+b-t)-\sum_z\min(t,r(z)).
\]
The truncated sum is \(\sum_{i=1}^t |S_i|\). Assume \(D>0\), so \(X\ne\varnothing\) since \(ab\ge t(a+b-t)\). The period \(H=\operatorname{Stab}(X)=\{x:X+x=X\}\) is finite as \(X\) is finite and nonempty. Set \(h=|H|\) and write \(t=M+u\) with \(h\mid M,\ 1\le u\le h\).

**Theorem 1.** There are finite \(H\)-periodic sets \(U,V\) such that with
\[
 \ell=|A\setminus U|+|B\setminus V|,\qquad
 \rho=|U\setminus A|+|V\setminus B|
\]
we have
\[
 \ell<u<h-\rho,\qquad
 D\le(u-\ell)(h-\rho-u)\le u(h-u).
\]
Moreover
\[
 |X|=|U|+|V|-2M-h,\qquad
 \sum_{z\notin X}r_{U,V}(z)=M(M+h),
\]
and \(r_{U,V}\) is at least \(M+h\) on \(X\) and at most \(M\) off \(X\). Consequently \(S_t=S_{t+1}\).

Put \(A'=A\cap U,\ B'=B\cap V\). Then \(U=A'+H,\ V=B'+H\), since fewer than \(h\) points are missing. Also
\[
 A'+B'=\{z:r_{A',B'}(z)\ge u\}=S_u=U+V,\qquad
 H\le\operatorname{Stab}(S_u).
\]
Indeed each point of \(U+V\) has at least \(h\) filled representations and loses at most \(\rho\); off \(U+V\) every actual pair uses an outlier, giving at most \(\ell\) representations. Similarly the top-level filled bounds give \(r\ge M+h-\rho>t\) on \(X\) and \(r\le M+\ell<t\) off it.

This concerns [Grynkiewicz and Wang, Conjecture 2.2 and (2.42)–(2.43)][GW]. One cannot replace the last inclusion by equality in general, as [the stabilizer counterexample][CE] shows. In \(\mathbb Z/6\mathbb Z\) take \(A=\{0,1,3,4\}, B=-A,\ t=3\). The representation counts are \(4,2,2,4,2,2\); \(D=1,\ H=\{0,3\},\ u=1\), while \(S_1=G\). Thus the full original structural conjunction is not asserted.

## 2. A finite symmetric assertion

Until §7, \(G\) is finite of order \(N\). For an ordered triple \(A,B,C\) of sizes \(a,b,c\), put
\[
 \sigma=a+b+c-N,\qquad
 T=\#\{(x,y,z)\in A\times B\times C:x+y+z=0\},\qquad
 F_t=t(\sigma-t)-T.
\]
The degree of a point, whether present or absent, is the number of representations of its negative by the other two sets. Let \(Y=-(G\setminus C)\). Then
\[
 F_t=\sum_{y\in Y}(r_{A,B}(y)-t)-(a-t)(b-t).
\]
The maximum over \(C\) is \(D\) in §1; a maximizing set contains every point of degree below \(t\), excludes every point of degree above \(t\), and may decide arbitrarily at ties.

If \(a,b,c\ge t>0\) and \(F_t>0\), then \(s:=\sigma-t>0\), and all three sizes exceed both \(t\) and \(s\). Indeed a size equal to \(t\) is impossible by the displayed formula and symmetry. Bounding \(r_{A,B}\le a\) gives \(0<F_t\le(a-t)(|Y|-b+t)\), hence \(a>s\); permute the sets for the others. No set equals \(G\): if \(C=G\), for instance, \(F_t=-(a-t)(b-t)\le0\).

**Theorem 2 (model assertion).** For a positive integer \(t\) with \(a,b,c\ge t,\ F_t>0\), there are three nonempty sets \(A_0,B_0,C_0\) with the same exact stabilizer \(H\) of order \(h\), and \(M\ge0\) divisible by \(h\), satisfying
\[
 \sigma_0=2M+h,\qquad T_0=M(M+h).
\]
Here the subscript zero denotes quantities for these model sets. Model degrees are at most \(M\) inside each model coordinate and at least \(M+h\) outside. Let \(L\) be the total number of actual points outside their model sets, and \(E\) the total number of model points missing from the actual sets. With \(u=t-M\),
\[
 L<u<h-E,\qquad F_t\le(u-L)(h-E-u). \tag{1}
\]

A few useful consequences hold for any model satisfying this assertion. We have \(\sigma=2M+h+L-E\). At points inside their model sets, actual degrees are at most \(M+L<t\); at points outside, they are at least \(M+h-E>t\). Indeed each outlier gains and each hole loses at most one representation at a fixed point. A coordinate maximizing its response to the other two must therefore coincide with its model set. Each model size is at least \(M+h\), since it exceeds \(M\) by the actual size bound and \(L<u\), and is divisible by \(h\). No model set is full, by this lower bound on the other two and \(\sigma_0=2M+h\).

There is also a threshold symmetry. The inequalities (1) transfer to threshold \(s=\sigma-t\) with the same model, since \(s-M=h+L-E-u\) and the two factors in (1) interchange. This algebraic transfer does not require the sizes to be at least the new threshold.

## 3. Inductive reductions

Prove Theorem 2 by lexicographic induction on
\[
 (t,\ N,\ -F_t,\ s,\ -(a^2+b^2+c^2)).
\]
This is well founded: the first two entries are positive integers and for fixed \(t,N\) the remaining entries have finite ranges. If \(s<t\), apply induction at \(s\) and transfer back. Henceforth \(s\ge t\) and \(\sigma\ge2t\).

If a coordinate is not maximizing, change the membership of one point for a strict increase of \(F_t\). All sizes remain at least \(t\), so use induction at the larger defect. In its model the changed point must now have the same membership as its model membership: it was edited in the favorable direction, and its degree is unchanged by its own membership. Reversing an insertion now costs at least \(u-L\) of defect, since the point has degree at most \(M+L\). Reversing a deletion costs at least \(h-E-u\). Thus (1) survives with \(E\) or \(L\), respectively, increased by one; positivity forces the strict inequalities. This proves the assertion in this case without having to change all the way to a maximizing response.

If an included point has degree exactly \(t\), deleting it preserves \(F_t\), lowers \(s\) and leaves sizes at least \(t\). The induction model would forbid a degree equal to \(t\) anywhere, including that same point. We can thus suppose that each coordinate equals the set of points with degree strictly below \(t\) against the opposite pair. In particular, a period of any coordinate is a period of all three, by invariance of the degree functions deciding the other two.

**Small coordinate reduction.** If, say, \(t<a<2t\), replace \(A,B,C\) by \(A,\bar B,\bar C\), bars denoting complements. Put \(j=a-t\in[1,t-1]\). The new excess is \(2a-\sigma\), the triple count is \(a(N-b-c)+T\), and the defect at \(j\) is \(F_t\). All sizes exceed \(j\), since \(b,c>s\). Apply induction, writing \(P_0,Q_0,R_0\) for the resulting model, \(M',h\) for its parameters, \(\lambda_i,\eta_i\) for its outliers and holes in each coordinate, and \(L',E'\) for the totals. Set \(p=|P_0|\) and undo the two complementations on the model. This preserves the exact stabilizers. The resulting model has
\[
 M=p-M'-h\ge0,\qquad
 \sigma_0=2p-2M'-h=2M+h,\qquad
 T_0=p(p-2M'-h)+M'(M'+h)=M(M+h).
\]
The first model degree function changes by the additive constant \(p-2M'-h\); each of the other two becomes \(p\) minus its former value. This gives exactly the required degree bounds. Outliers and holes interchange in the last two coordinates, and
\[
 u=t-M=h-(j-M')+\lambda_1-\eta_1,\quad
 u-L=h-E'-(j-M'),\quad h-E-u=j-M'-L'.
\]
Thus (1) holds. We may now suppose every size is at least \(2t\).

## 4. Any common period finishes the induction

Suppose the three actual sets have a nontrivial common stabilizer \(K\) of order \(k\), taken to be the full common stabilizer. In \(G/K\) write \(\sigma_*,T_*\) for the quotient trio's excess and count. Then \(\sigma=k\sigma_*,\ T=k^2T_*\). Define
\[
 f(x)=x(\sigma_*-x)-T_*,\qquad \theta=t/k.
\]
We have \(f(\theta)>0\). At each integer \(j\) given by rounding \(\theta\) up or down, \(f(j)\le0\). For \(j=0\) this is immediate. Otherwise, if \(f(j)>0\), apply induction since \(1\le j\le t\) and the quotient has smaller order; the quotient sizes are at least \(j\). The quotient degrees are the original degrees divided by \(k\), hence below \(\theta\) on included points and at least \(\theta\) on excluded points. At either rounding they qualify as maximizing responses, with ties allowed. The induction model forces exact coincidence with the quotient trio, giving it a nontrivial common period by (1), contrary to the definition of \(K\).

It follows that \(\theta=m+\delta\), \(m\) a nonnegative integer and \(0<\delta<1\). Both endpoint values must be zero, since
\[
 f(\theta)=(1-\delta)f(m)+\delta f(m+1)+\delta(1-\delta)>0
\]
and each endpoint is a nonpositive integer. Thus \(\sigma_*=2m+1,\ T_*=m(m+1)\). Use the actual sets as the model with \(h=k,\ M=mk\). The degree bounds follow by divisibility, and (1) holds with equality.

## 5. Dyson transforms and the absence of a proper one

The only external theorem needed below is [Kneser's addition theorem][GW]: for nonempty finite sets \(U,V\) with \(K=\operatorname{Stab}(U+V)\),
\[
 |U+V|\ge |U+K|+|V+K|-|K|.
\]
For \(t=1\) the exact degree rules give \(C=-(G\setminus(A+B))\), and \(\sigma=a+b-|A+B|\ge2\). Kneser supplies a nontrivial period of \(C\), so §4 applies. Suppose now \(t\ge2\).

If two sets admit an overlap after translation at least \(t\) but smaller than both sizes, relabel them \(A,B\), translate and compensate in \(C\) so the translations sum to zero. This preserves the original sizes, defect and degree rules, and the model conclusion transfers back. Replace them by \(P=A\cup B,\ Q=A\cap B\). This preserves \(\sigma\), does not increase \(T\) since \(r_{A,B}=r_{P,Q}+r_{A\setminus B,B\setminus A}\), and increases the sum of squared sizes by \(2|A\setminus B||B\setminus A|>0\). Induction therefore supplies the transformed model. All smaller groups at thresholds at most \(t\) are available as well. These are precisely the hypotheses of the [proper-transform lemma](proper-transform.md). It gives a nontrivial common period, completing this case by §4.

Otherwise order the sizes \(a\ge b\ge c\ge2t\). In particular every \(|A\cap(B+x)|\) is either \(b\) or at most \(t-1\). Let
\[
 J=\{x:B+x\subseteq A\},\quad v=a-|J|.
\]
Summing these overlaps gives
\[
 ab\le b|J|+(t-1)(N-|J|),\qquad
 v\le\frac{(t-1)(b+c-\sigma)}{b-t+1}
 \le\frac{2(t-1)(b-t)}{b-t+1}<2t-2.
\]
Thus \(J\ne\varnothing,\ v\le2t-3\le b-3\). Write
\[
 A_0=J+B,\quad K=\operatorname{Stab}(A_0),\quad k=|K|,\quad
 B_0=B+K,\quad m=|B_0|/k,\quad e=|B_0|-b,\quad d=|A\setminus A_0|.
\]
Here \(A_0,B_0\) are auxiliary sets, not yet an assertion of a model. We have \(A_0\subseteq A,\ J+K=J\) by the definition of \(J\). Kneser gives \(|A_0|\ge |J|+(m-1)k\), and equality holds: a strict inequality would add at least \(k\), contrary to \(v\le b-3\). Thus
\[
 v=(m-1)k+d,\qquad d+e\le k-3. \tag{2}
\]

### Several cosets are impossible

Suppose \(m\ge2\). Work in \(G/K\), writing a bar here for quotient image. For a quotient shift \(z\notin\bar J\), write
\[
 p_z=|\overline{A_0}\cap(\overline{B_0}+z)|.
\]
The number of these shifts and the sum of their overlaps are
\[
 n=\frac{N-|J|}{k}=\frac{b+c-\sigma+v}{k}\le2m-1,\qquad
 \sum_{z\notin\bar J}p_z=m(m-1).
\]
Indeed \(c\le b,\ v\le2t-3,\ \sigma\ge2t\) give \(n<2m\). The overlap sum follows by subtracting the full intersections over \(\bar J\) and using (2). Each \(p_z\) obeys
\[
 kp_z-e\le t-1,\qquad p_z\le\lfloor m/2\rfloor
\]
since every lift has actual overlap at most \(t-1\), \(2t\le mk-e\) and \(e<k\). If \(m\) is odd then \((2m-1)(m-1)/2<m(m-1)\), impossible.

Let \(m=2l,\ t=lk-u_0\), so \(e\le2u_0\) and \(d+2u_0\le k-3\) by (2) and \(v\le2t-3\). Now \(n\ge2m-2\). Call a shift saturated if \(p_z=l\). Define its hole charge to be the number of points of \(B_0\setminus B\) whose translates by a lift of \(z\) belong to \(A_0\); this is independent of the lift since \(A_0\) is periodic. The total charge over all shifts outside \(\bar J\) is \((m-1)e\): each hole has \(|\overline{A_0}|-|\bar J|=m-1\) such shifts. Every saturated shift has charge at least \(u_0+1\), since its filled overlap is \(lk\). Thus \(n=2m-2\) is impossible: all these shifts would be saturated, contradicting \(e\le2u_0\).

Hence \(n=2m-1\). Let \(R\) count nonsaturated shifts outside \(\bar J\). Since the sum of the shortfalls from \(l\) is \(l\), we have \(R\le l\). In particular there is a saturated shift, so \(\delta=e-u_0\ge1\). The formula for \(n\) and \(c\le b,\ \sigma\ge2t\) give
\[
 (2m-1)k\le 2b-2t+v=(2m-1)k+d-2(e-u_0),
\]
so \(d\ge2\delta\) and \(2e\le d+2u_0\le k-3\).

At each saturated shift the charge must be at least \(u_0+1\) **plus** the overlap on \(A\setminus A_0\), for every lift. Average over these \(k\) lifts. A fixed point of \(A\setminus A_0\) has \(m\) candidate quotient shifts bringing a coset of \(B_0\) to its coset, all outside \(\bar J\). At least \(m-R\) are saturated; its summed average overlap over them is at least \(m-R-e/k\), since each involved \(B_0\)-coset loses its hole fraction exactly once. Summing over the \(d\) points yields
\[
 (2m-1-R)(u_0+1)+(m-R-e/k)d\le(m-1)e.
\]
Insert \(d\ge2\delta,\ e=u_0+\delta\) and rearrange:
\[
 (m-R)u_0+(m+1-2R-2e/k)\delta+(2m-1-R)\le0 .
\]
This is impossible since \(2R\le m,\ 2e<k\). Thus \(m=1\).

## 6. The one-coset case

Now \(B\) lies in a single \(K\)-coset, \(|A_0|=|J|\), and \(A_1=A\setminus A_0\) has size \(v\). Every \(z\in A_0+B\) has \(z-B\subseteq A_0\). Thus this summand contributes \(b\) representations everywhere on \(A_0+B\), a set of size \(|J|\) disjoint from \(A_1+B\). Also \(C=-(G\setminus S_t)\) by the exact degree rule, hence \(D=F_t>0\).

If \(v<t\), then \(X=A_0+B\) is \(K\)-periodic with \(k\ge b\), and §4 applies. For \(v\ge t\) the defect at threshold \(t\) of \(A_1,B\) equals \(D\), by subtracting the saturated contribution \(t|J|\). This excludes \(v=t\). Write \(Y=\{z:r_{A_1,B}(z)\ge t\}\). It is nonempty and contained in a single \(K\)-coset, since \(v<2t\) and each popular sum needs at least \(t\) points of \(A_1\) in one coset.

Set \(j=v-t\in[1,t-1]\). The trio \(A_1,G\setminus B,-Y\) has defect \(D\) at \(j\) by the complement identity of §3 applied to \(A_1,B,-(G\setminus Y)\). All sizes exceed \(j\). Indeed \(A_0\) is now nonempty and proper, so \(N\ge2k\ge2b\); also the pair formula in §2 gives \(0<D\le(v-t)(|Y|-b+t)\), implying \(|Y|>b-t\ge t\). The third coordinate is maximizing, since \(r_{A_1,G\setminus B}=v-r_{A_1,B}\) and the degree criterion for \(-Y\) is therefore at most \(j\). By induction at \(j\), this coordinate has a nontrivial period contained in \(K\), as \(Y\) lies in one \(K\)-coset. It is also a period of \(X=(A_0+B)\cup Y\), and thus of \(C\). This finishes §4's reduction and proves Theorem 2. \(\square\)

## 7. Returning to pairs

First let \(G\) be finite. If \(X=G\), use \(U=V=G\): here \(D=t(a+b-N-t)>0\), giving \(h=N,\ M=0,\ u=t,\ \rho=2N-a-b\) and all conclusions directly. Otherwise set \(C=-(G\setminus X)\). Then \(F_t=D>0\). If \(c\ge t\) use Theorem 2 directly. If \(c<t\), let \(s=\sigma-t=a+b-|X|-t\); then \(s>0\) by \(D>0\), and \(s<c\) because \(X\ne G\) gives \(a+b-N<t\) by pigeonholing. Apply Theorem 2 at \(s\), where \(F_s=D\), and transfer back by §2. In both cases \(C=C_0\) by the strict model degree bounds, since it is a maximizing response. Hence the model period is exactly \(\operatorname{Stab}(X)\). Taking \(U=A_0,V=B_0\) in the model proves all claims in §1 by its two identities and (1).

For arbitrary abelian \(G\) restrict to the subgroup generated by \(A\cup B\), which contains \(H\) since \(X\) is nonempty and \(H\subseteq X-X\). If infinite, write it as \(\mathbb Z^r\oplus F\) with \(F\) finite; reducing the free coordinates modulo a sufficiently large integer gives a finite quotient map \(\pi\) injective on
\[
 A\cup B\cup(A+B)\cup(X-X)\cup(X+X-X)
 \cup(A+H)\cup(B+H)\cup(A+B+H).
\]
All nonzero representation counts are preserved. Every period of \(\pi X\) lifts to a member of \(X-X\), and that member is a period of \(X\) by injectivity on \(X\cup(X+X-X)\). Thus the period order is unchanged. Since fewer than \(h\) holes occur in the finite conclusion, every filled coset meets its respective summand. Lift these cosets through the corresponding original points of \(A,B\). Injectivity on the last three sets preserves the sizes, errors and filled representation counts, including the sum off \(X\). This proves Theorem 1. \(\square\)

[GW]: https://arxiv.org/html/2601.17922v1
[CE]: https://github.com/blakestone-x/math/blob/3856b08d2c32d80afc6410f1dc3a5649f9f39d1c/Kneser-Pollard/stabilizer-counterexample-2828/theorem.md
