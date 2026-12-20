# The four-edge coefficient is impossible for two moving probes

Use the units, fixed lead temperatures and near-Carnot normalization of [the two-probe theorem](../2026-12-19-two-probes/README.md). Allow any fixed measurable reciprocal spectrum with one mode at each of the two leads and two probes. The probes follow the instantaneous flat inventory law at arbitrary constant positive densities. Replace the steady currents by averages under any compactly supported invariant probability on positive-temperature states. Devices, laws of the states, storage densities and supports may vary with the efficiency target.

**Proposed theorem.** In this class
$$
      3\le\liminf_{\delta\downarrow0}\frac{P_{\max}(\delta)}{K_*\delta^2}
      \le\limsup_{\delta\downarrow0}\frac{P_{\max}(\delta)}{K_*\delta^2}<4 .
$$
Here the lower bound is the steady construction. The proof below gives no explicit gap. The fixed spectrum assumption matters.

## 1. What saturation would force

Use $\mu_H=0,\mu_C=V>0$ by translation and reflection. Set
$$
 \begin{gathered}v=V/(T_H-T_C),\quad U=T_Hv,\quad y=E-U,\quad
 c=\beta_C-\beta_H,\\
 L=\frac{3\delta U}{2(1-\delta)},\quad \lambda=cL/v,
 \quad x_i=\beta_i(E-\mu_i),\quad s_i=(\beta_i-\beta_H)/c .\end{gathered}
$$
Use $F(x)=1/(1+e^x)$, $g=-F'$, and $\chi_i=[s_i]_0^1$. On an oriented pair put $d=x_j-x_i$, $j_{ij}=t_{ij}(F(x_i)-F(x_j))$ with symmetric $0\le t_{ij}\le1$, and $D_{ij}=\int d j_{ij}\,dE$. Expectations refer to the invariant state. For $I$ the mean hot particle output,
$$
       D=\mathbb E\sum D_{ij}=c(Q-UI)\le(2/3)cLI.
$$
By the entropy primitive in [the moving cut proof](../2026-12-20-moving-cut/cut.md), the averaged sum of
$$
       [\lambda(\chi_j x_j-\chi_i x_i)-d] j_{ij}
$$
is at least $\lambda vI/3$. Each probe term integrates to zero in expectation since its scalar multiplier of $x_i$ depends only on temperature.

Orient by increasing slope. Write $b=s_j-s_i$, $k=\chi_j-\chi_i$. For $k=0$ there is no positive gain. For $k>0$ the lower inverse temperature is at most $\beta_C$, $0<k\le\min(1,b)$, and $x_i=X+\beta_i d/(cb)$ with $X$ the crossing logit. The bracket is exactly $\lambda k X-(1-O(\lambda))d$ with uniform coefficient. Thus the positive part integrates to at most
$$
       (1+O(\lambda))\lambda^3 M k^3/(6cb),
              \qquad M=\max_{z>0}z^3g(z).
$$
Indeed on the positive interval both logits are $X(1+O(\lambda))$, and one integrates the triangular quadratic as in [the outer proof](../2026-12-19-two-probes/outer.md). Moreover on $|d|>3\lambda k |X|$ the entropy density is bounded by twice the negative part for small $\lambda$. On the complementary interval the same estimate bounds the integrated entropy by $O(\lambda^3 k^3/b)$. When $k=0$ the negative part alone bounds it up to a uniform factor.

Since $\sum k^3/b\le\sum k^2\le4$, we have the upper coefficient four. The latter sum is separately strictly convex in the two probe prices and reaches four only at opposite endpoints. Suppose equality is approached on a sequence. All losses in these estimates are then $o(\delta^3)$ in expectation. In particular the direct edge forces $v\to v_*$, the unique positive maximizer of $z^3 g(z)$, since its crossing logit is $v$. Here $3<v_*<3.3$ by $v_*\tanh(v_*/2)=3$. The probe slopes converge in probability to opposite endpoints in either order, since a separating edge with $k\to1$ must also have $b\to1$.

By discarding a set of probability $o(1)$ we may take all these conclusions uniformly on typical states. All negative parts there are $o(\delta^3)$. At typical states call a pair separating if it joins opposite endpoint classes. Each separating pair has $|X|\to v_*$ and saturates its gain bound. The same-class pairs have $D_{ij}=o(\delta^3)$. On any exceptional set of probability $o(1)$ the expected total entropy restricted to it is $o(\delta^3)$ by the uniform positive-range estimate and the global bound on negative parts.

For a separating pair at a typical state write $E_*$ for its crossing. On the scaled coordinate $(E-E_*)/L$, transmission converges in local integral norm to the indicator of the interval joining $0$ and $\operatorname{sign}X$. This follows on compact subintervals off the endpoints by strict positivity of the limiting quadratic inside and strict negativity outside, using saturation and negligible negative gain. Also
$$
 \int_{|E-E_*|>4L}d j_{ij}=o(\delta^3),\qquad
 \int j_{ij}=\operatorname{sign}(X)I_0+o(\delta^2),
 \qquad I_0=c L^2 g(v_*)/2 ,
$$
with orientation from the hot class to the cold class. Indeed on the tails $|d|\gtrsim\delta$, so absolute current there is $o(\delta^2)$. In particular $\int x_i j_{ij}$ and $\int x_j j_{ij}$ are both $v_*I_0+o(\delta^2)$ in this orientation. The tails of these expressions obey the same conclusion by $|x_i|+|x_j|\le C(1+|d|)$ on these pairs.

## 2. Fixing the labels

If a probe-to-lead pair is separating at even one typical state, its spectrum satisfies
$$
          \int t_{ij}(1+|x_l|^2)g(x_l)\,dE=O(\delta)
$$
where $l$ is the lead. The crossing is bounded since its common logit is bounded. In a compact neighborhood discard $|d|\le\delta$, of length $O(\delta)$, and use the entropy lower bound by a constant times $t_{ij}g(x_l)\min(1,d^2)$ elsewhere. The same lower bound holds on the tails, where the extra polynomial factor is harmless by splitting at $|E|=C\log(1/\delta)$ with sufficiently large $C$ and using exponential decay farther out.

On such a pair any part of state space contributing $o(\delta^3)$ entropy contributes $o(\delta^2)$ absolute current, also weighted by either logit. For $|d|\le1$ use Cauchy–Schwarz and $|F(x_i)-F(x_j)|\le C g(x_l)|d|$. For $|d|>1$ the entropy controls the current, with at most a logarithmic loss on $|x_l|\le C\log(1/\delta)$. Beyond this range use entropy directly if $|d|\ge |x_l|/2$, and exponential decay otherwise.

Suppose both label assignments occur on typical states along a subsequence. All four exterior probe contacts then have this width bound. Use the probe prices $(1-\chi_i)x_i$, with zero lead prices. At typical states the probe in the hot class contributes positive $v_* I_0+o(\delta^2)$ on its separating exterior edge. The cold probe contributes $o(\delta^2)$ there. Both same-class contacts and all exceptional exterior contributions are negligible by the width argument. The internal pair contributes $v_* I_0+o(\delta^2)$ in expectation. To see negligibility on exceptional states there, the priced difference times $j_{AB}$ equals the earlier gain divided by $\lambda$ plus $(1/\lambda-1)d j_{AB}$ in the same orientation. Its absolute integral on those states is $o(\delta^2)$ by Section 1. This contradicts the zero expected sum of the probe prices.

We may thus name the typical hot probe $A$ and the cold one $B$. In fact both contacts $HA,BC$ must fail the width bound above, in the sense that the corresponding integrals divided by $\delta$ diverge. Otherwise use the same hot-class test for $HA$ or the cold-class test $-\chi_i x_i$ for $BC$. For the other same-class contact, even without its width bound, the probe price has a small multiplier which vanishes on the lead. Its contribution equals the earlier gain divided by $\lambda$ plus a bounded-by-$O(1/\lambda)$ multiple of the entropy on that pair, hence is $o(\delta^2)$.

Write $x_A-x_H=c(a y+u)$ and $x_C-x_B=c(q y+w)$. Then $a,q\to0$ and $u,w\to0$ uniformly on typical states. Indeed if an absolute offset stays bounded below at even one such state, repeat the width argument for its same-class contact. For $|d|>1$ retain the logarithmic cutoff above. For $\delta(1+|E|)<|d|\le1$ the entropy directly controls the weighted integral at cost $O(\delta^{-2})$. On the remaining part of each shell $n\le |E|<n+1$, a nonzero limiting offset bound requires $|a|+\delta\gtrsim1/(n+1)$ on the first contact. Thus either $|a|\gtrsim1/(n+1)$, giving length $O(\delta(n+1)^2)$ by the affine slope, or $n+1\gtrsim1/\delta$. The polynomial-weighted exponential of the lead is summable against these length bounds, giving $O(\delta)$ in all. The second contact uses $q$ in place of $a$. Thus all separating crossings are near $U$ and have positive limiting logit.

The fixed transmission now pins each separating root to $o(\delta)$ across all typical states. If two scaled root positions differ by a nonzero finite limit, the limiting indicators in Section 1 disagree. If their scaled distance diverges, the full transmission on an interior interval for the first root contradicts the small tail entropy for the second, since both roots lie in a fixed compact energy interval. Let $r_1,r_2$ be the relative positions $E_*-U$ of $AC,HB$ at one typical state and put
$$
                           R=\max(\delta,|r_1|,|r_2|).
$$
Then on typical states $u=r_1+o(R)$ and $w=r_2+o(R)$. The internal crossing is also $O(R)$ from $U$. Since $HC$ shares a lead mode with each of $AC,HB$, the three saturated intervals require $|r_1|,|r_2|\ge(1-o(1))L$. In particular $R\to0$ and at least one of $r_1,r_2$ has magnitude comparable to $R$.

## 3. Controlling the exceptional states

For each probe define $\xi_i=\min(1,|x_i(U)-v|)$. Then
$$
                          \mathbb E\xi_i^2=O(R^2).
$$
In fact on a fixed interior subinterval of the saturated band of $AC$ or $HB$, of length comparable to $\delta$, transmission exceeds $1/2$ except on length $o(\delta)$. There the lead logit stays bounded. The entropy density bounds a positive constant times $t_{ij}\min(1,|d|)^2$. Choose two points from separated thirds of this subinterval, at each of which the expected truncated square is $O(\delta^2)$, by the total entropy bound. The slope difference is deterministic in energy for each state. Affine extrapolation to $U$ costs a factor $O(R/\delta)$ in magnitude, and truncation preserves the estimate. More explicitly, unless either endpoint modulus exceeds one, apply the ordinary two-point inequality. Otherwise the truncated value at $U$ is at most one.

For any separating pair with transmission $t_{ij}$, on each fixed compact energy interval,
$$
             \int t_{ij}=O(\delta),\qquad
             \int y^2 t_{ij}=O(\delta R^2).
$$
Use any typical state and the bound on the squared distance from its root by entropy after multiplying by the transmission. Outside a sufficiently large fixed $|y|\le K$, for $z_0=1.02\beta_H$,
$$
               \int_{|y|>K} t_{ij}e^{-z_0|y|}\,dE=O(\delta^3).
$$
Indeed one logit has slope tending to $\beta_H$, the other to $\beta_C$, with bounded offsets at $U$. The entropy density thus dominates a constant times this weighted transmission. Consequently, with $z_1=.40\beta_H$,
$$
           \int_{|y|>K}(1+|y|)^2t_{ij} e^{-z_1|y|}\,dE=o(\delta).
$$
Apply Hölder with a power strictly between $1/3$ and $z_1/z_0$, retaining exponential decay on the second factor.

## 4. Two localized gradient tests

For a probe relative to a fixed lead $l$ put
$$
       B_l=(\mu-\mu_l)^2+\kappa(T-T_l)^2,\qquad \kappa=\pi^2/3 .
$$
The price $\psi(B_l)(x-x_l)$ integrates to zero in expectation against that probe's current for every smooth compactly supported $\psi$. Indeed in flat inventory coordinates $(\mu,(\mu^2+\kappa T^2)/2)$ up to a density factor, the two partial derivatives of $B_l$ paired with $(1,E)$ give $-2T_l(x-x_l)$. Apply invariance to a primitive of $\psi$ composed with $B_l$.

First test the cold probe by $p_B=\psi(B_C)(x_B-x_C)$, with $p_A=0$ and both lead prices zero. Here $\psi$ is one near zero and vanishes outside a small neighborhood such that every selected state has inverse temperature strictly above $\beta_H$ by a fixed margin. Next test the hot probe by
$$
         p_A=\psi(B_H)(x_A-x_H),\qquad
         p_B=\phi(B_C)(x_B-x_C),
$$
again with zero lead prices. Choose $\psi$ smooth, one near zero and supported in a sufficiently small fixed neighborhood. The second price compensates on unusual states where both probes are hot.

To construct $\phi$, restrict to the curve $x(U)=v$, or $\mu=U-vT$. On it $B_l=(v^2+\kappa)(T-T_l)^2$. Choose $\phi$ on a small interval about $(v^2+\kappa)(T_H-T_C)^2$ by
$$
 \phi\big((v^2+\kappa)(T-T_C)^2\big)=
   \psi\big((v^2+\kappa)(T-T_H)^2\big)
     \frac{1/T-\beta_H}{1/T-\beta_C}
$$
using the branch $T>T_C$ near $T_H$. Extend by zero. By taking $\psi$ sufficiently narrow the resulting functions are smooth with uniformly bounded derivatives. For all $T$ on the anchored curve hotter than a fixed intermediate temperature $T_m\in(T_C,T_H)$, the coefficients of $y$ in the two prices coincide at the same $T$. Both coefficients vanish at $T_H$. The reflected branch $T<T_C$ will be handled separately.

In both tests every selected probe has bounded $\mu$ and $\beta\ge .45\beta_H$, uniformly for large indices. The only wide support is the compensating shell. There
$$
       T\le T_C+(T_H-T_C)\sqrt{1+v^2/\kappa}+o_\psi(1)
$$
where the last error can be made arbitrarily small by narrowing the cutoff. Use $v_*<3.3$ and $\sqrt{1+3.3^2/\kappa}<2.1$. The shell may include arbitrarily low temperatures.

### Compact energies and typical values

Each same-class contact contributes $o(\delta^3)$, since its price difference is a bounded multiple of its actual logit gap. On a fixed compact energy interval, every separating pair contributes $o(R\delta^2)$ on exceptional states. Here are details allowing unbounded slopes. Treat each selected price separately. Where $|x_i|>2$ and $|d|\ge |x_i|/2$ for the selected probe, pay a constant times entropy. Else
$$
       |p_i|^2\frac{|F(x_j)-F(x_i)|}{|d|}
           \le C\big(\xi_i^2+\min(1,\beta_i |y|)^2+y^2\big).
$$
Use the continuous quotient at zero. For $|x_i|>2$ under this second alternative the quotient decays exponentially in $|x_i|$, so it absorbs growth of the price. When the two truncated errors are small the ordinary affine bound on $x_i-x_l$ applies. By the two points used in Section 3 one has $\mathbb E\min(1,\delta\beta_i)^2=O(\delta^2)$, hence the expectation of the middle term is $O(\delta^2+y^2)$. Integrating against the fixed transmission gives $O(\delta R^2)$ for this squared factor. Cauchy–Schwarz against the $o(\delta^3)$ exceptional entropy proves the assertion.

On typical states the opposite conclusion holds on compact energies. In the first test $p_B=x_B-x_C$ there, and in the second $p_A=x_A-x_H$ while $p_B=0$. On the width-$8L$ neighborhoods of the separating roots these respective prices equal $-c r_2+o(R)$ and $c r_1+o(R)$. On the rest of the compact interval the separating entropy is $o(\delta^3)$, so the preceding Cauchy–Schwarz argument applies again. Thus the typical separating sum on the compact interval equals $2c r_2 I_0+o(R\delta^2)$ in the first test and $2c r_1 I_0+o(R\delta^2)$ in the second.

### Remote energies

It remains to show $o(R\delta^2)$ for each separating pair on $|y|>K$, enlarging the fixed $K$ as needed. Its total entropy there is $o(\delta^3)$. Put $\Lambda=p_i-p_j$ and $\theta=|F(x_i)-F(x_j)|/|d|$. Where $|d|\ge\epsilon |y|$ for a small fixed $\epsilon>0$, a selected price of magnitude $O(|d|)$ is paid directly by entropy. If a selected $|x_i|$ is larger than a sufficiently large constant times $|d|$, the quotient decays at least as $e^{-|x_i|/2}$. By choosing the constant sufficiently large, $p_i^2\theta\le C e^{-(1.1\beta_H)|y|}$ in that case. Its weighted integral is $O(\delta^3)$ by Section 3 and Cauchy–Schwarz suffices.

Now take $|d|<\epsilon |y|$ and at least one selected price. Choose $\epsilon$ small relative to both $\beta_H$ and $1/T_m-\beta_H$. If either logit has modulus above $(\beta_H+\gamma)|y|$ for a fixed small $\gamma>0$ with $\epsilon<\gamma/4$, then
$$
             \Lambda^2\theta\le C(1+|y|)^2
                          e^{-(\beta_H+\gamma/2)|y|}.
$$

As $\gamma$ may be small, here one uses the weighted transmission estimate of Section 3 with $z_0$ replaced by $\beta_H+\gamma/4$. Its proof works for every fixed $z_0>\beta_H$. This case again costs $o(\delta^3)$ by Cauchy–Schwarz.

In the remaining region, selected states have inverse temperature between $.45\beta_H$ and $\beta_H+2\gamma$ by boundedness of their potentials and the large size of $K$. The quotient satisfies $\theta\le C e^{-.40\beta_H |y|}$, by choosing $\epsilon$ sufficiently small. Take $\gamma$ sufficiently small that $\beta_H+3\gamma<1/T_m$. Thus the first test has no selected price here, and the second admits the bound
$$
     |\Lambda|\le C|d|+C(1+|y|)(\xi_i+\xi_j),              \tag{1}
$$
where a lead has zero anchor error. Indeed if either truncated error equals one this follows from the region's size bound on the logits. Otherwise both slopes lie in a fixed positive compact interval below $1/T_m$, by the two bounded anchor errors, the selected slope bound and the small logit difference relative to $|y|$. In particular the cold lead cannot occur. The hot lead has zero price. Move each probe at fixed slope to the anchor curve at cost at most $C(1+|y|)\xi_i$ in its price, using the smooth cutoffs. Now the slopes of the affine prices are a common Lipschitz function of inverse temperature vanishing at $\beta_H$, and the prices vanish at $U$. Since
$$
      |\beta_i-\beta_j|\,|y|\le |d|+\xi_i+\xi_j,
$$
this proves (1).

The first term of (1) costs $o(\delta^3)$. For the second term its square times $\theta$, integrated against the fixed transmission and averaged, is $o(\delta R^2)$ by Section 3. Cauchy–Schwarz with the entropy proves the required $o(R\delta^2)$ estimate.

## 5. Contradiction

Summing all terms in each gradient identity yields $r_1=o(R)$ and $r_2=o(R)$, since $I_0$ is comparable to $\delta^2$. This contradicts the disjoint saturated bands at the leads. Thus no sequence approaches coefficient four. The strict upper bound follows by taking a sequence approaching the limsup.

This argument uses reciprocal spectra fixed over the invariant law. A state-dependent reciprocal projection of a directional circuit need not have this property. The exact optimum between three and four is open in this argument.
