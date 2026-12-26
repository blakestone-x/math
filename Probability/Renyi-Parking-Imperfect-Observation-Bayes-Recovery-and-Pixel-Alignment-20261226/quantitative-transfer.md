# Quantitative transfer from a full photograph

Internal check, 26 December 2026. This argument uses the continuum run intensities, stationary active-gap formula, isolation by accepted cars and conditional time domination in the [companion paper](../Renyi-Parking-Last-Car-Inference-and-Sharp-Time-Transition-20261226/README.md). It gives a direct estimate in total variation, including for continuous marks.

## Statement and normalization

Let $A=cL$, $c=e^{-2\gamma}$, $1\le H\le\sqrt L/\log^3 L$, and $\delta=H/A$. Assume either one fixed known floor grid of pitch $d\le\delta/100$, or independent, identically distributed additive errors independent of the street and supported in $[-\delta/100,\delta/100]$. The additive law may depend on $L$. A bound on displacement alone would be insufficient for arbitrary dependent errors.

For an interior label let $x,y$ be the two true incident free lengths, $w=x+y$, $r=Aw$, and $T$ its arrival time divided by $A$. Keep the label if $v$, the sum of its two measured free lengths times $A$, is at most $H$. Denote the complete photo by $F$, the observed mark by $Y$, and the selected labels by $J(F)$. Work at the actual finite street channel parameters.

Use a latent Poisson intensity, denoted by $\mu_*$ here to distinguish it from the observed intensity per unit $\lambda$ in the manuscript.

$$
\mu_*(d\alpha\,d\beta)=\frac{d\alpha\,d\beta}{\alpha+\beta},
\qquad (\alpha,\beta)=(Ax,Ay).
$$

For bins apply the floor rule with one uniform left-anchor phase per triple. For additive errors take the differences from three independent draws. Restrict to $v\le H$. In pitch units $(x/d,y/d)$ the intensity is $\lambda\mu_*$ with $\lambda=Ad$, and the clock rate is $\lambda(x/d+y/d)$. In $A$ units the intensity is $\mu_*$ and the rate is $r=\alpha+\beta$. Write $\pi_Y$ for the conditional law of the true rate obtained by disintegrating this intensity with respect to the observed mark. Let $\mathcal P_H$ be the observed Poisson multiset.

Use $d_{\rm TV}=\sup_B |P(B)-Q(B)|$. Both estimates below have uniform constants.

$$
\begin{aligned}
d_{\rm TV}\left(\mathcal L\!\left(\sum_{i\in J(F)}\delta_{Y_i}\right),\mathcal L(\mathcal P_H)\right)
 &\le C H^2(\log L)^5/L,\\
\mathbb E\,d_{\rm TV}\left(
 \mathcal L((r_i,T_i)_{i\in J(F)}\mid F),
 \bigotimes_{i\in J(F)}\pi_{Y_i}(dr_i)\operatorname{Exp}(r_i)(dT_i)
 \right)
 &\le C H^2(\log L)^5/L.
\end{aligned}
$$

The exponential notation uses rates. The second estimate is an expectation over photographs. There is no uniform guarantee conditional on every photograph. In the first estimate the multiset omits absolute positions and spatial labels.

## Exceptional layouts

Put $R=60\log L$ and $B=C_0\log L$ with $C_0$ large enough for isolation failures per cell to cost at most $L^{-10}$. All selected centers satisfy $w\le2\delta$ since $|v-r|\le H/50$. Write $b(t)=1+|\log t|$ for $0<t<1$.

In strips of length $O(B)$ near the physical ends, a selected interior center has an inward free gap at most $2\delta$. Apply the two-rod intensity of the companion proof, integrating first in the two times. With inward gap $g$ the earlier rod costs at most one. The later costs $Cb(g)$ except within distance $a<1$ of the wall, when the bound $1/(a+g)$ integrates in $a$ to at most $Cb(g)$. The expected discarded count is therefore $O(B\delta b(\delta))$. The same argument allows checking end labels if needed.

For all other centers use five rods, outer free lengths $p,q$ and inner free lengths $x,y$. Split the run density into orientations. A center later than both neighbors is called a peak. Integrating the times gives respective bounds for peaks and nonpeaks per unit center location and four free lengths,

$$
 C\frac{b(p)b(q)}w,
 \qquad C\big[(p+x)^{-1}+b(p)\big]\big[(q+y)^{-1}+b(q)\big].
$$

In the peak term replace $1/w$ by $R$ for peaks arriving by $R$. On the triangle $w\le2\delta$, early peaks thus cost $O(LR\delta^2)$ and all nonpeaks cost $O(L\delta^2 b(\delta)^2)$. For the latter bound integrate $p,q$ first and use $\int_0^{2\delta} b(x)\,dx=O(\delta b(\delta))$. Removing cases where either exterior gap is within $K\delta$ of zero or one costs $O_K(L\delta^2 b(\delta))$ for peaks, by $\int_{x+y\le 2\delta}dx\,dy/(x+y)=2\delta$. The nonpeak bound applies throughout.

The probability of any gap at time $R$ capable of multiple fills is $O((L+1)(1+R)^2e^{-R})$ by the two-anchor bound, including wall anchors. Indeed its feasible interval of length at least one contains no proposal through $R$. Off this event every retained late center is the sole fill of a gap whose left and right anchors had already arrived by $R$ and differ by $2+w$. Conversely every such narrow active gap in the bulk produces an interior car with precisely this width. The post-$R$ split is uniform. The measurement tests can be applied after this identification.

## Marked process estimate

Index by unit intervals of the left anchor. There is at most one anchor per half-open interval. Drop the boundary cells at cost bounded by the preceding wall estimate, enlarging the strips by a constant. Couple the remaining process to stationary cells and then to their versions computed using only proposals and independent noise marks within padding $B$. The error summed over cells is $O(L^{-9})$. Two successful separating tiles isolate the whole evolution including the fill and its marks. For a fixed grid, the observation rule is deterministic given the starts. No independence of absolute phases on the original street is assumed.

Let $p_j$ be the probability of a nonempty localized cell. The stationary active-gap formula gives $p_j\le C\delta+O(L^{-10})$. The localized variable is independent of the joint family outside its $O(B)$-cell neighborhood. In stationary cells $i\ne j$, the probability that both are nonempty is at most $C(R^4+R^3)\delta^2$. Insert four proposals through $R$ if anchors differ, or three if an anchor is shared. For four insertions the two left anchors each range over one cell and the two widths over $(0,2\delta]$. With three, one origin and two widths suffice. The coordinates have unit Jacobian, and dropping acceptance and observation requirements is an upper bound. Each localized pair incurs at most $O(L^{-10})$ more by coupling. The sum over neighboring pairs is $O(LB R^4\delta^2)$, which gives the fifth logarithm. An alternative bound charging the entire length-$O(B)$ neighborhood per cell gives six logarithms.

Here is a direct process comparison valid for arbitrary measurable marks. Replace each localized variable in turn by a fresh independent copy. For a test in $[0,1]$ subtract its value with the current variable made empty, so the difference vanishes unless that cell is occupied. In both the old and new expectations temporarily set every later neighbor of the current cell to empty. The resulting terms agree by independence from all later nonneighbors and the already replaced cells. The change is bounded by twice the sum over later neighbors of the joint occupancy probabilities and the products of their marginals. Thus the total comparison costs at most

$$
 2\sum_{i<j,\ i\sim j}\left[\Pr(i,j\text{ occupied})+p_i p_j\right].
$$

For independent cells, replacing each Bernoulli count by a Poisson count of the same mean and independently assigning marks with the conditional nonempty law costs at most $\sum_i p_i^2$. This yields a Poisson multiset with intensity the sum of the localized first moments.

This step also follows from [Arratia, Goldstein and Gordon (1989), Theorem 2, p. 11](https://doi.org/10.1214/aop/1176991491), checked in the [author’s copy](https://dornsife.usc.edu/larry-goldstein/wp-content/uploads/sites/221/2023/06/AGG-1.pdf). Their norm is twice the event supremum and their bound is $2(2b_1+2b_2+b_3)$. Apply it to cell and mark-category indicators, putting all categories of neighboring and identical cells into each dependency neighborhood. Then $b_3=0$ and the other sums collapse to the same occupancy bounds. For standard Borel marks, increasing finite partitions generating the mark sigma-field suffice because the resulting count fields generate the multiset sigma-field, and events can be approximated in measure under the sum of the two laws. The direct comparison above avoids this passage.

To compare first moments, localization has total cost $O(L^{-9})$ since each cell holds at most one point. In stationary length $L$ the unfiltered latent intensity is

$$
 \frac{R^2\Phi(R)^2}{c}e^{-Rr/A}\,\mu_*(d\alpha\,d\beta).
$$

Restrict to $r\le2H$ before applying the measurement kernel. The absolute discrepancy from $\mu_*$ has mass at most $C(H e^{-R}+RH^2/A)$. Missing length $O(B)$ costs $O(B\delta)$. A common grid phase integrates exactly over full pixels of anchor location, with the two partial pixels contributing $O(d\delta)$ in mass. This averaging uses stationarity of anchor location jointly with width and independent uniform split. A Poisson process can be coupled to another by retaining their common intensity and adding independent residuals. All first-moment errors therefore transfer to total variation of point patterns.

## Conditional estimate

A good photographic event can require all retained labels far from walls, well separated from each other (say measured distances greater than ten), and both measured exterior gaps of each selected triple between $3\delta$ and $1-3\delta$. These gates depend on the photograph. Since each position moves by at most $\delta/100$, all possible completions of a good observation have $p,q\in[2\delta,1-2\delta]$. Failure costs at most the bounds already obtained. For close centers count the corresponding pairs of active gaps within a fixed number of cells, after excluding early peaks, nonpeaks and gaps capable of multiple fills. These latter exclusions are for bounding probabilities. **Do not condition the posterior on the configuration at time $R$.**

Reveal additionally all positions and unscaled times outside the selected triples. Denote this enlarged information by $G$. Replacing the conditional law by its restriction to all selected centers being peaks costs, in expected TV, at most the expected count of retained nonpeaks. If the conditional peak event has probability zero charge the whole error there. This restriction is useful because it removes the potentially large double tail term in the unrestricted anchor integral.

Given good $G$ the admissible positions of different triples factor. The only remaining jam constraints are $x,y>0$, since $x+y\le2\delta$ and the exterior margins hold for every completion. Let $a,b$ be the two exterior times of a triple and $s$ the center time, all unscaled. From the full joint void density, on imposing the peak condition and integrating the two anchor times from zero to $s$, the factor in center time and positions is

$$
 e^{-pa-qb}e^{-ws}J(p,a,s)J(q,b,s),\quad
 J(p,a,s)=\int_0^s e^{-(1+p)u-(1-p)\min(a,u)}\,du .
$$

The factors $e^{-pa-qb}$ include the dependence of the outside widths on the hidden positions. Set $J_\infty(p,a)=J(p,a,\infty)$. It belongs to $[1/2,1]$, its derivative in $p$ has magnitude at most one, and $0\le J_\infty-J\le e^{-s}$. Replacing both factors by the terminal values costs a relative integrated error at most $Cw$ against $e^{-ws}ds$. This is uniform over admissible positions and exterior times. Freeze the remaining $p,q$ at their measured values, varying them by $O(\delta)$. The log of the terminal factor, including the outside exponential, changes by $O(\delta(1+a+b))$. Consequently the normalized TV error per triple is bounded by

$$
 C\min\{1,\delta(1+a+b)\}.
$$

For small log variation this follows by comparing unnormalized measures and their masses. For large variation use the trivial bound one. No lower bound on the volume of a compatible set is needed.

The resulting factor is $e^{-ws}ds$ against the position reference measure. For bins the reference measure is Lebesgue measure on three pixel phases. Changing variables to the left phase and two free lengths has constant Jacobian. For additive errors it is the product error law because the change from positions to reported positions is a translation for fixed errors. This also applies to singular laws. Integrating in $s$ gives $1/w$ and, conditionally, $s/A$ has rate $Aw$. Thus the product of normalized approximations is precisely the product in the statement.

To average the per-triple bound, use conditional time domination given all true positions. Each outside car has width at least the corresponding exterior gap, so its conditional mean unscaled time is at most $1/p$ or $1/q$. The original measurement is independent given the layout. Importantly the average can be taken under the **original** law of $G$ after the conditional replacement by peak laws. Thus the sum costs at most

$$
 C\delta\,\mathbb E
 \sum_{w_i\le2\delta,\ p_i,q_i\ge\delta}^{\rm bulk}
 (1+p_i^{-1}+q_i^{-1}).
$$

For peak contributions the five-rod bound gives $O(L\delta^2 b(\delta)^2)$ by integrating $b(p)/p$ from $\delta$ to one. For nonpeak contributions use $\delta/p,\delta/q\le1$ and the previous unweighted count. The sum of the conditional TV errors controls product TV. Since the approximate kernel uses only the marks, forgetting the extra information preserves the expected bound by convexity.

The same argument with true positions fixed gives a useful variant. Conditional on the exact layout and the independent measurements, the selected clocks alone may be replaced in expected TV by independent exponentials of their true rates. In this case there is no need to freeze exterior widths across possible completions.

There is an even shorter variant, used in the manuscript. Replacing the minima on the two edges incident to each selected center by the respective neighboring times gives a subdensity. It coincides with the original whenever each selected center is a peak. The same nonpeak count therefore controls its average conditional TV cost after normalization. In that variant $J_\infty$ is obtained directly, without the $J$ tail estimate. I checked both derivations independently.

All costs are $O(H^2(\log L)^5/L)$ in the specified range. If a supremum over cutoffs inside the expectation is desired for one fixed channel, use nested windows and the consistency of the approximate kernels under projection. Choose compatible conditional laws by disintegrating the full vector and projecting. The conditional TV discrepancy is then nondecreasing in the cutoff. A dyadic decomposition then pays one additional logarithm for the supremum of the discrepancy divided by $H^2$, on the range where the displacement bound holds.

## From a measured window to the last identity

In the bounded-displacement setting the restricted Bayes success differs between the street and the Poisson experiment by at most the sum of the two displayed TV errors. First use the conditional estimate, then use that the approximate optimal conditional score is a bounded function of the mark multiset. Missing winners can be bounded without a further approximation for macroscopic widths. Take $H\ge C\log^2 L$ with $C$ sufficiently large and $t=1/(10\log L)$. The Poisson probability of no selected clock exceeding $t$ is at most

$$
 \exp\left[-(1-e^{-tH/2})/t\right]
$$

because $r\le H/2$ guarantees selection. The corresponding street probability is bounded by the same quantity plus the two TV errors. Among unselected interior labels, every rate exceeds $H/2$. By conditional time domination the chance that any such clock exceeds $t$ is at most $Le^{-tH/2}$ on the street and $e^{-tH/2}/t$ in the Poisson experiment. End labels of rate at most $H/2$ cost $O(\delta b(\delta))$ by the two-rod bound. Otherwise use the same exponential domination.

For Gaussian noise choose $H=C(1+\lambda)\log^2 L$ and truncate errors independently at $K=\sqrt{40\log L}$ in standardized units. On the street the coupling cost is at most $L\Pr(|E|>K)$. On the limiting process one should avoid charging noise changes over all infinitely many marks. In $r\le2H$ the expected number of changed triples is at most $6H\Pr(|E|>K)$. Above $2H$ only the original channel can enter the window, at expected cost bounded by

$$
 \lambda\mathbb E\!\left[(|E_+-E_-|-H/\lambda)_+\right].
$$

The probability that the original Poisson winner is lost from the window is controlled by these changes and the preceding bounded-channel calculation, coupling on the same latent process. This yields the proposed $O((1+\lambda)^2\log^{10} L/L)$ error. If $H$ exceeds $\sqrt L/\log^3 L$, the latter error bound is already trivial up to a constant. For fixed noise with a finite $p$th moment, $p>2$, and bounded $\lambda$, one can instead take $H=L^\eta$ for $1/p<\eta<1/2$ and truncate at a sufficiently small fixed multiple of $H$. All three truncation costs then vanish.
