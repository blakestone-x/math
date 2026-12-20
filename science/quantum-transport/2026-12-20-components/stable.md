# Globally attracting engines approach the full reciprocal ceiling

## 1. Result

Use two leads at temperatures 2 and 1, potentials $0,v_m$ and one mode each, where $v_m$ is the [matched-heat voltage](../2026-12-19-support/matched_saddle.md). Put $k_B=h_{\rm Planck}=1$. Use at most $N$ floating Fermi probes, one mode each. Require a fixed reciprocal scatterer on the full energy line. Each probe may exchange with **only one lead and one other probe**. Use the instantaneous inventory dynamics of [the two-probe stability theorem](../2026-12-19-stability/steady.md) with any time-independent densities of states bounded above and bounded away from zero on the full line, uniformly in the probes.

**Proposed theorem.** For all sufficiently large $N$ a fixed device with $O(N)$ intervals of disjoint swaps and reflection has a unique balanced state over *all* positive probe temperatures and real potentials. At that state
$$
 Q=Q_*=1.520925068455\ldots,\qquad
            P_m-P=O(N^{-1/2}),\qquad
            .43162296413<P_m<.43162296414 .
$$
The temperatures are strictly between 1 and 2, and the potentials are uniformly bounded. The state attracts every positive-temperature initial state. Near equilibrium the storage divergence decays exponentially at rate at least $c/N$ for some $c>0$ independent of $N$. The rate holds in a neighborhood allowed to shrink with $N$.

Thus requiring global convergence under this storage law does not change the sharp order of the [disconnected-pair loss](../2026-12-19-disconnected/README.md), at equality or under the positive heat cap. The comparison concerns steady power. The proof gives no fast-start guarantee, and neither heat nor power is constrained during transients. No finite-order or finite-delay realization is assumed.

The internal exchange need not damp perturbations at every energy. The proof compares the potentially adverse *large* perturbations with the exact **signed** lead moments. This leaves a bounded error per unit current. At bounded perturbations the adverse term instead scales with the square of a small occupation difference. We will exploit both estimates uniformly over the pairs.

## 2. Preparing the pairs

Use $x=E-v_m$, lead logits $a_H=(x+v_m)/2$, $a_C=x$, $F(z)=(1+e^z)^{-1}$ and $g=F(1-F)$. We use the [one-mode band construction](../2026-12-19-disconnected/bands.md) and its [cone lemmas](../2026-12-19-disconnected/cone.md) with two changes to control the time scale. We detail the conditions needed from that construction.

Write $Z_l$ for the optimal return logits on the two exterior contact rays of lead $l$, and $j_l=F(a_l)-F(Z_l)$. Let $x_l^0$ be the zero of $j_l$. The [stationarity equation](../2026-12-19-disconnected/cone.md) is
$$
       Z_l-a_l+\frac{j_l}{g(Z_l)}=w_l,
$$
where $w_l$ is affine with root $x_l^0$. Its two left terms have the same sign, so each is bounded in absolute value by $C|x-x_l^0|$. Here and below $C,c>0$ may change at each occurrence and are uniform for sufficiently small construction parameter $\epsilon>0$.

### A mesh with $O(\epsilon^{-1})$ bins

Truncate to $|x|\le C_1\log(1/\epsilon)$ with $C_1$ large enough for the omitted absolute moments of orders $1,x,Z_l$ to cost $O(\epsilon)$. On each side of zero use bins with length at most $\epsilon(1+\inf_{\rm bin}|x|)^2$. For example split first at all integers, then divide each part into equal pieces using the ceiling of its length over that bound. The count is $O(\epsilon^{-1})$ by summability of inverse squares. Split also at current zeros and the control boundaries below.

Use the absolute densities
$$
 f_l^{\rm tar}=
 \big[(1-K_1\epsilon)|j_l|-10\epsilon(1+|x|)^2g(Z_l)\big]_+
$$
with actual signs of $j_l$. The three moments of the sum over both leads can be set to zero exactly by the same corrections as in the band construction. The untruncated, uniformly scaled target has all three moments zero. The subtraction, clipping and truncation cost $O(\epsilon)$ uniformly in $K_1$ with $K_1\epsilon<1/2$, by the exponential tails. Three fixed compact hot subintervals away from zeros, with independent moment columns of $|j_H|$ by nonaffinity of $Z_H$, admit corrections by multiples of $|j_H|$ of order $O(\epsilon)$. Thus taking $K_1$ large enough, the densities stay positive there and everywhere on their positive supports obey
$$
       f_l^{\rm tar}\le |j_l|-10\epsilon(1+|x|)^2g(Z_l).          \tag{1}
$$
Keep the direct swap in its optimal interval. The combined heat is strictly below $Q_*$ by $O(\epsilon)$ and power is within $O(\epsilon)$ of $P_m$, as the ideal separate-contact heat is strictly positive and all costs beyond uniform scaling are bounded independently of $K_1$.

### A uniform load per copy

Use the four-bin rule on these signed columns, reversing cold signs. The number of groups is $O(\epsilon^{-1})$. Each uses two bins per lead with a common particle and energy vector $(J_g,XJ_g)$, $J_g>0$, $2.86<X<15.2$. Thus the two affine probe lines through the corresponding weighted means intersect at $X$. Their slopes are in $(.5,.56)$ and $(.57,.90)$, and the logits at $X$ stay bounded by the cone inequalities. The [certified direct interval](../2026-12-19-pair/pair.md) has endpoints in $[2.846,2.848]$ and $[16.08,16.10]$, so $X$ has uniform clearance.

**Discard** groups with $J_g<\epsilon^2$. This costs $O(\epsilon)$ in power and heat, since the hot contribution of a group is $(v_m J_g,(v_m+X)J_g)$, both components positive. Shift the cold line up by $\epsilon$. In an assigned bin the actual logit $z_i^*$ then differs from $Z_l$ by at most $3\epsilon(1+|x|)^2$, by equality of the original means and the slope bounds. It follows from $|(\log g)'|\le1$ and (1) that the actual occupation gap has the required sign and at least the desired absolute magnitude on the positive support. Its sign extends to the convex hull of that support within the bin by affinity of the logit difference.

In each group use the internal window $[X-\epsilon/2,X+\epsilon/2]$. Denote the hot-connected probe by $A$, the cold-connected one by $B$. Throughout the window
$$
 c\epsilon\le z_B^*-z_A^*\le C\epsilon,\qquad
       c\epsilon\le \Delta:=F(z_A^*)-F(z_B^*)\le C\epsilon .       \tag{2}
$$
Each half supports mass at least $c_1\epsilon^2$ for fixed $0<c_1<1$. Divide the group equally into $\lceil J_g/(c_1\epsilon^2)\rceil$ copies.
Each has load comparable to $\epsilon^2$, and their number summed over groups is $O(\epsilon^{-2})$ since total load is bounded. Use the [sliding interval and two-piece rules](../2026-12-19-disconnected/bands.md) to match the internal and external moments exactly in each copy. They require only the positive gap and mean conditions just verified. Removing discarded shares causes no obstruction. Apply the shell rule to the full target density in each bin and omit the shells of discarded shares.

For exact heat use the direct-only mixture of weight $O(\epsilon)$ with full swap on $E<0$ in the same proof. Its heat exceeds $Q_*$ by a fixed amount. Purify the original patterns versus the direct-only choice on each interval of the exterior refinement, preserving both moments at the terminals. On the direct interval thin the direct edge and each internal edge independently on its own interval. The resulting $O(\epsilon^{-2})$ bands preserve every pair's balance and multiply its load by the same $1-O(\epsilon)$, keeping all edge supports within the original sets. This uses the [finite purification lemma](../2026-12-19-current-projection/README.md). Thus the final per-pair load $J$ satisfies
$$
                   c\epsilon^2\le J\le C\epsilon^2.
$$
We can take $\epsilon=C_2/\sqrt N$ with $C_2$ large enough. There are order $N$ probes since the total separate-contact power stays bounded below by the gap between $P_m$ and the direct maximum.

## 3. Uniform control from the external contacts

Work with one final pair. Let $I_A,I_B$ be its respective external support sets and $I$ its internal support. Use the two signed gaps
$$
 d_A=f_H-f_A^*,\qquad d_B=f_B^*-f_C,\qquad
 f_l=F(a_l),\qquad f_i^*=F(z_i^*).
$$
With $u=(1,x)^\top$ we have the exact identities
$$
           \int_{I_i} u d_i\,dx=\int_I u\Delta\,dx=J(1,X)^\top,
                    \qquad i=A,B.                              \tag{3}
$$

For $i$ meeting lead $l$, on all of $I_i$,
$$
 d_i(x)(x-x_l^0)\ge0,\qquad
 |z_i^*-a_l|+\frac{|d_i|}{g(z_i^*)}\le C|x-x_l^0| .              \tag{4}
$$
Indeed (1) and stationarity give $10\epsilon(1+|x|)^2\le C|x-x_l^0|$ on the assigned positive support. The same bound with a uniform constant holds throughout its convex hull in the bin, since this bin stays on one side of the zero and $(1+|x|)^2$ varies by at most a bounded factor there. The logit error bound above, stationarity and the logarithmic derivative of $g$ now give (4), including the change of denominator. The sign follows from the reversed cold convention. Consequently
$$
 \int_{I_i}\left(|d_i|\,|z_i^*-a_l|
                     +\frac{d_i^2}{g(z_i^*)}\right)dx
 \le C\int_{I_i} d_i(x)(x-x_l^0)\,dx
 =C J(X-x_l^0)\le C'J .                                        \tag{5}
$$

At arbitrary new states put $p_i=z_i-z_i^*$ and
$$
   p_i=\alpha_i+\beta_i(x-X),\qquad r_i=\max(|\alpha_i|,|\beta_i|),
   \qquad h_i=f_i^*-F(z_i^*+p_i).
$$
Let $B_i=\int_{I_i} g(z_i^*)p_i^2\,dx$. By (3), (5) and Cauchy–Schwarz,
$$
              J|\alpha_i|\le \int_{I_i}|d_i p_i|\,dx
                         \le \sqrt{C J B_i}.
$$
Since the direct interval separates $X$ from $I_i$ by a uniform distance $b>0$,
$$
       b|\beta_i|\int_{I_i}|d_i|\,dx\le
        \int_{I_i}|d_i p_i|\,dx+|\alpha_i|\int_{I_i}|d_i|\,dx .
$$
Using $\int_{I_i}|d_i|\ge J$ gives $B_i\ge cJr_i^2$.

Write $E_i=\int_{I_i} p_i h_i\,dx$ and $L=1+\log(1/\epsilon)$. The logarithmic derivative estimate gives $p_i h_i\ge g(z_i^*)|p_i|(1-e^{-|p_i|})\ge g(z_i^*)p_i^2/(1+|p_i|)$. The truncation therefore gives
$$
                   E_i\ge \frac{c J r_i^2}{1+L r_i}.             \tag{6}
$$
For a second bound define $q_A=-p_A$, $q_B=p_B$. Then
$$
                        E_i\ge J q_i(X)-C_0 J .                 \tag{7}
$$
In fact the difference on the left after subtracting $J q_i(X)$ is $\int_{I_i} p_i(f_l-F(z_i^*+p_i))\,dx$ by (3). A negative integrand requires the new probe logit strictly between its reference and the lead logit. Its magnitude is bounded by $|z_i^*-a_l|\,|d_i|$, proving (7) by (5).

## 4. The internal exchange at every amplitude

The adverse part to be subtracted from external dissipation at one energy in $I$ is
$$
 B=(p_B-p_A)(h_A-h_B)
   =(p_B-p_A)\big[\Delta-(F(z_A^*+p_A)-F(z_B^*+p_B))\big] .
$$
Fix $K>C_0+2$, increasing it to at least 2. Uniformly on $I$ and for all real increments, for sufficiently small $\epsilon$ we claim
$$
 B\le\Delta\big[(p_B-K)_++(-p_A-K)_+\big]
         + C_K\Delta^2\min\{1,p_A^2+p_B^2\}.                    \tag{8}
$$

For $|p_i|\le2K$, let $h(z,p)=F(z)-F(z+p)$. Its $p$ derivative is bounded below by a strictly positive constant on the compact range. Its $z$ derivative is bounded by $C|p|$. Insert $h(z_A^*,p_B)$ between the two terms of $h_A-h_B$. Using (2),
$$
 B\le -c_K(p_B-p_A)^2+C\Delta|p_B|\,|p_B-p_A|
                \le C_K\Delta^2\min\{1,p_A^2+p_B^2\},
$$
with the last constant allowed to depend on $K$.

Otherwise suppose $B>0$. The increments have the same strict sign because $h_i$ has the sign of $p_i$. If $p_A\ge p_B$, the new occupation difference must exceed $\Delta>0$. This implies $0\le p_A-p_B<z_B^*-z_A^*=O(\Delta)$, and the new occupation difference is at most $(z_B^*-z_A^*)/4$. Thus $B=O(\Delta^2)$.

Finally take $p_B>p_A$. The new occupation difference is positive but less than $\Delta$. If $p_B>2K$ then $p_A>K$. Otherwise the new difference is at least $F(z_A^*+K)-F(z_B^*+2K)$, uniformly positive, whereas $\Delta\to0$. Hence $B\le\Delta(p_B-K)$. If $p_A<-2K$ then $p_B<-K$ by the corresponding bound $F(z_A^*-2K)-F(z_B^*-K)>0$ with a uniform margin. Hence $B\le\Delta(-p_A-K)$. These alternatives cover all remaining cases and prove (8).

### Absorption by the two contacts

For a probe $i$ put $\Gamma_i=\int_I\Delta(q_i-K)_+\,dx$. If $q_i\ge K$ throughout $I$, then $\Gamma_i=J(q_i(X)-K)$ by (3). Inequality (7) gives $E_i-\Gamma_i\ge2J$.
If $q_i$ takes values above and below $K$ somewhere in $I$, then $\Gamma_i\le J\epsilon r_i$ by the window length. Also $r_i\ge1$ since $K\ge2$. By (6), $\Gamma_i\le E_i/2$ for sufficiently small $\epsilon$. The remaining cases have either $\Gamma_i=0$ or $q_i\ge K$ throughout.

Thus in every case
$$
           E_i-\Gamma_i\ge\frac{cJ}{L}\min\{1,r_i^2\}.
$$
Since $|p_i|\le2r_i$ on $I$, the integral of the last term in (8) is at most $C_K\epsilon J\sum_i\min\{1,r_i^2\}$ by (2) and (3). It is absorbed by the preceding lower bound since $\epsilon L\to0$. We have proved the pair inequality
$$
  D=E_A+E_B-\int_I B\,dx\ge
       \frac{cJ}{L}\sum_{i=A,B}\min\{1,r_i^2\}.                  \tag{9}
$$
Moreover when $r_A,r_B\le1/L$ the positive-part charges vanish, and (6) and (8) give
$$
                     D\ge cJ(r_A^2+r_B^2).                     \tag{10}
$$

## 5. Consequences for the balances and the evolution

By subtracting the exact reference currents, $D$ is minus the sum over the two probes of their current outgoing densities tested against $p_i$ and integrated in $x$. Thus (9) proves global uniqueness of the balanced state, independently of storage.

For the dynamical assertion use the storage divergence $\mathcal B$ of [Sections 4–5 of the stability proof](../2026-12-19-stability/steady.md), separately on each pair. It integrates the Bernoulli relative entropy of the current occupation relative to the reference against the fixed density of states. Its derivative is $-D$ because the derivative of the relative entropy in the current occupation is $-p_i$, and the two inventory derivatives are the negative particle and energy residuals.

With $\nu_i=\mu_i-v_m$, the divergence is bounded above and below by the density bounds times
$$
       \sum_{i=A,B}\frac{(\nu_i-\nu_i^*)^2/2+
                          \pi^2(T_i-T_i^*)^2/6}{T_i^*}.
$$
It bounds temperatures above and confines potentials. Each probe meets its fixed lead on a positive-measure set, so the same nonfreezing proof applies. In brief, replacing the probe occupation by the zero-temperature step at $\nu_i$ gives a strictly positive heat inflow from the lead uniformly on the compact potential range and nonnegative inflow from the other probe. Restoring the true occupation costs at most $\pi^2 T_i^2/6$. The inverse capacity estimate in that proof, with bounded particle currents, gives $\dot T_i>0$ for sufficiently small $T_i$. Thus solutions remain in compact subsets of the positive-temperature domain for each fixed device and initial state.

The strict inequality (9) gives convergence, for example by the invariance principle on this compact set. For $r_i\le 1/L$ all new states are uniformly close to their references because inverse temperatures at reference are bounded away from zero, with bounded $X$ and potentials. There $\mathcal B\le C(r_A^2+r_B^2)$. By (10) and $J\ge c/N$, the pair's divergence decays at rate at least $c/N$ whenever it stays in this region. A sufficiently small divergence sublevel lies there and is forward invariant. Summation gives the same local rate for the whole device.

For perspective, the order $1/N$ cannot be improved for a uniform **instantaneous storage decay inequality** over networks with order $N$ one-mode probes whose reference states stay in a fixed compact positive-temperature set. Test the same small constant logit increment at every probe. Internal terms cancel. The summed quadratic external response is bounded independently of probe count, since each lead has one mode and $g(z_i^*)$ is bounded by a common integrable exponential tail. The quadratic storage grows proportionally to probe count. This comparison is for the specified storage and does not bound every possible asymptotic spectral rate.

This is an AI-assisted mathematical derivation for independent review.
