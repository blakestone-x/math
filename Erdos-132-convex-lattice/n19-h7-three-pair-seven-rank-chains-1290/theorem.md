# A marked trapezoid with a third diameter: seven-rank chains

**Theorem.** In a nineteen-point exactly-nine-distance counterexample with seven strict hull vertices, all diameter-active, and exactly three hull pairs at the second-largest distance, the inner diameter graph must be a **matching of four edges and four isolated vertices**. The 368 labeled rows of the [two-sided fork reduction](../n19-h7-three-pair-two-sided-fork-1286/theorem.md) reduce to 256. No claim of realizability or complete exclusion is made.

## Local configuration

Normalize the second-largest distance to one. Write \(D>1\) for the diameter and \(R<1\) for the diameter of the twelve inner sites, which is the third-largest length. Every hull-inner pair has length at most one. Consider five distinct hull vertices \(P,B,Q,F,A\) and three distinct inner sites \(X,Y,E\), with
\[
 PQ=BF=BA=D,\quad PF=BQ=PX=BX=QY=FY=AE=FE=1,\quad XY=R .
\]
Assume \(P,A\) are on the same side of BF and
\[
                BP=a,\quad FQ=b,\quad FA=g,\qquad
                a,b,g,AQ,AY\le R .
\]
These are a full marked trapezoid and a third diameter BA whose two partners A,F at B share an occupied junction E. We show this configuration alone requires more than seven lengths below one.

The two chains we prove are
\[
 \begin{aligned}
 BE&<YE<BY<PE<EX<EQ<R,\\
 BE&<FX<FQ<T <EX<EQ<R,
 \end{aligned}
\]
where \(T\) is **some** one of \(AP,AQ,AX\). With at most seven ranks the corresponding entries of these chains must be identical. In particular \(BY=FQ\) and \(YE=FX\); the former forces \(a=2b\), when the checker proves \(YE>FX\).

## Coordinates

Set \(B=0,F=(D,0)\), with P and A above BF. The two disjoint diameters PQ and BF cross. Use the [marked-trapezoid formulas](../n19-h7-active-seventeen-spoke-trapezoids-1276/theorem.md): the perpendicular bisector of BP also bisects FQ by reflection, since Q,F have exchanged radii to B,P and lie on the same side of BP. Write
\[
 p=ab,\quad D=\sqrt{1+p},\quad
 \ell_j=\sqrt{1-j^2/4},\quad L=\ell_{a-b},\quad
 H=(a+b)/(2D),\quad k=L/D,\quad e=(H,k),\quad f=(k,-H).
\]
Then \(e,f\) are orthonormal, \(P=ae\) and \(Q=F-be\). The two unit-circle intersections inside the hull-inner bound are
\[
 X=(a/2)e+\ell_a f,\qquad Y=F-(b/2)e-\ell_b f,\qquad
 R=\ell_a+\ell_b-L .
\]
The opposite signs give respectively \(FX>1\) and \(BY>1\), using \(L,\ell_a,\ell_b>\sqrt3/2\).

Write \(s=g/(2D),\ c=\sqrt{1-s^2}\) and \(n=(c,s)\), the unit bisector at B of BF and BA. Thus
\[
 A=F+g(-s,c),\qquad E=p w n,\qquad w=1/(Dc+\ell_g).
\]
Indeed E lies on the perpendicular bisector of AF at distance \(Dc-\ell_g=pw\) from B; the other root exceeds one. Put \(u=Hc+ks,\ v=kc-Hs\), so \(n=ue+vf\) and \(A-F=g(ve-uf)\).

Rationalize the small differences using
\[
 t_x=\frac{2a-b}{4(L+\ell_a)},\quad t_y=\frac{2b-a}{4(L+\ell_b)},\qquad
 F-X=b(e/2+t_x f),\quad Y=a(e/2+t_y f).
\]
Let \(x=1/4+t_x^2,\ y=1/4+t_y^2\), so \(FX^2=b^2x\), \(BY^2=a^2y\). If \(BY=b\), then
\[
 (2b-a)(2b+a)=4a^2 t_y^2=\frac{a^2(2b-a)^2}{4(L+\ell_b)^2}.
\]
If \(2b-a\ne0\), canceling it makes the right-hand side strictly smaller than \(2b+a\), impossible. This proves the announced implication.

## Direct strict comparisons

Three comparisons need no subdivision.

1. \(FX<FQ\), since \(|t_x|\le1/(2\sqrt3)\). Moreover X and Q are on the unit circle at B, so X has strictly larger horizontal coordinate than Q by comparison of their distances to F. Q has positive horizontal coordinate since \(FQ<1\), and negative vertical coordinate. Hence X also has larger vertical coordinate, giving \(EX<EQ\) since both coordinates of E are positive.
2. For \(YE<BY\), the vertical coordinate of Y is \(a(k/2-t_y H)>0\) since \(k>\sqrt{3/8},\ H<1,\ |t_y|\le1/(2\sqrt3)\). Also \(2D Y_x=p+BY^2>p\) by \(FY=1\), with \(Y_x\) the horizontal coordinate. Now \(c>wD\), because \(c\ell_g>D(1-c^2)\) follows from \(c,\ell_g>\sqrt3/2,\ D<\sqrt2\). Thus \(2Y\cdot n>p c/D>pw\) and \(YE<BY\).

## Exact box test for the remaining comparisons

The code `chains.py` works on the closed unit cube in \(a,b,g\), with cancellation using their actual positivity. It computes
\[
 K=\frac{1-R^2}{p}
  =\frac{(1+R)(1/2-p/[8(1+\ell_a)(1+\ell_b)])}{L+\ell_a+\ell_b-1}.
\]
This is obtained by multiplying \(1-R\) by \((L+\ell_a+\ell_b-1)/(L+\ell_a+\ell_b-1)\). Compare \(a^2,b^2,g^2,AQ^2\) with \(R^2=1-pK\) and require \(g(v-2t_yu)\ge Kb\), the condition \(AY\le R\) using \(FY=1\). The relevant expressions are
\[
 \begin{aligned}
 AP^2&=1-2agv,& AQ^2&=g^2+b^2+2bgv,\\
 AX^2&=g^2+b^2x+2bg(v/2-t_xu),\\
 d_X&=(1-EX^2)/p=1-2bw(u/2+t_xv),&
 d_Q&=(1-EQ^2)/p=1-2bwu,\\
 Y_0&=YE^2/a^2=y+b^2w^2-2bw(u/2+t_yv),&
 P_0&=PE^2/a^2=1+b^2w^2-2bwu .
 \end{aligned}
\]
Here \(d_X,d_Q\) use \(2E\cdot F-|E|^2=p\), by \(FE=1\). All the others follow by taking squared norms in the displayed basis.

A surviving box must certify the following comparisons or be split. Any alternative test listed below is sufficient, not assumed to hold universally.

* \(BE<FX\) by \(a^2w^2<x\), or by the first boundary calculation below.
* \(BE<YE\) by \(b^2w^2<Y_0\); \(BY<PE\) by \(y<P_0\).
* \(PE<EX\) either directly or by \(d_X<K+2awu-pw^2\), since \(1-a^2\ge pK\).
* \(EQ<R\) by \(K<d_Q\).
* \(b<T<EX\): for AP use \(b^2<AP^2\) or the second boundary calculation, together with \(b d_X<2gv\). For AQ use \(v>0\) and \(AQ^2<EX^2\). For AX compare squared lengths directly.
* On boxes allowing \(a=2b\), require \(x<4Y_0\), giving \(FX<YE\) at that equality.

### Two boundary calculations

Near \(a=g=1,b=0\) a comparison may have a vanishing margin. The following tests avoid reasoning from a limit.

For \(a>b\) we have \(t_x\ge(a-b)/(4L)\) since \(\ell_a\le L\), and hence \(x\ge1/(4L^2)\). Also \(Dc\ge\ell_g\) so \(w\le1/(2\ell_g)\). It suffices for \(BE<FX\) that \(4-g^2-a^2(4-(a-b)^2)>0\). Using \(g^2\le1-pK-b^2-2bgv\) and \(1-a^2\ge pK\), its left side is at least
\[
 \begin{aligned}
 &(1-a^2)(3-a^2)+pK+(1+a^2)b^2+2bgv-2a^3b\\
 &\hspace{2em}\ge b\,[aK(4-a^2)+2gv-2a^3]+(1+a^2)b^2.
 \end{aligned}
\]
The checker accepts a strictly positive bracket.

For \(b<AP\), use horizontal coordinates:
\[
 2D(A_x-P_x)=2+p-a^2-g^2
       \ge b\,[a(1+2K)+b+2gv].
\]
If the bracket exceeds \(2D\), even the horizontal gap exceeds b.

### Certification and replay

All enclosures use integer endpoints in units \(2^{-40}\) with outward arithmetic including reciprocal at certified positive denominators and integer square root with true radicands nonnegative. A strict comparison requires the left upper endpoint below the right lower endpoint. Each unresolved box is bisected in all three coordinates, through depth at most eight. Of 1,226 leaves, 672 violate a necessary bound and 554 certify the chains and final inequality. No leaf remains open.

The incidence checker seeks the displayed configuration on the inherited labels. Shared contacts appear in both endpoint lists, since they cannot be smooth. The condition \(AY\le R\) is certified by absence from A's list because Y has an R-neighbor; the other nontrivial upper bounds are read from the complete hull diameter and second-length markings. The side of BF is checked in cyclic hull order. Of the 368 labels, 112 are excluded, including every one with five inner diameter pairs. The remaining 256 have four such pairs and eight active sites, hence a matching.

With Python 3.10+ and assertions enabled, run:
```sh
python3 ../n19-h7-three-pair-full-support-1249/verify.py --residual > base.txt
python3 ../n19-h7-three-pair-junction-incompatibility-1279/verify.py base.txt --residual > middle.txt
python3 ../n19-h7-three-pair-two-sided-fork-1286/verify.py middle.txt --residual > rows.txt
python3 chains.py
python3 verify.py rows.txt
```
The last two outputs are in `receipt.txt`; `--ledger` lists the tuple \((P,B,Q,F,A,X,Y,E)\) when found, and `--residual` prints surviving rows before the summary.
