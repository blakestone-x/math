# Moving the two probes opposite a lead with spare modes

Use the [three-probe density problem](density.md). Suppose **some** maximizing cut has singleton probe $A$ beside lead $L$, with lead $J$ on the other side satisfying
$$
                              n_J\ge n_L+n_A .                     \tag{1}
$$
There are two probes $B_1,B_2$ beside $J$. Write $B\ge1$ for the allowed density ratio. This note proves an additional constructive estimate for small deficit,
$$
                L_B(\delta)\ \lesssim\
                 \max\{\delta^{13/28},(\delta^{29}/B^9)^{1/85},(\delta^{59}/B^3)^{1/135}\}.    \tag{2}
$$
We keep the given cut throughout the cycle. The two probes opposite the singleton can move away from their own lead temporarily. This allows a sign change in the singleton's intercept with all productive contacts still active during most of that change. In particular the two contacts at $J$ may overlap by (1). The scheme uses ideal time-dependent reciprocal swaps. The periodic trajectory is [locally attracting](wide-stability.md) for small deficits.

## 1. Scales and conventions

Use $g,h,v,E_0,z,F,w$ and the differentiated inventory equations in [the unit construction](../2026-12-20-programmed/relay.md), with $v=v_*$ maximizing $v^3 w(v)$. All particle currents and $z$-moments are in $dz$. Put $\sigma=1$ if $L$ is hot, $\sigma=-1$ otherwise. Thus $x_J-x_L=\sigma z$ for the lead logits. Each productive pair means one terminal on each side. Its contact swaps the maximal number of modes $m_{ij}=\min(n_i,n_j)$, immediately to the right of its crossing. Unless specified its width is $t$ for a small parameter $t>0$. The normalized currents below are in units $j_* t^2$, $j_*=w(v)/2$.

Choose a loss scale $D$ and parameters
$$
 \begin{gathered}
       t^{13/28}\le D\le C_0 t^{6/13},\qquad
       R=D^2,\qquad
       T_* = R^2/t^3,\\
          W_*=D^5/t,\qquad P_*=\min(W_*^{2/3},W_*^6/t^7),\qquad b=t/P_*,\\
       N_A=1,\qquad N_{B_1}=N_{B_2}=N=
                         \frac{D^5}{t b^{4/3}} .
 \end{gathered}                                                    \tag{3}
$$
In particular $t\ll R\le P_*\ll b\ll1$, $P_*^{3/2}\le W_* =t^2 D T_*$, $D/\sqrt b\to0$ and $N\to0$. Here $\ll$ between these scales means little-oh. The operating arcs have duration comparable to $T_*$. We can afford intervals of duration $O(DT_*)$ with no productive flow and entropy rate $O(t^3)$. We can also afford longer intervals of duration $O(DT_*/\sqrt b)$ operating at relative loss $O(\sqrt b)$.

Write the singleton logit as
$$
             x_A=x_L+\sigma(\alpha+y z).
$$
Take $\alpha=\pm Kt$ on the two long arcs with fixed $K>4$. The coefficient $y>0$ ranges from a large constant times $t$ to near $P_*$. Its crossing with $L$ is $U=-\alpha/y$.

We use repeatedly the interval rule of Section 2 of the unit construction. On a one-sided interval of width $l$ near a bounded logit crossing with absolute slope gap $s$, the particle current has either sign according to the side, with magnitude comparable to $sl^2$. The moment is the current times the crossing coordinate up to $O(sl^3)$, and entropy is $O(s^2l^3)$. Constants are uniform near the compact positive-slope states used here. The divided quantities are smooth by substitution on a fixed unit interval. On a productive interval whose center, slope deviations and relative width error are $O(u)$ for $u\ge t$ tending to zero, the outgoing current from the hot endpoint is $m_{ij}j_*t^2(1+O(u))$ and entropy is $m_{ij}w(v)t^3(1+O(u))/3$.

## 2. Two resting configurations for the opposite probes

Let $M_j=m_{L B_j}+m_{A B_j}$. Choose positive constants $c_1,c_2$ with $c_1M_1=c_2M_2$ and $\nu_1>\nu_2>0$. At each resting scale $r=t,b$ use
$$
    x_{B_1}=x_J-\sigma r(c_1+\nu_1 z),\qquad
    x_{B_2}=x_J-\sigma r(-c_2+\nu_2 z).
$$
The two probes can be held in these states by internal bands of widths comparable to $t/\sqrt r$ and an adjustment to the productive width on $L,B_1$ of relative order $O(r+t/\sqrt r)$. Their internal entropy rate is $O(\sqrt r\, t^3)$.

Here are the balance details. Orient internal pairs as $J\to B_1$, $J\to B_2$, $B_1\to B_2$, with crossings
$$
          U_1=-c_1/\nu_1,\qquad U_2=c_2/\nu_2,\qquad
          W=-(c_1+c_2)/(\nu_1-\nu_2).
$$
They are distinct and nonzero with $W<U_1<0<U_2$. If the normalized internal currents are $X_1,X_2,Z$, the limiting balances are
$$
     X_1-Z=-\sigma M_1,\quad X_2+Z=-\sigma M_2,\qquad
     U_1 X_1=WZ,\quad U_2 X_2=-WZ .
$$
All three unknowns have a nonzero solution since the first and moment equations determine $Z=-\sigma M_1 U_1/(W-U_1)$ and the second follows by the ratio of the $c_j$. The three internal widths and one productive width factor have nonsingular Jacobian. Their columns are nonzero multiples of the incidence columns with moments $U_1,U_2,W$, and a pure particle column at $B_1$. Indeed the two columns at $B_2$ with moments $U_2,W$ are independent and the remaining two at $B_1$ are independent.

After division by $j_*t^2$, the controls and equations extend smoothly using $r,t/\sqrt r,t,\alpha,y$ as small parameters. The internal slope gaps are exactly proportional to $r$, the productive centers are $O(r+P_*)$ and $|\alpha|+y=O(P_*)=o(\sqrt t)$. Hence the residual at the limiting widths is $O(r+t/\sqrt r)$, with $P_*=O(r+t/\sqrt r)$ at either resting scale. Smooth continuation proves the assertions.

At $r=t$ take $c_1,c_2$ much larger than $K$. Then the productive crossings from $L$ are $0,c_1 t+o(t),-c_2 t+o(t)$, and those from $A$ are shifted by $\alpha+o(t)$ since $P_*^2=o(t)$. All windows sharing a terminal fit on either long arc. At $r=b$ we will have $P_*/2\le y\le2P_*$ and $|\alpha|\le Kt$. In a column $B_j$ the two centers have absolute separation
$$
       \frac{|\alpha+y Z_{L B_j}|}{1-y-b\nu_j},
$$
where $Z_{L B_j}$ is its crossing with $L$. Since $|Z_{L B_j}|\sim c_j b$ this exceeds $3t$ by the large choice of $c_j$. The two contacts to $J$ may now overlap and use disjoint modes by (1). All internal bands in this group are away from the productive bands.

## 3. The singleton trajectory

Let $P,Q$ be the net particle and moment outflows of $A$, now without normalization. Its matrix $G$ is as in the unit construction and $\gamma=G_{12}/G_{22}$ is bounded. The inventory equations read
$$
          P-\gamma Q=\sigma\big(G_{11}-G_{12}^2/G_{22}\big)\dot\alpha,
         \qquad
          \dot y=(\sigma Q-G_{12}\dot\alpha)/G_{22}.
$$
Write $P_0,Q_0$ for just the productive contributions. An internal interval between $A$ and $L$ can set the first equation exactly whenever $U$ is sufficiently small and the required correction is nonzero of sufficiently small magnitude relative to $y$. Indeed its integrand has weight $1-\gamma z$ bounded below away from zero there, so either sign is possible and the magnitude increases strictly with width $l$, comparably to $yl^2$. The width and velocity depend smoothly on the current state on any piece with nonzero demand of fixed sign.

### Long arcs and the lower turn

On either long arc use the resting states at $r=t$ and keep $\alpha=\pm Kt$ constant. For $Yt\le y\le2R$ with sufficiently large fixed $Y$, the crossing $U$ is sufficiently small and $\sigma P_0\asymp t^2$, $Q_0=O(t^3)$. The required internal width is $l\asymp t/\sqrt y$. It satisfies $l=o(|U|)$ and $t=o(|U|)$, so it fits. Its entropy is $O(\sqrt y\,t^3)=O(Dt^3)$. Moreover
$$
        (1-\gamma U)Q=Q_0-U P_0+O(t^2 l).
$$
Thus $\dot y$ has the sign of $\alpha$ and magnitude comparable to $t^3/y$. The time to move between a fixed large multiple of $t$ and near $R$ is comparable to $T_*$.

Begin with a lower turn at $y=2Yt$ and $\alpha=-Kt$, with the opposite probes in the small resting states. Keep them and the other lead isolated and vary $\alpha$ linearly to $Kt$ in time $DT_*$. Use only the internal interval to set the first equation. Here $|\dot\alpha|\asymp t^4/D^5$, and while $Yt\le y\le3Yt$ we have
$$
        l\asymp\sqrt{|\dot\alpha|/t}=o(1),\qquad
        |\dot y|\lesssim|\dot\alpha| .
$$
The constants in the speed comparison are independent of sufficiently large $Y$ since $|U|\le K/Y$. Thus $Y$ can be chosen large enough to keep the whole turn inside this range by a first-exit argument. Its entropy rate is
$$
        O(\sqrt t\,|\dot\alpha|^{3/2})
                       =O(t^{13/2}D^{-15/2})=O(t^3)
$$
by $D\ge t^{13/28}$. The positive long arc then runs up to $y=R/4$. After the upper maneuver detailed below, the negative long arc will return from $R/4$ to $2Yt$ with $\alpha=-Kt$.

### Reaching a larger slope without losing productive time

Take a small fixed $\epsilon>0$. At either sign of $\alpha$ connect $y=R/4$ to any prescribed $y$ between $.8P_*$ and $1.2P_*$, traversing upward for the positive sign, downward for the negative sign. Use the small resting configuration $r=t$. At both endpoints require $|\alpha|=Kt$.

First use a short segment at each end to reach $|\alpha|/y=\epsilon$, integrating backward from the exit end. Increase $|\alpha|$ in the direction from each endpoint into the segment with fixed speed $M t^2$ for large fixed $M$. The correction demand has fixed sign and size comparable to $t^2$ by the choice of $M$. Thus $l\asymp t/\sqrt y$ and $|\dot y|\le C M t^2$. Until reaching the stated angle we have $|U|\le\epsilon$. Starting from $y_0$, the target angle is reached before $|\alpha|$ reaches $2\epsilon y_0$, and the relative change in $y$ is $O(\epsilon)$ by integration and a first-exit argument. The resulting two ends remain ordered since $P_*\ge R$.

Between those ends keep $\alpha=\beta y$ where $\beta=\pm\epsilon$. This requires
$$
         P=\frac{G_{11}\beta+G_{12}}{G_{12}\beta+G_{22}}\,Q .
$$
The coefficient is bounded, so the same small-width control works. Now $U=-\beta$, $Q_0=O(P_* t^2)$, and, writing $\gamma'$ for the displayed quotient,
$$
        (1-\gamma' U)Q=Q_0-U P_0+O(t^2l),\qquad
        \dot y=\frac{\sigma Q}{G_{12}\beta+G_{22}} .
$$
Thus $\dot y$ has the desired sign and magnitude comparable to $t^2$. All contacts fit. In particular $|\alpha|\ge Kt$, $|U|\ge Kt/(2P_*)$, $l=o(|U|)$ and productive centers are $O(t+|\alpha|)=o(|U|)$.

The connecting segments take total time $O(P_*/t^2)=o(T_*)$ since $tP_*/R^2\to0$ by (3). Their productive errors and internal entropy relative to the leading rates are $O(\sqrt{P_*})$. Hence their contribution to relative loss is $O(P_*^{3/2}/(t^2 T_*))=O(D)$.

### Upper turn with large opposite offsets

This part starts with $\alpha=Kt$ and $y=P_*(1+o(1))$. Use the resting scale $r=b$ for the opposite probes. Change $\alpha$ linearly to $-Kt$ in time
$$
                        T_u=DT_*/\sqrt b .
$$
The speed $v_a=|\dot\alpha|\asymp t^3\sqrt b/W_*$ is much larger than $t^2$ by (3). Thus the internal interval sets the first equation with $l\asymp\sqrt{v_a/P_*}$ while $P_*/2\le y\le 2P_*$. In particular $l=o(b\sqrt b)$, since $l^2/b^3\asymp t^2/(W_* b^{3/2})\to0$ by (3). Its crossing satisfies $|U|\le2Kb$. Thus it stays away from all four productive windows to $B_1,B_2$ by the large $c_j$. For $|\alpha|\le t\sqrt b$ turn off both productive contacts to $J$, which leaves both resting balances unchanged. Outside that interval $|U|\ge b\sqrt b/2$, giving separation from the contacts to $J$. The lost time is only $O(\sqrt b\,T_u)=O(DT_*)$.

The second inventory equation gives $|\dot y|=O(v_a)$ since all active moment arms are bounded. Thus $y$ changes by $O(t)=o(P_*)$ and stays in range. The internal entropy rate at the singleton is
$$
       O(\sqrt{P_*} v_a^{3/2})=O(\sqrt b\, t^3),
$$
because $P_*\le W_*^6/t^7$ and $b=t/P_*$. The other internal rate and productive errors have the same allowed relative size $O(\sqrt b)$ by Section 2. It remains to put the opposite probes into and out of these larger resting states.

## 4. Transporting the opposite states

Write $c=\pi^2/3$. Use the polar coordinates of [the programmed cycle](../2026-12-20-programmed/programmed.md) about lead $J$,
$$
      \mu=\mu_J+\rho\cos\vartheta,\qquad
      T=T_J+(\rho/\sqrt c)\sin\vartheta,\qquad
      D_0(\vartheta)=\cos\vartheta+(v/\sqrt c)\sin\vartheta .
$$
Then $x(E_0)-v=-\rho D_0(\vartheta)/T$ and the crossing with $J$ is $E=\mu_J-\sqrt c\,T_J\cot\vartheta$. The radial and angular equations in physical energy are
$$
 \begin{aligned}
 N\dot\rho&=-\int(\cos\vartheta+x\sin\vartheta/\sqrt c)\,j(E)\,dE,\\
 N\rho\dot\vartheta&=\int(\sin\vartheta-x\cos\vartheta/\sqrt c)\,j(E)\,dE ,
 \end{aligned}
$$
where $j$ denotes outgoing particle density at this probe. The first coefficient vanishes at the internal crossing and the second there is $1/\sin\vartheta$.

At the two resting scales the radial coordinates satisfy $\rho_j=p_j r+O(r^2)$ for positive constants $p_j$. This follows by the smooth invertible change from affine logit coefficients to $\mu,T$. The limiting angles are in the open half-circle with $\operatorname{sign}(\sin\vartheta)=\sigma$, because the slope perturbations are $-\sigma r\nu_j$. We use only angles in a compact subinterval of that half-circle.

Fix a constant $K_1$ and central parameters
$$
                       \lambda_j^0=\frac{g p_j}{K_1 M_j j_*}.
$$
We will use parameters $\lambda_j$ in the intervals $[.9\lambda_j^0,1.1\lambda_j^0]$. Make these intervals small in absolute value, positive and disjoint. Choose angles near the zero of $D_0$ in the specified half-circle such that
$$
               D_0(\vartheta_j)=\sigma\lambda_j
                   \quad\text{in growth},\qquad
               D_0(\vartheta_j)=-\sigma\lambda_j
                   \quad\text{in contraction}.
$$
Parameters in these two stages are independent.

We may and do arrange
$$
      \lambda_1^0 p_1>10\lambda_2^0 p_2,\qquad
      \lambda_2^0 p_2/T_J>100 K.
$$
Indeed, starting from any $c_1,c_2,\nu_2$ as in Section 2, take $\nu_1$ sufficiently large. The coefficient $p_1$ grows unboundedly, while $p_2$ stays fixed. Choose $K_1$ sufficiently large to put both parameter intervals near zero. Then scale all $c_j,\nu_j,K_1$ by one sufficiently large common factor. This scales both $p_j$ by that factor and keeps the parameters and all three internal centers unchanged. It also gives the required lower bounds on $c_j$.

### Rotations at either end

Insert a short rotation for each probe at both ends of each growth or contraction stage. It connects its resting angle at that scale with the chosen fixed angle of the stage. Rotate one probe at a time for a duration $DT_*$ each, linearly in angle. Only this probe and $J$ communicate. Solve from the known resting state, integrating backward when the resting state is at the exit of the rotation. The radius delivered to the neighboring stage, whether by forward or backward integration, is
$$
                               p_j r(1+o(1)).
$$
To prove this, while $\rho_j$ is comparable to $r$ the angular demand is $O(Nr/(DT_*))=O(t^2 r/b^{4/3})$. Set it exactly with a one-sided internal interval. The logit slope gap to $J$ is comparable to $r$ by the angle restriction. Thus the required width is $O(t b^{-2/3})$ or zero. The entropy rate is $O(r^2 t^3/b^2)=O(t^3)$. To bound the relative radial change, note more precisely that the radial contribution is at most a constant times the width times the absolute angular contribution. Hence $|\dot\rho_j|/\rho_j\lesssim t b^{-2/3}|\dot\vartheta_j|$ and integration proves the claim, also justifying the radius range. These radii vary continuously with the angles. For nonzero angular velocity this follows by smooth width inversion, and as the total angle change vanishes the bound gives continuity directly.

### Growth and contraction with all six productive pairs

Use duration $T_g=K_1 b N/t^2$ for each of the two stages. It satisfies $T_g=K_1 DT_* b^{-1/3}$. Keep $\alpha=Kt$ during growth and $-Kt$ during contraction. All six productive contacts have width $t$. At each opposite probe use one internal contact with $J$ to cancel the productive angular velocity exactly. Its required angular contribution has magnitude comparable to $t^2$ since the angles are close to a simple zero of $D_0$, the other coefficient $\sin\vartheta-v\cos\vartheta/\sqrt c$ there is nonzero, and all productive currents at that probe have one sign. Thus the internal width is comparable to $t/\sqrt{\rho_j}$ and its entropy rate is $O(\sqrt{\rho_j}\, t^3)$. The internal crossings at $J$ are separated from zero and from each other by fixed positive distances in $z$, by strict monotonicity of the crossing function and separation of the angle intervals.

Integrate growth forward from its smaller-scale rotation exit, and contraction backward from its smaller-scale rotation entrance. Let $\tau$ denote time in the respective integration direction. When the radii are between fixed positive multiples of $t$ and $b$, the radial equations give uniformly
$$
 \frac{d\rho_j}{d\tau}
        =\frac{M_j j_* \lambda_j t^2}{g N}(1+o(1)).
$$
Indeed the productive current in physical units is $-\sigma M_j j_*t^2(1+O(b))/g$ and its radial coefficient is $D_0(\vartheta_j)+O(b)$. The internal radial error is $O(t^2\cdot t/\sqrt{\rho_j})$ before division by $N$. In particular
$$
       \rho_j(\tau)=p_j t(1+o(1))
                 +(\tau/T_g)(\lambda_j/\lambda_j^0)p_j b(1+o(1)).
                                                                    \tag{4}
$$
Use initial trial bounds $p_jt/2\le\rho_j\le 2p_j b$. Formula (4) stays strictly within them for small $t$.

The productive crossings $Z_{L B_j}$ in growth are
$$
               Z_{L B_j}=(\rho_j\lambda_j/T_J)(1+O(b)),
$$
and in contraction the negatives of those expressions, by the logit offset formula. Thus they have the sign of $\alpha$. Their magnitudes exceed $10Kt$ and the first exceeds the second by at least a factor of three by (4). At $A$ the corresponding centers are shifted by $\alpha+y Z_{L B_j}$ divided by a slope factor $1+O(b)$, which gives separation greater than $3t$ in every column. The ordering and separation in each row also persist, since the shift is $O(t)$ when $P_*/2\le y\le2P_*$ and its dependence on the column apart from the common $\alpha$ is $O(b|\alpha|+P_*|Z_{L B_j}|)$.

On the singleton choose the same constant-intercept control as on the long arcs. Its crossing $U$ has sign opposite to the displaced productive centers and magnitude comparable to $b$. The required width $O(t/\sqrt{P_*})$ is $o(b)$, so all windows fit. The productive moment bound here is $Q_0=O(bt^2)$ and $|\dot y|=O(bt^2)$, so the total drift is
$$
                   O(bt^2 T_g)=O(b^2N)=o(P_*)
$$
by (3), since $b^2N/P_*=D^5 b^{5/3}/t^2\to0$. This verifies the trial range for $y$ when starting near $P_*$. These estimates may first be applied up to a possible loss of separation or of a trial bound. They then prove existence and separation for the entire stages by continuity. All controls solve smooth equations with nonzero demands on the stages, so the endpoints are continuous in the chosen parameters.

At these stages the relative productive errors are $O(b)$ and the normalized internal costs are $O(\sqrt b)$, since $\rho_j=O(b)$ and $P_*=o(b)$. Their time fractions are $O(D b^{-1/3})$, as required.

## 5. Exact closure and performance

After reaching $\alpha=Kt,y=P_*$ by Section 3, rotate from scale $t$ to the growth angles, run growth, and rotate into the scale-$b$ rest configuration. The two growth parameters can be chosen to make this exact. Compare (4) at $\tau=T_g$ with the two required radii from the backward scale-$b$ rotations. The differences divided by $p_j b$ are $\lambda_j/\lambda_j^0-1+o(1)$ uniformly. They have opposite strict signs on the two faces in each parameter. The Poincaré–Miranda theorem gives a simultaneous zero. The singleton then has $y=P_*(1+o(1))$. Use the upper turn to arrive at $\alpha=-Kt$ with $y=y_*=P_*(1+o(1))$.

To continue, first work backward from the desired scale-$t$ rest states after contraction, with trial singleton slope $y_f$ in $[.9P_*,1.1P_*]$. Use backward rotations, the backward contraction integration and the prescribed scale-$b$ rotations from the resting states. Match both radii as above and require the backward value of $y$ at the upper turn to equal $y_*$. This residual divided by $P_*$ is $y_f/P_*-1+o(1)$ uniformly. The same theorem in three variables solves all three conditions. In forward time we can now rotate out of the larger rest states, contract and rotate into the smaller rest states. Connect $y_f$ to $R/4$ with negative intercept by Section 3, and follow the negative long arc to the initial lower turn. Thus every inventory returns exactly. The finite sequence of controls can be prescribed in laboratory time and repeated.

The period is comparable to $T_*$. The summed estimates give the mean particle current $I$ from the hot lead and entropy production $\Sigma$,
$$
            gI=Cj_*t^2(1+O(D)),\qquad
            g\Sigma=Cw(v)t^3(1+O(D))/3.
$$
For the first identity use the total productive current by periodic balance of the hot group. All omitted productive intervals together occupy only a fraction $O(D)$ of the period. Therefore power is $\Delta v I$ and relative deficit is $(2h/(3v))t(1+O(D))$.

To impose the density cap, substitution in (3) gives
$$
                \frac1N=\frac{t b^{4/3}}{D^5}
                   =\max(t^{29/9}D^{-85/9},t^{59/3}D^{-45}).
$$
Let $d_0$ denote the right side of (2) without its implicit constant. If $d_0\ge\delta^{6/13}$ use [the unit-density programmed cycle](../2026-12-20-programmed/programmed.md). Otherwise choose
$$
      t=\frac{3v}{2h}\delta(1-A d_0),\qquad
      D=\max(t^{13/28},(t^{29}/B^9)^{1/85},(t^{59}/B^3)^{1/135}).
$$
Then $D\asymp d_0$ and (3) holds with fixed $C_0$, uniformly once $A d_0<1/2$. The density ratio is at most $B$. Taking $A$ sufficiently large and fixed gives the desired deficit allowance with $P=CK_*\delta^2(1+O(d_0))$. This proves (2).

This is an AI-assisted mathematical derivation for independent review.
