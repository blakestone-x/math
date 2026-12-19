# The first correction for three probes

Use the [rigidity theorem](rigidity.md) with one mode at each terminal, two leads and exactly three floating Fermi probes. Let $\mathcal C_2=8.91686369317982\ldots$ denote the [two-probe correction](../2026-12-19-second-order/second-order.md), specifically the constant in its equation (9). Set
$$
  A_0=2\cdot3^{3/2},\qquad A_1=2^{3/2}\mathcal C_2,\qquad
  T_*=\left(\frac{27}{4}\frac{(A_0 A_1)^4}{4^8}\right)^{1/9}.
$$

**Proposed sharp theorem.** For reciprocal and for arbitrary directional routing, equally,
$$
 \boxed{\displaystyle
 \frac{P_{\max}(\delta)}{K_*\delta^2}
       =6-9T_*\,\delta^{2/9}+o(\delta^{2/9}),\qquad
                    9T_*=38.55653937526\ldots .}                  \tag{1}
$$
The normalized correction does not depend on the lead temperatures. Attaining it requires **two probes approaching the hot lead and one approaching the cold lead**. The construction uses ten disjoint intervals. The assertion concerns the limit. The correction is large and truncation is inappropriate away from very small gaps.

## 1. The scales of a competing design

Put $t=\delta^{1/9}$ and retain the coordinates $z,v,g,h$ and arguments $x_i$ of the rigidity paper. Define
$$
 L_*=\frac{3v_*}{2h},\quad
 \eta=\frac{3v}{2h}\frac{t^9}{1-t^9},\quad J_0=w(v)\eta^2/2.
$$
Normalize particle currents in $dz$ by $J_0$, moments likewise, and integrated entropy in $dz$ by $(2/3)\eta J_0$. We need only consider sequences with $6-P/(K_*\delta^2)=O(t^2)$. Take subsequences for the partition and limits of all bounded parameters below. The group with one probe has lead $R$ and probe $A$. The group with two probes has lead 0 and probes 1 and 2. Either lead may initially be hotter.

For $i=R,A$ and $j=0,1,2$, denote pair currents across the cut always oriented **from the hot group to the cold group** by $q_{ij}$ in these units, regardless of the index order. The crossing center is $Z_{ij}$. Write $Q_c=\sum q_{ij}$. Rigidity and (5) there give
$$
 \begin{aligned}
 v&=v_*+O(t),&
 q_{ij}&=1+t d_{ij}+o(t),&
 m_{ij}&=q_{ij}Z_{ij}+O(t^9),\\
 \frac{P}{K_*\delta^2}
    &=\frac{v^3w(v)}{v_*^3w(v_*)}\frac{Q_c}{(1-t^9)^2},&
 Q_c&=6+O(t^2),& \sum m_{ij}&=O(t^9).
 \end{aligned}                                                    \tag{2}
$$
Here $d_{ij}$ are subsequential limits. The last estimate uses energy conservation as in the singleton argument, and the estimate for $Q_c$ uses stationarity at $v_*$. All slope deviations and intercepts from the respective leads are $O(t^4)$. The total entropy of internal pairs in $dz$ is $O(t^{29})$ before normalization.

Write $x_A-x_R=s z+a$. Section 5 of the rigidity proof gives $|a|=O(\xi\delta+\xi^{9/2})=O(t^9)$ and separation gives $\liminf |a|/t^9\ge L_*$. Let
$$
         a/t^9\to l,\qquad s/t^4\to\alpha,\qquad |l|\ge L_* .
$$
On the larger side let $x_j-x_0=t^4(\lambda_j(t)z+b_j(t))$, with limits $\lambda_j,b_j$ and $\lambda_0=b_0=0$. The centers $Z_{ij}/t^4$ tend to $m b_j$ where $m=1$ if the larger group is hot and $m=-1$ otherwise. Summing the six moments in (2) shows $b_1+b_2=0$.

Compare the moments of the two rows. The centers in a common column differ by $O(t^8)$ by the crossing formula. Since the total moment is $O(t^9)$,
$$
             \sum_j m_{Aj}=\tfrac12 m t^5
                      \sum_j (d_{Aj}-d_{Rj})b_j+o(t^5).
$$
The internal entropy of the pair $RA$ divided by $J_0$ is $O(t^{11})$. By the two balances at $A$ it is the absolute value of $a\sum_j q_{Aj}+s\sum_j m_{Aj}$. Therefore
$$
                  3l+\tfrac12 m\alpha\sum_j(d_{Aj}-d_{Rj})b_j=0 .
$$
In particular $\alpha\ne0$ and we can relabel to put $b_1=B>0$, $b_2=-B$. Cauchy–Schwarz on the four nonzero weights gives
$$
                     \sum_{ij} d_{ij}^2\ge
                     \frac{9L_*^2}{\alpha^2 B^2}.                  \tag{3}
$$
Thus the unequal division of power among the six windows has a compulsory cost.

## 2. The larger group's internal moments

Orient its three internal pairs as $0\to1,0\to2,1\to2$ and multiply all three signed currents and their moments by $m$. Each intercept difference divided by $t^4$ tends to a nonzero limit. We justify the same crossing-moment reduction used for two probes, now on different scales.

If the slope difference divided by $t^4$ has nonzero limit, the crossing $Z$ stays bounded. The integral of $|z-Z|$ against the absolute current is $O(t^{25})$ by the entropy bound. Outside distance $t^7$ this gives absolute current $O(t^{18})$ and inside this distance the bounded derivative gives the same estimate. Thus after normalization by $J_0\asymp t^{18}$ the moments are bounded and have limits along a subsequence. Each limiting first moment is its limiting current times the limiting crossing.

If the scaled slope gap tends to zero, write the logit difference as $t^4(e z+b)$ where $e\to0$ and $|b|$ stays bounded below. On $|e z+b|>R t^7(1+|z|)$ the absolute current weighted by $1+|z|$ integrates to at most $O(t^{18}/R)$ by entropy. For fixed $R$ truncate at $|z|=1/t$ with exponentially small error. In the remaining set on shell $n\le|z|<n+1$, necessarily $|e|\ge c/(n+2)$. Hence the sublevel set has length $O(Rt^7(n+2)^2)$ and the current there is $O(Rt^{11}(n+2)e^{-c'n})$ by the Fermi derivative. Each fixed shell eventually contributes zero. Domination by the resulting summable series after division by $t^{18}$, followed by $R\to\infty$, proves both normalized moments vanish.

The two probe loads on this side tend to two each with zero first moments. Divide the three limiting internal currents by two. Their particle balances and moments give exactly equations (4) and (5) of [the two-probe calculation](../2026-12-19-second-order/second-order.md). Explicitly the half-currents are $1+r,1-r,r$ in the indicated order. Their respective products with crossing centers are $F_0,-F_0,F_0$, interpreted as zero for escaping centers. Since a nonzero current has a finite nonzero crossing and the first two sum to two, $F_0\ne0$. Thus all three scaled slope differences are nonzero and
$$
 \begin{aligned}
 \lambda_1&=-B(1+r)/F_0,\qquad \lambda_2=-B(1-r)/F_0,\\
 (Z_{01}^{\rm int},Z_{02}^{\rm int},Z_{12}^{\rm int})
        &=\big(F_0/(1+r), F_0/(r-1), F_0/r\big).
 \end{aligned}                                                     \tag{4}
$$
Here the centers are limits and $r\notin\{-1,0,1\}$.

## 3. An entropy inequality with the correct prefactor

For one oriented pair let the absolute slope gap be $D>0$, crossing logit $X$, signed integrated current $J$ in $dz$ and entropy $S_e$ in $dz$. For any $\tau>0$,
$$
 \tau |J|-S_e\le \bar w\,\tau^3/(6D).
$$
Indeed integrate only where the logit difference has the sign of $J$ and magnitude between zero and $\tau$. Use $0\le t_{ij}\le1$ and bound the magnitude of the occupation difference by the magnitude of the logit difference times the supremum $\bar w$ of $w$ on all occupied logit segments in that range. Taking $\tau=\sqrt{2D|J|/w(X)}$ gives
$$
 S_e\ge\frac{2\sqrt2}{3}\sqrt{\frac D{w(X)}}\,|J|^{3/2}
                             \left(1-O(\tau/D)\right)             \tag{5}
$$
for bounded crossings and slopes when $\tau/D\to0$. This follows since $\bar w/w(X)=1+O(\tau/D)$ by the bounded log derivative and bounded slopes. A zero current satisfies the bound directly.

Divide by the entropy unit $(2/3)\eta J_0$. On each productive pair $D=1+O(t^4)$ and $X=v+O(t^4)$, so the lower bound is $q_{ij}^{3/2}(1-O(t^4))$. On each internal pair $D/t^4\to\kappa>0$, $\tau/D=O(t^7)$. Its contribution is at least
$$
               t^2\left(\sqrt{\frac{\kappa w(v_*)}{w(X^0)}}\,
                          |q^0|^{3/2}+o(1)\right),                \tag{6}
$$
where $q^0$ denotes its whole limiting normalized current and $X^0$ its limiting crossing logit. For the singleton the constant is $3^{3/2}\sqrt{|\alpha|}$ since its crossing tends to zero in $z$. For the other group write $h_0=h$ if hot, $h_0=h+1$ if cold. Its sum of constants, by (4), is
$$
       2^{3/2}\sqrt{B h_0 w(v_*)}\,\Phi(h_0 F_0,r),
$$
where $\Phi$ is the function in [the two-probe proof](../2026-12-19-second-order/second-order.md) between its equations (6) and (7). This follows by using $X^0=v_*+h_0 Z^{\rm int}$ and the three slope magnitudes $B|1+r|/|F_0|, B|1-r|/|F_0|,2B|r|/|F_0|$.

The efficiency constraint bounds total normalized entropy by $Q_c$. Expand $\sum q_{ij}^{3/2}$ at one, keeping the linear term exactly as $\tfrac32(Q_c-6)$. Moving this term to the other side and multiplying by two gives
$$
 \liminf\frac{6-Q_c}{t^2}
 \ \ge\ \tfrac34\sum d_{ij}^2
       +A_0\sqrt{|\alpha|}
       +A_1\sqrt{\frac{h_0 B}{h L_*}} .                             \tag{7}
$$
Here we used $\mathcal C_2=2\sqrt{\tfrac32 v_* w(v_*)}\min\Phi$, with the same minimum for either sign of its first argument by simultaneous sign reversal. By (2), replacing $Q_c$ on the left with $P/(K_*\delta^2)$ can only increase the lower limit.

Set $x=\sqrt{|\alpha|}$, $y=\sqrt{B/L_*}$. Using (3) and $h_0\ge h$, the right side of (7) is at least
$$
                       \frac{27}{4 x^4 y^4}+ A_0 x+A_1 y .
$$
Apply the arithmetic-geometric mean inequality to the first term and four copies each of $A_0x/4,A_1 y/4$. The lower bound is $9T_*$, attained in this minimization exactly at $A_0 x=A_1 y=4T_*$. If $h_0>h$ the lower bound increases strictly by replacing $A_1$ with $A_1\sqrt{h_0/h}$. This proves necessity and the stated orientation for equality.

## 4. A construction attaining all three costs together

Fix $v=v_*$, $\alpha=(4T_*/A_0)^2$, $B=L_*(4T_*/A_1)^2$. Use a minimizing pair $(f,r)$ for $\Phi$ with $f>0$, whose existence and exclusion from the singular boundaries are established in the two-probe paper. Put $F_0=f/h$, take $\lambda_1,\lambda_2$ from (4), and set $b_1=B,b_2=-B$, $\lambda_0=b_0=0$. The hot group contains terminals $0,1,2$ and the cold group $R,A$. With $L=L_*(1+t)$ take
$$
 x_j=v+(h+t^4\lambda_j)z+t^4 b_j,\qquad
 x_R=v+(h+1)z,\qquad x_A=x_R+\alpha t^4 z+L t^9 .
$$
All slopes stay positive. This construction allows temperatures outside the lead range. In particular $A$ is slightly colder than the cold lead.

Use the [ten-band construction](construction.md), Section 2, to realize specified signed currents in units of $\Gamma t^{18}$, with $\Gamma$ near $\Gamma_*=\tfrac12 w(v_*) L_*^2$. Specify the cross currents from $j$ to $i$, rows $R,A$ and columns $0,1,2$, by
$$
                   \begin{pmatrix}
                      1&1+t W&1-t W\\
                      1&1+t U&1-t U
                   \end{pmatrix}.
$$
Write $R_j$ for the column sums. The signed currents on hot internal pairs $01,02,12$ are $R_1+Y,R_2-Y,Y$ and on $A\to R$ the current is 3. Thus particle balances are exact for all controls. We take $Y$ near $2r$, so none of the currents approaches zero.

For each pair let $D$ be the absolute slope gap and $\sigma$ the sign of the receiving minus sending slope. Place a swap interval on the side of its crossing with direction $\sigma\operatorname{sign}(q)$ in $z$, where $q$ is the specified signed current. Its width is $t^\ell$ times a smooth positive factor with $\ell=9$ on cross pairs and 7 on internal pairs. In fact after the change of variable along the interval, the current in the new units has leading magnitude $\kappa w(X)l^2/(2\Gamma)$ for width factor $l$, with $\kappa=D$ on cross pairs and $D/t^4$ otherwise. Its derivative in $l$ is nonzero. The implicit function theorem gives the factor smoothly, with
$$
 l=\sqrt{2\Gamma|q|/(\kappa w(X))}+O(t^\ell).
$$
As in the ten-band proof the first moment in these units is $Z q+\sigma e$, where $Z$ is the actual crossing and
$$
       e=t^\ell\left(\tfrac23\sqrt{2\Gamma/(\kappa w(X))}
                            |q|^{3/2}+O(t^\ell)\right)>0.
$$
The entropy contribution is $D e$. These formulas allow either sign of the slope difference.

Write $N_{ij}$ for cross moments, $M_j=\sum_i N_{ij}$, and $N_{01}^{\rm int},N_{02}^{\rm int},N_{12}^{\rm int},N_{AR}^{\rm int}$ for the signed internal moments. Put
$$
 \begin{aligned}
  F_A&=\sum_j N_{Aj}-N_{AR}^{\rm int},\\
  F_1&=M_1+N_{12}^{\rm int}-N_{01}^{\rm int},\\
  F_2&=M_2-N_{12}^{\rm int}-N_{02}^{\rm int}.
 \end{aligned}
$$
Use $F_A/t^5$, $(\lambda_1 F_1+\lambda_2 F_2)/t$ and $F_1$ as the three equations. The simultaneous zero gives both balances on all three probes since $\lambda_2\ne0$. The equations are smooth through zero and take the following values there,
$$
                 2B U+3L_*/\alpha,\quad 2B(U+W),\quad
            Y Z_{12}^{\rm int}-(2+Y)Z_{01}^{\rm int}.              \tag{8}
$$
Indeed the cross centers are $b_j t^4+O(t^8)$ and the singleton crossing is $-L t^5/\alpha$. On the hot side the centers are fixed by (4). In the weighted sum of $F_1,F_2$ their terms reduce to $B(R_1-R_2)=2Bt(U+W)$ exactly, with cross moments $O(t^4)$ and width errors $O(t^7)$. These cancellations supply the smooth divisions.

Use as fourth equation
$$
               (1-t^9)\frac{\sum D e}{t^9}-6g T_H v=0 .
$$
As in the ten-band proof it fixes the efficiency exactly. At zero it reads $4\sqrt{2\Gamma/w(v)}-6gT_Hv=0$. Together the four equations have nonsingular derivative in $U,W,Y,\Gamma$ at
$$
       U_*=-3L_*/(2B\alpha),\qquad W_*=-U_*,\qquad
                   Y_*=2r,\qquad \Gamma=\Gamma_*.
$$
Indeed $Z_{12}^{\rm int}\ne Z_{01}^{\rm int}$. Thus the smooth controls exist for sufficiently small positive $t$.

The expansion of $\sum D e$ gives $\Gamma/\Gamma_*=1+O(t^2)$ because the first-order cross corrections sum to zero and internal terms start at relative order $t^2$. The hot internal centers are distinct nonzero constants. The singleton center has magnitude of order $t^5$ and its width is of order $t^7$. The three columns are separated on scale $t^4$. Within columns 1 and 2 the two cross centers differ in magnitude of displacement from one another by $|\alpha b_j|t^8+O(t^9)$, exceeding both widths. In column 0 the $A$ band starts at $-Lt^9/(1+\alpha t^4)$ and points right with width $t^9(L_*+O(t^2))$. The small factor $1+t$ in $L$ keeps it strictly to the left of the direct band starting at zero. Thus the ten intervals are disjoint.

Finally, with currents expressed back in units of $J_0$ in (2), the controls give $d_{A1}=-d_{A2}=U_*$ and $d_{R1}=-d_{R2}=-U_*$ and the other two coefficients zero. This gives equality in (3). The entropy expansion for the actual intervals gives equality through order $t^2$ in (5) after normalization, since the relative error is $O(t^\ell)$ per interval and the displayed leading constants agree. Thus (7) holds with equality in the limit. The bias, the minimizing $\Phi$ and the two positive scales give equality in the remaining steps. Both balances and the efficiency hold exactly, proving (1). Applying the [prescribed-location theorem](../2026-12-19-prescribed/one.md) with a fractional loss $o(t^2)$ preserves the expansion even with a single allowed pole location and unrestricted multiplicity.
