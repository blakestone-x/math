# Separating the hot and cold contact columns

At the [matched saddle](../2026-12-19-support/matched_saddle.md), use $x=E-v$ and the optimal voltage $v=v_m$. The lead logits are $a_H=(x+v)/2$ and $a_C=x$. Denote the optimal contacted logits by $Z_H,Z_C$ and the lead currents by $j_l=F(a_l)-F(Z_l)$, with $F(z)=(1+\exp z)^{-1}$. Use $t,s,d,e$ for the four saddle prices. The contact-current zeros and the corresponding logits are
$$
 x_H^0=-v-2d/t,\qquad z_H^0=-d/t,\qquad x_C^0=z_C^0=-e/s.
$$
The hot weights are signed as $j_H$ and we **reverse** the cold weights to have the sign of $-j_C$. The signs on either list are now those of $x-x_l^0$, by the sign of the optimizing shift at price $ta_H+d$ or $sa_C+e$.

Use a finite number of bounded contact bins on each lead, disjoint on that lead apart from endpoints. Each bin lies on one contact ray and has one nonzero current sign almost everywhere. Give it a nonzero signed measure of that sign supported on the bin and absolutely continuous with respect to length. Its column is
$$
 (J,W,U)=\int (1,x,Z_l(x))\,d\mu(x).
$$
Its mass is $J$ and its point is the mean $(W/J,U/J)$ with respect to $|\mu|$. The following statements also hold for positive multiples of bin columns.

## Lemma 1. Two strict cones

Every hot column and every nonempty sum of hot columns satisfies
$$
 W-x_H^0 J>0,\qquad
 .5(W-x_H^0 J)<U-z_H^0 J<.56(W-x_H^0 J).                    \tag{A}
$$
Every reversed cold column and every nonempty sum of such columns satisfies
$$
 W-x_C^0 J>0,\qquad
 .6645(W-x_C^0 J)<U-z_C^0 J<.90(W-x_C^0 J).                  \tag{B}
$$

**Proof.** Use $.5<Z_H'<.56$ and $.57<Z_C'<.90$ from the [temperature proof](../2026-12-19-thermal/thermal.md), Section 6. For the sharper lower cold secant bound about $x_C^0$, use $|Z_C-x|\le |sx+e|$ and $1+s>.6645$. The pointwise inequalities follow by multiplying the secant bounds by the positive measure $(x-x_l^0)d\mu$. Integrate and add. $\square$

## Lemma 2. Exclusion of the other cone

No hot bin column satisfies (B). No reversed cold bin column satisfies (A).

**Proof.** Write
$$
 H_p(x)=z_H^0+p(x-x_H^0),\qquad C_p(x)=z_C^0+p(x-x_C^0).
$$
On each ray the point of one contact curve lies strictly outside the other pair of lines on the same side of both. More precisely,
$$
\begin{array}{c|cc}
 & Z_H & Z_C\\ \hline
 x\le2.925 & >\max(C_{.6645},C_{.90}) & <\min(H_{.5},H_{.56})\\
 x\ge15.735& <\min(C_{.6645},C_{.90}) & >\max(H_{.5},H_{.56}).
\end{array}                                                     \tag{C}
$$
These two ranges cover the entire contact set by the [single-interval enclosure](../2026-12-19-support/matched_saddle.md). We give the comparisons using $2.135<v<2.145$, $.2157<t<.216$, $.175<d<.176$, $-.3355<s<-.3352$, $-.276<e<-.275$. For reference the displacement $L=Z-a$ at lead logit $a$ and price $w$ solves the strictly increasing equation
$$
 L+(1-F(a))(\exp L-1)+F(a)(1-\exp(-L))=w .
$$

At $x=2.925$ the hot logit $a$ exceeds $2.53$. Its shift exceeds $.1$, since the stationarity left side at this trial value is at most $.1+\exp(.1)-1<.21<ta+d$. Thus $Z_H>2.63$ while $C_{.90}<2.56$ and $C_{.6645}<C_{.90}$. The [forest proof](../2026-12-19-ring/forest.md), Section 4, gives $Z_C(2.925)<2.4$ while $H_{.56}>H_{.5}=a>2.53$. Both comparisons extend left by $Z_H'<.56$ and $Z_C'>.57$.

At $x=15.735$ the hot shift is below 1. Indeed $8<a<8.94$, and the stationarity left side at 1 exceeds $1+.99(\exp(1)-1)>2.6>ta+d$. Thus $Z_H<9.94$ while $C_{.90}>C_{.6645}>10.17$. The hot comparison extends right by $Z_H'<.56$. On this entire ray,
$$
 Z_C(x)\ge (1+s)x+e>.6645x-.276
    > .56(x+v)+.12d/t=H_{.56}(x)>H_{.5}(x).
$$
The middle inequality follows at $15.735$ by the stated price bounds and then by slopes. This proves (C).

Each bin stays within one ray and has one current sign, so (C) passes to its mean. A hot singleton cannot satisfy (B) for either sign because its two residuals $U-z_C^0 J-p(W-x_C^0 J)$ have the same strict sign for both cold slopes. A cold singleton similarly cannot satisfy (A). $\square$

## Lemma 3. A positive common particle current and a bounded mean energy

Suppose a nonempty sum of hot columns equals a nonempty sum of reversed cold columns, with common vector $(J,W,U)$. Then
$$
 J>0,\qquad 2.86<W/J<15.2,\qquad 0<T:=W-x_H^0 J<19J.           \tag{D}
$$

**Proof.** By Lemma 1 there are $h\in(.5,.56)$ and $c\in(.6645,.90)$ such that
$$
 U=z_H^0 J+hT=z_C^0 J+c(W-x_C^0 J).
$$
Consequently
$$
 (c-h)T=\big[z_H^0-z_C^0+c(x_C^0-x_H^0)\big]J .
$$
The left side is positive, and so is the bracket since $-3.8<x_H^0<-3.7$, $-.824<x_C^0=z_C^0<-.819$ and $z_H^0>-.816$. Hence $J>0$. The mean $W/J$ is the unique intersection abscissa of $H_h$ and $C_c$. At $x=2.86$,
$$
 H_h(x)>H_{.5}(x)>2.4975>2.493>C_{.90}(x)>C_c(x).
$$
At $x=15.2$,
$$
 H_h(x)<H_{.56}(x)<9.812<9.823<C_{.6645}(x)<C_c(x).
$$
Both follow from the same price bounds. The asserted interval and $T<19J$ follow. $\square$

## Lemma 4. Exactly two bins from each side

Suppose the hot and reversed cold column sums over the full two lists are equal. They split without changing any bin's sign into at most as many balanced groups as there are bins in total. Every group has two hot bins and two cold bins. Each of these same-lead pairs determines an affine line of slope in $(.5,.56)$ on the hot side and $(.57,.90)$ on the cold side. The two lines meet at the group's common mean point $(W/J,U/J)$.

**Proof.** Negate the reversed cold columns for this decomposition only, so the columns sum to zero. Repeatedly choose a positive linear dependence of minimal support among the remaining columns. It has at most four columns since otherwise the kernel on its support has dimension at least two, allowing a perturbation to a smaller positive support. Take the largest multiple consistent with the available shares. At least one bin disappears at each step. By (A) and (B) a dependence cannot use just one lead. Neither lead can supply a singleton, by Lemma 2 and the other lead's cone. Thus each dependence uses exactly two from each side.

On one lead, the chord between two ordered bin means has slope equal to a positively weighted average of secant slopes of $Z_l$. Integrate over the product of the two absolute bin measures and include the positive distance in $x$ as an extra weight. The derivative bounds in Lemma 1 give the stated slope ranges, including for nonadjacent bins. Each line therefore contains both its bin means and their signed barycenter $(W/J,U/J)$, which is finite by (D). The slopes are distinct. $\square$

These lemmas assign every probe to one lead. The first probe of a group handles only its hot bins, the second only its cold bins. All duplication, internal exchange, and matching allocation may keep these restrictions.

## Lemma 5. The grouping needs no optimization search

Separate each list into negative bins on the first ray, positive bins on the first ray and positive bins on the last ray. Signs still reverse the cold current. By the [endpoint certificate](../2026-12-19-pair/pair.md), $[2.86,15.2]$ is strictly between the rays. Pick one positive first-ray bin and **any** one of the other two types on each lead. These four bins always support a balanced group with strictly positive shares.

For either chosen pair let $Y_l(X)$ be the chord through its two mean points, evaluated at $2.86\le X\le15.2$. Represent $(1,X,Y_l(X))$ by affine interpolation in those two points. Both coefficients are positive if they straddle the gap. If both points are on the first ray the coefficient of the negative bin is negative and that of the positive bin is positive. Thus the vector is always a positive combination of the two signed columns. Equations (A) and (B) apply at each $X$. By the endpoint inequalities of Lemma 3, $Y_H-Y_C$ is positive at the left end and negative at the right. Its unique zero gives the desired balanced shares.

Scale this group until at least one chosen bin is exhausted, then repeat. As long as nonempty columns remain, they satisfy the same total balance. Both lists remain nonempty by (A) and (B). At their common mean $X$ in (D), the moment $W-XJ$ vanishes on each list. Only the positive first-ray bins contribute negatively to this moment. The other two types contribute positively. Therefore every required choice remains available. With a queue for each type the number of arithmetic operations is linear in the original number of bins, counting each exact real operation as one. No bit complexity bound is implied.
