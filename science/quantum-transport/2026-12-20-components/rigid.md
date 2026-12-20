# Optimal power with local stability and a matching storage decay rate

## 1. Result

Use the bounded states, instantaneous inventory law and one-mode leads of [the compact resource theorem](box.md). The upper constructions there can attain both optimal orders with a **locally exponentially attracting** equilibrium. More precisely let $k$ denote the scale of the probe count in that construction. With the prescribed budgets one has

| Budget | $k$ | Loss $\Delta$ |
|---|---:|---:|
| One mode per probe, $E$ links | $\asymp\min(N,\sqrt E)$ | $O(1/k)$ |
| Total mode budget $M\ge N$ | $\asymp N$ | $O(\max\{N^{-2},(NM)^{-1/2}\})$ |

**Proposed theorem.** Each attaining device uses $\asymp k$ probes. Let $\mathcal B$ be the sum of the [inventory storage divergences](stable.md) from the constructed equilibrium. On a sublevel $\mathcal B\le b$ with $b>0$ independent of the budgets, every solution stays on that sublevel and
$$
                    \mathcal B(t)\le e^{-ct/k}\mathcal B(0)
$$
with a uniform $c>0$. This holds simultaneously for arbitrary time-independent probe densities of states in any fixed range $[m_0,m_1]$, $0<m_0<m_1<\infty$. The optimality comparison of power under motion in the compact resource theorem uses unit density.

The rate order is sharp for a uniform **instantaneous** storage inequality on this class with $\asymp k$ probes in the fixed compact state box. A common small constant shift of all probe logits makes every internal contribution vanish. Its external quadratic dissipation is bounded independently of count since the two leads each have one mode and all $g$ have a common integrable exponential majorant. The storage quadratic form on that shift grows like $k$, as in [the pair rate comparison](stable.md), Section 5. This does not rule out a faster asymptotic spectral rate or prove any global basin statement.

## 2. Retaining the contacts in the one-mode version

Use the construction of [Sections 5 and 6 of the compact proof](box.md), with contact and auxiliary groups, signatures $y_i=(-A_i,-B_i)$ and reference logits $z_i^*=A_i+B_i x$. Every contact meets every auxiliary. For the crossings $X_{ij}$ between them the windows have $|x-X_{ij}|\le C\rho$, where $k^{-2}\le \rho\le k^{-1}$. The total integrated transmission $W_{ij}$ between each such pair satisfies
$$
                  W_{ij}\asymp 1/(\rho k^2).
$$
Indeed its centered energy moment relative to the crossing is comparable to $\rho/k^2$. The integrand per unit transmission there is positive and comparable to $\rho^2$ on both windows by the slope gap, compact logit range and displacement comparable to $\rho$.

For the one-mode version $\rho=1/k$. In the splitting into a bounded number of copies improve the averaging by using **independent** cyclic permutations at every vertex. In detail, first pad every probe to the same constant channel count $D$. Consider every combination of the $D$ channel shifts at every probe. The two leads keep their fixed labels. Split energy into as many parts as combinations, with equal integrals of every original channel pair transmission and its particle and energy currents at the reference, also including lead contacts. This simultaneous partition exists by the same atomless vector-measure argument as in that proof. Apply one combination on each part. Each copy gets $1/D$ of its original external transmission and total external moments. Each contact-copy and auxiliary-copy pair gets $1/D^2$ of the corresponding internal transmission and moments. Thus the balances, crossing supports and the displayed order persist. There are still $O(k^2)$ internal links. No bound on the size of this partition is required.

## 3. A uniform inequality for affine perturbations

Write $p_i(x)=a_i+b_i x$ for the departure of each logit from its reference. Use $|p_i|$ for the Euclidean norm of the two coefficients. We show
$$
 \frac1k\sum_i |p_i|^2
 \le C\left(\frac1k\sum_{i\in H_*}|p_i(t_i)|^2
          +\frac1{k^2}\sum_{ij}|p_i(X_{ij})-p_j(X_{ij})|^2\right) .       \tag{1}
$$
The second sum runs over all contact-to-auxiliary pairs. In the first, $H_*$ is a set of central hot contact probes with mesh centers $t_i$ in three small fixed disjoint intervals inside one strict contact ray, away from all controls and added mesh cuts. Choose these inside the fixed central region where the slopes are $.57$. On each interval retain only whole ordinary mesh cells, so lengths are comparable to $1/k$. Include every copy if splitting was used. Each set contains order $k$ probes. Since $Z_H$ is nonaffine there, choose the intervals so for any triple, one center per interval, the determinant with rows
$$
                             (1,t_i,Z_H(t_i))
$$
is bounded away from zero. The intercepts $A_i$ of the triple also have fixed separation by strict monotonicity.

Take one such triple and any three auxiliaries, one per group. If all nine crossing differences in this six-probe subgraph vanish, the differences of coefficient vectors are parallel to the corresponding signature differences. Indeed an affine difference vanishing at $X_{ij}$ is proportional to $x-X_{ij}$. By the [three-by-three rank calculation](../2026-12-19-thermal/thermal.md), Section 4, the only possibilities are
$$
                         p_i(x)=a+b x+d z_i^*(x)
$$
with the same three constants on the six probes. That calculation uses distinct intercepts at the common contact slope, a noncollinear auxiliary triple and the slope separation, all uniform here. Imposing also the three conditions $p_i(t_i)=0$ gives $a=b=d=0$ by the determinant condition. The twelve evaluations thus control the full coefficient norm on this subgraph with a uniform constant by compactness.

Average this squared inequality over independent uniform choices within each of the six sets. Every auxiliary and every member of $H_*$ appears with probability comparable to $1/k$ and each of their crossing pairs with probability comparable to $1/k^2$. This proves (1) for the sum restricted to those probes. For any other contact $i$, the three crossings against any auxiliary triple include two separated by a fixed positive amount. Otherwise compactness gives a limiting triple intersecting at one point on the contact line, impossible by noncollinearity of the auxiliary signatures. The two evaluations there control $|p_i|$ uniformly. Bound each evaluation by its crossing difference plus the auxiliary evaluation, then average the squared estimate over auxiliary triples and sum over remaining contacts. The auxiliary terms are controlled by the first inequality since there are only $O(k)$ contacts and the crossings are bounded. This proves (1).

## 4. Dissipation

Put $h_i(x)=F(z_i^*)-F(z_i^*+p_i)$ and use the total dissipation
$$
 D=\sum_{li}\int T_{li}\,p_i h_i\,dx
     +\sum_{ij}\int T_{ij}(p_i-p_j)(h_i-h_j)\,dx .
$$
As in the pair proof the balance at reference and the inventory derivative identity give $\dot{\mathcal B}=-D$. External terms are nonnegative. Suppose first that every $|p_i|\le1$. On the selected hot intervals all logits remain bounded. Each selected contact has transmission of integral comparable to $1/k$, supported within distance $C/k$ of $t_i$. Thus the external sum is at least
$$
          \frac{c}{k}\sum_{i\in H_*}|p_i(t_i)|^2
                      -\frac{C}{k^3}\sum_{i\in H_*}|p_i|^2 .   \tag{2}
$$
Indeed $p_i h_i\ge c p_i(x)^2$ there, and $|p_i(x)-p_i(t_i)|\le (C/k)|p_i|$.

On every internal window the logits also stay uniformly bounded. At a fixed $x$ the function $h(z,p)=F(z)-F(z+p)$ has $\partial_p h$ bounded below by a positive constant and $|\partial_z h|\le C|p|$ on this compact range. Since $|z_i^*-z_j^*|\le C\rho$, inserting $h(z_i^*,p_j)$ between $h_i,h_j$ and applying Young's inequality gives
$$
 (p_i-p_j)(h_i-h_j)
 \ge c|p_i(X_{ij})-p_j(X_{ij})|^2-C\rho^2(|p_i|^2+|p_j|^2).
$$
Here we moved the evaluations to the crossing at cost $O(\rho)$ times the coefficient norms before squaring. Integrating with the weights from Section 2 and using $O(k)$ partners at each probe bounds the internal sum below by
$$
        \frac{c}{\rho k^2}\sum_{ij}|p_i(X_{ij})-p_j(X_{ij})|^2
                          -\frac{C\rho}{k}\sum_i|p_i|^2 .      \tag{3}
$$
Combine (1)–(3) using $\rho\le1/k$. For all sufficiently large $k$ this proves
$$
                          D\ge\frac{c'}{k}\sum_i |p_i|^2 .
$$

The reference states lie in a fixed compact positive-temperature set. The storage comparison in Section 5 of the pair proof therefore bounds $\mathcal B$ above and below by constant multiples of the summed squared physical state differences, independently of the budgets. On a sufficiently small sublevel this sum is uniformly comparable with the summed squared coefficient norms by the smooth invertible logit coordinates there, and every coefficient norm is below one. The sublevel stays away from zero temperature and is compact at each fixed size. The strict inequality for $D$ proves forward invariance, global existence there and the claimed decay.

This is an AI-assisted mathematical derivation for independent review.
