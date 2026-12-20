# The two-probe invariant coefficient for arbitrary fixed mode counts

Let the two lead mode counts in decreasing order be $h\ge m\ge1$, and the two probe mode counts in increasing order be $a\le b$, $a\ge1$. Either lead may be larger. As in the [compact theorem](compact.md), use time-independent elastic scattering, fixed lead data during each run and invariant probability measures for the instantaneous constant-density inventory dynamics. Allow any ratio of the positive inventory densities. At each energy the scattering rules may be directional. It suffices that the aggregate probabilities $T_{ij}$ be nonnegative, independent of the state, and have row and column sums $n_i$ at each terminal $i$, where $n_i$ is its mode count.

**Theorem.** Keep the two lead temperatures fixed. Suppose the normalized lead and probe states are in common compact ranges with strictly positive temperatures. The transmitting energies may lie in a common bounded interval, or satisfy the [tail condition](weighted.md) on the aggregate entries. At relative Carnot deficit at most $\delta$ and positive hot heat, every such sequence satisfies
$$
 \limsup_{\delta\downarrow0}\frac{P}{K_*\delta^2}
 \le C_2,\qquad
 \boxed{\ C_2=\max\{m+\min(h,a)+\min(h,b),\ \min(h+a,m+b)\}\ } .
$$
This is sharp for sufficiently large compact ranges. Thus the [static coefficient](../2026-12-19-directional-law/law.md) remains valid for the invariant dynamics under these hypotheses.

To prove the result write $\alpha_i=\min(h,n_i)$ for each probe, $T=\alpha_A+\alpha_B$. We label $A,B$ by mean or limiting slopes whenever the respective static calculation requires this ordering, independently of the sizes $a,b$. The capacities on direct, external-probe and internal-probe pairs used in the separate pair estimates are $m,\alpha_i,a$, respectively. Note that
$$
                  C_2\ge m+\max\{T,a\}.
$$
Every step depending on the capacities is detailed below.

## 1. Cycle estimates, concentration and static bounds

The cycle decomposition still applies because incoming and outgoing totals agree at every vertex. If $S_{ij}$ is the total weight of cycles containing both $i,j$, then $S_{ij}\le\min(n_i,n_j)$, since a simple cycle visits either vertex at most once. Entropy decomposes in the same way. Occupation-level projection on each cycle gives the same pair-current capacities. The [moving cut](../2026-12-20-moving-cut/cut.md) gives $P=O(\delta^2)$ and $\Sigma=O(\delta^3)$ because the counts are fixed.

The [concentration calculation](concentration.md) through its equation (4) is unchanged. No estimate there needs the constant in an upper bound on $S_{ij}$ or $T_{ij}$ to equal one. For example splitting at a logit difference of size $\delta$ on a separated pair still gives mass $O(\delta)$ because its density bound is fixed. The same applies to Section 2 of the tail proof. Thus all affine price substitutions with the stated error bounds remain valid when one probe concentrates.

For the static estimates in Section 3 of the concentration calculation use the [unequal-mode outer proof](../2026-12-19-mode-law/outer_modes.md). In the first dual estimate its slope terms and inactive edges use precisely the separate pair capacities above. The residual slope region may still be restricted to
$$
 |s_A|+|1-s_B|\le1/4,\qquad
       p=1-s_A\ge\alpha_A/T,\qquad s_B\ge\alpha_B/T .
$$
All inequalities here are for limiting ordered slopes. A coalescing slope with distinct limiting offset is inactive just as in the concentration calculation. The mean balances give the same two identities for the separated offsets with $o(\delta^3)$ errors. The larger-offset identity bounds the remaining currents by $O(\delta^2)$, including at vanishing bias. For positive limiting bias take $k$ the limiting ratio of absolute cold to hot offset as in Section 3 of the unequal-mode outer proof. The hot identity is divided by the hot offset times $\delta^2$ only at $k<\infty$ and the cold one by the cold offset times $\delta^2$ only at $k>0$. Their errors disappear. The two contact costs in the units of that proof thus have sum at least
$$
 \frac{\sqrt{s_B}+\sqrt{p k}}
      {\sqrt{\alpha_B}+\sqrt{\alpha_A k}}\ge\frac{1}{\sqrt T}
$$
with the continuous endpoint bounds at zero and infinity. The direct cost has denominator $\sqrt m$, giving coefficient at most $m+T$.

When the offsets are within $O(\delta)$, a vanishing bias is covered by the same two-valued cut with vanishing crossing logits. For positive limiting bias use the [weighted local prices](../2026-12-19-mode-law/weighted-local.md) multiplied by $L$. They have bounded slopes and intercepts $O(\delta)$ at $U$, which gives the same required price-difference bound on $AB$ because its slopes are separated. The one possibly escaping contact contribution there has normalized size at most a fixed capacity times a vanishing squared slope. All remaining positive products have bounded support in the normalized variable. For two lines of type G apply the two-valued directional projection to the original scatterer evaluated at the deterministic mean logits, retaining the joint mode constraints. This is legitimate because the substitution and the probe tests precede the projection. In all other cases the separate capacities suffice. These steps, detailed in [Section 3 of the directional proof](../2026-12-19-directional-law/law.md), give the coefficient $C_2$ in the concentration case.

## 2. When both probes retain fluctuations

For clipped instantaneous slopes $\chi_i=[s_i]_0^1$, the sum of the price distances used in the moving cut is bounded by
$$
 m+\sum_{i=A,B}\alpha_i[\chi_i+(1-\chi_i)]
                 +a|\chi_A-\chi_B|.
$$
Thus vanishing mean-square probe slope difference gives coefficient at most $m+T$. All mass, centering and current estimates of Sections 1–2 of the compact theorem now apply in the remaining case with fixed density bounds.

When the integrated $AB$ current divided by $\delta^2$ tends to zero, the individual limiting entropy cost of a pair gains a denominator equal to the square root of its capacity, by multiplying the cubic price bound by that capacity before optimizing. Denote the limiting currents by $i_{HC},k_A,k_B$ as in Section 2 there. For each probe path the two square roots of absolute slope differences still sum to at least one. In the same notation this gives
$$
 \liminf D/\delta^3\ge
  \frac{2\sqrt2}{3\sqrt{c g(v_0)}}
  \left(\frac{|i_{HC}|^{3/2}}{\sqrt m}
               +\sum_{j=A,B}\frac{|k_j|^{3/2}}{\sqrt{\alpha_j}}\right)
 \ge \frac{2\sqrt2\,|i|^{3/2}}{3\sqrt{c g(v_0)(m+T)}} .
$$
The last step is weighted convexity. This gives coefficient $m+T$, and again the direct edge alone suffices when it carries the full limiting current.

For a nonzero limiting $AB$ current with nonzero mediated current, all the conclusions in Sections 3–4 of the compact theorem remain valid. In particular the limiting scaled densities are bounded by the finite capacities, so a positive-mass edge forces equality of affine functions on a positive-measure set in the proof of strict matrix positivity. The balance matrices have equal row and column sums at each vertex even for different mode counts, precisely the identity needed for their quadratic forms. The rate and recurrence arguments do not count modes.

For each limiting zero the probe substitution errors remain $o(\delta^3)$ at all affine prices with intercepts $O(\delta)$ at $U$ and bounded slopes. In the slope calculation of Section 5 there use the capacity-weighted slope sum of the unequal-mode outer proof. In the remaining region use the weighted local prices of Section 1 above, again taking simultaneous capacities only after substituting the probe balances. Thus (7) of the compact theorem holds with $C_2$ in place of three. Averaging proves the assertion. The unbounded-tail version follows by Section 3 of the tail proof, where multiplying any estimate by a fixed mode count does not change the order or tightness.

## 3. Sharpness

The two [static constructions](../2026-12-19-mode-law/lower.md) give invariant point masses. The simultaneous assignment yielding $\min(h+a,m+b)$ uses a fixed finite collection of intervals and states tending to the lead data. In the separated construction yielding $m+T$, take the auxiliary slope parameter $e$ to zero and then choose the widths sufficiently small at each fixed $e$. The energy centers remain near $U$ and the probe states converge to finite positive-temperature states. The intervals and states therefore lie in common compact ranges. More explicitly for each fixed $e$ the construction realizes all sufficiently small deficits with its claimed limiting coefficient. Choose decreasing deficit thresholds for a sequence of $e$ tending to zero so that the coefficient error and maximum width tend to zero, using each choice down to the next threshold. This gives the full limiting lower bound. All these devices are reciprocal.
