# The sharp amount of circulation needed for the power gain

Use [the third-order theorem](third.md), with its definitions of $z$, $A,B,R,k$, $t$, $t_*$, $\tau$, $L_*$ and $\mathcal C$. Write $D_{ij}$ for the **physical** probability from column $j$ to row $i$, including reflections. Measure the integrated lack of probability reciprocity by
$$
             \mathcal A=\int\max_{i<j}|D_{ij}-D_{ji}|\,dz .
$$
This measure is in dimensionless energy. It charges one per unit of energy for a three-cycle and zero for a reciprocal permutation. It permits arbitrary nonreciprocal phases at no charge.

**Proposed theorem.** Fix $a\ge0$. For the heat problem impose $\mathcal A\le a\tau^{5/4}$, and for the efficiency problem impose $\mathcal A\le a(L_*\delta)^{5/4}$. In (1) and (8) of the third-order theorem retain the stated remainders and replace the binary variable $s$ by
$$
       \boxed{\displaystyle s(a)=\frac{3r-r^3}{2},\qquad
                  r=\min\{1,a/(2k)\}.}
$$
Thus there is a cubic law for the fraction of the first directional advantage. The same statement holds if the heat and efficiency scales $\tau,L_*\delta$ in the caps are replaced by the natural width $\eta$ at the device's actual efficiency, as quantified below.

Moreover every asymptotically optimal unconstrained directional design, through the first distinguishing coefficient, must implement the two indicated three-cycles in local mean over the two shrinking overlap regions. An engine using a directed cycle only at one joint while remaining probability reciprocal at the other cannot obtain any positive fraction of this coefficient. Its fixed-heat power can still strictly improve on the reciprocal optimum, as in [the single-cycle theorem](small.md).

## 1. The only overlap scale that can contribute

Repeat the lower-bound calculation of [Sections 2–3 of the third-order proof](third.md) in the directional projection. For bounds on optimal power it suffices to consider devices competitive with the reciprocal construction, allowing errors of strictly smaller order than the term of interest. Thus in the notation of (7) there
$$
 M(v)\mathcal E\le3+R\sqrt{t_*}+O(t_*^{3/4}).
$$
For heat this follows by $Q\le q$, $t_*=\tau+O(\tau^2)$ and the reciprocal lower construction for power. For efficiency use $t_* M(v)\mathcal E/3\le L_*\delta/(1-\delta)$ and the reciprocal lower construction at that deficit. In particular the second-order rigidity applies in either case.

Retaining the positive quadratics in $e,v-v_*$ and the cubic penalty in (5) of that proof gives
$$
       e+|v-v_*|=O(t^{3/8}),\qquad (h_s)_+=O(t^{1/4}).
$$
Indeed the linear and quadratic terms in each overlap length $H$ cost at most half the cubic plus $O(t^{3/4})$. By (4) there, $h_s\le H+O(e+\sqrt t)$. If $h_s<0$, the positive increase $R\sqrt t(\sqrt d-1)$ likewise bounds $|h_s|=O(t^{1/4})$. Pass to a subsequence with $h_s/t^{1/4}\to b$. The third-order lower bound **before** minimizing then reads
$$
    M(v)\mathcal E\ge
       3+R\sqrt{t_*}-
       \big(R b/2-(b_+)^3\big)t_*^{3/4}+o(t_*^{3/4}).              \tag{1}
$$
Both overlap lengths in $y=z/t$ satisfy $H_{ij}/t^{1/4}\to b_+$.

We need two nonnegative error bounds, each $O(t^{3/4})$ in normalized entropy units. First take the total deficits on productive pairs from their independent priced maxima, as in Section 3 of the third-order proof. Second take the internal entropy **within the two overlaps**. The first bound follows by retaining the deficits before inserting any overlap estimate. For the second, recall the internal lower bound from the positive-part test on $(\lambda-(x_j-x_i))j_{ij}$. It includes a nonnegative slack integral. Throughout either overlap each internal logit gap is at least $c_0 t$ for some $c_0>0$, since the internal offsets are separated in the limit and the scaled energies are bounded. As $\lambda=O(t^{3/2})$, the test integrand is negative there or zero, with magnitude at least half the local entropy on this edge. Retain this slack in addition to the first deficit. Both bounds now follow by the displayed upper estimate and $R\sqrt{dt}=R\sqrt t+O(t^{3/4})$.

## 2. Recovering the actual routing

Suppose $b>0$ and take one joint $i,j$ as in the third-order proof, of length $H=H_{ij}\asymp t^{1/4}$. On this joint choose normalized rows and columns
$$
    p_C=\alpha_C=0,\qquad
    p_l=(\lambda_l-D_l)/t,\qquad
    \alpha_l=\frac{F(x_l)-F(x_C)}{g(v)t}\quad(l\in G).
$$
Here $D_l=x_C-x_l$ and $\lambda_l=t\sqrt{Q_l}$, with $Q_l$ a projected particle current. For a physical array $D$ let $\mathcal P(D)=\sum_l p_l(\alpha_l-\sum_j D_{lj}\alpha_j)$ and $\mathcal P_*$ be its maximum over doubly stochastic arrays. Then
$$
               \int_{\rm joint}(\mathcal P_*-\mathcal P(D))\,dy
                         =O(t^{3/4}).                             \tag{2}
$$
To see this, the projected internal pair price difference times current has nonpositive sign on this joint. Indeed $t(p_l-p_n)=\lambda_l-\lambda_n+x_l-x_n$ agrees in sign with $x_l-x_n$ since the lambda difference is $O(te)=o(t)$. Its magnitude in original units is at most twice the internal entropy density. Thus the independent productive maximum bounds $\mathcal P_*$ pointwise in the same units by applying the projection to any maximizing array. The shortfall of the actual array is bounded by the two errors of Section 1, counting the second twice. This gives (2) since $g(v)t^3$ converts the normalized integral in $dy$ to the original integral in $dz$.

Restrict the joint first to $\alpha H<y-y_j<(1-\alpha)H$ for fixed $0<\alpha<1/2$. In increasing price order the local rows are $C,i,j$, and in decreasing normalized occupation order the local columns are $i,j,C$. The fourth terminal remains outside this triple on the same side in both lists by a fixed gap. In the row list only the $C,i$ gap can shrink, and in the column list only the $j,C$ gap can shrink. Each shrinking gap is at least a positive multiple of $H$ on this interior by the relative estimates of the third-order proof. Their **ranks are different**. Consequently every product of same-rank neighboring gaps is at least $c_\alpha H$.

For completeness, let the ordered neighboring gaps be $b_r,c_r$ respectively and denote the reordered probability array by $D'$. Expanding the ordered vectors as sums of their successive gaps and using both stochastic sums gives
$$
 \mathcal P_*-\mathcal P(D)
  =\sum_{r,s=1}^3 b_r c_s
          \left(\min(r,s)-\sum_{l\le r,n\le s}D'_{ln}\right).
$$
Each summand is nonnegative, and the ordered identity makes all vanish. For $r=s$ the bracket counts probability mass crossing that rank cut in either specified direction. Every wrong entry crosses at least one such cut. Thus the integral of the sum of wrong probabilities on the interior is $O_\alpha(t^{3/4}/H)=o(H)$ by (2). Letting $\alpha\downarrow0$ proves convergence to the ranked permutation in mean on the whole joint. It is exactly the three-cycle with rows $C,i,j$ receiving columns $i,j,C$ and the fourth port reflected.

In particular $\max_{i<j}|D_{ij}-D_{ji}|$ has average tending to one on each joint, even for genuine mixtures. Hence $\mathcal A\ge (2b-o(1)) t^{5/4}$. This gives $b\le a/2$, also trivially if $b\le0$.

## 3. Leading constant

Maximize $R b/2-(b_+)^3$ for $b\le a/2$ in (1). Its value is $2 k^3 s(a)$ at $b=kr$. The conversions to heat and efficiency are exactly those of the third-order theorem. For the reverse bound use that theorem's construction with $d=1-b t^{1/4}$ for any fixed $0<b<\min(k,a/2)$. All controls and expansions still hold, yielding entropy coefficient $-R b/2+b^3$. The only nonreciprocal regions are the two cycles of length $(b+o(1))t^{1/4}$ each in $y$, so the caps hold with strict slack. Approach the optimal value in the supremum. This proves the coefficient with a little-o remainder at the order of the first directional advantage. For $a=0$ use the reciprocal construction directly.

For unconstrained optimal sequences one has $b=k$ by necessity of the optimal spacing. In fact the same local routing conclusion applies whenever the limiting reduction $b$ is positive and the designs remain competitive through this order. This explains why the physical asymmetry cost can be recovered from the common pair projection despite that projection discarding the circulation itself.

## 4. Retaining the sharper remainder

Here are quantitative details to retain the $O(\tau)$ and $O(\delta)$ remainders of the third-order theorem. In the two joints let $D$ denote the physical array and set
$$
       w(y)=1-\max_{i<j}|D_{ij}-D_{ji}|,\qquad
       W=\sum_{\rm joints}\int_{\rm joint} w(y)\,dy .
$$
We claim we may retain an extra term $c_2 W^2$ for some $c_2>0$ on the right of (5) in [the third-order proof](third.md), in addition to the full cubic penalty.

Indeed the same rank ordering in Section 2 holds throughout each open overlap, now with a same-rank gap-product lower bound $c'\min(u,H-u)$ where $u$ is distance from the later start. The ranked permutation differs from a reciprocal array by a full unit on at least one pair. If $D$ has total wrong mass $m'$ relative to this permutation, then $w\le 2m'$ by looking at just that pair and using the stochastic sums. Thus
$$
             \mathcal P_*-\mathcal P(D)\ge
                        c''\min(u,H-u)w .
$$
At each joint of positive length, the integral of this last product without $c''$ is at least $(\int w)^2/8$, by discarding both endpoint strips of length $(\int w)/4$ and using $0\le w\le1$. Summing gives a fixed multiple of $W^2$.

For the cost accounting in these same pressure units, write $E$ for the actual productive deficit density and $B_0$ for the pointwise compulsory cubic contribution $(\lambda_i-D_i)(F(x_j)-F(x_C))/(g(v)t^2)$ with $i$ earlier. Then $E\ge B_0$ and the independent productive maximum exceeds $\mathcal P_*$ by **exactly** $B_0$, by direct substitution of the maximizing cycle. The remaining pressure difference is
$$
             \mathcal P_*-\mathcal P(D)=E-B_0+I,
$$
where $I$ is minus the projected internal pressure contribution. By Section 2, $0\le I\le2$ times the internal entropy density in the same units. Section 1's internal slack therefore pays at least $I/4$, leaving the lower bound $B_0+(\mathcal P_*-\mathcal P(D))/4$ while preserving the smooth internal estimate (3) of the third-order proof. Integration gives the claim. This argument also applies to arbitrarily small positive overlaps.

In either problem a competitor has $t/t_*=1+O(|v-v_*|)$, and $t_*/\tau=1+O(\tau)$ or $t_* /(L_*\delta)=1+O(\sqrt\delta)$ respectively. Also $\eta/t=\mathcal E/3=1+O(\sqrt t)$ by the actual deficit identity and the estimates in Section 1. In all versions the cap implies
$$
       \sum H_{ij}\le W+\mathcal A/t
        \le W+a t^{1/4}+O\left(t^{1/4}(|v-v_*|+\sqrt t)\right).
$$
Set $b_0=\min(k,a/2)$. In the optimization of Section 3 of [the third-order proof](third.md), $H=O(t^{1/4})$ as already established, so the terms $O(\sqrt t H^2)$ cost $O(t)$. Bound $H^3/2-(R/4)\sqrt t H$ from below by its tangent at $b_0 t^{1/4}$. The slope is nonpositive of order at most $\sqrt t$, and zero unless $2b_0=a$. On summing the two tangents, the loss against their values at tangency is at most
$$
       O\left(\sqrt t W+t^{3/4}(|v-v_*|+\sqrt t)\right).
$$
The extra $c_2 W^2$ and the positive bias quadratic absorb this at cost $O(t)$. This gives (7) of the third-order proof with the new $s(a)$, including the remainder there.

For attainment when $b_0>0$ choose $d=1-b_0 t^{1/4}+M_0\sqrt t$ with $M_0$ fixed sufficiently large. The controls in the directional construction differ from reference by $O(\sqrt t)$ uniformly for $|d-1|\le (b_0+1)t^{1/4}$. Indeed the reference residual before cycle corrections is $O(\sqrt t)$ uniformly near $d=1$ since the return crossings are independent of $d$. The cycle corrections add $O((d-1)^2+t^2)$ and have vanishing derivative at the limiting touch. Thus the widths in $y$ differ from one by $O(\sqrt t)$ with a constant available before fixing $M_0$. Taking $M_0$ sufficiently large keeps both lengths positive and their sum below $2b_0 t^{1/4}-\sqrt t$. This supplies enough slack under every stated cap because $v=v_*$ and each reference scale differs from $t$ by a relative $O(\sqrt t)$. All changes in the entropy expansion cost just $O(t)$, since each overlap is $b_0 t^{1/4}+O(\sqrt t)$. This proves the claimed remainder.

## 5. Power-law caps in natural window units

For the efficiency problem write $\eta_{\rm lim}=3cU\delta/(2(1-\delta))$ at the **allowed** deficit and consider the dimensionless budget
$$
                  \mathcal A/\eta_{\rm lim}\le\delta^{\gamma/2}
                    \qquad(\gamma\ge0).
$$
This is the asymmetry convention with $\varepsilon=\sqrt\delta$ when counting resonances. Here there is no pole restriction. Since $\eta_{\rm lim}/(L_*\delta)=1+O(|v-v_*|+\delta)$, Section 4 applies with
$$
        a=L_*^{-1/4}\delta^{\gamma/2-1/4},\qquad
        r=\min\{1,\sqrt{3/\mathcal C}\,\delta^{\gamma/2-1/4}\}.
$$
For $\gamma<1/2$ the unrestricted directional coefficient applies. For $1/2\le\gamma<1$ the optimum satisfies
$$
   \boxed{\displaystyle
   \frac{P^{\rm eff}_{\max}}{K_*\delta^2}
      =3-\mathcal C\sqrt\delta
           +\frac{\mathcal C}{4}\delta^{(1+\gamma)/2}
           -\frac14\delta^{3\gamma/2}+O(\delta).}
$$
For $\gamma\ge1$ the two corrections beyond the square-root term are absorbed in $O(\delta)$. Thus even a shrinking fraction of the directional advantage has a determinate leading coefficient for $1/2<\gamma<1$.

To justify the variable cap, the lower estimate on entropy in Section 4 is uniform for $a$ bounded. For a diverging cap use the unrestricted bound directly. For the construction take $b_0=\min(k,a/2)$ at the target $\delta$. When $\gamma<1$ the quantity $b_0 t^{1/4}$ still dominates $\sqrt t$ uniformly for $t\asymp\delta$, so the same uniform width estimates keep both overlaps positive. Solve at the target deficit by continuity in $t$ with $b_0$ fixed for that target. Indeed the actual deficit equals $(t/L_*)(1+O(\sqrt t))$ uniformly and brackets the target between $t=L_*\delta/2$ and $2L_*\delta$. At equality $t=L_*\delta(1+O(\sqrt\delta))$, so the width slack again suffices. For $\gamma\ge1$ use the reciprocal lower construction for power. Substitution into (8) of the third-order theorem proves the display.

These conclusions do not imply that a prescribed pole count suffices for this sharper power expansion. They concern the asymmetry needed when order is unconstrained.
