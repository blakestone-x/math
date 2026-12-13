# Circular waves and a median shift in the sharp stability of cylinder strips

## 1. The law

Use the free-wall cylinder and notation of [batch 1677](../sharp-universal-cylinder-strip-threshold-1677/theorem.md). Thus $C_H=(0,1)\times(\mathbb R/H\mathbb Z)$, $n\ge3$, prescribed labeled areas $A_i$ sum to $H$, and
$$
a=\min A_i\ge 0.5806,\qquad
L=\tfrac12\sum_i P(E_i;C_H),\qquad \varepsilon=L-n .
$$
Let $d$ be the minimum of $\sum_i|E_i\triangle S_i|$ over all transverse strip partitions with those labeled areas, allowing any cyclic order and any phase. Equivalently $d/2$ is the least wrongly labeled area. For $n=3$ require additionally $\Phi=(\pi/6+\sqrt3/4)H+4a/H>3$ and $\varepsilon<\Phi-3$. Assume throughout
$$
0<\varepsilon<10^{-4}.
$$
A chamber is indecomposable if no splitting modulo null sets into two positive-area sets preserves the sum of relative perimeters.

Put $e=\varepsilon/n$. Define $0<\lambda<1/20$, $B(e)$ and $\kappa$ by
$$
\frac{\arcsin(\lambda/2)}{\lambda/2}=1+e,\qquad
B(e)=\frac{1+e-\sqrt{1-\lambda^2/4}}{2\lambda},\qquad
\kappa^2=4\left(\frac{\pi}{3}-\frac{\sqrt3}{4}\right).
$$
These are the functions of [batch 1617](../rectangle-strip-sharp-stability-1617/theorem.md), with $B(e)\sim\sqrt{e/6}$ as $e\downarrow0$.

**Theorem.**

* For indecomposable chambers the exact maximum of $d/2$ at this excess is $nB(e)$.
* For arbitrary measurable chambers,
  $$
  d/2\le\max\left\{nB(e),\ \left(\frac{n}{2\kappa^2}+50\right)\varepsilon^2\right\}. \tag{1}
  $$
  Whenever the first term is at least the second, including a tie, the exact unrestricted maximum is $nB(e)$. In particular this holds if $n\varepsilon^3\le4$.
* In both exact-maximum statements the maximizers, modulo null sets, are precisely the following. Choose any cyclic strip arrangement, with cuts $y=b_j$ in one period. Move each cut to $y=b_j+\sigma_j u_\lambda(x)$, independently choosing $\sigma_j\in\{-1,1\}$, where
  $$
  u_\lambda(x)=\frac{\sqrt{1-\lambda^2 x^2}-\sqrt{1-\lambda^2/4}}{\lambda}
  \quad(0\le x\le1/2),\qquad
  u_\lambda(1-x)=-u_\lambda(x).
  $$
* For **equal** areas the unrestricted supremum of $d/2$ is at least
  $$
  \max\left\{n B(e),\ \frac{n}{2\kappa^2}\varepsilon^2\right\}. \tag{2}
  $$
  The upper and lower bounds therefore differ by at most $50\varepsilon^2$, uniformly in $n$ and the common area. Their leading terms cross at $n\varepsilon^3\sim 2\kappa^4/3$ as $\varepsilon\downarrow0$. No exact unrestricted optimum is asserted throughout the second regime.

The coefficient of the long-range area-transfer term is half its rectangle counterpart per cut. Free translation around the cylinder can center all the accumulated area errors in an interval of half their total range on either side of zero. Moving a small half-lens to a label halfway around the cycle shows that this factor is necessary. The oscillating-cut term has the same cost per cut as in the rectangle; its median is already zero. As usual, normalize wall separation to one by scaling lengths and areas first.

## 2. Centering in the split rectangle

We supply the details of the transfer from the [rectangle sharp stability argument](../rectangle-strip-sharp-stability-1617/theorem.md), denoted R below. First take an exact-area finite polygonal partition as in [1677, §§2–3](../sharp-universal-cylinder-strip-threshold-1677/theorem.md). The hypotheses ensure no face winds and at least one spans. Split a spanning face of label $F$ along a transverse interior path and extend its two halves to collars of height at least one, exactly as in 1677. This gives $n+1$ rectangle labels with the same $L$, so the number $N$ of rectangle cuts is $n$. Each label has a unique spanning core by [the flux certificate](../sharp-universal-cylinder-strip-threshold-1677/flux.md); the two artificial labels have the first and last cores.

For the passage back to the cylinder it matters that the two end cores project, after restricting to the fundamental region, to the original chosen spanning face. Indeed each component of that face after cutting can be joined inside the original face to the crossing, so a first-hit path joins the component to one side of the crossing. A transverse path can be chosen to hit the interior of the crossing away from its finitely many bends. Each side is connected by a thin one-sided collar, and the two sides cannot connect in the cut region by nonwinding. Every other original face is uncut. Thus the rectangle satellites, meaning all faces other than the cores, correspond exactly to noncore original faces, even for the original $F$.

R §§3–5 need only the existence of the cores, the bound $2\varepsilon$ on the total satellite boundary with rectangle ends counted, and the small positive excess. Both geometric inputs follow by projection and the flux certificate, without the older area restriction of R. We give the substitution explicitly; equation numbers with R refer to that paper.

Group satellites by edge adjacency, recoloring each group to an adjacent core. For group $G$ let $v_G,p_G,w_G$ be area, relative perimeter and width of its horizontal projection. It lies between two successive core crossings: the two outer bands can be empty of groups by choosing the outermost paths in the added collars. As in R (7)–(9), set
$$
T_G=p_G-w_G,\quad T=\sum_G T_G,\quad
r=\sum_G\kappa\sqrt{v_G},\quad \delta=\sum_G v_G.
$$
Then $w_G\le T_G$, $p_G\le2T_G$, $0\le r\le T\le\varepsilon$ and $\delta\le r^2/\kappa^2$. In R's notation the direct-edge excesses $z_j$ in the $n$ bands satisfy $\sum z_j\le\varepsilon-T$, and the vertical variations of the repaired prefix boundaries satisfy $Y_j\le\sqrt{3z_j}+2T_j<.02$, where $T_j$ is the sum of $T_G$ in that band. In particular the repair changes at most $\delta$ area.

Write $H_j$ for the original rectangle prefix areas, $G_j$ for the repaired ones in the same core order. The differences $G_j-H_j$ lie in an interval of length at most $\delta$, since subtracting two gives the area change of a single subcollection of labels. Choose their midrange $z$ and use instead the target heights
$$
H'_j=H_j+z,\qquad |G_j-H'_j|\le\delta/2,\qquad |z|\le\delta. \tag{3}
$$
The two collars keep these heights strictly between the rectangle ends. The middle labels retain their prescribed strip widths, in the same order, and the combined width of those strips is $H-A_F<H$. Projection modulo $H$ gives nonoverlapping cyclic strips in that order. The complement has area $A_F$; this is why the two end-area changes $z,-z$ do not create a volume error. As shown in 1677 §3, the sum of translate differences contracts $L^1$, also for the two end labels taken together by complement. Hence (R10) applies to the **cylinder** distance $d$ with the rectangle prefix discrepancies $M_j$ computed at $H'_j$. No optimization over an independently moved cyclic label is assumed.

For clarity, let $f_j$ be the area of a vertical slice of repaired prefix $j$ (its length on the line). Use $s_j=\operatorname{sign}(f_j-H'_j)$, mean $m_j=\int_0^1s_j$, $a_j=|m_j|$, $\beta_j=1-a_j^2$, and the centered primitive $S_j(x)=\int_0^x(s_j-m_j)$. With
$$
U=\frac{1-\int_0^1\sqrt{1-\lambda^2\min(x,1-x)^2}\,dx}{\lambda},\qquad
V=\frac e\lambda
$$
one has $U+V=B(e)$ and $3V/4\le U\le V$ by R (4). The sole term in (R12) involving the prefix area is $m_j(G_j-H'_j)$, at most $a_j\delta/2$ by (3). The projection, bad-slice and group-boundary estimates in R (11)–(15) depend on none of these target areas otherwise. Consequently (R16) becomes
$$
\frac d2\le
\sum_{j=1}^n\left(a_j\frac{r^2}{2\kappa^2}+\beta_j^2 U\right)
+\frac{\varepsilon-T}{\lambda}
+2\sqrt3\,T\sqrt{\varepsilon-T}+9T^2+4(T-r). \tag{4}
$$
In particular only the accumulated area term was halved; the actual area lost in repair was not.

Put $D=\max\{B(e),\varepsilon^2/(2\kappa^2)+50\varepsilon^2/n\}$, $g=D-\varepsilon^2/(2\kappa^2)$, $\xi=r/\varepsilon$. For $0\le a'\le1$ and $\beta'=1-(a')^2$,
$$
D-\big((1-\xi)V+a'\xi^2\varepsilon^2/(2\kappa^2)+(\beta')^2U\big)
\ge \xi(1-\xi)U/3+\xi g/5 .
$$
Indeed (R17) uses just $D\ge U+V\ge2U$, $0\le g\le D$, $\xi^2\le\xi$ and $1-(\beta')^2\ge(a')^2$, together with $(\beta')^2\le(6/5)(1-a')$. The replacement of the area term by half its old value respects all these inequalities. Summing, the margin over (4) before the square-root and $9T^2$ errors is at least
$$
\frac{r(\varepsilon-r)}{4\varepsilon\lambda}+10r\varepsilon+(T-r)(1/\lambda-4)
\ \ge\ \frac{T(\varepsilon-T)}{4\varepsilon\lambda}+10T\varepsilon .
$$
As $2\sqrt3\,T\sqrt{\varepsilon-T}\le T(\varepsilon-T)/(4\varepsilon\lambda)+12\varepsilon\lambda T$ and $\lambda<1/20$, this proves
$$
d/2\le nD-\tfrac25\varepsilon T . \tag{5}
$$
Finally $n\varepsilon^3\le4$ ensures
$\sqrt{n\varepsilon^3}/(2\kappa^2)+50\sqrt{\varepsilon^3/n}<.40805<1/\sqrt6$ by $1/\kappa^2<.408$, so the first term of (1) dominates by (R4).

## 3. Limits and necessity of the wave profile

Use the exact-area periodic density bridge of [1677, §4](../sharp-universal-cylinder-strip-threshold-1677/theorem.md). Fix the prescribed data. The strict excess restrictions eventually persist on the approximating finite networks. Continuity in measure of the cylinder distance gives (1) from (5). If $D=B(e)$ and $d/2=n B(e)$, (5) forces $T\to0$ and $\delta\to0$ on those networks, even at a tie.

If the original chambers are indecomposable, $\delta\to0$ regardless of the branch. Otherwise a fixed label along a subsequence has a positive lower bound on its satellite area. Split this approximating **cylinder** label into its original core and all remaining faces, as justified at the start of §2. The two relative perimeters add because two faces of that label share no edge. The core has a uniform positive area by $a\ge.5806$ and the satellite bound. Bounded-variation compactness on the fixed cylinder gives limiting pieces of positive area. Lower semicontinuity for both pieces and the other labels, together with convergence of the total perimeter, forces equality in the subadditivity inequality for the limiting split. This violates indecomposability. Equivalently one can take compactness first in a single cut rectangle and use lower semicontinuity on the cylinder after convergence in measure.

Now consider any such approximating sequence with $\delta\to0$. The split rectangles need not have fixed lengths or locations. Pass to a subsequence with one split label and one middle-label order, and use the positive $\lambda$ fixed by the **limiting** excess. For each cut take $f_j,S_j,\beta_j,Y_j$ and $H'_j$ as in §2, and write $\Gamma_j$ for the entire repaired prefix boundary inside the rectangle, $e_j=\operatorname{length}(\Gamma_j)-1$, $k_j$ for its vertical slice crossing count, and $\rho=\sqrt{1-\lambda^2/4}$. Following R (19), put
$$
\begin{aligned}
h_j&=\sqrt{1-\lambda^2 S_j^2},\qquad
G(t)=\int_0^1\sqrt{1-t^2\min(x,1-x)^2}\,dx,\\
\mathcal A_j&=\int_{\Gamma_j}(1-\lambda S_j\nu_x-h_j|\nu_y|)\,ds,\\
\mathcal B_j&=\int_0^1 h_j\,dx-G(\lambda\beta_j),\qquad
\mathcal C_j=\int_0^1(k_j-1)\,dx .
\end{aligned}
$$
These are nonnegative errors, using the tent bound of R §2 for $\mathcal B_j$. Applying the calibration over the whole cut, not just direct edges, gives
$$
M_j\le\delta/2+e_j/\lambda+\beta_j^2 U
-(\mathcal A_j+\mathcal B_j)/\lambda
-(\rho/\lambda-Y_j)\mathcal C_j. \tag{6}
$$
The projection counts at least one crossing, with each additional one contributing at least $\rho$, and the rearrangement error on multi-crossing slices is at most $Y_j\mathcal C_j$ as in R (11). These statements and $\sum e_j\le\varepsilon+o(1)$ are unaffected by the changing rectangle lengths. Summing yields $d/2\le nB(e)$ in the limit. Equality forces all three errors and all $m_j$ to tend to zero since $U>0$, $1-\beta_j^2\ge m_j^2$, and $Y_j<.02$.

As in R §6 the primitives $S_j$ have uniformly convergent subsequences with limits $\sigma_j\min(x,1-x)$: the limits vanish at the endpoints, are 1-Lipschitz since $m_j\to0$, and $\mathcal B_j\to0$ forces equality with the tent in absolute value everywhere. The continuous sign is constant on $0<x<1$. Also
$$
\int_{\Gamma_j}|(\nu_x,|\nu_y|)-(\lambda S_j,h_j)|^2\,ds
=2\mathcal A_j\to0 .
$$
Define the centered height $g_j=f_j-H'_j$. These functions have uniformly bounded variation on $(0,1)$, since testing their derivatives against compactly supported functions bounds that variation by $Y_j$ by divergence. Their means tend to zero by (3), so along a further subsequence they converge in $L^1$. For a smooth compactly supported $\psi$,
$$
\int_0^1 g_j\psi'\,dx
=\int_{\Gamma_j}\psi\nu_x\,ds
=\int_{\Gamma_j}\psi\,\frac{\lambda S_j}{h_j}|\nu_y|\,ds+o(1)
\longrightarrow
\int_0^1\psi\,\frac{\sigma_j\lambda\min(x,1-x)}
{\sqrt{1-\lambda^2\min(x,1-x)^2}}\,dx .
$$
The middle identity follows from the squared mismatch and $h_j\ge\rho$; the last uses projection and $\mathcal C_j\to0$. Thus the limit is exactly $\sigma_j u_\lambda$ by its derivative and mean.

The repaired prefix differs from the subgraph of $f_j$ in area at most $Y_j\mathcal C_j\to0$. It therefore differs from the subgraph of $H'_j+\sigma_j u_\lambda$ by vanishing area in its own rectangle. These subgraphs are nested and within the rectangle for all sufficiently late terms by the prescribed widths, collars and amplitude $<.01$. The middle labels hence converge to their corresponding wavy intervals relative to the first target height. Take a subsequence on which the phase of this first height in the original cylinder converges modulo $H$. The end labels recombine by complement, and periodization of the middle-label differences contracts $L^1$ as before. Indeed the wavy middle widths together are strictly below $H$ at every $x$ by $A_F\ge.5806$. The repair's vanishing area gives the desired wave description of the original measurable partition. This step does not assume a converging sequence of chosen crossing paths.

## 4. Attainment and the price of a remote label

**Waves.** Each prescribed signed wave has zero mean, zero median, amplitude $<.01$, length $1+e$ and integral absolute displacement $B(e)$ by R §7. Thus the chambers have the prescribed areas, are connected open bands up to null sets, and are indecomposable. In fact a perimeter-additive split forces zero variation of both indicators on the interior of a chamber by equality of the derivative-measure triangle inequality there; connectedness makes both indicators constant there. With the original cut positions as targets, disjoint disturbed neighborhoods give wrongly labeled area $nB(e)$.

No cyclic order or translation improves this. For each label separately one must compare a perturbed interval of area $A_i$ with a fixed-length interval of length $A_i$ on the circle. If $A_i>H/2$, pass to both complements; the symmetric difference is unchanged and the endpoint displacements retain their medians. Write $M=\min(A_i,H-A_i)\ge.5806$ for the shorter target length and choose the displacement $t$ of that interval in $[-H/2,H/2]$. For $|t|\le M/2$ there is a single overlap in the lift: $M+|t|+.02<H$. With lower and upper endpoint displacements $u_-,u_+$ its length is
$$
M+(u_+-u_-)/2-(|u_+-t|+|u_--t|)/2.
$$
The integral is maximized at $t=0$ by the median property. For $|t|\ge M/2$ the unperturbed overlap is at most $M/2$ since $M\le H/2$; perturbing adds at most $.02$, so the result is strictly below the overlap at zero, which is at least $M-.02$. Thus the original placement optimizes each label simultaneously. This proves sufficiency including all independent signs.

**Half-lens on a cycle.** Take equal areas $A$, put $j_0=\lceil n/2\rceil$, and index the original intervals by $j=1,\ldots,n$ between $(j-1)A$ and $jA$. Let
$$
c_0=\kappa^2/4,\quad R=\varepsilon/(2c_0),\quad
w=\sqrt3 R/2,\quad v=c_0R^2=\varepsilon^2/\kappa^2 .
$$
Keep the seam at zero, moving the other cuts $jA$, $1\le j<n$, by
$$
s_j=\begin{cases} v/2,&j<j_0,\\-v/2,&j\ge j_0.\end{cases}
$$
Cut out the half-lens $|y|<u(x)$ near zero, where $u(x)=\sqrt{R^2-x^2}-R/2$ on $[0,w]$ and is zero elsewhere, and give it to label $j_0$. This label is neither $1$ nor $n$. The lens has area $v$, taken equally from labels $1,n$; both were enlarged by $v/2$, and label $j_0$ had lost $v$. The length excess is $2\pi R/3-w=\varepsilon$. These formulas are the half-lens integrals of R §7.

Any candidate strip arrangement consists of slots translated by one $t\in[-A/2,A/2]$, then permuted. Each original label's overlap with any slot changes by at most $2v$ upon perturbation. For $|t|\ge A/4$ each label therefore misses area at least $A/4-2v$ in any slot, making the total larger than at $t=0$ in the original order. For $|t|\le A/4$ each label occupies more than half its naturally corresponding slot, so the natural permutation maximizes each overlap individually. For this permutation the wrongly labeled area is exactly
$$
\sum_{j=1}^{n-1}|s_j-t| + v+\int_0^1(|t|-u(x))_+\,dx . \tag{7}
$$
Indeed the seam neighborhoods are disjoint. The half-lens itself is always mismatched, and the uncovered translation mismatch near zero on each column is $(|t|-u(x))_+$.

When $n$ is odd the two signs have equal multiplicity and the minimum is attained at $t=0$, giving $(n+1)v/2$. When $n$ is even there is one additional negative sign. The minimum is attained at $t=-v/2$: for $0\le z\le v/2$ the first sum at $t=-z$ decreases at unit rate, while the last term is nondecreasing and 1-Lipschitz in $z$. Positive $t$ cannot improve this, and beyond $v/2$ in absolute value both terms are nondecreasing. Thus in the even case the minimum is
$$
\frac{n+1}{2}v-\int_0^w\min(v/2,u(x))\,dx\ \ge\ \frac n2v .
$$
This proves (2) and the leading coefficient stated in §1. It does not prove that the half-lens example is exactly optimal for unrestricted chambers. See [the check and references](sources.md).
