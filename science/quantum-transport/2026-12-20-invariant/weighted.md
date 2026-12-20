# Moving probes with unbounded transmission tails

The [compact theorem](compact.md) admits noncompact energy support, including all filters with monotone outer tails. The lead and probe states still lie in common compact ranges as in that theorem. No restriction on the ratio of inventory densities is imposed.

Use the same normalized coordinates $\mu_H=0,\ \mu_C\ge0$ at each shortfall $\delta$ and let $\beta_*>0$ bound all inverse temperatures from below. Use $T_{ij}(E)$ for each off-diagonal scattering probability, with $j$ the incident terminal. Fix $R,C>0$ and $0<b<\beta_*$. Assume for each such entry
$$
 \int_{|E|>R}e^{-b|E|}T_{ij}(E)\,dE
       \le C\left(\delta^3+\min_{\alpha^2+\gamma^2=1}
           \int_{-R}^{R}(\alpha+\gamma E)^2 T_{ij}(E)\,dE\right).
                                                                    \tag{1}
$$
The constants must work along the sequence, including for scattering rules that change with $\delta$.

**Theorem.** In the two-probe, one-mode model of the compact theorem with (1) in place of the common support hypothesis, the same sharp coefficient holds,
$$
 \limsup_{\delta\downarrow0}\frac{P}{K_*\delta^2}\le3
$$
at efficiency at least $(1-\delta)(T_H-T_C)/T_H$. This assertion includes time-independent directional scattering and compact invariant probability measures. It leaves open general moving energy tails outside (1).

### Examples

* If every off-diagonal entry is nonincreasing outwards beyond $|E|=R-1$, with $R>1$, condition (1) holds. On each outer unit interval of $[-R,R]$ the entry is at least its supremum on the corresponding infinite tail, up to null sets. The integral of the square of a normalized affine function on either unit interval has a uniform positive minimum.
* The same conclusion holds for transmission probabilities $|N(E)/D(E)|^2$ with uniformly bounded numerator degrees and all poles having real parts in a common bounded interval. Take $R-1$ above the absolute real parts, using reduced fractions. On either outer ray $|D|$ is nondecreasing outwards, by its linear factors. The numerator satisfies
$$
 |N(E)|^2\le C_d(1+|E|)^{2d}
         \int_J(\alpha+\gamma t)^2 |N(t)|^2\,dt
$$
for $\deg N\le d$, $\alpha^2+\gamma^2=1$, with $J$ the corresponding outer unit interval. Indeed on the unit sphere of coefficient vectors the right integral has a positive minimum by compactness and the polynomial identity principle. Apply the denominator comparison between the ray and $J$ and integrate. No uniform lower bound on the distances of the poles from the real line is needed.
* Any off-diagonal tails whose exponentially weighted masses are $O(\delta^3)$ outside a fixed interval meet (1) without a shape constraint.

Compactly supported constructions remain permitted, so sharpness follows from the compact result.

## 1. Weighted estimates

Write $x_i(E)=\beta_i(E-\mu_i)$, $F(x)=1/(1+e^x)$ and $g=-F'$. Use bars for invariant means. As in the compact theorem, the [moving cut](../2026-12-20-moving-cut/cut.md) gives mean entropy $\Sigma=O(\delta^3)$ and power $O(\delta^2)$. For every fixed bounded interval the mean integrals of $T_{ij}(x_i-x_j)^2$ are $O(\delta^3)$ by directional entropy and compact states.

Define $A_{ij}$ as the mean squared Euclidean norm of the two affine coefficients of $x_i-x_j$. Multiply (1) by $A_{ij}$. The compact integral on the right with the minimum multiplied by $A_{ij}$ is bounded by the integral of $T_{ij}\overline{(x_i-x_j)^2}$ there. The coefficients are uniformly bounded. Hence
$$
             A_{ij}\int_{|E|>R}e^{-b|E|}T_{ij}\,dE=O(\delta^3).   \tag{2}
$$
For $\theta>b$ and any fixed nonnegative integer $k$ write
$W_{\theta,k}=e^{-\theta|E|}(1+|E|)^k$. Consequently
$$
 \int W_{\theta,k}T_{ij}\overline{(x_i-x_j)^2}\,dE=O(\delta^3).
                                                                    \tag{3}
$$
On $|E|>M>R$ the right hand bound improves to $C_{\theta,k} e^{-(\theta-b)M/2}\delta^3$. This follows by absorbing the extra polynomial factors into half of the exponential slack. The estimates also hold separately for the squared mean differences and the variances of differences.

## 2. When at least one probe concentrates

We verify the replacements in [the concentration proof](concentration.md). Write $v_i=x_i-\bar x_i$ and $m_{ij}=\bar x_j-\bar x_i$. One probe's logit coefficients have variance tending to zero. We first establish
$$
        \int W_{\theta,k}\sum_{ij} T_{ij}
                  \overline{|v_i-v_j|^2}\,dE=o(\delta^3)
                  \qquad(\theta>b).                              \tag{4}
$$
The invariant identity used there is
$$
  0=\int\sum_{ij} T_{ij}
        \overline{(v_i-v_j)(F(x_j)-F(\bar x_j))}\,dE .
$$
All integrals converge absolutely by exponential decay of occupation differences. On every fixed interval $[-M,M]$ the cycle argument in Section 1 of that proof gives a nonnegative lower bound up to $o_M(\delta^3)$. More precisely, after choosing any fixed smaller interval $[-N,N]$ one can retain on it a positive multiple $c_N$ of the unweighted integral in (4), with all remaining main terms nonnegative. To see this, take the common reference logit on each adjacent two-probe cycle as in that proof. The strong concavity constant on $[-N,N]$ uses only its own compact range. The errors over $[-M,M]$ are $o_M(\delta^3)$ by the concentration of one probe and (3) on the fixed interval.

The part on $|E|>M$ is bounded below by $-Ce^{-\epsilon M}\delta^3$ for some $\epsilon>0$ independent of $M$. On cycles containing a lead, bound each $|v_j|$ by the sum of fluctuation differences on a path to the lead. Use
$$
              |F(x_j)-F(\bar x_j)|\le C e^{-\beta_*|E|}|v_j|
$$
and (3) on the arcs. A cycle using only the probes has two opposite edges. When $|m_{AB}|>\kappa |E|$, with $0<\kappa<\beta_*-b$, use the crude $C(1+|E|)e^{-\beta_*|E|}$ bound on the integrand before its weight, and (3) on the squared mean difference. Otherwise replace the two mean logits by $\bar x_A$ in the fluctuation formula, keeping $v_A,v_B$ unchanged. The new two-edge expression is nonnegative by monotonicity. The absolute replacement error before its weight is bounded by
$$
    C e^{-(\beta_*-\kappa)|E|}|v_A-v_B|\, |m_{AB}|\, |v_B| .
$$
Indeed apply the second derivative bound for $F$ between the two means and along the displacement $v_B$. All intermediate logits have the sign of $E$ for sufficiently large $M$ and modulus at least $(\beta_*-\kappa)|E|-C$. Now use $|v_B|\le C(1+|E|)$ and (3). Summing over cycles uses each arc weight at most in proportion to its original transmission.

Divide the identity by $\delta^3$, take limits first along the sequence for fixed $M>N$, then send $M$ to infinity. This proves the little-oh estimate on every $[-N,N]$. The uniform tails in (3) give (4) on the full line. The same reasoning by bounded intervals and tails gives
$$
     \int W_{\theta,k}\sum_{ij}T_{ij}m_{ij}^2
             (\overline{v_i^2}+\overline{v_j^2})\,dE=o(\delta^3).
                                                                    \tag{5}
$$
On compact intervals this is (2a) of the concentration proof. For the tail use (3) and the bound $|v_i|\le C(1+|E|)$.

### Applying the static estimates

Use a fixed $\theta\in(b,\beta_*)$. In the Taylor representation
$D_{\rm Ber}(F_j\Vert F_i)=(x_i-x_j)^2 R(x_i,x_j)$ the factor and its first derivatives are bounded by $Ce^{-\beta_*|E|}$ along the segments between any actual and averaged logits. This follows from the integral remainder for the log partition function, whose second derivative is $g$. Thus (3)–(5) give the same $o(\delta^3)$ entropy error in replacing actual by mean logits. First replace the squares by $m_{ij}^2$ using (4) and Cauchy–Schwarz with (3), then replace $R$ using (5) and Cauchy–Schwarz with (3).

For $e_i=\overline{F(x_i)}-F(\bar x_i)$, Taylor gives
$|e_i|\le Ce^{-\beta_*|E|}\overline{v_i^2}$. On lead-containing cycles (4) therefore gives $o(\delta^3)$ integrated current errors, even with a linear weight in energy. On the two-probe cycle, interpolation of the pair $(\bar x_i,v_i)$ between probes gives
$$
 |e_A-e_B|\le C e^{-\beta_*|E|}
    \overline{|v_A-v_B|+|m_{AB}|(|v_A|+|v_B|)} .
$$
In fact the interpolated means and actual logits are convex combinations of the corresponding endpoint logits, so the derivative bounds retain their full decay. Equations (4)–(5) imply
$$
            \int e^{\theta|E|} T_{AB}|e_A-e_B|^2\,dE=o(\delta^3)
$$
and likewise on the reverse edge. For separated mean slopes (3) implies $\int W_{\theta,k}T_{AB}=O(\delta)$ by splitting at $|m_{AB}|=\delta$. For coincident limiting slopes the price differences in the first dual estimate are proportional to $m_{AB}$, unless the limiting offsets differ, in which case (2) and the compact estimate give weighted mass $O(\delta^3)$ in every $W_{\theta,k}$. For that last assertion split first on a fixed compact interval containing $[-R,R]$, where the logit difference stays separated from zero, and use (2) outside.

By Cauchy–Schwarz these are precisely the estimates needed for the linear prices of Section 3 of the concentration proof. When slopes are separated the relevant differences are bounded by $C(\delta(1+|E|)+|m_{AB}|)$ and otherwise the preceding alternatives apply. The static current projection, slope reductions, separated-offset identities and analytic local prices now apply unchanged. The underlying static estimates allow the whole energy axis. This proves the factor three in this case.

## 3. When both probes retain fluctuations

Take the remaining subsequences of the compact proof. Both probes have nonvanishing coefficient variance and the mean squared difference of their slopes stays positive. Thus $A_{ij}$ is bounded below by a positive constant on every distinct pair, including the lead pair. Equation (2) now gives
$$
             \int_{|E|>R}e^{-b|E|} T_{ij}\,dE=O(\delta^3).
                                                                    \tag{6}
$$
Consequently on $|E|>M>R$ every particle and energy flux is bounded in absolute integral by $C e^{-\epsilon M}\delta^3$ for fixed $\epsilon\in(0,\beta_*-b)$ small enough. This holds pointwise in the states on the common compact ranges, as well as for averaged occupations and their cycle projection, by the bounds on occupations and holes. The cycle projection uses at most the sum of the original off-diagonal weights.

Apply Sections 1–2 of the compact theorem on a fixed bounded interval containing $[-R,R]$, all the lead crossing energies $U$ and their unit neighborhoods. Use only masses inside this interval to define active pairs. The implied current bounds $O(\delta^2)$ and centered absolute moment bounds $O(\delta^3)$ still hold for the full currents by (6), and the omitted particle fluxes are $o(\delta^2)$. In particular the net through-current test gives either the desired bound directly or
$$
   \|x_i(U)-v\|_2=O(\delta),\qquad
   \int_{\rm bounded\ interval} y^2 T_{ij}\,dE=O(\delta^3),
                    \qquad y=E-U .
$$
The interval may be enlarged by any fixed amount by (6).

In forming the limiting fields of Section 3 there, take the masses $M_{ij}$ and signed first moments $R_{ij}$ using the fixed bounded interval alone. Use locally finite limits
$$
         K_{ij}=\lim \delta^{-3} y^2 T_{ij}(E)\,dE
$$
on the entire line, in the sense of convergence on compactly supported continuous tests. The integrals of $e^{-\theta|y|}$ against these measures and their approximants are uniformly bounded with uniformly vanishing tails for each $\theta\in(b,\beta_*)$, by (6). The atoms at zero and all positivity and connectivity arguments are unchanged because they concern bounded neighborhoods of zero.

Use the same $H(p)$ there with the full $K_{ij}$ off zero. On every compact range of inverse temperatures strictly above $b$ this function is smooth by the exponential bounds, since the difference quotient in that formula and every fixed number of its derivatives decay like a polynomial times an exponential with rate strictly greater than $b$. Its own-coordinate derivatives remain nonnegative. The limiting law of $p$ is supported in the common inverse-temperature range, since $\beta_i-p_i=O(\delta |u_i|)$ there in the notation of the compact proof and $u_i$ have bounded second moments. One may extend $H$ smoothly and boundedly outside a slightly larger compact range. All derivative sign arguments use only that larger rectangle.

The scaled particle and energy fields now have exactly the limits (3)–(4) of that proof. To see this, truncate with continuous cutoffs equal to one on increasingly large bounded intervals. At each fixed cutoff the compact proof applies to the integrals, and (6) makes the omitted errors uniformly small even in the energy equation after division by $\delta^3$. The same limit holds in invariant mean absolute value. The exceptional states with $p$ outside the slightly larger inverse-temperature range have probability tending to zero. Their scaled tail fluxes stay uniformly bounded and their compact contributions remain uniformly integrable by the $C(1+|u|)$ estimate there. For deterministic states used at the limiting zeros, use the same tail argument on a slightly enlarged compact state region whose inverse temperatures remain strictly above $b$.

Thus the invariance argument at the separate time scales, including the mixed particle and thermal scale, gives the same limiting zeros. The affine prices at each zero need only the full particle balance to $o(\delta^2)$ and the full energy moment about $U$ to $o(\delta^3)$. Both are now established. Section 5 of the compact proof gives the stated sharp bound.

## 4. Free direct tails

In fact (1) need only hold on arcs incident to probes. To see this, consider a subsequence with $P/\delta^2$ bounded below by a positive constant and choose a fixed large $M$ outside the entire lead crossing range and the positive direct score region for $P-(1-\delta)\eta_C Q$. This is possible since lead potentials are bounded. For $|E|>M$ remove the reciprocal part of the direct contacts, of weight $\min(T_{HC},T_{CH})$, adding this weight to both lead diagonals. This leaves the probe dynamics unchanged. The removed direct entropy is nonnegative and at most the original entropy, since the remaining matrix still has equal incoming and outgoing totals. Its density is the product of $c|E-U|$ and the absolute removed particle current density, in the notation of the compact proof. Hence the removed current is $O(\delta^3)$ in absolute integral. The remaining power stays positive and changes by $O(\delta^3)$. The remaining efficiency still satisfies the hypothesis because the removed score is nonpositive and the remaining heat is positive by entropy.

Decompose the remaining matrix into simple cycles. At $|E|>M$ any cycle using a direct arc returns between the leads via a path of probe arcs. Its weight times $(x_H-x_C)^2$ is bounded by a fixed multiple of the sum of the weighted squared differences on that path. Consequently (3), including its decaying tail bound, holds for the remaining direct arcs by (3) for the probe arcs. This suffices in Section 2. In the case of Section 3 the remaining direct probabilities in the tails are bounded by the sum of probe arc weights, so (6) holds there as well after enlarging $R$. This proves the extension.
