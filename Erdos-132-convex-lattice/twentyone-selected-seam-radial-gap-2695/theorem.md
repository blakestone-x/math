# A selected shared seam at twenty-one sites needs a larger radial gap

**Theorem.** Let a set of $21$ distinct planar points realize exactly ten positive distances, and suppose fewer than two distances have multiplicity at most $21$. Normalize the largest two to $D>1$ and $1$. Suppose $UL=UR=D$ for distinct $L,R$ and that a diameter-isolate $Y$ satisfies $YL=YR=1$. Then $UY>1/18$. Moreover the diameter graph has at most four nontrivial components.

This concerns actual marked sites and an actual ten-rank palette, not one padded by unused labels. No minimum-distance regime, or hypothesis on unit contacts between other isolates, is needed. It does not exclude all selected seams with at most four components, or resolve the full twenty-one-site problem.

## 1. Rank and seam geometry

Use [2199] to infer that the diameter graph is a forest and that the third-largest distance $d$ satisfies $d^2>1-p$, where $p=D^2-1$. The forest makes $D$ rare, so each of the nine shorter distances is rich (multiplicity at least $22$). Enumerate the actual labels increasingly as
$$
\lambda_0<\lambda_1<\cdots<\lambda_7=d<\lambda_8=1<\lambda_9=D.
$$
By [1319], $\lambda_1/\lambda_0\le\sqrt{2+\sqrt3}<1.932$ and every other successive ratio is at most two.

Write $x=LR$. The edges $UL,UR$ belong to a forest, so $0<x\le1$ (a diametral $LR$ would give a triangle). Set $f=\sqrt{1-x^2/4}$, $H=\sqrt{D^2-x^2/4}$. Reconstructing the radial geometry of [2399, §1] gives, up to isometry,
$$
U=(0,0),\quad L,R=(H,\pm x/2),\quad
Y=(q,0),\quad q=H-f,\quad p=2fq+q^2 .
$$
The other unit-circle intersection would have pivot distance $H+f>1$ and so cannot be a diameter-isolate. We have $H>f\ge\sqrt3/2$, $D<1+q$ as $f<1$, and $D\ge1+fq$ by squaring. In particular $D-1>.86q$. These facts allow $x=1$, even for only one diameter component.

For any other site $T=(a,b)$ write $r=UT$ and $s=YT$. The exact identities
$$
2Ha=r^2+D^2-\tfrac12(TL^2+TR^2),\qquad
r^2-s^2=2qa-q^2
$$
give
$$
r^2-s^2\ge\frac qH
\begin{cases}
r^2+Hq-q^2, & TL,TR\le1,\\
r^2-q^2/2, & \text{one of } TL,TR\text{ equals }D.
\end{cases}
$$
Both contacts cannot equal $D$: the other such circle intersection, in addition to $U$, has distance $2H>D$ to $U$. In the one-$D$ case,
$$
2xr\ge 2x|b|=|TL^2-TR^2|\ge p=(H+f)q,
$$
so $r>\sqrt3 q/2$ and the bound is positive also in that case. Thus $0<r-s\le q$ by the triangle inequality. In particular $a>q/2>0$.

## 2. A ten-rank radial population bound

Assume $q\le1/R_0$ with $R_0=18$. For each rank $i$ let
$$
e_i=\min\{j:\lambda_j\ge\lambda_i-q\}.
$$
The word begins with $e_0=0$ and satisfies $e_{i-1}\le e_i\le\min(i,8)$ for $1\le i\le9$; for the last index use $D-1<q$. Each actual $T\ne U,Y$ has a record $(i,j)$ of the ranks of $(r,s)$, with $e_i\le j<i$. Two circles with distinct centers have at most two intersections, and a record of weight two has its sites reflected across $UY$. Thus $\sum_i(i-e_i)\ge10$ is necessary for the actual 19 remaining sites.

Write $A_i$ for upper bounds on $\lambda_i/q$. Set $A_0=1$ because $q$ is a realized length. For $i\ge1$ take the minimum of $c_iA_{i-1}$, with $c_1=1.932$ and $c_i=2$ thereafter, and $A_{e_i}+1$ when $e_i<i$. All $A_i\ge1$. Also $\lambda_i\le A_i/R_0$ under the present $q$ bound.

Obtain lower bounds $C_i$ on $\lambda_i/q$ as follows. Seed ranks $0,\ldots,6$ at zero and the last three at $R_0-1.1,\ R_0,\ R_0+.86$. Indeed $d>.94$ follows from $d^2>1-p$ and $p\le2q+q^2$, whence
$$
\frac{1-d}{q}<\frac{2+q}{1+d}<1.1.
$$
At each index in decreasing order propagate $C_i/2$ to $C_{i-1}$, and $C_i-1$ to $C_{e_i}$ if $e_i<i$, using maxima. Then take prefix maxima. For each $i\le8$ we also have $C_i/R_0\le\lambda_i$: it holds initially on $0,\ldots,8$, and propagation across an actual gap at most $q$ preserves it. The formal seed at rank $9$ need not bound $D$ in original units; its half does not raise $C_8$, and its other first propagation is valid because $\lambda_{e_9}\ge D-q>1-.14q\ge1-.14/R_0$. Thus it introduces no false lower bound in original units. A word with some $C_i>A_i$ is impossible.

Here are three deterministic upper bounds on the prefix population with $r\le\lambda_i$, evaluated from prior prefixes.

1. Add $2(i-e_i)$ at rank $i$ to the preceding prefix bound.
2. For any consecutive final block $j,\ldots,i$ of this prefix with $5C_j\ge4(R_0+1)$, every one of its labels is at least $.8D$. Within a block of $k=i+1-j$ such ranks the possible radial-record graph has total weight at most $\lfloor k^2/2\rfloor$. Indeed, for a record within the high ranks,
   $$
   \frac{r-s}{q}\ \ge\frac{r^2-q^2/2}{2Hr} > .39.
   $$
   This uses $r\ge .8D,\ H\le D,\ D\ge1,\ q\le1/18$. For a doubled record, $2|b|\le D$ and $a>0$, so
   $$
   \frac{r-s}{q}\ge \frac{2a-q}{2r}
   \ge \frac{\sqrt{39}}8-\frac{q}{1.6D}>.74.
   $$
   In an occupied triangle the two shorter label differences sum to the longer one, which is at most $q$. Hence any double edge is the long edge, and it is the only double edge of that triangle. If there is a doubled edge, removing its two endpoints costs at most $2+2(k-2)$ in weight, since another vertex adjacent to both must use two single edges. Induct on $k$; if no doubled edge exists, use the simple-graph count. To apply the resulting bound add the prefix through $j-1$ and at most $2\sum_{\ell=j}^i\max(0,j-e_\ell)$ cross-record sites.
3. If $A_i<.85R_0$, all sites in the prefix have $r<.85<H$ and belong to the $U$ side of the line $LR$. Here an ordered pair $(TL,TR)$ identifies at most one site. Each entry is at least $D-\lambda_i$, so any eligible rank $k$ satisfies $A_k+A_i\ge R_0+.86$ in units of $q$. If $K'$ is the number meeting this test, the cap is $(K')^2-2$: the eligible overcount always includes both $D$ and $1$ (each has $A_k\ge R_0$ and $A_i\ge1$), and ordered pairs $(D,D),(1,1)$ are reserved for $U,Y$ on this side of the line.

The [checker](verify.py) starts at $e_0=0$ and appends every integer from $e_{i-1}$ to $\min(i,8)$. It uses exact integer arithmetic on the grid $1/1{,}024{,}000$: a floored halving of a lower bound is outward, and the one multiplication by $1.932$ at rank $1$ is exact since $A_0=1$ on the chosen grid. There are $11{,}934$ words, $10{,}283$ meeting the count of possible record cells, and 43 also meeting the interval test. Their final capacity is at most 18, against 19 actual sites. This proves $q>1/18$ by a separate ten-rank replay of the method of [2399, §2–3], not by importing its eleven-rank conclusion.

## 3. An angular contradiction for five or more components

Let $h\ge5$ be the number of nontrivial diameter components. Take one diameter from each component other than that of $U$ together with $UL,UR$. A disjoint diameter crosses each spoke in its relative interior by [2199, §1]. Its direction modulo $\pi$ lies outside the small interval between the two spoke directions: if $t_L,t_R>0$ are the respective fractions to its intersections, it is parallel to $t_R(R-U)-t_L(L-U)$, which is, up to sign, in the complementary angular sector. The spoke gap is exactly $2\arcsin(x/(2D))$. The $h$ other direction gaps all join distinct components. For one of angle $\theta$, orient its diameter vectors with that angular difference. Their sum has length $2D\cos(\theta/2)$, and by exchanging heads is a sum of two distances across components, each at most one. Thus $\theta\ge2\arctan\sqrt p$ and
$$
10\arctan\sqrt p+x/D\le\pi .
$$
The basic angle term alone forces $p<39/361$: at that endpoint $\sqrt p>41/125$ and $10(41/125-(41/125)^3/3)>22/7>\pi$. In particular $q<1/16$ since $p\ge2(.86)q+q^2$.

On $0<q<1/16,0\le x\le1$ let $G=10\arctan\sqrt p+x/D$ with $p=2qf+q^2$. It increases in $q$ because $\partial[p\mapsto G]/\partial p=5/(D^2\sqrt p)-x/(2D^3)>0$ at fixed $x$. At fixed $q$, using $p_x=-qx/(2f)$ and dropping the nonnegative derivative term of $1/D$,
$$
G_x\ge 1/D-\frac{5qx}{2fD^2\sqrt p}>0.
$$
For the last step, $5qx/(2f\sqrt p)\le5\sqrt{q/(2f)}/(2f)<1$ since $q<1/16$ and $25<128(.86)^3$. At $q=1/19,x=0$ we have $p=39/361$, where already $G>22/7$. We conclude $q<1/19$ for $h\ge5$, contradicting the strict lower bound from §2. This angular argument is the all-order elementary part of [2399, §1], not its eleven-rank population theorem.

Reproduction: run `python3 -B verify.py | diff -u replay.txt -` under Python 3, without disabling assertions. All cited antecedents are pinned at one repository revision.

[1319]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2399, §1]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/eleven-length-selected-seam-contraction-2399/theorem.md#1-contraction-and-the-angle-scale
[2399, §2–3]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/eleven-length-selected-seam-contraction-2399/theorem.md#2-a-rank-pair-capacity-bound
[2199, §1]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md#1-the-topology-reduction
