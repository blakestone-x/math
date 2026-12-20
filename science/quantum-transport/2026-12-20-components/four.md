# A threshold at four probes per component

## 1. Result

Use the [autonomous model](active.md), with one mode per lead, temperatures 2 and 1 and the direct reference heat $Q_*$. Allow the cap or exact mean heat throughout. Use fixed reciprocal probabilities with positive-temperature probes, and evaluate mean power on a compactly supported invariant probability measure. Equilibria are included. Let $N$ bound the number of probes, $M\ge N$ the total number of probe modes, and $2\le S\le N$ the number of distinct probe temperatures at any instant on the support. Write $\Delta=P_m-P$ for the loss from the matched power ceiling.

**Proposed resource theorem.** Allow all internal graphs. Uniformly in $M,S$ as $N\to\infty$,
$$
 \inf\Delta\asymp\max\left\{(NS)^{-2},
                  \min\{N^{-2},(NM)^{-1/2}\}\right\}.            \tag{1}
$$
This is the same order as for [steady operation](../2026-12-19-resource-rates/resources.md). The [concurrent resource proof](../2026-12-20-steady-emulation/resources.md) also establishes (1) for invariant averages. Thus the unrestricted loss with one mode per probe is of order $N^{-2}$. The proof uses a scalar storage function whose gradient detects a curve of tangent Fermi states.

**Proposed component theorem.** Now use one mode per probe. Each probe can exchange with at most one lead. The two leads do not count toward the size of a connected component of the probe graph. Without limiting temperatures or their number, the infimum losses obey
$$
\begin{array}{c|c}
 \text{Allowed components} & \inf\Delta\\ \hline
 \text{at most three probes each} & \asymp N^{-1/2}\\
 \text{at most four probes each} & \asymp N^{-2}.
\end{array}                                                     \tag{2}
$$
Even an array of isolated four-cycles attains the faster order. Each internal edge has a single interval of swaps and each lead-to-probe edge has at most two intervals. All swaps are complete. There are $O(N)$ bands of constant swap patterns. The slow side allows triangles, as well as pairs contacting both leads as in [the lower bound](active.md). The [triangle construction](triangles.md) shows how allowing just one vertex of a triangle to meet both leads changes the order.

The upper constructions for the faster order give balanced states. A modified [four-cycle construction](attract.md) gives locally exponentially attracting states at the same loss order. The construction needs arbitrarily remote internal bands and high temperatures, with no uniform time scale. The slower order can instead use [globally attracting pairs](stable.md) with temperatures strictly between 1 and 2.

## 2. Tangent states for moving probes

Use Sections 2 and 3 of [the averaged contact argument](active.md), in particular its estimate (1). We work along sequences $\Delta\to0$ so $v\to v_m$ and use the fixed limiting prices. Let $Z_l$ be the separate optimum at the limiting bias, and $Z_{l,v}$ its continuation at nearby bias, with the prices held fixed. Write $j_l^*=F(a_l^*)-F(Z_l)$. All analytic convergence on compact intervals needed below follows from the strict stationarity equation. On a hot contact subinterval of fixed positive length with $|Z_H''|$ bounded below and current nonzero the corresponding nearby profiles retain a curvature lower bound. At each instant, the energies there at which some probe logit is within $\eta$ of $Z_{H,v}$ have length at most
$$
                          C(S b + N\eta/b)
$$
for every $b>0$. For the near-slope part union over the $S$ slopes, using strict monotonicity with derivative bounded away from zero of the profile's derivative. For the rest union over the $N$ lines, each with at most two pieces on which the absolute derivative difference exceeds $b$. Set $b=c_1/S$ and $\eta=c_2/(NS)$ with $c_1$ small, then $c_2$ sufficiently small. The uncovered region has length bounded below independently of the instant. The quadratic contact deficit there proves $\Delta\gtrsim(NS)^{-2}$ by averaging.

Suppose next that both $N\sqrt\Delta\to0$ and $\sqrt{NM}\,\Delta\to0$. We will rule this out. On every fixed compact energy interval the summed expected contact weight with $|z_i-Z_{l,v}|>\eta$ is $O(\Delta/\eta^2)$ for $\eta\le1$, by strict contact curvature on compact sets. Choose $\sqrt\Delta\ll\eta\ll 1/N$ with both ratios vanishing. On an interval with $|Z_l''|$ bounded below the remaining weight with slope error larger than a fixed $b>0$ is $O(N\eta/b)$ by the same length estimate. Thus slopes and intercepts converge to the tangent values in contact-weighted measure. One can exhaust the compact energy set up to arbitrarily short neighborhoods of curvature zeros by analyticity. Both curves are nonaffine by Section 1 of the steady resource theorem and the nonzero prices.

For smooth compactly supported $\Psi(\nu,T)$ in $T>0$, use the gradient prices $p_i(z)=\Psi_\nu+c^{-1}z\Psi_T$ from Section 5 of the averaged argument, $c=\pi^2/3$. That proof gives the absolute bound on the mean external payment
$$
                 C_\Psi(r\Delta+NM/r^2).
$$
Indeed the per-edge excess is multiplied by $\min(M_i,M_j)$ and the sum of these factors is bounded by $NM$. Take $r=\sqrt{NM}\,L$ with $L\to\infty$ sufficiently slowly. The payment tends to zero. On the other hand contact concentration gives its limit as
$$
 \sum_l\int_\Omega j_l^*(x)
 \left(\Psi_\nu+\frac{Z_l(x)}c\Psi_T\right)(Y_l(x))\,dx,\qquad
 Y_l(x)=\left(x-\frac{Z_l(x)}{Z_l'(x)},\frac1{Z_l'(x)}\right).   \tag{3}
$$
Indeed the tangent probes have those potentials relative to the cold lead and those temperatures. Replace currents and logit-weighted currents by their optimal transmission-weighted counterparts using estimate (3) of the averaged argument. The compact slope convergence just proved allows replacement of the bounded price coefficients. Total external transmission on strict contact intervals tends locally in mean to one away from current zeros. The weighted tail estimate justifies exhaustion. This works for every fixed test.

### A nonvanishing gradient test

At regular points the tangent states themselves trace a curve satisfying
$$
         Y_l'(x)=\frac{Z_l''(x)}{(Z_l'(x))^2}(Z_l(x),-1).         \tag{4}
$$
There is a hot subarc with $j_H^*>0$, isolated from all other portions of the two curves apart from its own continuation. To see this, use $.5<Z_H'<.56$ and $.57<Z_C'<.90$ from [the cone bounds](../2026-12-19-disconnected/cone.md), so the temperature ranges are disjoint. Work initially on a small open positive-current hot interval with $Z_H''\ne0$. On a closed subinterval the slopes have a fixed positive gap from $.5$, whereas $Z_H'\to .5$ on both tails by Section 4 of the steady resource theorem. Hence only a compact set of abscissae can furnish competing hot states there. Remove the finitely many critical values of $Z_H'$ on this compact set. On a smaller interval of slopes each inverse branch is analytic and the potential coordinate is a graph over temperature. Different branches cannot coincide on an open interval. Indeed (4) gives slope $-Z_H$ in that graph, and $x=\nu+T Z_H$ would then be identical on the two branches. Avoid the isolated intersections with the finitely many other branches and take a still smaller arc. This proves the isolation.

Write the local potential graph as $\nu=h(T)$. On a neighborhood meeting only this graph take
$$
                   \Psi(\nu,T)=(\nu-h(T))\chi(\nu,T)
$$
with a nonnegative smooth cutoff supported there and positive near an interior arc point. In (3) the price is then $\chi(1+Z_H^2/c)$ on the chosen curve and zero elsewhere. This contradicts vanishing payment, proving $\Delta\gtrsim\min\{N^{-2},(NM)^{-1/2}\}$. Together with the first bound and the steady constructions this proves (1), since those constructions can be used with the invariant point mass at a balanced state.

## 3. Allocating a strict entropy reserve to every small cycle

It remains to build the faster side of (2). Fix a large mesh parameter $k$ and start with the constant-logit approximation of [the resource theorem](../2026-12-19-resource-rates/resources.md), Section 4, at the matched bias $v_m$ and $\rho=k^{-2}$. As in [the single ring construction](../2026-12-19-ring/ring.md), use the direct band boundaries as mesh cuts. Split every retained contact interval at the current zero if it has one, keeping its original constant logit. There are $O(k)$ labels. Each denotes one interval on a specified lead with one sign of current almost everywhere. Denote the constant logit of label $i$ by $A_i$, and its signed particle and energy moments coming from the lead by $(q_i,m_i)$ in the relative coordinate $x=E-v_m$. The data obey
$$
  q_i\ne0,\qquad
  \sum_i(q_i,m_i)=0,\qquad -\sum_i A_i q_i=\rho>0 .
$$
The heat is $Q_*$, with power loss $O(k^{-2})$. The constant logits are used only as auxiliary data at zero inverse temperature.

Choose positive $\delta_i$ satisfying $\sum_i\delta_i |q_i|=\rho$, and set
$$
       L_i=A_i+\delta_i\operatorname{sgn} q_i,\qquad
       b_i=(q_i,m_i,L_i q_i).
$$
This is an accounting change only. We have $\sum_i b_i=0$. Require all $L_i$ distinct. With at least three labels, each equality is a proper affine constraint on the open simplex of choices, so it can be avoided. There are at least three labels for large $k$, or one may split intervals further.

Decompose the sum into positive dependences on minimal supports. Explicitly choose a minimal nonempty subset with strictly positive coefficients giving zero, take the largest multiple of these coefficients allowed by all remaining shares, and subtract it. Some label disappears at each step, and the remaining weighted sum stays zero. Each support has at most four labels, since a kernel of dimension greater than one allows perturbation of the positive weights until one disappears. A singleton is impossible by $q_i\ne0$ and a pair by the distinct $L_i$. Thus there are $O(k)$ groups with three or four distinct labels each.

If $a_i>0$ is the share of label $i$ in one group, its desired moments sum to zero, and the **original** logits give
$$
                   -\sum_{i\ {\rm in\ group}}a_i A_i q_i
              =\sum_{i\ {\rm in\ group}}a_i\delta_i |q_i|>0 .   \tag{5}
$$
Every group has its own strict reserve, however small. Split one share of each three-label group into two equal parts so every group now has exactly four members, each to become a distinct physical probe.

### Realizing shares by two pieces

Partition each label's interval among its shares using the absolute current density $|F(a_l)-F(A_i)|$. Distribute both moments proportionally by the [two-piece rule](../2026-12-19-disconnected/bands.md). In detail, at the common center of mass the centered absolute moments on either side agree. Grow left and right intervals out of this center keeping these two moments equal. The mass covered varies continuously from zero to the whole mass, since the density is positive almost everywhere and bounded. Cut at the cumulative share fractions. Each successive shell has the center of mass of the whole label, and consists of at most two intervals. All members assigned portions of the same label initially have the same $A_i$. Therefore this split preserves every prescribed moment and (5). Intervals on a lead are disjoint apart from endpoints. The other lead can operate independently since each member uses a private probe.

## 4. Completing four balanced probes

Within one group relabel the four probes in cyclic order. Write $A_i,q_i,m_i$ for their individual data after splitting. Give them arbitrary distinct slope parameters $c_i$ in $(1,2)$ for the moment. With actual logits $A_i(\theta)+\theta c_i x$, the two total moments can still be kept zero for all small $\theta>0$ by varying just two intercepts smoothly. In fact among the original distinct labels in the group at least two are on the same lead. Their original intervals are disjoint. For a member of such a label the derivative of its moment pair at zero slope with respect to its intercept is
$$
       g(A_i)\int_{\text{assigned pieces}}(1,x)\,dx,\qquad
                    g=F(1-F).
$$
The two Lebesgue centroids are strictly inside their respective original intervals, so the columns are independent. This proves the assertion by the implicit function theorem even if an individual member has two pieces. For the rest choose $A_i(\theta)=A_i$. This argument permits the following particular choice of $c_i$.

Use the circulation argument of the [single ring proof](../2026-12-19-ring/ring.md) separately in each group. Take $r>1+\sum_i|q_i|$, $J_i=r+\sum_{j\le i}q_j$ and positive $\rho_i$ summing to the reserve (5). Define cyclically
$$
           \omega(c_{i+1}-c_i)=\rho_i-(A_{i+1}-A_i)J_i .
$$
The differences sum to zero by (5) and cyclic summation by parts. Starting from $c_1=3/2$, take $\omega>0$ sufficiently large to keep all $c_i\in(1,2)$. Distinct values can be obtained by avoiding the finitely many proper hyperplanes in the split of the reserve.

Let $q_i(\theta),m_i(\theta)$ be the corrected demands. In the scaled coordinate $s=\theta x$, prescribe on the oriented edge from $i$ to $i+1$ the two moments
$$
 \left(r+\sum_{j\le i}q_j(\theta),\ \omega+\theta\sum_{j\le i}m_j(\theta)\right).
$$
Their successive differences are exactly the demands in this coordinate. At $\theta=0$ the desired center in $s$ is $u_i=\omega/J_i$. The logit at $i+1$ exceeds that at $i$ there by $\rho_i/J_i>0$. Denote the occupation difference at $s$ in this orientation by $D_i(s,\theta)$. A physical interval of width $w$ and center $u/\theta$ gives moments
$$
       \int_{-w/2}^{w/2}(1,u+\theta t)D_i(u+\theta t,\theta)\,dt .
$$
At zero the required width is $J_i/D_i(u_i,0)>0$. The derivative with respect to $(w,u)$ has determinant $wD_i(u_i,0)^2>0$, so a single swap interval continues exactly to all small positive $\theta$. Adjacent limiting centers differ because every $q_i\ne0$. Thus incident internal intervals are disjoint and escape all exterior operations for the fixed mesh. Distinct groups may use the same energy. Every probe is now separately balanced, with only one mode.

### Heat and size

For fixed $k$ choose $\theta>0$ sufficiently small over all groups. The change in external power and heat can be made arbitrarily small. There is an unused bounded interval of negative physical energies below the common cutoff, where direct hot-to-cold swaps add strictly positive heat per unit length since $F(E/2)<F(E-v_m)$. Take it in $E<-1$. There is also an active direct interval at positive energy with strictly positive heat per unit length, since $x>v_m$ there. If heat has fallen short, open just enough of the former interval by continuity. If in excess, remove just enough of the latter. Both corrections leave probe moments unchanged. The possible negative-energy increment may be tiny, but $\theta$ is chosen after fixing the mesh. Both corrections change power by $O(k^{-2})$ or less since their affected energies stay away from zero and the heat error can be made smaller than $k^{-2}$.

All counts, including the number of endpoints, are $O(k)$. Choose $k$ a sufficiently small constant multiple of $N$ to obtain the upper bound in (2). The lower bound at four follows from (1), and both bounds at three follow from [the component obstruction and construction](active.md). In particular the exponent changes between two arrays of finite components, without requiring a long cycle.

This is an AI-assisted mathematical derivation for independent review.
