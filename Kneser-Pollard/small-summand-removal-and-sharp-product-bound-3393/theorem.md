# Removing every small summand from a popular-sum inequality

The [sharp multi-summand dichotomy][Multi] assumes each summand has at least \(t\) elements. Here we replace that assumption by the exact elementary obstruction to having any \(t\)-popular label in the positive-deficit regime. More strongly, if both high and low sums occur, every small summand is confined to a single coset of the top period. Removing all of them preserves the popular set up to translation and yields a sharp bound sensitive to the **product** of their sizes. This is an analytic extension, not a separately identified published conjecture.

## 1. Statement

Let \(k\ge3,\ t\ge1\) be integers and \(A_1,\ldots,A_k\) finite nonempty subsets of an arbitrary abelian group. Write \(a_i=|A_i|\), and let \(r(z)\) count ordered tuples with sum \(z\). Define
\[
 S=\{r>0\},\quad X=\{r\ge t\},\quad
 D=t\left(\sum_i a_i-(k-1)t\right)-\sum_z\min(t,r(z)),\qquad
 P=\frac{\prod_i a_i}{\max_i a_i}.
\]
A summand is **active** if \(a_i\ge t\) and **small** otherwise. Denote their index sets by \(J,I\), respectively. Put
\[
 s=|J|,\quad B=\prod_{i\in I}a_i,\quad
 c=\sum_{i\in I}(t-a_i),
\]
with empty product one.

**Theorem.** Assume \(D>0\).

* Exactly when \(P<t\), one has \(X=\varnothing\); then \(D=t(\sum_i a_i-(k-1)t)-\prod_i a_i\).
* If \(P\ge t\), then \(s\ge2\), \(X=\{r\ge t+1\}\), and \(H=\operatorname{Stab}(X)\) has finite order \(h>t\). For \(X=S\),
\[
 D\le(k-1)t(h-t)
\]
with equality exactly for \(H\)-periodic summands whose sumset in the quotient has size \(\sum_i |A_i/H|-(k-1)\).
* Suppose \(P\ge t,\ X\ne S\). Write \(f\) for the active tuple counts, \(Z=\{f\ge t\}\), and \(T_0=\sum_{z\notin Z}f(z)\). Then \(Z\) is nonempty and not the whole support of \(f\). Every small summand lies in one \(H\)-coset, and for **every** sum \(v\) of a tuple of small summands (including the empty sum if \(I=\varnothing\)),
\[
 X=Z+v,\qquad H=\operatorname{Stab}(Z),\qquad
 \sum_{z\notin X}r(z)=BT_0 .
\]
Define \(m=\max_{z\notin Z}f(z)\) and \(R=\max_{z\notin X}r(z)\). Then
\[
 1\le m\le R\le Bm<t,\qquad h>(k-1)t,
\]
and
\[
 \boxed{\quad D\le (t-Bm)h-(s-1)t^2+(s-2+m)t-tc.\quad} \tag{1}
\]
Equality forces the active low support to be a single \(H\)-coset with constant multiplicity \(m\), and the original low support to be a single \(H\)-coset with constant multiplicity \(R=Bm\). For every choice of \(s\ge2\), small sizes, \(t,h,m\) with \(k\ge3,\ 1\le Bm<t\) and positive right side, equality is attainable.

In particular, the earlier bound \((t-1)(h-(k-1)t)-(R-1)(h-t)\) still holds. It exceeds the right side of (1) by exactly
\[
 (Bm-R)(h-t)+t\left(m(B-1)-\sum_{i\in I}(a_i-1)\right)\ \ge\ 0. \tag{2}
\]
The product bound can therefore be strictly stronger even when the low multiplicity is uniform.

## 2. The nonempty level and whole support

Fixing all coordinates but one of largest size gives \(r(z)\le P\). Thus \(P<t\) implies the first alternative. For \(P\ge t\),
\[
 \sum_z\min(t,r(z))\ge\frac{t}{P}\sum_z r(z)=t\max_i a_i.
\]
Positivity of \(D\) now implies \(\sum_i a_i-\max_i a_i>(k-1)t\), so \(s\ge2\). If \(X\) were empty, the truncated total would be
\[
 \prod_i a_i\ge\prod_{i\in J}a_i
 \ge t^{s-1}\left(\sum_{i\in J}a_i-(s-1)t\right)
 \ge t\left(\sum_i a_i-(k-1)t\right),
\]
by expanding around \(t\) on the active coordinates. This is impossible. Thus \(X\) is finite nonempty and \(H\) is finite.

When \(X=S\), the proof of [Multi, §2][Multi] works without any size restriction: every represented point has multiplicity at least \(\sum_i a_i-|S|-(k-2)>(k-1)t-(k-2)\ge t\), by the iterated Kemperman–Scherk inequality there. Iterated Kneser in the quotient gives \(|S|\ge\sum_i |A_i+H|-(k-1)h\), with the stated bound and equality condition. In particular \(h>t\).

## 3. The active budget

Assume \(P\ge t,\ X\ne S\). Let \(\mathcal V\) be the **multiset** of the \(B\) sums from the small coordinates: equal labels are repeated with their tuple multiplicities. Then
\[
 r(z)=\sum_{v\in\mathcal V} f(z-v),\qquad
 D_0=t\left(\sum_{i\in J}a_i-(s-1)t\right)-\sum_z\min(t,f(z))
 \ge D+tc>0 .
\]
Indeed the original truncated sum dominates that of any one translate of \(f\). The level \(Z\) is nonempty by the active product estimate in §2. If \(Z\) were the whole support of \(f\), every represented sum of the full list would have at least \(t\) representations. Thus \(m\ge1\). Write \(K=\operatorname{Stab}(Z)\), \(q=|K|\).

We first obtain parameters \(g>t,\ w\ge m\) with
\[
 T_0\ge gw,\qquad D_0+T_0<tg. \tag{3}
\]

**At least three active sets.** Take \(w=m\). The proof of [Multi, §§3–6][Multi] at the active list gives \(g\le q\) and (3): there \(g\) is the minimum of the model margins \(g_i\), the estimate \(T_0<tg_i\) in §3 follows in fact from \(D_0+T_0=t(\alpha_i+g_i-t-\delta_i)<tg_i\), and (6) there gives \(T_0\ge gm\). The penultimate bound in §6 there is
\[
 D_0\le(t-m)g-(s-1)t^2+(s-2+m)t. \tag{4}
\]
For an infinite ambient group these numerical witnesses transfer by the finite reduction of [Multi, §8][Multi] on the active list alone: it preserves all active multiplicities, \(q\) and \(D_0\).

**Two active sets.** Use [the pair theorem, Theorem 1][Pair] at the active list. In its notation take
\[
 w=M+\ell,\qquad g=M+q-\rho,\qquad q\mid M,\quad M\ge0 .
\]
That theorem gives \(f\le w<t\) off \(Z\), \(f\ge g>t\) on \(Z\), and
\[
 D_0+T_0=t(g+w-t),\qquad D_0\le(t-w)(g-t).
\]
Subtracting gives \(T_0\ge gw\), proving (3). Also (4) holds since its right hand side for \(s=2\) is \((t-m)(g-t)\). At this point \(g\le q\) has not yet been proved in the two-active case.

## 4. Removing the small sets

Concavity of \(x\mapsto\min(t,x)\), applied at each label to the \(B\) values \(B f(z-v)\) and then summed over \(z\), gives
\[
 \sum_z\min(t,r(z))\ \ge\ \sum_z\min(t,B f(z)).
\]
If \(Bw\ge t\), the right side is at least \(t|Z|+(t/w)T_0\ge t|Z|+tg\), since \(0\le f\le w\) off \(Z\). But
\[
 \sum_z\min(t,r(z))=t|Z|+D_0+T_0-D-tc<t|Z|+tg
\]
by (3). Therefore \(Bw<t\).

We now have \(g\le q\) also for two active sets. Indeed if \(M>0\), then \(0<t-M<q\le M\), so \(w\ge M>t/2\) and \(B=1\). Since \(k\ge3\), at least one small set is then a singleton, so \(c\ge t-1\) and \(t\ge2\). This forces \(D_0>t(t-1)\), whereas the pair theorem gives \(D_0\le q^2/4<t(t-1)\) as \(q\le M<t\). Hence \(M=0\).

Every \(Z+v\) is contained in \(X\). The last displayed strict budget gives \(|X|<|Z|+g\le |Z|+q\). Two different translates of \(Z\) would contribute at least \(|Z|+q\) labels, since both are \(K\)-periodic. Thus the translates all agree, and varying just one small coordinate places that summand in a single \(K\)-coset. Off the common translate \(r\le Bm\le Bw<t\), so this translate is precisely \(X\), and \(H=K\). The active gap above \(t\) follows from [Multi][Multi] or [Pair][Pair], so \(r>t\) throughout \(X\). Summing the translated low counts gives \(BT_0\) off \(X\); translating a label attaining \(m\) gives \(R\ge m\).

## 5. Bound, rigidity and sharpness

We have
\[
 D=D_0-tc-(B-1)T_0
 \le(t-Bm)g-(s-1)t^2+(s-2+m)t-tc
\]
by (3) and (4), so (1) follows from \(g\le q=h\) and \(Bm<t\). In particular \(h>t\). Subtracting gives (2), nonnegative because \(\prod_{i\in I}a_i\ge1+\sum_{i\in I}(a_i-1)\). This yields \(h>(k-1)t\) by positivity of the earlier bound.

Equality requires \(g=h\) and equality in (4). For \(s\ge3\), [Multi, §7][Multi] proves the active low-support assertion. For \(s=2\), equality requires \(w=m\), since \(g>t\), and \(\rho=0\) since \(M=0,\ g=h\). Thus both pair cores are completely present, their sum is \(Z\), and there are \(\ell=m\) tagged outliers. At a low point with \(m\) pairs, every pair must use an outlier and every outlier occurs at most once. So each outlier pairs with the opposite core there. By \(H\)-periodicity of the cores the same holds throughout this low coset, giving at least \(hm\) low pairs. But \(T_0=hm\) by the pair budget and equality in (4), proving the assertion. In either case all translates of the active low coset are identical because the shifts agree modulo \(H\), giving uniform multiplicity \(Bm\) on that coset and no other low sums.

For sharpness, note that positive right side in (1) and \(Bm<t\) imply \(h>t\): otherwise the right side is at most
\[
 -(s-2)t(t-1)-m(B-1)t-tc\le0.
\]
Let \(H\) be any abelian group of order \(h\) and take the ambient group \(H\times\mathbb Z/s\mathbb Z\), identifying \(H\) with the zero slice. The first active set is \(H\) together with \(m\) elements of slice one, each of the next \(s-2\) active sets is \(H\) together with one element of slice one, and the last active set is \(H\). Take arbitrary subsets of \(H\) of the prescribed small sizes. As in [Multi, §8][Multi], the active sums fill slices \(0\) through \(s-2\) with at least \(h\) representations at every point, and the last slice with exactly \(m\) at every point. This also holds for \(s=2\) directly. The \(B\) translations within \(H\) multiply the last multiplicity by \(B\); the popular level has period exactly \(H\). Since the active sizes sum to \(sh+m+s-2\), this gives equality in (1). \(\square\)

[Multi]: https://github.com/blakestone-x/math/blob/496744135285ee3c1c30915cdfd585665148facf/Kneser-Pollard/sharp-multi-summand-dichotomy-3389/theorem.md
[Pair]: https://github.com/blakestone-x/math/blob/5711ee61626fb2d21e7cd56475da82e34e6433d1/Kneser-Pollard/all-thresholds-3381/theorem.md