# A single directed three-cycle strictly raises power at small heat

**Proposed theorem.** Fix any $T_H>T_C>0$. Use two one-mode leads and two separately balanced one-mode Fermi probes on the full energy line. For all sufficiently small positive heat caps $q$, the reciprocal power optimum is attained at heat $q$. Starting from an optimal reciprocal permutation engine, keep its bias and all reservoir states fixed. Replacing the routing on **one arbitrarily short interval by a directed three-cycle**, and moving five existing boundaries of reciprocal swaps, achieves strictly higher power at exactly the same heat and with both probe balances exact. In particular the claim applies to the equality and inequality versions of the heat constraint.

The smallness threshold may depend on the temperatures. No numerical threshold is claimed. We assume the [second-order theorem with its rigidity proof](../2026-12-19-second-order/second-order.md), referred to below as the power theorem. Its first correction alone does not separate directional from reciprocal scattering. We use the structure of the equality cases and then optimize the separation of the productive bands.

## 1. From heat to rigidity

Use the power theorem's notation, in particular $V=(T_H-T_C)v>0$, $c=1/T_C-1/T_H$, $U=T_H v$, $h=1/(c T_H)$, $z=c(E-U)$, $x_H=v+hz$, $x_C=v+(h+1)z$, $f_i=F(x_i)$, $g=-F'$. Put
$$
 \eta_C=1-T_C/T_H,\qquad
 \delta=1-\frac{P}{\eta_C Q},\qquad
 \eta=\frac32 cU\frac{\delta}{1-\delta}.
$$
All currents below are integrated in $dz$, with $J=cI$ the hot particle current, $S$ total entropy in these units, $P=VJ/c$, $Q=UJ/c+S/c^2$.

For every small cap $q$ there are reciprocal competitors at heat exactly $q$ whose actual deficit $\delta_b$ satisfies
$$
 \delta_b\asymp\sqrt q,\qquad
 \frac{P_b}{K_*\delta_b^2}
        =3-\mathcal C\sqrt{\delta_b}+o(\sqrt{\delta_b}).
                                                               \tag{1}
$$
Indeed take the six-interval construction of the power theorem with its auxiliary parameters fixed first. Its four moment residuals in scaled units extend smoothly to zero in $\sqrt\eta$ by rescaling each interval to fixed length. The limiting Jacobian there is invertible, so one can use a continuous implicit-function branch. Its heat is asymptotic to $3g(v_*)U\eta^2/(2c)$, reaching every sufficiently small heat by continuity. Take a diagonal choice of parameters approaching the sharp coefficient, with the heat asymptotic preserved. The construction's target deficit bounds the actual one from above. The leading upper bound forces the ratio of actual to target to tend to one. Using the actual deficit can only increase normalized power, so (1) follows by the sharp upper bound.

Any reciprocal design with $Q\le q$ and $P\ge P_b$ has $\delta\le\delta_b$, and $\delta>0$ by the strict entropy cost of nonzero current. Again the leading bound gives $\delta/\delta_b\to1$, and the normalized power satisfies the same equality (1) with its own deficit. Thus every such sequence lies in the sharp rigidity regime.

For small enough $q$ a reciprocal maximum exists. Indeed all states of competitors above this threshold lie in a fixed compact set of positive finite temperatures, bounded potentials and positive finite bias. Otherwise a sequence $q\downarrow0$ would contradict the power theorem's convergence of all these parameters after relabeling. Negative biases can be reflected. For fixed states one may use mixtures of the ten matchings, including reflection. The [current projection](../2026-12-19-current-projection/README.md) gives the same currents from reciprocal transmission probabilities. The simplex-valued mixtures are weak-star compact, and their integrated moments vary continuously also under state convergence by the common exponential tails of all differences of occupations. This gives attainment in the mixture formulation. Below we see that the optimum mixture is a pure matching almost everywhere.

Consider an arbitrary sequence of such maxima with $q\downarrow0$. Take subsequences freely. All subsequent claims for small enough $q$ follow by contradiction along such sequences. By (1) and the power theorem we can label $0=H$, $G=\{0,A,B\}$, and write
$$
    x_i=x_H+\eta(a_i z+b_i)\quad(i\in G),\qquad a_0=b_0=0.
$$
The coefficients converge, $b_A\to1$, $b_B\to-1$, and $v\to v_*$. The three limiting $a_i$ are pairwise distinct. All internal crossings
$$
       Z_{ij}=-(b_j-b_i)/(a_j-a_i)\quad(ij=0A,0B,AB)
$$
have finite pairwise distinct nonzero limits. In units $J_0=g(v)\eta^2/2$, all three oriented internal currents have nonzero limits. The sum of the three internal entropies is $O(\eta^{7/2})$.

In the coordinate $y=z/\eta$, the three productive swaps $iC$ tend in local mean to full transmission on the unit intervals starting at $-1,0,1$ for $i=B,0,A$ respectively, and to zero off those intervals. On bounded $y$ intervals every internal transmission tends to zero in mean by the internal entropy bound and the order-$\eta$ lower bound on each internal logit gap there. In particular on compact interiors we have concentration on the corresponding **single** matching, with both remaining modes reflected. Outside all three intervals reflection dominates. Likewise on any fixed compact $z$ interval avoiding zero and the limiting internal crossings, reflection dominates in mean by the total $O(\eta^3)$ entropy and the lower bounds on the gaps. These conclusions hold for any optimizing mixture.

## 2. What the reciprocal prices force

At the maximizing state choose supporting affine prices
$$
 p_C=0,\quad p_0=\theta V-\lambda(U+z/c),\qquad
 p_A,p_B\text{ affine},\qquad \theta,\lambda\ge0 .
$$
There is no initial normality assumption. In the six coordinates consisting of four probe moments, heat and power, add the cone of increasing heat and decreasing power to the compact convex attainable set of mixtures. The point $(0,q,P_{\max})$ is on its boundary. A nonzero supporting normal gives the prices and $\lambda(q-Q)=0$, after the immaterial common units conversion. The actual mixture is supported almost everywhere on matchings maximizing the sum of the edge rewards
$$
                  (p_i-p_j)(f_i-f_j).
$$
This follows by finite pointwise selection and integrability. The prices cannot all vanish identically.

Normalize by a common positive factor to write
$$
        p_i(z)=\eta P_i+R_i z\quad(i\in G),\qquad
        \max_i\{ |P_i|,|R_i|\}=1 .
$$
Take subsequential limits denoted here by superscript $0$. We claim
$$
             R_i^0=-1/2,\qquad
             (P_B^0,P_0^0,P_A^0)=(0,1/2,1).                   \tag{2}
$$
For each internal pair, on fixed $z$ intervals to either side of its limiting crossing, close enough to stay on one side of zero and avoid other crossings, reflection is optimal at some points by Section 1. Its price and logit differences must be ordered alike there. The logit difference changes sign across this crossing. If $R_i^0-R_j^0$ were nonzero, the price difference would have the same strict sign on both intervals, a contradiction. Thus there is a common slope limit $R$.

On bounded $y$ intervals the productive rewards divided by $g(v)\eta^2$ converge uniformly to
$$
                   (P_i^0+Ry)(y-b_i^0).
$$
On each limiting swap interval its reward dominates zero and each other single swap by Section 1 and continuity. Reflection dominates for $y>2$. At $y=0$ the limiting $0C$ reward vanishes, so the $BC$ reward must vanish as well by the switch there. At $y=1$ the same argument with the vanishing $AC$ reward forces $0C$ to vanish. Finally $AC$ vanishes at $2$ by reflection on the right. These three conditions give $P_B^0=0$, $P_0^0=-R$, $P_A^0=-2R$. Positivity on the interiors in the weak sense and the normalization prove (2).

In particular $\lambda>0$, $\theta>0$ eventually and $Q=q$. For each internal pair the price difference is nonzero as an affine function by (2), and has a root tending to its logit crossing by the same reflection test on arbitrarily small flanking intervals. Its slope and the corresponding logit slope difference have the same sign. Therefore each internal positive-reward set is the open interval between the logit crossing and the price crossing. These intervals are isolated from each other and from zero. Each carries its full swap, since the other rewards there are negative. Each has length comparable to $\sqrt\eta$ by the nonzero limiting signed current and the linear size of the occupation gap $\asymp\eta|z-Z_{ij}|$ on that interval.

For each productive edge $iC$ the positive-reward interval begins at $z_i=\eta b_i/(1-\eta a_i)$ and ends at the zero of $p_i$, located at $\eta(b_i^0+1+o(1))$. Only neighboring productive intervals can overlap. In an overlap from an earlier interval $i$ to a later one $j$, the first reward decreases strictly and the second increases strictly. Indeed their normalized limits above have derivatives $-1/2$ and $1/2$ at the joint, and convergence is also in $C^1$ on bounded $y$ intervals. They switch at a unique interior point. Away from these intervals and the three return intervals all rewards are negative except on a finite set. This proves purity and describes all actual reciprocal swaps. In particular all six swaps have nonempty interiors.

## 3. The productive intervals must overlap in the price problem

Suppose along a subsequence none of the three positive-reward intervals at the productive edges overlap. Endpoints may touch. We show this is incompatible with reciprocal optimality by varying the probe states. Keep $v,\eta$ fixed as reference scales throughout this variation, and multiply all $a_i,b_i$ by the common factor $d$ near one. All internal crossings are unchanged. Use the same six swap intervals starting at their moving logit crossings, retaining the original choices of side for the internal ones.

Temporarily work with independently assigned intervals, before resolving any overlap. As local coordinates take the three productive currents $Q_i$ and the three signed internal currents $r_1,r_2,r_3$ on $0A,0B,AB$ in that order, all in units $J_0$. Here $Q_i$ denotes a particle current, not heat. At the unperturbed point $Q_i\to1$. Write $J'=\sum Q_i$ for normalized total current. For each productive interval its width divided by $\eta$ varies smoothly with its specified current. Likewise for each internal interval use the width divided by $\sqrt\eta$. Indeed after rescaling the intervals, at $\sqrt\eta=0$ each normalized current is a nonzero constant times the square of the scaled width, with nonzero derivative at the positive limiting width. These width inverses and the moment expansions below are smooth locally in the currents, $d$ and $\sqrt\eta$, with the remaining parameters in compact neighborhoods of their limiting data.

In the same units the productive $z$ moments are $O(\eta)$, and the internal ones are $Z_e r_e+O(\sqrt\eta)$. By direct Taylor expansion of the interval integrals,
$$
 \frac{S}{g(v)\eta^3/3}
   =\sum_i Q_i^{3/2}
     +\sqrt\eta\,\sqrt d\,\mathcal R(r)+O(\eta),\qquad
 \mathcal R(r)=\sum_{e=ij}
     \sqrt{\frac{|a_j-a_i|g(v)}{g(v+h Z_e)}}\,|r_e|^{3/2} .       \tag{3}
$$
All remainders hold with first derivatives in the six currents and $d$. For example on an internal edge the leading current magnitude in units $J_0$ is $d|a_j-a_i|g(v+h Z_e)l^2/g(v)$ for scaled width $l$. Its entropy in the units of (3) is $\sqrt\eta d^2|a_j-a_i|^2 g(v+h Z_e)l^3/g(v)$ to leading order. Eliminating $l$ gives (3). On productive edges the slope gap is $1+O(\eta)$ and the crossing logit is $v+O(\eta)$, giving the displayed first sum.

Keep $Q_0$ fixed. Use the other five currents to impose four exact probe equations and prescribed $J'$. Their limiting system is
$$
 \begin{aligned}
  r_1-r_3=Q_A,\qquad &r_2+r_3=Q_B,\\
  Z_1 r_1=Z_3 r_3,\qquad &Z_2 r_2=-Z_3 r_3,\\
                      &Q_A+Q_B=J'-Q_0 .
 \end{aligned}                                                     \tag{4}
$$
The derivative is invertible. The last equation fixes $r_1+r_2$ and the two moment equations fix $Z_1r_1+Z_2 r_2=0$, with $Z_1\ne Z_2$ and $Z_3\ne0$. None of (4) depends on $d$. Consequently at fixed $J'$ the five current derivatives in $d$ are $O(\sqrt\eta)$ at the original point, by implicit differentiation. The derivatives in $J'$ are bounded.

To implement genuine matchings, if consecutive productive intervals overlap after the perturbation, trim the later interval at its starting end by exactly the overlap length. Use the untrimmed currents as parameters, but impose the balances and prescribed total on the trimmed integrals. This gives a $C^1$ system near the original point at each fixed $\eta$. The removed integrals start at a logit crossing and hence vanish quadratically with the positive part of the overlap length. In particular their first derivatives at the unperturbed point are zero, even at an exact touch. No other intersections can arise for sufficiently small perturbations. The same implicit derivative conclusions and the same first variation of (3) therefore hold for physical matchings.

At fixed $J'$ the derivative of the first sum in (3) is $o(\sqrt\eta)$, since $Q_i\to1$ and the three current derivatives sum to zero at the original point. Hence the derivative of normalized entropy with respect to $d$ there is
$$
                       \tfrac12\sqrt\eta\,\mathcal R(r)
                                +o(\sqrt\eta)>0 .
$$
The coefficient stays bounded away from zero by rigidity. Its derivative with respect to $J'$ (the derivative of the normalized entropy itself) stays bounded. At balance, $Q=U J_0 J'/c+S/c^2$, with positive derivative in $J'$ since $J_0\asymp\eta^2$ and the entropy derivative is $O(\eta^3)$. Thus decreasing $d$ slightly while fixing heat exactly **increases** $J'$ and power. This contradicts optimality, proving that at least one joint has a positive-length overlap of the priced intervals.

## 4. One cycle, five boundary controls

On an overlap from $i$ to $j$ the strict inequalities
$$
                  f_i>f_j>f_C,\qquad p_j>p_i>p_C=0
$$
hold by the ordering of starts, ends and (2). Use the single directed cycle with rows $C,i,j$ receiving columns $i,j,C$, respectively, reflecting the fourth port. Relative to the two competing swaps its respective gains in priced density are
$$
      (p_j-p_i)(f_j-f_C)>0,\qquad p_i(f_i-f_j)>0 .
$$
Choose an interior point of the overlap away from the switch. Changing to this cycle on an interval of length $s$ there gains a strictly positive multiple of $s$ to first order.

For the repair move the three internal boundaries opposite the logit crossings and the two right boundaries of the $AC$ and $BC$ swaps. The latter boundary can be a competition switch. At each of the five boundaries the neighboring priced densities are equal, so a displacement costs only second order in the priced objective. We verify that their first variations span the four balance rows and heat.

Parametrize displacements of the internal edges by changes of their signed normalized currents, with nonzero derivative by the same width calculation as before. The limiting normalized moment columns have the factors $Z_e$ in (4). At the two productive boundaries vary $y$ and use the increase of the corresponding normalized edge current to rescale the column. This is nonsingular since at either right boundary $(f_i-f_C)/(g(v)\eta)\to1$. When the adjacent swap is displaced too, its corresponding density divided by $g(v)\eta$ tends to zero, because the joint tends to that edge's starting point in $y$. All productive $z$-moment derivatives in these coordinates are $O(\eta)$. Thus for the four probe rows and normalized total productive current the limiting derivative is precisely the invertible matrix of (4).

Even off balance one may impose heat by measuring the negative of the cold lead's energy current, since at exact balances this equals hot heat. Divide it by $U J_0/c$. It gives the total productive current row plus a fixed bounded multiple of its $z$ moment, so the same limiting rank holds. By the implicit function theorem all five targets can be restored by displacements $O(s)$ at any fixed sufficiently small heat. Choose $s$ small enough to avoid all other boundaries. These repairs use only reciprocal swaps. The priced gain survives because $O(s^2)=o(s)$, and equals a positive multiple of the power gain after the exact repairs since $\theta>0$.

This contradicts equality with the reciprocal ceiling along any sequence of shrinking positive caps, and proves the theorem. The directed change is local in energy, and the repairs keep the reservoir states fixed. The argument uses neither a numerical formula for the reciprocal optimum at finite heat nor a differentiability assumption on the optimized power as a function of heat.
