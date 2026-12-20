# When can one probe alternate between two maximizing cuts?

In [the alternating construction](relay.md), each probe group has a lead and one regular probe. A third probe joins one side in the first phase and the other in the second. This gives the sharp order for many lists of **unequal** mode counts as well.

**Proposed theorem.** Sort the three probe counts as $a\le b\le c$ and the two lead counts as $m\le M$. An alternating pair of maximizing cuts of that form exists exactly when
$$
                           a\le m\quad\text{or}\quad m=M .           \tag{1}
$$
In these cases the programmed moving supremum satisfies
$$
                    C-\frac{P_{\max}(\delta)}{D(\delta)}
                                =\Theta(\sqrt\delta),
$$
with the constructive direction attained in order by locally attracting reciprocal schedules. The steady loss has order $\delta^{1/4}$ or $\delta^{2/9}$ by [the three-probe mode test](../2026-12-19-approach/weighted-three.md). Thus in either steady class the programmed schedule improves on the first loss. No optimal correction constant is asserted.

## 1. The cut condition

Use mode layers as in [the weighted cut proof](../2026-12-19-many-probes/weighted.md). At layer $k$ only terminals with at least $k$ modes remain. A cut is maximizing exactly if the two side counts differ by at most one on every layer. Necessity follows since the sum of the individual layer maxima is attainable.

If $m<a$ and $m<M$, then layer $m+1$ sees just the larger lead and all three probes. An optimal split of four terminals must be two on each side. Thus the larger lead is paired with exactly one probe in every maximum cut. This prevents the required alternation.

Conversely assume (1). Let the alternating probe $B$ have size $a$. Put the other two probes on opposite sides with the largest probe opposite the larger lead, resolving ties arbitrarily. At every layer $k\le a$, both leads or neither lead remain, so either placement of $B$ works. Above that range the two remaining probes stay on opposite sides until only the largest one remains. Whenever both a unique lead and a unique probe remain they are on opposite sides. Hence both placements give maximizing cuts.

## 2. The weighted controls

Use the energy, time and density conventions of [the unit construction](relay.md). Call the regular probe on the hot side $A$ and its cold counterpart $D$. In each phase use the six cross intervals with their full pair capacities $m_{ij}=\min(n_i,n_j)$ by simultaneous one-mode swaps on $m_{ij}$ channels. Use just one mode on internal intervals and during transitions.

For one group let $A_0$ be the sum of cross capacities incident on its regular probe over both phases. Let $B_0$ be the sum incident on $B$ in the phase when $B$ belongs to that group. Both are positive. Write $\rho=A_0/B_0$ with separate values for the two groups. For group lead $l$ write $\sigma=1$ on the hot side and $\sigma=-1$ on the cold. Use the initial regular and auxiliary logits
$$
        x_l+t d_l(1+\sigma z),\qquad
        x_l+t d_l(-\rho+2\sigma z)
$$
respectively, with $d_l>0$ sufficiently large and fixed. This replaces the numerical offsets of Section 1 of the unit construction. The corresponding centers of the three internal contacts are
$$
           U=-\sigma,\qquad V=\sigma\rho/2,\qquad W=\sigma(1+\rho).
$$
Their normalized limiting currents in the same orientations, with $X$ combined over both phases, are
$$
            Z=-\frac{A_0}{2+\rho},\qquad X=A_0+Z,\qquad Y=B_0-Z .
$$
The first contact uses $X/2$ per phase. Indeed
$$
       X-Z=A_0,\qquad UX-WZ=0,\qquad Y+Z=B_0,\qquad VY+WZ=0 .
$$
All three currents are nonzero. The internal slope gaps are nonzero constant multiples of $t$ at the initial states. Centers in a given group are distinct and nonzero. The three potential offsets in each group, in units of $t$, are $0,d_l,-\rho d_l$ at the lead crossing. Choose $d_l$ to give differences larger than three. This keeps cross intervals with a shared terminal disjoint. Disjoint terminal pairs may operate at the same energies. Thus all modes can be assigned by reciprocal swaps.

The instantaneous balances at $B$ continue by the same width controls because $V\ne W$. To close the other two probes over the period adjust the two regular-to-lead widths within the groups and the cross interval between $B$ and the opposite lead in each phase. The last interval controls $B_0$ with nonzero derivative at its initial width, leaving both regular loads unaffected in the limit. As in the unit proof the limiting residual directions within a group are $(1,U)$ and $(1,W)$ with nonzero factors, since $V\ne0$ and $V\ne W$. When differentiating, keep the offsets, hence $\rho$, fixed at their design values. Thus the four equations have nonsingular Jacobian. The same smooth continuation gives exact periodic returns with $O(\sqrt t)$ changes of factors.

For transitions shift the two unit intervals in energy to $[R,R+1]$ and $[R+2,R+3]$ with $R>1+\rho_H/2$, using the hot group's $\rho_H$. At these positive $z$ the perturbation of the hot logit for $B$ is strictly positive and that of the cold logit strictly negative. This gives the same occupation margins of order at least $t$ throughout interpolation. Use the [zero-moment damping addition](relay-stability.md). The contraction proof there applies unchanged, since the finite multiplicities only change constants and the direct internal intervals to the leads use one mode each.

Finally each phase has total cross capacity $C$. Therefore
$$
      gJ=C w(v)t^2(1+O(\sqrt t))/2,\qquad
      g\Sigma=C w(v)t^3(1+O(\sqrt t))/3.
$$
This gives $P=CK_*\delta^2(1+O(\sqrt\delta))$ at every sufficiently small prescribed deficit, exactly as in Section 5 of the unit proof. The [square-root obstruction](root_gap.md) supplies the other bound.

This is an AI-assisted mathematical derivation for independent review.
