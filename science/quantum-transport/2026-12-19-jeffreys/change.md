# A change in the optimal voltage at every temperature ratio

We work at **exact** heat, in the [reciprocal engine with unrestricted finite probes](frontier.md). We show that the small-heat law must fail at higher heat, and that the change cannot occur through a branch of ever larger finite voltages improving the high-voltage asymptote. We give two conclusions valid at every fixed pair $T_H>T_C>0$.

1. The frontier agrees with the zero-charge formula up to a positive first onset heat. At that heat it admits maximizing sequences of two types, with voltage tending to infinity or with voltage converging to a finite positive value.
2. At any heat input where the finite-voltage branch first wins, the improvement requires a direct hot-to-cold link. Without that link, the same zero-charge formula is exact throughout its positive-power interval.

The theorem does not assume a unique finite optimizer. It does not prove a discontinuity of the power itself, a corner in that function or a single crossing. An interval for the **heat cap** after the maximum-power heat is a different question.

## 1. The competing curve

Write $R(q)$ for the reciprocal power supremum at heat $q$. Use the notation $c=\pi^2/6$, $\eta=1-T_C/T_H$ and
$$
 B(q,p)=\frac{\eta q-p}{T_C}
 -T_H J(q/T_H^2)-T_C J((p-q)/T_C^2).
$$
By the [contact calculation](contact.md), $J$ is smooth and strictly convex for $u<c$ with derivative strictly larger than $-1$. Hence $B_p<0$ whenever defined. The function $q\mapsto B(q,0)$ is strictly concave, vanishes at zero and starts with positive derivative. Put $q_{\rm ex}=c(T_H^2-T_C^2)$, the heat of complete direct exchange at zero voltage.

For $u<c$, $u\ne0$, we have $J(u)>J_D(u)$ with $J_D(u)=c(1-\sqrt{1-u/c})^2$. Indeed keep only the divergence from the return to the lead in the minimizing contact. This costs at least $J_D$ by the maximum-entropy property of the moment-matched Fermi return at zero charge. One can also subtract the divergence to that representative directly, since the difference of the two log odds is affine and the moments agree. The omitted reverse divergence is strictly positive. At $q_{\rm ex}$ the returns exchange the two temperatures, so
$$
 T_H J_D(q_{\rm ex}/T_H^2)+T_C J_D(-q_{\rm ex}/T_C^2)
 =\eta q_{\rm ex}/T_C .
$$
Thus $B(q_{\rm ex},0)<0$. There is a unique $q_b\in(0,q_{\rm ex})$ with $B(q_b,0)=0$. For $0<q<q_b$, $B(q,p)$ has a unique root $p_\infty(q)\in(0,\eta q)$, tending to zero at both ends. This is a smooth strictly concave curve by implicit differentiation, since the two arguments of $J$ have linearly independent gradients and $J''>0$.

Without a direct link we always have $B(q,p)\ge0$. Use the scalar heat prices $t_i=J'(u_i)$ from [the frontier proof](frontier.md) with zero particle prices. At these prices the optimizing logit satisfies $z\ge\min(1,1+t_i)x$ for $x>0$ and is odd, hence all needed moments and costs are finite. Equivalently apply the scalar support inequality to each lead and sum. In particular nonnegative output without a direct link is impossible for $q_b<q<cT_H^2$.

Conversely at every $0<q<q_b$ and $0<p<p_\infty(q)$ there is strict entropy reserve. Use the two zero-charge minimizing profiles and perturb them to particle moments $\pm p/V$ at arbitrarily large finite $V$, keeping both heat moments fixed. This works throughout the interval: for any $t>-1$ and bounded $d$ the optimizer at price $tx+d$ lies between $x$ and $(1+t)x+d$, giving uniform exponential tails on compact price sets. The Hessian of $A(t,d)$ is the integral of a strictly positive scalar times $(x,1)^{\mathsf T}(x,1)$, since $\partial_b F(z(x,b))<0$ at every finite $x,b$. Thus the local two-moment inversion and the four contact controls of Section 4 of the frontier proof apply here as well. Take the measurable version with independent contact swaps and reciprocal internal completion. It never connects the leads directly. Consequently the supremum without a direct link is exactly $p_\infty(q)$ on this interval. We do not impose a rational gate approximation when requiring a particular matrix entry to vanish identically.

## 2. Large voltages cannot give the strict improvement

Fix any compact subinterval of $(0,q_b)$. Uniformly there for sufficiently large $V$, all feasible powers with $p_\infty(q)/2\le p\le\eta q$ satisfy
$$
 B(q,p)\ge c_1/V^2
 \tag{1}
$$
for some $c_1>0$. Give the hot side the additional particle price $d=\kappa/V$. The extra term $dp/V-O(d^2)$ is uniformly positive at order $V^{-2}$ for small enough fixed $\kappa>0$, by the bounded Hessian on the compact price range. It suffices to show that the positive direct reward left after subtracting entropy is exponentially small in $V$.

Specifically put $h=E/T_H$, $k=(E-V)/T_C$, $a=1+t_H$ and $b=1+t_C$. Both $a,b$ are bounded above and away from zero. The reward is
$$
 (a h-b k+d)(F(h)-F(k)).
$$
For $0\le E\le V$ it is nonpositive. For $E<0$ positivity requires $a|h|>b|k|+d$, so $|E|\ge c_2 V$. Both logits there are negative with magnitude at least a constant times $|E|$. For $E>V$ positivity can only occur at $E\ge T_H V/\Delta$ or when $b k>a h+d$, the latter implying $E-V\ge c_3 E$. In the former region $E-V\ge(T_C/T_H)E$ as well. Both logits are thus positive with magnitude at least a constant times $E$. Exponential tails absorb the linear price and prove the claim. This yields (1). In particular $p\le p_\infty(q)-c_4/V^2$ throughout the indicated large-voltage regime, by the bounded derivative of $B$.

This argument also extends the [even expansion of the voltage penalty](voltage.md) throughout compact subsets of $(0,q_b)$. With optimal particle prices of either sign of order $V^{-1}$ the direct expression gains a signed constant of that order. The same estimates apply because $a h-b k$ is bounded below by a positive multiple of $V$ on $[0,V]$, and away from that interval the necessary linear separations above absorb such an offset.

## 3. Coexistence at first onset

For any $q<q_{\rm ex}$ a small fixed positive voltage gives a complete direct swap with heat $q_{\rm ex}-V^2/2>q$ and particle current $-V$. To obtain **positive** power as well, modify the swap near zero energy. At voltage zero, remove a sufficiently small interval strictly below zero. It previously carried negative particle current and positive heat. This increases the zero particle current strictly while leaving heat above $q$. By continuity the modified design has positive power and heat greater than $q$ for all sufficiently small positive voltages. Multiply the transmission by a suitable constant in $(0,1)$ to realize exactly $q$. This gives a continuous strictly positive lower bound on $R(q)$ near $q_b$. Since $p_\infty(q_b)=0$, the set
$$
 \mathcal U=\{0<q<q_b:R(q)>p_\infty(q)\}
$$
is nonempty and contains an interval ending at $q_b$.

At smaller heat one may dilute **any** feasible design by reflection to achieve any fixed fraction of its heat and power at unchanged voltage and states. For unitary scattering, select a measurable energy subset carrying that fraction of all particle and energy integrals at once, reflecting off it. The vector measure is finite and atomless by integrability, so its range contains the segment from zero to the total vector by Lyapunov convexity. This is the same purification principle as in the [current projection](../2026-12-19-current-projection/README.md). It preserves exact balances. Therefore $R(q)/q$ is nonincreasing.

Put $q_c=\inf\mathcal U$. By [the small-heat law](frontier.md), $0<q_c<q_b$. A strict improvement at $q_c$ would give one at slightly smaller heat by dilution and continuity of $p_\infty$. Thus $R(q)=p_\infty(q)$ for $0<q\le q_c$. Choose $q_j\in\mathcal U$ decreasing to $q_c$ and feasible designs strictly above the competing curve there. Their powers tend to $p_\infty(q_c)$ by the monotonicity of $R(q)/q$. Their voltages are bounded above by Section 2 and bounded away from zero because $I^2/2\le c T_H^2-q$ by the return-moment bound. Pass to a subsequence with finite positive limiting voltage. Dilution to exactly $q_c$ preserves the voltages and gives a maximizing sequence. Another maximizing sequence has $V\to\infty$ by the no-link construction.

Thus the first loss of optimality of the infinite-voltage branch occurs at a heat where finite positive limiting voltages can already match its performance. Inferring a unique transition point or the value of $R(q)$ throughout the region above this onset requires additional work.
