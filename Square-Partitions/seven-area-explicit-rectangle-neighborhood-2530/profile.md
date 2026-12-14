# Placement and profile on the full parameter box

We use the [global reduction](theorem.md) and [wheel equations](wheel.md) throughout the closed parameter region (1). In the reference frame with horizontal double tips the slots are
$$
 \begin{matrix}4&3&2\\ &6&\\5&0&1\end{matrix}.
$$
Write $\mathscr H(r,m)$ for the length of this assigned branch, including unsorted assignments. Reflections across the midlines act by simultaneous slot permutations. The exact profile is the finite minimum over both signs of $r$ and all assignments of $m$.

## 1. Orientation and class ordering

By (9) of the wheel note, an edge of length $x$ with tangent angle $\theta_0+s w$ contributes
$$
 x\cos(2\theta_0+w)\operatorname{sinc}(w)
$$
to $\mathscr H_r$. The cosine factor is $(-1)^{g_i+1}\cos t_i$ on arm $i$, and $(-1)^{g_i}\cos(\pi/3+2t_i+f_i)$ on cycle edge $i$, in the notation there. The rational balls in `geometry` of [verify.py](verify.py) enclose the whole sum in
$$
 [-.434006058,-.433905888].
$$
Thus for each fixed assignment we strictly prefer $r=|r|$ over $r=-|r|$ when $r\ne0$, i.e. double tips on the longer walls. At $r=0$ the orientations are congruent. Integrating the derivative of a branch winning at the square gives the second inequality of (3). This is in **log width**, not long-to-short aspect ratio.

The area derivative at fixed rectangle is $\sum p_i\,dm_i$ with central pressure zero. Throughout (1), the two cap pressures are in $(.661,.662)$ and the four corner pressures in $(-.547,-.546)$. If a heavier mass sits in a higher-pressure class, interchange the two through the straight segment of their mass assignments and then relabel. The entire segment stays in (1), and the derivative is strictly negative in the direction of transferring mass from the higher-pressure class. Thus all winners have the sorted classes (ties allowed).

For the first part of (3) order the mass deviations $u_1\le\cdots\le u_7$ and write $D_m=\frac12\sum|u_i|$. Take a winning assignment at $m$ and integrate its area derivative from $\mathbf a$ at the same rectangle. At the equal vector all assignments in the preferred orientation have the same minimizing length. The loss is at least
$$
 -.661(u_1+u_2)+.546(u_4+u_5+u_6+u_7)-.002D_m.
$$
The first two terms together are at least $(.661/3+.546/2)D_m$: write the ordered zero-sum vector as a nonnegative combination of vectors with $k$ entries $-1/k$ followed by $7-k$ entries $1/(7-k)$ for $1\le k\le6$, by matching the six jumps. Substitution gives the smallest value on the sixth such vector, and each has half-$\ell^1$ norm one, so the triangle inequality suffices. The stated loss exceeds $.49D_m$ if $D_m>0$.

## 2. Certified Hessian bounds

Write $H_{ij}$ for the Hessian of $\mathscr H$ in the six peripheral masses, with $m_6=1-\sum_{i<6}m_i$. Let $J_z=D_z\mathcal F$ in the 36 equations (8). Only row $j$ has right side $m_j$, so differentiating the analytic branch and using $\mathscr H_{m_i}=p_i=-q_i$ gives
$$
 H_{ij}=-(J_z^{-1})_{30+i,j}. \tag{11}
$$
This uses the pressure normalization, not numerical differentiation. For the local box and $C,B$ in [wheel §1](wheel.md), put $\rho=\|B\|_\infty\le .000263327$. Since $J_z^{-1}=\sum_{k\ge0}(I-CJ_z)^k C$, use
$$
 |J_z^{-1}-C|_{ij}
 \le (B|C|)_{ij}+\rho^2\|C\|_\infty/(1-\rho).
$$
The first error term is retained entrywise. The checker `local` gives the following rational reference values, with error at most $E=.000157425$ per entry over **the entire box**:
$$
\begin{array}{c|rrrr}
 &\text{self}&\text{same column}&\text{diagonal}&\text{same row}\\\hline
 \text{corner pair}&1.033072925&-.622184055&-.093188865&.504077735
\end{array} \tag{12}
$$
Off the equal square we do not assume equality of entries of the same kind. For the tests below the checker uses the individual intervals before display rounding.

For disjoint slot pairs $(i,j),(k,l)$ use coordinates $d=m_i-m_j$ and $e=m_k-m_l$ at fixed respective means. The quantity
$$
 Q((i,j),(k,l))=\tfrac12(H_{ik}-H_{il}-H_{jk}+H_{jl})
$$
is **twice** the mixed derivative in these pair coordinates. The routine `switches` checks
$$
 Q((4,2),(5,1))<0,\qquad
 .0146<-Q((3,0),v)<.0157\quad(v=(1,2),(5,4)).
$$
For the next three rows let $p=Q(D,E')$, $q=-Q(D,(3,0))$. The table gives uniform bounds, where $D,E'$ are ordered pairs here:
$$
\begin{array}{c|c|c|c|c}
 &D&E'&p&q\\\hline
 o&(5,2)&(1,4)&[1.125975584,1.126547991]&[.014832361,.015468211]\\
 R&(1,2)&(5,4)&[.597010815,.597522387]&[.014832361,.015468211]\\
 L&(5,4)&(1,2)&[.597010815,.597522387]&[.014832361,.015468211]
\end{array}
$$
In particular $p$ divided by **any** value in the corresponding $q$ interval is strictly between 70 and 80 in row $o$, between 35 and 45 in the other rows.

## 3. Signed tests including unequal cap masses

Use the preferred orientation. Reflect if needed so $t=m_3-m_0\ge0$ (top cap minus bottom). Use $u\le v\le w\le z$ for the four corner masses and let $l=v-u$, $h=z-w$. Matrices display top row first, with slots $(4,2)$ above $(5,1)$. Write $E(M)$ for assigned length with a given corner matrix $M$, keeping cap and center slots fixed.

**Sorting rows.** At fixed caps compare $F(d,e)$ and $F(-d,e)$ for $d=m_4-m_2$, $e=m_5-m_1$ at fixed respective means, where $F$ denotes assigned length in those coordinates. The difference vanishes at $e=0$ by left-right reflection. By integration it equals
$$
 de\int_{-1}^1\int_0^1 F_{de}(s d,\xi e)\,d\xi\,ds .
$$
The factor multiplying $de$ is negative by §2. Thus the two rows must be sorted in the same direction whenever both differ; if either is tied, use the reflection to sort the other. Up to this reflection the increasing rows are
$$
 X=\begin{pmatrix}u&v\\w&z\end{pmatrix},\
 Y=\begin{pmatrix}u&w\\v&z\end{pmatrix},\
 Z_R=\begin{pmatrix}u&z\\v&w\end{pmatrix},\
 Z_L=\begin{pmatrix}v&w\\u&z\end{pmatrix}
$$
and the row reversals of $X,Y$, allowing coincidences. Indeed choosing the unordered pair for the top row gives six possibilities.

**Reversal.** With column means fixed, set $d=(d_L,d_R)=(m_5-m_4,m_1-m_2)$, i.e. bottom minus top. Horizontal reflection gives $F(t,-d)=F(-t,d)$. Subtracting the corresponding difference at $d=0$, which is zero, gives
$$
 F(t,d)-F(t,-d)=-t(g_Ld_L+g_Rd_R),\qquad
 g_i=-\int_{-1}^1\int_0^1 F_{t d_i}(s t,\xi d)\,d\xi\,ds .
$$
Here $g_i\in(.0146,.0157)$ by §2. Thus if $t>0$ reversing the rows of $X$ or $Y$ cannot add a winner unless its rows are identical. If $t=0$ permit row reversal. For $Z_R$ the differences are $(l,-h)$, so
$$
 E(Z_R)-E(Z_L)=-t(g_L l-g_R h).
$$

**The remaining comparisons.** For each row $o,R,L$ of the table in §2, let $d,e$ be the mass differences in pairs $D,E'$ in the first listed matrix of the corresponding comparison below. Vary $d,e,t$ at fixed pair means. The two matrices in each comparison differ by replacing $d$ by $-d$. Their length difference vanishes at $e=t=0$, by half-turn for $o$ and by horizontal reflection for $R,L$. Hence
$$
 F(d,e,t)-F(-d,e,t)=d\,(e P-t Q_0)
$$
where
$$
 P=\int_{-1}^1\int_0^1 F_{de}(s d,\xi e,0)\,d\xi\,ds,\qquad
 Q_0=-\int_{-1}^1\int_0^1 F_{dt}(s d,e,\xi t)\,d\xi\,ds .
$$
Indeed integrate the $d$ derivative and take the two successive differences in $e$ and $t$. Every integration path in this section lies in (1): it only mixes the two members of each disjoint pair. The integral bounds for $P,Q_0$ are therefore the intervals for $p,q$ in the table. Write $\rho_o,\rho_R,\rho_L$ for $P/Q_0$ in each case. Then
$$
\begin{aligned}
 \operatorname{sgn}(E(X)-E(Y))&=\operatorname{sgn}((w-v)((z-u)\rho_o-t)),\\
 \operatorname{sgn}(E(Y)-E(Z_R))&=\operatorname{sgn}(h(l\rho_R-t)),\\
 \operatorname{sgn}(E(Y)-E(Z_L))&=\operatorname{sgn}(l(h\rho_L-t)).
\end{aligned}
$$
These are exact analytic tests at the **given** parameters, not fixed rounded ratios or assertions that a switching point lies within the box for each choice of other variables. They include zero signs.

If $X$ beats $Y$ strictly then $t>(z-u)\rho_o$ and both inner comparisons favor $Y$ weakly, so $X$ alone wins among these four. Otherwise take $Y$ and all matrices tying it if neither $Z$ beats $Y$; if either does, take the cheaper $Z$ or both when tied. Permit the reflections and permutations of equal labels specified above and undo all frame normalizations. When $t=0$, always $E(X)\ge E(Y)\ge E(Z_R)=E(Z_L)$. If $Y$ ties the latter, $l=0$ or $h=0$, so $Y$ is one of the same matrices. If $X$ ties as well then $w=v$, so $X=Y$. This proves exactly the equal-cap placement in the theorem.

## 4. Flat columns and the size of the counterexample

Use the equal-cap notation of [theorem (4)](theorem.md) with $\bar x=\frac14\sum x_i$ and $\rho=|r|$. Start with the branch for $m^{\rm flat}$, physical height $H=e^{-\rho}$. Both midline reflections preserve the slot masses, hence the geometry and the normalized pressures, by the root uniqueness of [wheel §2](wheel.md). In particular the two arms from the left and right walls are straight horizontal segments at height $H/2$: their adjacent pressures agree and the horizontal reflection fixes their endpoints.

Translate all vertices, horizontal-wall tips, other arms and the entire cycle by $(s_0,0)$, leaving the two vertical-wall tips fixed at their wall midpoints and adjusting just those straight horizontal arms. Take
$$
 s_0=\frac2H\left(\frac{x_1+x_2}{2}-\bar x\right),\qquad
 |s_0|\le 2\varepsilon S .
$$
The two straight-arm lengths change by $+s_0,-s_0$. They remain positive and the translated drawing stays embedded: by the coordinate margins of wheel §2 the nonincident chord gaps and wall clearances allow changes this small, and at junctions the tangents and their disjoint cones are unchanged. Angles, pressures and length are unchanged. The center and caps retain their areas. Each left corner gains signed area $s_0 H/2$ and each right corner loses that amount by the two half-height strips on the vertical walls. Equivalently this follows by integrating the constant translation velocity along each moving interface and using zero normal speed on the horizontal arms. The left and right corners therefore have their respective column means. The new vector $z$ is still in the centered outer box of wheel §3 since only those lengths change and $.0000033+2\varepsilon S<10^{-5}$; hence it is the analytic branch for the paired-column masses by outer uniqueness. The placement in §3 also makes it optimal there. In particular this **changes area data** while preserving the pressure list. It is not a zero-cost deformation at fixed labeled masses.

For the optimal matrix $Z_R$ start at these column means. The remaining increments in slots $(1,2,4,5)$ are
$$
 (u,-u,v,-v),\qquad u=-(x_4-x_3)/2,\quad v=-(x_2-x_1)/2 .
$$
At the means the derivative in this direction is exactly zero since the two pressures in each column agree. The segment to the target remains in (1). Denote the four reference values in (12) in their displayed order by $D_*,B_*,C_*,A_*$. Put $J_*=D_*-B_*$, $K_*=A_*-C_*$. Taylor's formula with Hessian integrated along this segment gives
$$
 I(r,m)-I(r,m^{\rm flat})=J_*(u^2+v^2)-2K_*uv+\mathcal R,\qquad
 |\mathcal R|\le 4E(u^2+v^2).
$$
Indeed the entrywise error contributes at most $\tfrac12 E(2|u|+2|v|)^2$. Here $0\le2uv\le u^2+v^2=\Delta/4$ and $K_*>0$. Direct rational evaluation gives
$$
 (J_*-K_*)/4-E>.264,\qquad J_*/4+E<.414 .
$$
This proves (4), with strict bounds for $\Delta>0$ and exact equality at zero.

For the family in (6), the masses sum to one and stay within (1) since $b+t<a+8s$ and $c=a-5s$. Also $b-t>d_0>c>0$, so the same ordering applies for both signs. The sorted corners are $b-t,b,b,b+t$. Thus $\Delta=2t^2$, $u=v=-t/2$ and the flat tuple is $m^0$. This proves the first inequality in (6) and, by substitution, (5). The endpoints have identical optimal lengths by relabeling. Their average is $m^0$, and averaging the split entries is a doubly stochastic transformation, proving both stated violations. In particular the failures occur in every neighborhood of the equal vector at each rectangle in (1), not just for the one explicit example.

For the joint limit replace the reference entries by the **actual equal-square Hessian**:
$$
 J=H_{11}(0,\mathbf a)-H_{12}(0,\mathbf a),\qquad
 K=H_{15}(0,\mathbf a)-H_{14}(0,\mathbf a).
$$
The two midline symmetries give exact equality within each of the four entry classes there. The entrywise error on the whole segment now goes to zero as $|r|+s\to0$ by continuity, independently of the size of $0<t<5s$. The integrated remainder above is therefore $o(t^2)$, giving the stated limit. For its enclosure `limit` uses the 2425 nominal root cube of radius $10^{-31}$ about $Z$, (11), and the inverse error bound $\rho\|C\|_\infty/(1-\rho)$ with $\rho=\|B\|_\infty<1$ on this small cube. Outward display rounding at $10^{-9}$ gives the interval in (6). No subtraction of two nearly equal floating-point lengths is used to prove (5).
