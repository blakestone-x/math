# The global directional two-probe maximum

**Proposed computer-assisted theorem.** With one mode at each of four terminals and lead temperatures 2 and 1, the global maximum over all measurable directional unitary scatterers at the direct maximum-power heat is the [previously isolated directional stationary value](../2026-12-19-directional-heat/directional.md),
$$
      \boxed{0.37428424456118044<P_{\rm d}<0.37428424456118045}.
$$
The same holds with the heat as a cap, and for the larger class of doubly stochastic probabilities. The ideal operating state and all routing probabilities almost everywhere are unique up to probe labels and particle-hole reflection. No uniqueness of phases is claimed. The gain over the [global reciprocal maximum](../2026-12-19-two-probe-optimum/optimum.md) is between $1.05390\%$ and $1.05391\%$. This identifies the entire advantage available at these resources, assuming no extra cost for nonreciprocity.

## 1. Model and maximizer

Put $k_B=h_{\rm Planck}=1$ and $\mu_H=0,\mu_C=v$. Work on the real energy line with $F(z)=1/(1+e^z)$. For $x=E-2v$ the four logits are
$$
 z=(v+x/2,\ a+bx,\ d+ex,\ v+x)
$$
in order $H,A,B,C$. Allow real $a,d$ and arbitrary $b,e>0$. For any measurable nonnegative $T$ with row sums and column sums one, set
$$
 j_i=F(z_i)-\sum_jT_{ij}F(z_j),\quad
 P=v\int j_H,\qquad Q=\int E j_H.
$$
Require $\int(1,E)j_i=0$ at $i=A,B$ separately, and $0<Q\le Q_*=1.520925068455\ldots$ with the exact [direct reference heat](../2026-12-19-contacts/contact.md). There are no other sources or loads. Reflection of energy and all potentials, with the same reflection in the routing profiles, preserves $P,Q$ and the balances by $F(-z)=1-F(z)$. Take $v\ge0$.

Set $y=(v,a,b,d,e)$ and let $y_*$ denote the exact first five coordinates of the [directional root](../2026-12-19-directional-heat/stationary.txt), approximately
$$
 (1.533815848,1.228236773,.874634851,1.683161093,.528975237).
$$
Let $s$ be the smaller Euclidean distance to $y_*$ over the two probe labelings after the reflection convention. We prove
$$
           P_{\rm d}-P\ \ge\
               \min\{2.56\cdot10^{-9},\ .010s^2\}.                \tag{1}
$$
The [root proof](../2026-12-19-directional-heat/directional.md) and its [interval check](../2026-12-19-directional-heat/verify.py) give both balances, $Q=Q_*$ and the stated interval for $P_{\rm d}$. They also show that a feasible device at $y_*$ attaining $P_{\rm d}$ uses the unique assignment away from the twelve crossings. Indeed the dual integrand dominates the reward pointwise, the heat multiplier is positive and all orders are strict there. The corresponding permutations are unitary. In row order $H,A,B,C$, write the incoming column in each position. The rounded lower endpoints below are in $x$, with exact cuts defined by the root and sorted assignment.

| From | Assignment | From | Assignment |
|---:|:---:|---:|:---:|
| $-\infty$ | BCHA | 0.815672 | CABH |
| $-5.228019$ | HCBA | 1.316105 | CBAH |
| $-5.154237$ | BCHA | 5.463057 | CABH |
| $-2.593970$ | BAHC | 8.128043 | ACBH |
| $-2.437512$ | BCHA | 11.223500 | ACHB |
| 0 | BHCA | 19.781601 | BCHA |
| 0.317065 | CHBA | | |

The lower construction therefore applies to either heat convention. Finite rational passive unitaries have the same supremum by the exact restoration in the root proof. They cannot attain it, since an entry vanishing on an interval would vanish identically, contrary to the different required permutations.

## 2. Four bounds covering every state

The following four proofs have local conventions. In particular the exterior argument uses $X=E-v$ as its energy variable, called $x$ there. The middle and local arguments restore $x=E-2v$. Their connection is given explicitly below.

1. The [large-bias exclusion](large.md) gives $P<.371$ if $v\ge12$, without using a heat cap. A probe sorted between another probe and a lead can increase reward beyond the best single exchange. This is why a two-insertion estimate is needed.
2. On $0\le v\le12$ the compact test of Section 3 and the [charge proof](fees.md) give $P\le.37428$ outside the region
$$
 \begin{aligned}
 (v,r,b,t,e)&=(v,a-v,b,d-v,e),\\
 (v,r,b,t,e)&\in[.75,2.70]\times[-1.6,.8]\times[.4,1.5]
                  \times[-1,1.4]\times[.32,1]
 \end{aligned}                                                    \tag{2}
$$
in either labeling. This includes arbitrarily large or small temperatures and unbounded potentials in the excluded range.
3. In (2) the [middle proof](middle.md) gives $P<.374284242$ unless $y$ in some labeling is strictly within .005999 in maximum norm of the rounded vector displayed above. Every rounding discrepancy is below $10^{-9}$. Thus this last case is inside the .006 cube at the exact root.
4. Throughout the cube the [local estimate](radius.md) gives $P\le P_{\rm d}-.010\|y-y_*\|_2^2$, permitting changes of crossing order.

The first three exclusions each cost more than $2.56\cdot10^{-9}$ in power. Together with the fourth this proves (1).

## 3. Compact exterior coverage

At $X=E-v$, write the logits of the probes as $(\alpha_i+d_i X/2)/(1-d_i)$, where $d_i=2\beta_i/(1+2\beta_i)$ and $\beta_i$ is the inverse temperature. Clip the coordinates $\alpha_i$ to $[-32,32]$ and use the closed interval $[0,1]$ for $d_i$. For $|X|\le64$, a clipped coordinate at 32 has true logit at least 32, and similarly for $-32$. Such boundary boxes can use the whole-cell envelope with the logit clipping from the charge proof. Tests needing a true finite intercept explicitly exclude those boundaries. Tails use uniform bounds or one certified decaying probe, independently of the clipped representation. Relabel probes so $\alpha_A\le\alpha_B$ after clipping.

The [price file](prices.txt) lists 240 consecutive panels in $v$, with endpoints in thousandths, energy grid density $n$ and number of choices in the panel header. For each option it gives $t,\lambda,m,s,r$ in the exterior convention at scale $10^4$, then the whole-cell charge and endpoint base charge at scale $10^7$. The [driver](replay.py) recomputes both by [exact arithmetic](fees.py), checks the restrictions, and checks coverage and agreement with the [tree file](trees.txt). The heat allowance $1.5209252$ exceeds the upper bound verified by the middle checker.

The [integer verifier](verify.cpp) starts each panel on the full product of compact boxes. The four coordinates in order are $\alpha_A,d_A,\alpha_B,d_B$ in units of $2^{-18}$. When the lower bound on $\alpha_A$ exceeds the upper bound on $\alpha_B$, skip the node without reading a character. All other nodes consume one character in preorder.

* A plus sign bisects the coordinate returned by **axis**, with the lower child first. The checker requires a strict interior split. The heuristic used to choose the axis only affects size.
* An at sign delegates the entire leaf to (2), testing both orientations. Indeed at $x=E-2v$ the probe parameters in (2) are
$$
        \frac{2\alpha_i+(3d_i-2)v}{2(1-d_i)},\qquad
        \frac{d_i}{2(1-d_i)}.
$$
After multiplying by the positive denominator, each inequality is affine in each coordinate separately, so the tested endpoint comparisons suffice.
* An uppercase C uses the four binary cuts in the [earlier ceiling proof](../2026-12-19-two-probe-ceiling/bound.md), justified for directional scattering in the charge proof.
* Lowercase letters encode whole-cell options starting with the first at a. Capitals select endpoint options, with the number sign replacing C to avoid ambiguity. Both sets of tests use the exact upper envelopes and interpolation charges of the charge proof. At zero shift $t=0$, the internal bound is zero and the contact sums separate. The implementation caches the integrated upper bounds for each individual line box, price and panel. Symmetry of the price formula between the two probes in this case permits a common cache. The direct term is counted once.

The [log](replay.log) records 21,083 cut leaves, 699,120 whole-cell leaves, 15,252 endpoint leaves and 18,531 delegations to (2). Maximum depth was 45. Every subtree and every panel is consumed. All accepted nondelegated leaves give $P\le .37428$. The contact tests use an enlarged feasible set, so exact realizability is needed only for the attaining example.

## 4. Checks and scope

Run all four verifiers with assertions enabled. The compact and middle calculations use GNU C++17 signed 128-bit integers and undefined-behavior sanitization. The two proofs use different coordinates and different integration methods. The principal analytic points for independent review are the rank bound for interpolation, the tail witnesses and the moving-cut estimate for the local cube.

An optional [stress replay](stress.py) changes the code in a temporary directory. It doubles the middle allowances for crossing slivers, primitive evaluations and tails and reverses the initial column order. The exterior variant directly sums every cell without the individual line cache, triples the occupation scale and allows a weaker bound of 0.374284. This still excludes the proposed root outside (2). These tests target sensitivity to arithmetic and implementation choices. A common analytical error could survive both.

The earlier [reciprocal optimum](../2026-12-19-two-probe-optimum/optimum.md) uses the same baths, heat and numbers of modes. The directional engine operates at efficiency about 0.246089865. Its power margin is about 0.00390347050 in model units before any added cost of directionality. A magnetic or driven implementation must account for all extra energy flows and test the floating-state model. This calculation gives neither a physical device validation nor a claim about other temperature ratios or heat budgets.
