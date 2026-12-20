# Band count, energy range and edge precision at a fixed temperature ratio

## 1. Three design constraints

Fix $r>r_c$ sufficiently close to the [temperature threshold](../2026-12-20-optimal-bias/voltage.md). Use hot temperature units and one mode with unit Landauer prefactor. Let $W$ be the supremal normalized voltage at global positive maximum power over the two lead potentials. Consider a voltage target $W-\epsilon$ as $\epsilon\downarrow0$. Reaching this target means that at least one global power maximum of the fixed device has normalized voltage at least $W-\epsilon$. We allow finite unions of disjoint bounded full-transmission intervals. Call the difference between the largest and smallest transmitted energies the span. An edge tolerance $\eta$ means that the target still holds after **every** independent displacement of the endpoints by at most $\eta$ preserving nonempty disjoint intervals.

Use $\rho=\rho(r)\in(0,1)$ and $D_\infty=D_\infty(r)$ of the [uniform band hierarchy](alln.md), so $D_\infty$ is the limiting spacing of the ideal semi-infinite optimizing spectrum.

**Theorem.** At this fixed ratio the minimum band count, minimum span and largest achievable edge tolerance satisfy
$$
 \begin{aligned}
   N_{\min}(\epsilon)&=\frac{\log(1/\epsilon)}{\log(1/\rho)}+O_r(1),\\
   S_{\min}(\epsilon)&=\frac{D_\infty\log(1/\epsilon)}{\log(1/\rho)}
                             +O_r(1),\\
   \eta_{\max}(\epsilon)&=\Theta_r(\epsilon^{3/2}).
 \end{aligned}                                                      \tag{1}
$$
Interpret extrema as infima or suprema. The span lower bound holds even for arbitrary bounded-support measures with a qualifying maximum. The edge-tolerance upper bound allows arbitrarily many bands and arbitrary spans.

A single family realizes all three estimates simultaneously, with edges on a common grid of pitch $\Theta_r(\epsilon^{3/2})$. The power is $\Theta_r(\sqrt\epsilon)$ even after the specified perturbations. This is the largest possible order by the [complete power frontier](uniform.md). The constants in (1) concern a fixed $r$. In particular the precision exponent describes worst-case independent edge errors as $\epsilon\downarrow0$ with no thermal-ratio limit.

## 2. Lower bounds on count and span

The count lower bound follows directly from the geometric law in the uniform band hierarchy. Use the notation of that paper, including the selected coordinates $h=0,v=V_w>0$, the ideal line locations $X_i$, the dual weights $K_i l_i^\pm$ and the loss decomposition (6). Normalize any competing measure by a common scaling to maximum power $P_{\rm line}$. Then the coefficient on the left of (6) is uniformly bounded as $\epsilon\to0$, since $G_H=P_{\rm line}/V_w^2$ and the relevant derivatives divided by $g$ are bounded. In particular at every later site the power of each test differs from $P_{\rm line}$ by at most $C_r\epsilon/K_i$.

Choose $j$ of size $\log(1/\epsilon)/\log(1/\rho)+O_r(1)$ with $K_j$ at least a sufficiently large multiple of $\epsilon$, using $K_j\sim B_0^*\rho^j$. Then both powers tested near $X_j$ are bounded below by $P_{\rm line}/2$. The sum of test densities is negative outside a fixed neighborhood of that site by Section 4 of the uniform band hierarchy. Thus the spectrum meets this neighborhood. It must also meet a fixed neighborhood of zero. For instance its mass in each unit interval grows at most quadratically by the [local mass bound](infinite.md) with $m(0)=G_H$ bounded, so the selected positive power cannot come entirely from the distant tails. Exponential settling of the spacings gives $X_j=X_0+jD_\infty+O_r(1)$, proving the second lower bound.

## 3. Why a larger edge tolerance is impossible

We use one compactness observation. Given any sequence of qualifying devices as $\epsilon\to0$, orient and translate each qualifying maximum to $h=0,v=V_w>0$ and scale the transmission to power $P_{\rm line}$. Then the measures converge locally weakly to the unique [semi-infinite line optimizer](chain.md) in those coordinates with that power. Indeed the local mass estimate just used gives subsequential compactness and convergence of powers in $C^2$ on compact control sets, by exponential decay. Every limit has the selected global maximum at $W$ by passage to each fixed competitor, hence is the stated measure by uniqueness. On this limiting measure the only control attaining that voltage magnitude and maximum power is the selected one. Otherwise translating and orienting at another such control would leave the same measure by equality in the supporting inequality of the power frontier. Its support has a left endpoint and no right endpoint, so there is no nontrivial translation or reflection preserving it.

Let $P$ denote the original unscaled maximum power of a qualifying interval device. By the square-root law of the power frontier,
$$
                       P\le C_r\sqrt\epsilon .                     \tag{2}
$$
For any qualifying device with its own unscaled maximum power $P'$, the first positive rival test in its selected coordinates satisfies
$$
                   P'(\gamma_1^+)\ge(1-C_1\epsilon)P'              \tag{3}
$$
with fixed $C_1$ by the loss identity, since $K_1l_1^+>0$ is fixed.

Choose a small fixed neighborhood $I$ of $X_0$ in which the selected power density is bounded below by $c>0$ and the first positive rival test density is strictly negative. This is possible for all sufficiently close ratios, by the positive isolated optimum and the separation of $X_1$ from $X_0$. The signs persist uniformly for small changes of the respective controls. The preceding compactness observation gives occupied points in the central half of $I$ for small $\epsilon$. The actual occupied length in $I$ is $O_r(P)$ since the power-normalized measures are locally bounded. Thus most of $I$ is free.

Suppose it is permissible to add a total length
$$
                              b=K\epsilon P
$$
inside $I$ by moving edges, for a fixed sufficiently large constant $K$. This is possible whenever the device tolerates edge errors of size at least $b$. Indeed start at an occupied point in the central half and proceed to the right boundary of $I$. The gaps have total length bounded below by a fixed positive amount. Extend right edges into the gaps by at most half the available gap length and at most $b$ each, stopping at cumulative length $b$. This keeps every interval nonempty and disjoint.

At the old selected controls the perturbed power rises by at least $cb$. Thus $P'\ge P+cb$. If the perturbed device still qualifies, choose any qualifying controls on it. They must remain in a bounded range of the old coordinates. The extra power at them must be at least $cb$, so the positive part of the density on $I$ cannot vanish uniformly, excluding escape by the usual positive power bound. The perturbation divided by $P$ has mass $K\epsilon\to0$. Thus in the original coordinates all limits of the new qualifying controls must be maximizing controls of the original limiting measure, with voltage magnitude $W$. By the uniqueness observation they converge to the old selected controls. In particular the orientation is unchanged.

Consequently the first positive rival in the **new** selected coordinates still has strictly negative power density on the added set. Its power on the new device is at most the old maximum $P$. By (3),
$$
                  P\ge(1-C_1\epsilon)P'
                    \ge (1-C_1\epsilon)(P+cK\epsilon P),
$$
impossible for $cK>C_1$ and sufficiently small $\epsilon$. This argument also covers devices with ties. Only the existence of a qualifying control was assumed after the perturbation. Thus tolerable edge errors are at most $K\epsilon P$, and (2) proves the upper bound in (1).

## 4. A simultaneous construction

Use the finite candidate with $n+1$ lines and first exponential gap $Q$ from Section 3 of the uniform band hierarchy, where $Q$ is fixed by the infinite optimizer. Take
$$
                      n=\frac{\log(1/\epsilon)}{\log(1/\rho)}+O_r(1)
$$
large enough that this candidate's selected positive peak has normalized voltage at least $W-\epsilon/4$. This is possible by (8) there and the geometric law for $K_n$. Its span is $nD_\infty+O_r(1)$ by (7) there and the convergence of the limiting array's spacings. All local control maxima under consideration have uniformly negative definite Hessians in fixed small neighborhoods, by the same isolated-line estimates. Power outside the two such neighborhoods at each site has a uniform gap below $P_{\rm line}$. Indeed the remote positive density tail is uniformly small by bounded mass per unit interval. For bounded relative controls the isolated-line strict gap away from its two neighborhoods persists uniformly by the geometric smallness of the other terms, for $r$ sufficiently close to threshold.

Write $a_i$ for the candidate's masses. Fix a small constant $s>0$ and put $\ell=s\sqrt\epsilon$. Replace the masses by intervals at their centers of widths $\ell a_i$, except that at the first center use width
$$
                         \ell(a_0+K_2\ell^2).
$$
Here $K_2$ is a large fixed constant, chosen before $s$. Allow each endpoint to move independently by up to $\ell^3$. We show these devices all qualify.

Divide power by $\ell$. For bounded voltages the change of the power and its first two control derivatives, apart from the extra primary mass, is uniformly $O(\ell^2)$ with constants independent of the band count. Indeed midpoint averaging costs $O(\ell^2)$ per bounded normalized mass, and edge shifts change normalized mass by at most $2\ell^2$ per band. For distant bands the bounds acquire the factor $C e^{-|Y_i-h|}$ using the candidate's center positions $Y_i$. The sum is bounded uniformly over the hot potential $h$ by separation. For the primary addition the change is $K_2\ell^2$ times its center density up to $o(\ell^2)$ at fixed $K_2$, also with derivatives. Only bounded voltages need be checked for maximum power by the threshold theorem.

At every remote peak the density on the primary point has absolute value uniformly smaller than half the positive value at the selected controls, by the large spacing. The change in any optimized peak power from shifting the controls under these perturbations is $O_{K_2}(\ell^4)$ by uniform curvature and stationarity. Thus choosing $K_2$ large makes the primary positive peak strictly stronger than every remote peak, since all previously had power at most $P_{\rm line}$. The primary negative neighborhood cannot win by reflection about the adjusted first interval's midpoint. This preserves the first interval's power and strictly improves all later terms. The uniform gaps and local nondegeneracy therefore give a unique maximum.

The displacement of its controls is $O_{K_2,r}(\ell^2)$, so choosing $s$ small keeps the normalized voltage above $W-\epsilon$. The actual power is $\ell(P_{\rm line}+O_{K_2,r}(\ell^2))$. Finally round all endpoints to the nearest grid point of pitch $\ell^3/2$ and allow independent edge errors of size $\ell^3/2$ after rounding. These changes stay within the proved tolerance, and the widths and gaps are large enough to preserve all bands. This proves simultaneous attainment of the estimates in (1).
