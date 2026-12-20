# Switching one probe between two groups attains the square-root order

Use the [moving model](../2026-12-20-moving-cut/cut.md) with one mode at each of two leads and three floating probes. Time-dependent elastic scatterers and free choice of positive inventory densities are allowed.

**Proposed theorem.** For every fixed $T_H>T_C>0$, as $\delta\downarrow0$,
$$
           6-\frac{P_{\max}(\delta)}{D(\delta)}
                           =\Theta(\sqrt\delta).
$$
The obstruction is [the moving square-root bound](root_gap.md). Here we prove attainability in order by periodic operation of reciprocal contacts. In particular the moving supremum exceeds the supremum over **all steady circuits** with these resources by
$$
                (38.55653937526\ldots+o(1))K_*\delta^{2+2/9}
$$
by the [steady three-probe theorem](../2026-12-19-approach/three.md).

The construction uses two operating phases. One auxiliary probe changes which group it joins. Its density relative to the two others tends to zero. No such small relative density is needed for [a weaker power estimate](three-moving.md) that still beats the steady correction. Both examples use the convention of no work charge or sidebands for changing the scatterer. Neither is an autonomous cycle of a fixed circuit.

## 1. Energy and state coordinates

Write $\Delta=T_H-T_C$, $h=T_C/\Delta$, $g=1/T_C-1/T_H$, $F(u)=1/(1+\exp u)$ and $w=-F'$. Take the positive maximizer $v$ of $v^3 w(v)$, and set
$$
       \mu_H=0,\quad\mu_C=\Delta v,\quad E_0=T_H v,\quad
       z=g(E-E_0).
$$
The lead logits are $x_H=v+hz$, $x_C=v+(h+1)z$. Use particle currents and $z$-moments in $dz$. For a swap $i\to j$ on a band this is the integral of $(1,z)(F(x_i)-F(x_j))$ there, with positive sign for outflow at $i$. Reflection elsewhere gives no contribution. A probe of density $N$ with logit $x=u+bz$ and net outward pair $J$ satisfies
$$
              N G(x) \binom{\dot u}{\dot b}=J,
       \qquad G(x)=\int w(x)\begin{pmatrix}1&z\\z&z^2\end{pmatrix}dz .
$$
This follows by differentiating the two subtracted inventories. The factor $1/g$ cancels. On compact positive-slope states $G$ is smooth and uniformly positive definite.

Let $t>0$ be small. Two probes $A,D$ of unit density start at
$$
          x_A=x_H+t a(1+z),\qquad x_D=x_C+t d(1-z),
              \qquad a=4,\quad d=18 .
$$
The third probe $B$ has density $t^6$. It will be held fixed during each operating phase of duration one, at
$$
       x_{B_H}=x_H+t a(-5/2+2z),\qquad
       x_{B_C}=x_C+t d(-5/2-2z)
$$
in phases I and II, respectively. The probe states will have positive slopes for all sufficiently small $t$.

At the end of each phase allow time $t^4$ for $B$ to move to its next state, while $A,D$ are isolated. Section 4 gives the exact controls for these transitions.

## 2. Contacts during operation

Use the following groups in phases I and II,
$$
              (H,A,B_H)\mid(C,D),\qquad
              (H,A)\mid(C,D,B_C).
$$
Use all six cross contacts, from the hot group to the cold, on intervals of width $t$ immediately to the right of their crossings. Here a crossing means the zero of the two-logit difference. Allow variable width factors near one on $B_H\to C$ and $H\to B_C$ in their respective phases. Put $j_*=w(v)/2$ and normalize all currents and moments by $j_*t^2$. When $A,D$ have their initial states the limiting cross currents are one before adjustments, with zero limiting moments. The crossing centers divided by $t$ tend to
$$
 \begin{array}{ll}
    0,-18,4,-14,-10,-28 &\text{in phase I},\\
    0,-18,45,4,-14,49 &\text{in phase II}.
 \end{array}
$$

Inside the hot group orient the intervals $H\to A$, $H\to B_H$, $A\to B_H$ when present. Inside the cold group use $D\to C$, $B_C\to C$, $B_C\to D$. In each group call these the first, second and third intervals. The respective centers at the initial states are
$$
                 (U,V,W)=(-1,5/4,7/2)
$$
for the hot group and the negatives for the cold. Place each interval on one side of the crossing with width $\sqrt t$ times a positive factor to attain the following limiting signed currents,
$$
 \begin{array}{c|ccc}
     &1&2&3\\\hline
    \text{current per phase when present}
            &35/18&28/9&-10/9 .
 \end{array}
$$
The first interval of each group is used twice, with the same width factor in both phases. The other two are used once.

To verify availability, write $x_j-x_i=\lambda(z-Z)$ for a given crossing. Then
$$
 F(x_i)-F(x_j)=\lambda(z-Z)\int_0^1 w(x_i+r(x_j-x_i))\,dr .
$$
On a band of width $l$ to side $\sigma=\pm1$ of $Z$, substitute $z=Z+\sigma l u$, $0\le u\le1$. This gives smooth extensions of the current divided by $\lambda l^2$ and the corresponding moment, with limits $\sigma w(X)/2$ and $Z\sigma w(X)/2$ for limiting crossing logit $X$ and center $Z$. The entropy integral obtained by multiplying the current integrand by $x_j-x_i$, divided by $\lambda^2 l^3$, tends to $w(X)/3$. On internal bands $\lambda$ is $t$ times a nonzero constant at the initial states, so any nonzero limiting current in the table determines a side and a unique positive initial width factor. All intervals are disjoint for small $t$ by the displayed separations. The leading currents are nonzero multiples of squared width factors, also on cross intervals.

## 3. Closing all six inventory coordinates

For one group denote the combined current on its first contact by $X$, and those on its second and third by $Y,Z$. Write $A_0$ for the total cross load at its regular probe ($A$ or $D$) and $B_0$ for that at the auxiliary $B$. Use positive loads for cross outflow in the hot group and cross inflow in the cold. The limiting values at the initial widths are $A_0=5$, $B_0=2$, since the regular probe sees two cross contacts in one phase and three in the other. The limiting balance equations are the same for both groups,
$$
            X-Z=A_0,\qquad UX-WZ=0,\qquad
            Y+Z=B_0,\qquad VY+WZ=0 .
$$
For the cold moments use the negatives of $U,V,W$. Direct substitution verifies these equations at
$$
                    X=35/9,\qquad Y=28/9,\qquad Z=-10/9 .
$$
In either group the last two equations are required only in the phase when $B$ is present on that side.

Here is the exact continuation. Use local coordinates for $A,D$ given by their intercept and slope differences from their own lead, each divided by $t$. At the initial states these four coordinates are $(a,a,d,-d)$. The normalized instantaneous currents and moments are smooth in these variables, the width factors and $\sqrt t$ near the stated data. Indeed internal crossing positions are ratios of coefficient differences after cancelling $t$, with denominators nonzero. Cross centers divided by $t$ are smooth with limiting slope gaps one. The band substitutions above prove the smoothness assertions. Disjointness persists in a neighborhood.

At each instant solve $B$'s two balances by varying the second and third internal widths of its group. At the limiting point the columns are nonzero multiples of $(1,V),(1,W)$, with the cold signs on the moments when needed. The implicit function theorem gives the required controls as smooth functions. Thus $B$ stays fixed during each phase. In the four local coordinates the remaining differential equation has a smooth right side times $t$, since the physical currents have factor $t^2$ and the coordinates were divided by $t$. Its two unit-time flows therefore move the local coordinates by $O(t)$ and depend smoothly on $\sqrt t$ and the four remaining width factors.

Impose zero integrated normalized outflows, particle and moment, for $A,D$ over the two phases. These four equations are smooth up to zero by the preceding paragraph. Their limiting Jacobian in the two first-contact widths and the two adjustable cross widths is nonsingular. Indeed at zero the local coordinates stay fixed throughout. In each group the first-contact factor controls $X$, hence contributes a nonzero multiple of $(1,U)$ to the two equations. Its adjustable cross factor controls $B_0$ without changing $A_0$ or either load of the other regular probe. By the last two limiting equations
$$
                         \frac{\partial Z}{\partial B_0}
                                =-\frac{V}{W-V}\ne0 .
$$
This gives the other column along $(1,W)$, independent of the first. Both blocks are invertible. The implicit function theorem thus supplies exact solutions with factor changes $O(\sqrt t)$. This also bounds the changes of the pointwise controls on $B$. The zero integrals give exact inventory returns, hence exact physical state returns, since $A,D$ are isolated in the transitions.

## 4. Moving the auxiliary probe

Interpolate the two coefficients of $x_B$ linearly between the two assigned states over time $t^4$, once in each direction. Throughout $2\le z\le5$ both endpoint logits lie strictly between $x_H,x_C$, with distance at least a positive constant times $t$ from either lead logit for sufficiently small $t$. This follows directly from $-5/2+2z>0$ and $-5/2-2z<0$. It remains true throughout the interpolation. On this fixed compact interval both incident occupation differences from $B$ thus have magnitude at least $c_0 t$ for some $c_0>0$ and have opposite signs.

The required net particle and moment outflows of $B$ are $O(t^2)$, by its density $t^6$ and the transition duration. Select two disjoint fixed subintervals, say $[2,3]$ and $[4,5]$. A current density constant on each of them can give the two required integrals, with both constants $O(t^2)$, since their mean energies differ. Choose on each subinterval the lead giving the desired sign of outflow, with transmission probability the ratio of the desired current density to its occupation difference from $B$ in this orientation. This lies in $[0,1]$. A symmetric unitary with diagonal amplitudes $\sqrt{1-\mathcal T}$ and off-diagonal amplitudes $i\sqrt{\mathcal T}$ realizes each probability $\mathcal T$. Reflect all remaining modes. This proves exact transitions and closes the periodic schedule.

## 5. Output

Let $J$ denote the mean hot particle current in physical units and $\Sigma$ the mean total entropy production. During a transition the lead currents and entropy integrals are bounded uniformly, so the transitions contribute at most $O(t^4)$ to their means. In the operating phases the integrated outflows of $A$ add to zero and those of $B$ vanish instantaneously. Consequently the integrated hot current there equals the integrated sum across the six cross intervals in each phase, after summing over the two phases. The band formulas give
$$
             gJ=6j_* t^2(1+O(\sqrt t)),\qquad
             g\Sigma=2w(v)t^3(1+O(\sqrt t)).
$$
Indeed each productive interval contributes $t^3 w(v)/3$ to entropy at leading order, and every internal interval contributes only $O(t^{7/2})$. The period is $2+2t^4$.

Periodic conservation gives $P=\Delta v J$ and $\Sigma=g(Q-E_0 J)$ for the mean hot heat $Q$. Since $gE_0=v/h$, the resulting relative Carnot deficit is
$$
            \delta=\frac{\Sigma}{g E_0 J+\Sigma}
                  =\frac{2h}{3v}t(1+O(\sqrt t)).
$$
The deficit varies continuously for small $t>0$. The operating flows and their currents are smooth, and the lead fluxes during the transitions depend continuously on the two prescribed signed current densities even as one changes sign. Thus all small positive deficits are attained by the intermediate value theorem. Substitution gives $P=6K_* \delta^2(1+O(\sqrt\delta))$. Since $D(\delta)=K_*\delta^2(1+O(\delta))$ by the direct interval expansion and finite-gap bound, this proves the required order.

This is an AI-assisted mathematical derivation for independent review.
