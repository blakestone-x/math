# Exact corner switch rule, including unequal caps

Use [the theorem's slot convention](theorem.md). After orientation and pressure sorting, fix the caps and center. Reflect across the horizontal midline if necessary so the bottom cap has the smaller mass. Write the bottom and top cap masses as $c-t/2,c+t/2$, where $t\ge0$. Let the sorted corner masses be
$$
 u\le v\le w\le z,\qquad l=v-u,\qquad h=z-w.
$$
In this file $h$ is a mass gap, not height. We suppress the log width $\rho$ and mean cap mass $c$ in some formulas. A matrix gives first the **top** row of corners (slots 4,2), then the bottom row (slots 5,1). Let $E$ of a matrix denote $H$ with these slot values, these two caps and the remaining center area. The branch is analytic also for nearby values not in sorted order, including formal negative $t$.

Use the following four matrices:
$$
 X=\begin{pmatrix}u&v\\w&z\end{pmatrix},\quad
 Y=\begin{pmatrix}u&w\\v&z\end{pmatrix},\quad
 Z_R=\begin{pmatrix}u&z\\v&w\end{pmatrix},\quad
 Z_L=\begin{pmatrix}v&w\\u&z\end{pmatrix}.
$$
Here $Z_R$ and $Z_L$ are obtained from $Y$ by swapping the entries in its right and left columns respectively. They are each other's row reversals.

## 1. The tests

The analytic functions in the following comparisons are uniquely specified in §§2–3. All have common arguments $(\rho,c,u,v,w,z)$, with $t$ added for the final test. There are thresholds
$$
 \lambda_o=(z-u)\,r_o,\quad
 \lambda_R=l\,r_R,\quad
 \lambda_L=h\,r_L,\qquad
 70<r_o<80,\quad 35<r_R,r_L<45.
$$
The bounds are **not** substitutes for the exact functions. In particular $\lambda_o>\max(\lambda_R,\lambda_L)$ unless all four masses coincide.

Use signs including zero:
$$
\begin{aligned}
 \operatorname{sgn}(E(X)-E(Y))&=\operatorname{sgn}\big((w-v)(\lambda_o-t)\big),\\
 \operatorname{sgn}(E(Y)-E(Z_R))&=\operatorname{sgn}\big(h(\lambda_R-t)\big),\\
 \operatorname{sgn}(E(Y)-E(Z_L))&=\operatorname{sgn}\big(l(\lambda_L-t)\big),\\
 \operatorname{sgn}(E(Z_R)-E(Z_L))&=-\operatorname{sgn}\big(t(g_L l-g_R h)\big).
\end{aligned} \tag{4}
$$
Here $g_L,g_R$ are positive analytic weights with $g_L/g_R\to1$ at the equal-area square. The following rule gives every winner.

* If $E(X)<E(Y)$, $X$ alone wins among the four. Indeed $t>\lambda_o$ forces $E(Y)\le E(Z_R),E(Z_L)$.
* Otherwise, if $E(Y)\le E(Z_R),E(Z_L)$, take $Y$ and every matrix testing equal to it.
* In the remaining case take the cheaper of $Z_R,Z_L$ or both if tied. One of them strictly beats $Y$ and therefore $X$.

Allow the common left-right reflection. If $t=0$ also allow row reversal. If $t>0$ the cap normalization must be preserved; reversing only the rows of $X$ or $Y$ without moving the caps cannot add a new winner, as shown below. Undo the initial isometries, include both orientations at the square, and freely assign labels within each tied mass. The rule is exact even when a factor outside a threshold vanishes. It describes local analytic switching surfaces, not a floating-point decision procedure at a point on such a surface.

## 2. Reducing the arrangements

Use the [certified base Hessian](derivatives.md). Denote its corner pair entries by $B,C,A$ for column, diagonal, row respectively, with $B<C<A$. Write $g=H_{01}-H_{02}>0$ for the difference between the coupling of a cap to a corner in its own row and that to a corner in the other row.

For any fixed assigned caps compare the two matrices with bottom row $(a,b)$ and top rows $(p,q)$ or $(q,p)$. The energy of the first minus that of the second vanishes if $p=q$. It also vanishes if $a=b$, by left-right reflection. Therefore it is
$$
 (p-q)(a-b)\,U
$$
for an analytic $U$ with base value $B-C<0$. Indeed division by a difference of variables along whose equality hyperplane an analytic function vanishes is analytic, by integrating its derivative or using its local power series. Successive division by independent such differences is valid by continuity. The base coefficient follows by the mixed quadratic term, using the equality of the four corner pressures at the reference. Thus both rows must be sorted in the same direction whenever both pairs differ, and this can always be normalized to increasing rows. If one pair ties, the other can be sorted by left-right reflection. The six ordered row allocations are $X,Y,Z_R,Z_L$ and the row reversals of $X,Y$, allowing coincidences.

Now parameterize columns by their means and their **bottom minus top** differences $d_L,d_R$. Denote the length as a function of $t,d=(d_L,d_R)$ by $F(t,d)$, fixing the other parameters including the column means. Horizontal reflection gives $F(t,-d)=F(-t,d)$. The cost difference between a matrix and its row reversal at fixed cap assignment is
$$
 F(t,d)-F(t,-d)=-t\sum_{i=L,R}g_i d_i,\qquad
 g_i=-\int_{-1}^1\int_0^1 F_{t d_i}(s t,\xi d)\,d\xi\,ds. \tag{5}
$$
To derive this identity subtract the same $t$-integral at $d=0$, which vanishes by reflection. At the reference $F_{t d_i}=-g/2$: the cap derivatives enter with weights $-1/2,1/2$ and the corner derivatives with $1/2,-1/2$ in bottom-top order. Thus both weights are positive near the reference and tend to $g$. For $X,Y$ the differences in both columns are nonnegative. Their row reversals cannot win when $t>0$ unless the rows are identical. For $Z_R$ the differences are $(l,-h)$, proving the last rule in (4) with exactly the weights (5) evaluated on that matrix.

## 3. The three analytic thresholds

Define analytic divided differences
$$
 U_o(t)=\frac{E(X)-E(Y)}{w-v},\qquad
 U_R(t)=\frac{E(Y)-E(Z_R)}{z-w},\qquad
 U_L(t)=\frac{E(Y)-E(Z_L)}{v-u}.
$$
Use analytic continuation at a zero denominator, justified since the exchanged entries then agree. When $t=0$, $E(X)=E(Y)$ if $z=u$ by half-turn, $E(Y)=E(Z_R)$ if $v=u$ by row reversal, and $E(Y)=E(Z_L)$ if $z=w$ also by row reversal. These identities hold for the unsorted analytic extension too, so division by the corresponding second factors is legitimate. Thus
$$
 U_o(0)=(z-u)V_o,\qquad U_R(0)=l V_R,\qquad U_L(0)=h V_L.
$$
At the base the values are $V_o=A-B$, $V_R=V_L=A-C$. To check them, the corner-dependent part of the quadratic term, up to permutation-invariant terms, is $A$ times the sum of row pair products, plus $B$ times that for columns and $C$ times that for diagonals (use deviations from $1/7$). Exchanging the diagonal entries from $X$ to $Y$ changes the row-minus-column assignment by the factors $(w-v)(z-u)$. For the two column swaps from $Y$ the row and diagonal assignments exchange with factors $(z-w)(v-u)$. This gives the stated coefficients without assuming that off-base energies are quadratic.

All three $t$ derivatives at the base are $-g$. In each numerator the first arrangement moves the larger exchanged entry to the bottom relative to the second. At the base the derivative in $t$ of a bottom corner's pressure is $-g/2$, that of a top corner's pressure is $g/2$. Hence the divided differences are strictly decreasing in $t$ on a common neighborhood. Their unique small zeros, guaranteed by the analytic implicit function theorem, are the definitions of $\lambda_o,\lambda_R,\lambda_L$. For each of these zeros
$$
 \lambda_i=\frac{U_i(0)}
 {-\int_0^1 U_i'(s\lambda_i)\,ds}.
$$
Consequently the ratios $r_o,r_R,r_L$ are analytic even at a vanishing mass gap. Their base values are $(A-B)/g$ and $(A-C)/g$ twice. The [certified intervals](verify.txt) are $[74.33930,74.33932]$ and $[39.42279,39.42280]$, so the strict bounds in §1 follow by continuity. Monotonicity gives all of (4).

## 4. Consequences and ties

When $t=0$, (4) yields $E(X)\ge E(Y)\ge E(Z_R)=E(Z_L)$. The last two differ by horizontal reflection. If $Y$ ties the latter, $l=0$ or $h=0$, so $Y$ is actually the same matrix as one of them. If $X$ also ties, $w=v$ (including the all-equal case), making $X=Y$. This proves the equal-cap classification even for partial corner ties.

When $t>0$ each of the four listed placements can occur. For instance take three fixed strictly ordered positive successive corner gaps and scale them by a small common factor. If $t$ is above the outer threshold then $X$ wins, and if it is strictly between both inner thresholds and the outer one then $Y$ wins. For positive $t$ below both inner thresholds and $l>h$ in a fixed strict ratio, $Z_R$ wins for small enough scale; reverse the ratio to get $Z_L$. Such examples respect strict class order by first choosing the mean cap and center below the mean corner by sufficiently large multiples of the same small scale and normalizing the sum. More explicitly, with scale $\epsilon$ choose corner gaps $(2,1,1)\epsilon$ or $(1,1,2)\epsilon$, $t=400\epsilon,150\epsilon,\epsilon$ respectively for the outer, middle or inner regimes. Take $c=1/7-500\epsilon$, center mass $1/7-100\epsilon$, and corner mean $1/7+275\epsilon$. Then the class order holds and the threshold comparisons above follow from the rigorous ratio bounds for all sufficiently small positive $\epsilon$. The absolute neighborhood size is not inferred from those ratio bounds.
