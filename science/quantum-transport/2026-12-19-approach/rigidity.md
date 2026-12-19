# What near saturation forces on the actual reservoirs

Use the [directional power law](../2026-12-19-directional-law/law.md) with fixed terminal counts $n_i$ and $p\ge3$ balanced probes. The hot and cold leads have any positive counts unless specified. Denote the maximum cut weight in that paper by $C$. Let $v=V/\Delta>0$, $V$ the bias and $\Delta=T_H-T_C$. Set
$$
 g=\beta_C-\beta_H,\qquad h=\beta_H/g,\qquad z=g(E-T_H v).
$$
Write the Fermi arguments as
$$
 x_i=v+(h+s_i)z+a_i,\qquad
 (s_H,a_H)=(0,0),\quad (s_C,a_C)=(1,0).
$$
All probe parameters may depend on the efficiency shortfall $\delta$. Use $F(x)=(1+e^x)^{-1}$, $w=-F'$ and let $v_*$ be the positive maximizer of $v^3 w(v)$. It is the unique root of $v\tanh(v/2)=3$, by logarithmic differentiation.

**Proposed rigidity theorem.** For any sequence attaining the leading power, put
$$
 \xi=\delta+\left|C-P/(K_*\delta^2)\right|\ \longrightarrow0.
$$
Then $v=v_*+O(\sqrt\xi)$. The terminals split into a maximum cut with sides $H$ and $C$, each containing the indicated lead. In each group
$$
       |s_i-s_{\rm lead}|+|a_i|=O(\xi^2).                         \tag{1}
$$
Thus the limiting temperatures and chemical potentials are fixed by the two leads. The partition can depend on the sequence index. Every cross pair carries an asymptotically full productive band in the effective current representation. At a common one-mode endpoint their centers have asymptotic separation at least $(1-o(1))\eta$, with $\eta$ defined below. In the one-mode case at all terminals this implies
$$
 C-\frac{P}{K_*\delta^2}\ \gtrsim\
  \begin{cases}
     \delta^{2/9},&p=3,\\
     \sqrt\delta,&p\ge4 .
  \end{cases}                                                    \tag{2}
$$
All constants may depend on temperatures and fixed mode counts. We prove necessity here. Companion constructions address sufficiency.

## 1. Forcing the partition

Use throughout the common effective pair representation (2) of the directional paper and integrate in $dz$. Denote its pair currents by $j_{ij}=t_{ij}(F(x_i)-F(x_j))$ and capacities by $c_{ij}=\min(n_i,n_j)$. Put $\chi_i=\max(0,\min(1,s_i))$. Orient pairs with $s_i\le s_j$, and use $b=s_j-s_i$, $k=\chi_j-\chi_i$. Write
$$
 M=v_*^3 w(v_*),\quad
 L=\tfrac23(h/\delta-h-1),\quad \lambda=L+h+1 .
$$
The proof of (5) in the directional paper bounds the total price integral
$$
 \mathcal D=\sum_{ij}\int [(1-\chi_i+\lambda)x_i-
                              (1-\chi_j+\lambda)x_j]j_{ij}\,dz
$$
from below by $g(1-\lambda\delta/h)P/\Delta$, and from above by $CM/(6L^2)$. The ratio of the lower to upper bound is $(1-(T_H/T_C)\delta)^3 P/(C K_*\delta^2)=1-O(\xi)$. Retaining each intervening inequality, for $k>0$ let $X_{ij}$ be the common logit at the crossing. Then
$$
 C-O(\xi)\ \le\
 \sum_{k>0} c_{ij}\frac{k^3}{b}\frac{|X_{ij}|^3 w(X_{ij})}{M}
  \ \le\ \sum c_{ij}k^2\ \le\ \sum c_{ij} k\ \le C .             \tag{3}
$$
Here $k$ varies by pair. In particular the links from the hot lead imply $\chi_i(1-\chi_i)=O(\xi)$ for every terminal. Assign each to the side of the nearer endpoint. This is a maximum cut for sufficiently small $\xi$ by integrality and fixed counts. On each cross pair $k=1-O(\xi)$, so $b=k+O(\xi)=1+O(\xi)$ by (3). Taking a lead at the opposite endpoint gives $s_i=s_{\rm lead}+O(\xi)$ inside each group, including slopes outside the lead range.

Every cross pair also satisfies $|X_{ij}|=v_*+O(\sqrt\xi)$, since the positive maximum is strict, nondegenerate and away from both ends of the positive half-line. In particular $X_{HC}=v$, so this proves the voltage claim. Comparisons with the opposite lead now show all $a_i$ are bounded. We may pass to subsequences fixing the partition and all crossing signs.

## 2. Quantitative saturation of each cross pair

Replace $\chi_i$ in the price integral by the group endpoint, zero or one. The integral is unchanged by the probe balances. Internal contributions now equal
$$
 -(\lambda+1-\chi_{\rm group})
      \int(x_j-x_i)j_{ij}\,dz .
$$
Here and below an internal link means any pair on the same side, lead included. On a hot-to-cold pair, write $d=x_j-x_i=b(z-z_{ij})$ and $X=X_{ij}$. Its price difference becomes precisely
$$
                   X-L_{ij}d,\qquad
                   L_{ij}=\lambda-(h+s_i)/b=L+O(1).
$$
Every positive contribution occurs on the interval from $d=0$ to $d=X/L_{ij}$. The independent maximum uses $t_{ij}=c_{ij}$ there and zero elsewhere. As before it is at most $c_{ij}|X|^3w(X)/(6b L_{ij}^2)$. Since $b=1+O(\xi)$ the sum of all these bounds is at most $(C+O(\xi))M/(6L^2)$. Hence
$$
 \sum_{\rm internal}\int |x_j-x_i|\,|j_{ij}|\,dz=O(\xi\delta^3)       \tag{4}
$$
and on each cross pair the integrated price deficit from the independent maximum is $O(\xi\delta^2)$.

Put $\eta=3v_*\delta/(2h)$ and $J_*=w(v_*)\eta^2/2$. With $\sigma_{ij}=\operatorname{sign} X_{ij}$ this gives
$$
 \int j_{ij}\,dz=\sigma_{ij} c_{ij} J_*+O(\sqrt\xi\,\delta^2),
 \qquad \int |z-z_{ij}|\,|j_{ij}|\,dz=O(\delta^3).                \tag{5}
$$
For the first assertion, outside the strip $|X-L_{ij}d|\le\sqrt\xi$ the $L^1$ error of the actual effective current from the maximizing one is at most the price deficit divided by $\sqrt\xi$. Inside the strip the density bound is $O(\delta)$ and its length is $O(\delta\sqrt\xi)$. Integrating the maximizing current by Taylor expansion gives the first formula using $b=1+O(\xi)$ and the bounds on $X,L_{ij}$. For the second use $b$ bounded below and total entropy $O(\delta^3)$, since $\Sigma=g(Q-T_Hv\int j_H\,dE)$ and the power is $O(\delta^2)$ at efficiency close to Carnot. On any closed subinterval of $0<\sigma_{ij}(z-z_{ij})/\eta<1$ in this scaled variable, $t_{ij}$ thus converges in mean to $c_{ij}$, by the lower bound of order $\delta$ on the occupation difference there. These statements concern effective pair currents.

## 3. All signs agree, and the probe parameters concentrate

We first give a small-current bound for an internal pair. Define $B=|a_j-a_i|+|s_j-s_i|$. For any $r>0$ and $B>0$,
$$
        \int_{|x_j-x_i|\le r}|j_{ij}|\,dz\le C_0 r^2/B.             \tag{6}
$$
Indeed all actual slopes are in a fixed compact positive interval and intercepts bounded. Thus $|j_{ij}|\le C |x_j-x_i|\exp(-c|z|)$. For $r\ge B/4$ this suffices directly. If the slope gap is at least $B/4$, the sublevel length is at most $8r/B$. Otherwise the intercept gap is at least $3B/4$, and with $r<B/4$ and absolute slope gap $l>0$ the length is $2r/l$ at $|z|\ge B/(2l)$. Exponential decay supplies the asserted bound. With $l=0$ in this last case the set is empty.

Whenever an internal pair carries absolute integrated current at least $c_0\delta^2$ for fixed $c_0>0$, take $r=C_1\xi\delta$ with $C_1$ large enough in (4). At least half the required amount must lie in the sublevel set. By (6),
$$
                  |a_j-a_i|+|s_j-s_i|=O(\xi^2).                   \tag{7}
$$
This includes the zero-gap case trivially.

Take subsequential intercept limits $A_i$. At each cross pair the crossing equation gives
$$
                 X_{ij}\to v_*+(h+1)A_i-h A_j\ \in\{v_*,-v_*\}.
$$
Using each lead in turn yields $A_i\in\{0,-2v_* /(h+1)\}$ on the hot side and $A_j\in\{0,2v_*/h\}$ on the cold side. Nonzero limits cannot occur on both sides, since a pair of them would give $-3v_*$. If they occur on one side, collect all such probes. Every cross pair incident on the collection has negative crossing sign. Their net integrated current has magnitude at least a constant times $\delta^2$ by (5), whereas every internal pair leaving the collection is $o(\delta^2)$ by (7) and its nonzero intercept gap. This contradicts particle balance. Therefore all $A_i=0$ and all crossing signs are positive.

Now every nonempty subset of one group's probes omitting its lead has total outward cross current of one sign and magnitude at least $J_*/2$ for all sufficiently small gaps. It must have an internal pair leaving the subset with absolute integrated current at least $J_*/(2(p+2)^2)$. These pairs connect every probe to the lead within its group. Summing (7) on paths of bounded length proves (1). The argument applies on every extracted subsequence, giving the claimed uniform estimates.

## 4. The price of separating productive bands

Suppose two cross pairs have a common endpoint $o$ with one mode. The two other endpoints lie on the same side. For the effective currents from the occupation-level construction,
$$
 \sum_{i\in S} [m j_{io}]_+\le
                  \max_{i\in S}[m(f_i-f_o)]_+,\qquad m=\pm1.
$$
Indeed the occupation intervals on the specified side of $f_o$ are nested. The capacity at $o$ is at most one at every level of their union. This is the [overlap bound](../2026-12-19-directional-law/order.md). On each productive band away from its ends the capacity is asymptotically filled in scaled local mean. If the two crossing centers were closer than $(1-c)\eta$ for any fixed $c>0$, a common interior portion of length comparable to $\eta$ would therefore need both capacities. Each active occupation difference there is bounded below by a positive constant times $\delta$. The overlap inequality forces a missing integrated current of order at least $\delta^2$, contrary to (5) and its $L^1$ estimate. Thus the center separation is at least $(1-o(1))\eta$.

In the unit-mode case every cross center is $O(\xi^2)$ by (1), and every maximum cut splits the two groups as evenly as possible. Hence $\delta=O(\xi^2)$. The finite bound (5) of [the leading proof](../2026-12-19-directional-law/law.md) also gives $P/(K_*\delta^2)\le C+O(\delta)$. Thus the deviation must be a loss and the square-root lower bound follows.

## 5. The exceptional singleton with three probes

When $p=3$ the smaller side has just one probe $A$ and its lead $R$. Let $a=a_A$ and $s=s_A-s_R$. For this paragraph orient all six cross currents from that smaller group to the larger one, and multiply all by the same sign so they have positive net currents. Write $q_{ij},m_{ij}$ for the particle and $z$ moments with this sign, $i=R,A$, $j$ in the larger group. By (5) each $q_{ij}=J_*(1+O(\sqrt\xi))$ and $m_{ij}=z_{ij}q_{ij}+O(\delta^3)$. The sum of all six $z$ moments equals $g\Sigma$ with $\Sigma$ integrated in $dE$, since $\int z j_H\,dE=\Sigma$, the internal currents cancel, and the probes balance.

Write $Z_A=\sum_j m_{Aj}/\sum_j q_{Aj}$. By (1) all centers are $O(\xi^2)$. Comparing each row with the unweighted mean of its centers gives error $O(\xi^{5/2}+\delta)$ by (5). Corresponding centers in the two rows differ by $O(|a|+\xi^4)$ since changing the small-side slope by $s=O(\xi^2)$ changes the crossing denominator by that amount. Since the overall weighted mean is $O(\delta)$, this proves
$$
                        |Z_A|\lesssim |a|+\xi^{5/2}+\delta .
$$

By particle and energy balance of $A$ its sole internal pair must carry exactly the negative of its row moments, with the same overall sign convention. Its logit difference is $a+s z$ up to sign. Equation (4) therefore gives
$$
            |a+sZ_A|\sum_j q_{Aj}\le C'\xi\delta^3 .
$$
It follows that $|a|\lesssim \xi\delta+\xi^2(|a|+\xi^{5/2}+\delta)$. But the two productive bands meeting the larger side's lead are centered at zero and at $\pm a/(1+O(\xi^2))$. The overlap bound requires $|a|\gtrsim\delta$. Absorbing the vanishing factors gives
$$
                              \delta\lesssim \xi^{9/2}.
$$
This proves the stronger three-probe lower bound in (2). A sequence that stays a fixed amount below $C$ already satisfies both necessary bounds. The result is therefore uniform over devices at sufficiently small gap.
