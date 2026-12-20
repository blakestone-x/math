# An attracting programmed cycle reaching the cut coefficient

## 1. What changes when the bands can move

Use [the moving cut model](../2026-12-20-moving-cut/cut.md) with its ideal, energy-preserving, time-dependent scattering rule. There is no charge for changing a filter and no sideband scattering in this prescription. The transmission schedule below is periodic and can be prescribed as a function of laboratory time alone. The controls are the contacts. Both real leads remain fixed. This differs from spontaneous oscillations of a fixed scatterer.

**Proposed theorem.** For every fixed pair of lead temperatures $T_H>T_C$, any positive finite mode list with **at least one probe**, and every small positive relative Carnot deficit allowance $\delta$, there is a periodic reciprocal swap schedule with positive-temperature probes and an attracting periodic solution satisfying
$$
          P/Q\ge(1-\delta)\frac{\Delta}{T_H},\qquad
          P=K_*\delta^2[C-O(\delta^{6/13})] .
$$
Here $\Delta=T_H-T_C$, $K_*$ is the [single-mode direct coefficient](../2026-12-19-directional-law/law.md), and $C$ is the maximum weighted cut. The moving cut theorem thus gives the exact leading supremum for all these programmed devices.

In particular the leading coefficient with one mode at each terminal is **two** with one probe and **four** with two. The [steady values](../2026-12-19-directional-law/law.md) are one and three. With three probes the steady first losses have relative orders $\delta^{2/9}$ or $\delta^{1/4}$ by [the steady analysis](../2026-12-19-approach/README.md), so the present construction also improves those first losses within the programmed model. With at least four probes the known steady construction already gives the smaller loss $O(\sqrt\delta)$. No optimal first correction for the programmed construction is asserted.

## 2. Motion around the corresponding lead

Set all probe densities to one. Write $g=1/T_C-1/T_H$, $h=T_C/\Delta$, $c=\pi^2/3$ and $w=-F'$. Choose $v=v_*$ maximizing $v^3 w(v)$ on the positive half-line. Set $\mu_H=0$, $\mu_C=v\Delta$, $E_0=vT_H$. Both lead logits are $v$ at $E_0$. Fix a maximizing cut and call its two groups hot and cold, with their respective lead $l=H,C$. For a probe in either group use the polar coordinates
$$
        \mu=\mu_l+r\cos\theta,\qquad
        T=T_l+\frac r{\sqrt c}\sin\theta .
$$
We stay near a single angle $\theta_0\in(\pi/2,\pi)$ determined by
$$
         D(\theta)=\cos\theta+\frac{v}{\sqrt c}\sin\theta,\qquad
         D(\theta_0)=0,\qquad d_0=-D'(\theta_0)>0 .
$$
Let $\ell=(E-\mu)/T$ and $\ell_l=(E-\mu_l)/T_l$. Then
$$
     \ell(E_0)-v=-rD(\theta)/T,\qquad
     E_{\rm int}(\theta)=\mu_l-\sqrt c\,T_l\cot\theta
$$
where $E_{\rm int}$ is the crossing of $\ell,\ell_l$. It equals $E_0$ at $\theta_0$ and has strictly positive derivative there.

For the outgoing particle current density $j(E)$ at this probe, the flat inventory equations give exactly
$$
 \begin{aligned}
       \dot r&=-\int (\cos\theta+\ell\sin\theta/\sqrt c)j(E)\,dE,\\
       r\dot\theta&=\int (\sin\theta-\ell\cos\theta/\sqrt c)j(E)\,dE .
 \end{aligned}                                                     \tag{1}
$$

The first integrand coefficient vanishes at $E_{\rm int}$, and the second is $1/\sin\theta$ there. Thus a narrow swap with the corresponding lead near that crossing can change angle with a much smaller radial effect. We use this to pass back and forth across $\theta_0$. The productive swaps move the radius in opposite directions on the two sides.

## 3. Two operating intervals and short transitions

Put
$$
    e=\delta^{1/13},\qquad
    L_0=3v/(2h),\qquad
    L=L_0 e^{13}(1-A e^6),\qquad
    J_0=w(v)L_0^2/(2g).
$$
Here $A>0$ will be a sufficiently large fixed constant. All estimates below can use constants independent of $A$ once $A e^6<1/2$, except where a limit uses $A$ fixed.

Index all probes by $i=1,\ldots,p$. Start every radius at $r_0=K e^{12}$, with $K$ large and fixed. Use two operating intervals, each of length $\tau=\eta e^{-15}$ for a small fixed positive $\eta$. Throughout the first set
$$
         \theta_i^+=\theta_0+i e ,
$$
and in the second use
$$
         \theta_i^-=\theta_0+b_i e,\qquad
              -i-1/4\le b_i\le-i+1/4 .
$$
Between these intervals rotate one probe at a time linearly from its first angle to its second. After the second interval return them likewise, ending at their starting angles. Each single-probe transition has length $\tau e^6$. During that transition only the moving probe and its own lead communicate. The other probes are isolated. The parameters $b_i$ will close the radial motions.

For now work in the tube
$$
               |r_i/r_0-1|\le \gamma,\qquad
                    0<\gamma<1/(100(p+1)).
$$

### Productive swaps

During each operating interval use every cross-group pair $ij$, hot endpoint first. Swap all $m_{ij}=\min(n_i,n_j)$ available pairs of modes on the window
$$
                    0<g(E-E_{ij})<L ,
$$
where $E_{ij}$ is its instantaneous crossing. At $E_0$ the probe offsets are
$$
        \ell_i(E_0)-v=d_0 K e^{13}(r_i/r_0)
                      (\theta_i-\theta_0)/(eT_l)+O_K(e^{14}),
$$
and each lead has offset zero. In one group the coefficients $(r_i/r_0)(\theta_i-\theta_0)/e$, including zero for the lead, are separated by at least $1/3$ by the tube bound. The slope difference on each cross pair is $g+O_K(e^{12})$. Thus
$$
        g(E_{ij}-E_0)=\ell_i(E_0)-\ell_j(E_0)+O_K(e^{25}) .
$$
Choose $K$ large enough that any windows sharing a terminal are disjoint for all small $e$. Windows without a common terminal may overlap freely.

Each productive pair contributes outgoing current from its hot endpoint and integrated entropy production
$$
 \begin{aligned}
    J_{ij}&=m_{ij}\,\frac{w(v)L^2}{2g}(1+O_K(e^{12})),\\
    S_{ij}&=m_{ij}\,\frac{w(v)L^3}{3g}(1+O_K(e^{12})).
 \end{aligned}                                                    \tag{2}
$$
Indeed at displacement $t=g(E-E_{ij})$ the logit gap is $(1+O_K(e^{12}))t$ and both logits are $v+O_K(e^{13})$. The particle density is $m_{ij}$ times the occupation difference, and the entropy density is this times the logit gap.

### Swaps within a group

For each probe let $u_i$ be the sum of the cross capacities incident on it and $\nu_i=1$ for a hot probe, $-1$ for a cold one. During operating intervals the cross terms in the second equation of (1) have sum
$$
             \nu_i u_i d_0\frac{w(v)L^2}{2g}(1+O_K(e)).
$$
Set the angle velocity to zero by canceling this sum exactly with one additional one-mode swap between the probe and its corresponding lead. During transitions use the same type of swap to supply exactly the prescribed $r_i\dot\theta_i$, with no cross terms. The required signed angular contribution has magnitude comparable to $e^{26}$ in operation and $e^{22}$ in transition.

To obtain either sign use one of the two adjacent intervals of width $W$ to the left or right of $E_{\rm int}(\theta_i)$. At distance $z$ from the crossing the magnitude of the occupation difference is comparable to $e^{12}z$ for sufficiently small $z$, because the slope difference has magnitude comparable to $e^{12}$ and the crossing logits stay bounded. The signs on the two sides differ. The angular coefficient in (1) is bounded above and below by positive constants near the crossing. Hence the integral magnitude strictly increases with $W$ and is comparable to $e^{12}W^2$. The required swap exists uniquely on the correct side, with
$$
      W\asymp e^7\ \text{in operation},\qquad
      W\asymp e^5\ \text{in transition}.
$$
During operation these additional windows are at distances comparable to $e$ from $E_0$ and are separated by at least a constant times $e$ when sharing a lead, by the angle choices. There are no capacity conflicts. At all stages reflect every unused mode.

The absolute radial contribution of each such swap is $O(e^{12}W^3)$ because the radial coefficient vanishes at the crossing. Its entropy production is $O(e^{24}W^3)$ by squaring the logit difference. In particular the radial errors have sizes $O(e^{33})$ during operation and $O(e^{27})$ during transition, and the entropy rates have sizes $O(e^{45})$ and $O(e^{39})$ respectively.

## 4. Closing the trajectories

Use (1) to evolve only the radii, with the angles prescribed and the angular equation satisfied by the chosen widths. For each fixed small $e$ the widths and right sides depend smoothly on the states and continuously on the angle parameters in each time segment. Indeed all nonzero angular requirements have fixed signs in each segment and the width equation has nonzero derivative at its solution. The radial initial value problems therefore have unique local solutions continuous in $b=(b_1,\ldots,b_p)$.

On an operating interval with $\theta_i=\theta_0+s_i e$, $s_i=i$ or $b_i$, the first equation of (1) and (2) give
$$
                 \dot r_i=\nu_i u_i d_0 J_0 e^{27}(s_i+o(1)).
$$
This uses $D(\theta_i)=-d_0s_i e+O(e^2)$ and the smaller radial error. The little-oh is uniform on the tube and parameter box at fixed $A$. The speed bound by a constant times $e^{27}$ in operation can be made independent of $\eta,A$. During each transition the moving radius has speed $O(e^{27})$ with a constant allowed to depend on $\eta$.

Fix $\eta$ sufficiently small after $K$ so the total operational displacement bound is less than $\gamma K e^{12}/2$. For that $\eta$ all transition displacements sum to $O(e^{18})$. Applying these bounds up to a first possible exit proves existence for the whole period inside the tube. The final radial changes are
$$
           r_i^{\rm end}-r_0
             =\eta\nu_i u_i d_0 J_0 e^{12}(i+b_i+o(1)).
$$
After multiplying by $\nu_i$, the signs are opposite on the two faces of the $i$th parameter interval. By the Poincaré–Miranda theorem there is a simultaneous zero. Equivalently subtract a small positive multiple of the sign-adjusted displacement vector from the parameter vector and project onto the box. Brouwer gives a fixed point, which cannot lie on a face because the displacement there points strictly outward before subtraction.

This closes both inventories of every probe. Record the resulting swap schedule over that period and repeat it independently of the states. The constructed orbit is a solution of this externally prescribed equation. In particular this construction does not rely on any state-dependent stabilization.

## 5. Power and entropy

The mean hot particle current $I$ is the mean sum of the productive currents in (2), by integrating the total particle balance of the hot group. Internal swaps cancel in this sum. Since the fraction of time in operation is $1/(1+p e^6)$, we have
$$
              I=\frac{C w(v)L^2}{2g}(1+O(e^6)).
$$
The mean integrated entropy production equals $\Sigma=gQ-P/T_C$ by the inventory identities. The mean internal entropy cost is $O(e^{45})$, including the transitions of relative duration $O(e^6)$. Hence
$$
                    \frac{\Sigma}{I}=\frac23L+O(e^{19}).
$$
The last error has a constant independent of $A$ when $A e^6<1/2$.

Since $P=\Delta v I$, the relative Carnot deficit is
$$
          \frac{h\Sigma}{v I+h\Sigma}
                 \le \frac{h\Sigma}{v I}
                 = e^{13}(1-A e^6)+O(e^{19}).
$$
Choose $A$ sufficiently large and then take $e$ sufficiently small. This proves the efficiency claim. Substitution of $L_0$ and $v=v_*$ gives $P=C K_*\delta^2(1+O(\delta^{6/13}))$.

## 6. Attraction for the recorded schedule

We verify local exponential attraction for each fixed small $e$ with the programmed time origin held fixed. In per-density inventory coordinates let $y_i$ be the infinitesimal perturbation of probe $i$ and set $y_i=0$ at leads. Put $u=(1,E)^T$ and
$$
       G_i=\int_{\mathbb R} w(\ell_i)uu^T\,dE,\qquad
            A_i=G_i^{-1}.
$$
These matrices are positive definite. The occupation derivative is
$$
                    \delta F_i=w(\ell_i)u^T A_i y_i .
$$
Indeed the derivative of the inventories with respect to $(-\mu_i/T_i,1/T_i)$ is $-G_i$ by the first two Fermi moments, and the occupation derivative in these variables is $-w(\ell_i)u^T$.

For each terminal let $A_i^0$ be the fixed inverse matrix at its group's lead. Write $a_i(E)=u^T A_i^0 y_i$ and consider the positive definite form $\mathcal V=\sum y_i^T A_i^0 y_i/2$ on the probes. Along the variational equation each prescribed swap of multiplicity $m$ contributes
$$
             -m\int_{\rm band}(a_i-a_j)(\delta F_i-\delta F_j)\,dE
$$
to $\dot{\mathcal V}$. The band boundaries are prescribed functions of time and have no variation.

Throughout the cycle $A_i=A_i^0+O(e^{12})$. All active energies stay in a common compact set. The weights $w(\ell_i)$ are bounded below by a positive constant and the difference in weights on each active pair is $O(e^{12})$, by (2) or the internal crossing estimates. Thus for fixed constants $c_1,C_1>0$
$$
    (a_i-a_j)(\delta F_i-\delta F_j)
       \ge c_1(a_i-a_j)^2-C_1 e^{24}(|y_i|^2+|y_j|^2).
$$
On every internal band of width $W$ the lead has zero perturbation. The integral of $a_i^2$ there is at least $c_2 W^3|y_i|^2$ for some $c_2>0$. Indeed the affine polynomial's value at the midpoint and its slope give a uniformly invertible pair of coordinates on $y_i$, and their squared weights in the integral are $W$ and $W^3/12$.

During operation every probe has such a band of width comparable to $e^7$, so the negative contributions of order $e^{21}$ dominate the total error of order $e^{31}$. During a transition the only active probe has a band of width comparable to $e^5$, so its negative contribution of order $e^{15}$ dominates its error of order $e^{29}$. All other perturbations are constant then. Hence $\mathcal V$ is nonincreasing and strictly contracting over the full period. The periodic return map is continuously differentiable locally by the smooth state dependence of the flux law on the prescribed time segments. Its derivative has norm less than one in this quadratic norm. This proves local exponential attraction. No uniform rate in the small-deficit limit is claimed.

This is an AI-assisted mathematical derivation for independent review.
