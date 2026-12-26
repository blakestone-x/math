# Independent internal check of parking extremes and last-car inference

26 December 2026. This is an internal mathematical review of the manuscript through **Two opposing gap extremes**, including the mesh limits, the optimal rule and the quantitative small-gap calculation. A separate review covers the critical conditional total variation theorem. I reconstructed the arguments independently. This internal review carries no external peer review or machine verification.

**Finding.** I found no counterexample or unresolved proof obstruction in this scope. The arguments below spell out the wall and localization errors, the distinction between two uses of conditional independence, and the overlap exception in the joint limit. Constants in big-O bounds can depend on the fixed mark windows.

## 1. Width conventions and uniformity in the mesh

Suppose $h=1/k$. Adjacent parked starts at distance $1+G$ leave $G/h-k+1$ feasible lattice positions when $G\ge1$. Thus the width is $G-1+h$. A one-car active gap has $0<u\le1$ in width coordinates. The lattice endpoint $u=1$ must be retained. At $h=1$ every site eventually fills independently, a useful check on the convention. In the continuum disregard exact fits, which are null for the large streets at issue. The stationary finite-gap formulas concern positive observation times.

The first $k-1$ sites of the half-line have no success through $s$ with probability $\Phi_h(s)$. For the first $k-1+j$ sites, the first $j$ sites must have had no proposals and the rest recovers the first event by translation. The hazard contribution at the $j$th site of the original $k-1$ is therefore $he^{-jhs}$. Integrating gives the manuscript's formula. For a run of $j$ available sites on the line the corresponding probability is

$$
A_j=e^{-jhs}\Phi_h(s)^2.
$$

The two half-lines cannot first interact without an earlier blocking success on one side. The run-start intensity for length exactly $j$ is $(A_j-2A_{j+1}+A_{j+2})/h$. This gives $B_h(s)e^{-jhs}h$, including the isolated-site case. In the continuum the integral of $(v-u)_+$ over active widths gives the availability of an interval of length $u$, hence two derivatives give the density. For the lattice ratio,

$$
|\log(B_h(s)/c_h)|\le \frac{2he^{-s}}{1-e^{-hs}}\le C e^{-s},\qquad s\ge1.
$$

The same bound follows at zero mesh by integration. In particular a small $h$ cannot introduce a hidden error of order $1/h$.

For the posterior, an interior car's entire forbidden interval has mass $2-h$ before overlaps are removed, with each shared part costing $1-h-g_i$. At the left wall the first mass before removing its shared part is $1+g_0$, giving the same net mass $h+g_0+g_1$. Reflect for the right wall. No triple overlap has positive measure. Integrating over the unobserved Poisson proposals gives the exclusive and shared terms in the density. Its conditional likelihood ratio against a single exponential clock is decreasing because the extra penalties are nonnegative and nondecreasing in the selected time. This proves the one-sided tail comparison even after choosing an index from the layout.

## 2. Late events, strips and pairs

Fix a bounded upper mark $z_*>0$ and use the paper's $R$ and $t_*$. The latter exceeds $R$ uniformly, by treating $h=1$ separately and bounding all $h\le1/2$ by the $1/2$ comparison at a common positive lower bound for $c_h$. The two relevant integrals are

$$
\int_{u\ge1+h}(2+u)e^{-Ru}\,d_hu=O(L^{-3/2}),
\qquad
\int_{u>0}e^{-t_*u}\,d_hu=\frac{z_*}{Lc_h}.
$$

For the first, translate by $1+h$ and bound the remaining geometric sum and its first moment uniformly for $R\ge1$. All feasible starts at $R$ have been feasible since time zero, so they contain no earlier proposals. Integrating over an old bounding pair costs at most $O(LR^2)$ before the first integral. A single wall removes the freedom of translation and one time integral. The empty street has separate probability $e^{-(L-1+h)R}$. Thus the expected total future capacity from multi-car gaps is negligible even for the coarsest mesh.

A late one-car fill requires no proposal in its feasible set before $t_*$. In a wall strip of length $D$ this costs $O((1+D)(1+R)^2/L)$ after inserting its bounding pair or the single proposal paired with the wall. Enlarge the strip by a constant to allow the shift from the successful start to the anchor. The same estimate works for width windows $u\le K/(Lc_h)$, replacing the second integral by the measure of that window. For two distinct one-car gaps, even if they share an anchor, the feasible sets are disjoint and the two signed displacements are free coordinates. In lattice units the change of coordinates has determinant one. A block of length $d$ consequently costs $O((1+d)^2(1+R)^4/L^2)$ in ordered pairs. Summed over square-root blocks this is $O((1+\log L)^4/\sqrt L)$. Separating tiles make their trimmed interiors independent up to an arbitrarily small polynomial error. The event defining an isolating tile concerns only its own first point, and its probability is $1/4$ on every mesh.

The stationary tail per length is exactly $B_h(R)(1-e^{-s})\int_{u>0}e^{-su}\,d_hu$ for the one-car fills at times above $s\ge t_*$. Translation invariance permits recording their eventual positions. The resulting first moments and the pair estimate prove the Poisson law on bounded mark sets, including intervals down to zero. Inverting the time coordinate gives the stated crossover for $m>0$. For bounded limiting $b$ the rescaled width masses are asymptotic to $b_L$ per class, or to Lebesgue measure in the fine limit. The residual clocks have marks $E/r$, with the vanishing shift $R/(Lc_h)$ removed. The large-width tail at any fixed positive scaled time is summable uniformly in the limit.

## 3. Candidate inference

A center present by $R$ and with final width at most $\delta=K/(Lc_h)$ must be close to both final neighbors. One side incurs either an old displacement in $[1,1+\delta]$ or an old gap with a subsequent split within $\delta$ of the center. The second cost, apart from the time integral, is bounded by

$$
\int_{0<u\le1}\min(1,(\delta+h)/u)\,d_hu
   =O(\delta(1+|\log\delta|))
$$

when $h\le\delta$. For $h>\delta$ there are no candidates. Conditional on the old configuration the split positions are independent on the two sides. Integrate the three distinct proposals only after this conditioning. This gives $O(L R^3\delta^2(1+|\log\delta|)^2)$ in the bulk. Within four of a wall retain just the opposite-side test at cost $O(R^2\delta(1+|\log\delta|))$. Both vanish.

Thus with high probability every candidate is a new fill and its rate is determined by the photograph. Given the old history **and** the final positions the candidate waits are still independent because the winning locations inside disjoint feasible sets are independent of the first-hit times. Mixing over histories costs at most the conditional failure probability. The shift can be removed in expected total variation by bounding the number of candidates first and then using $R\delta=o(1)$. This argument concerns the small-width candidates. Full-layout independence would be an unjustified strengthening.

Swapping two competing times in the product density favors the smaller rate for the maximum. Truncate to the candidates and charge the event that the winner lies outside once, plus at most twice the expected conditional approximation error. In the diverging-$b_L$ regime, the single-clock bound and $e^{-ht_*}=z_* /(b_L+z_*)$ preclude a positive limiting success probability for any selector.

For continuous widths the winning rate $r$ and scaled time $m$ have density $re^{-rm-1/m}$. Setting $z=rm,y=1/m$ gives independent laws with densities $ze^{-z}$ and $e^{-y}$. The remaining smaller rates form a Poisson count of mean $y(z-1+e^{-z})$. Integration in $y$ gives the geometric mixture, with mean $2+1/4$ after averaging over $z$. Direct numerical quadrature of the success integral gives $0.55522845870614357735\ldots$. On a mesh with limiting class mass $b>0$, a proposed winner of class $j$ and relative position $\xi$ must exclude earlier classes, same-class points to its left and all later arrivals to its right within that class. For $q=e^{-jbm}$ the combined same-class factor integrated over $\xi$ is $(e^{-bq}-e^{-b})/(1-q)$. Higher classes contribute the additional void exponent $-bq^{1+1/j}/(1-q^{1/j})$, as claimed. I also summed the six order weights of the three-car example by exact rational arithmetic and obtained the displayed numerators and denominator.

## 4. Signed gaps

For a stationary parent of active width $u$ the rate density of splits is $uB_0(s)e^{-su}$, where here $B_0(s)=s^2\Phi(s)^2$. Two marginally uniform children give the frozen gap density $2\int_0^R s\Phi(s)^2e^{-sG}\,ds$. Its limit at $G=1$ equals $c$ by differentiation of $s^2\Phi(s)^2$. A negative or positive signed witness in a bounded mark window needs two old proposals separated by $2+O(1/L)$. Distinct pairs give the same two-displacement bound as before. A gap actually incident to a wall costs $O(R/L)$, while the neighboring interior strip costs $O((1+D)R^2/L)$. Newly frozen gaps near one after the cutoff require a parent of length at least $2-O(1/L)$ and still incur the vanishing large-gap bound.

At time $cLm$ a positive mark $v$ remains with probability $e^{-mv}$. For threshold $x<0$ the mean number above it in the limit is $-x+1/m$. For $x\ge0$ it is $e^{-mx}/m$. The void probabilities agree with the manuscript, and the negative half is independent of the positive time marks. Converting to car-count units multiplies the limiting exponential variable by $\theta/c$.

## 5. Uniform small-gap error and the time mark

An independent calculation of the one-point rate helps check the correction. For a parent of width $u$ the favorable split length for both children to exceed $y$ is $(u-2y)_+$. Its integral against $s^2\Phi(s)^2e^{-su}\,du$ is $\Phi(s)^2e^{-2ys}$. Subtracting from the successful rate counts each creator once, even when both children qualify. The difference from the expected individual-gap count per length is $2\Lambda(y/2)-\Lambda(y)=2cy\log 2+O(y^2)$. To see the constant, the integral of $(1-e^{-2ys})/s^2$ above one is $1-e^{-2y}+2y\int_{2y}^\infty e^{-v}dv/v$. The remainder after subtracting $c/s^2$ there has finite second moment in $s$.

Set $H=1+\log L$, $R'=60\log L$ and $D=C_0\log L$. A successful start in a specified unit cell from a multi-car gap present at $R'$ entails an empty half-unit grid interval within distance two of that start. Only a bounded number of such intervals need inspection per cell. The probability is $O(L^{-30})$ and at most one success lies in the half-open cell. This handles both finite and infinite streets, regardless of the total length of the parent gap.

Write $J=y+\int_0^1\min(1,2y/u)du$. Monotonicity gives $J=O_C(1/L)$ uniformly down to arbitrarily small positive $y\le C/(L\log L)$. Early witnesses are edges at distance $1+[0,y]$. Later witnesses are old edges at distance $2+u$ carrying the split test. Two distinct early creators cannot use the same edge, since its younger endpoint is unique. Early and later distance ranges are disjoint. Distinct later creators use different gaps. Shared vertices therefore leave two freely integrated edge lengths. There is no independence assumption on the old accepted process in this bound. Uniform splits are averaged before dropping all old acceptance restrictions.

The resulting one-cell mean is $O(H^2J)$ and the ordered pair bound in length $d$ is $O((1+d)^2 H^4J^2)$. The following error budget suffices for the void probability.

| Source | Upper order |
| --- | --- |
| Two physical wall strips, including any incomplete cell | $O_C(H^3/L)$ |
| Truncation and localization summed over cells and neighbor pairs | $O(L^{-12})$ |
| Replacing counts by indicators in single cells | $O_C(H^4/L)$ |
| Products of means over dependency neighborhoods | $O_C(H^5/L)$ |
| Joint probabilities for distinct neighboring cells | $O_C(H^7/L)$ |

For the last row one may even bound each neighboring pair separately by the pair estimate for a surrounding interval of length $O(H)$, then sum over $O(LH)$ pairs. Localize to deterministic windows, using fresh fixed boundary conditions at their edges. Agreement with the full construction has failure probability $O(L^{-15})$ per cell by choosing $C_0$ sufficiently large. The localized indicators have an exact dependency graph since disjoint windows use independent inputs. The local-dependence bound for zero events has no singular factor as the mean tends to zero. This proves the requested $O_C(H^8/L)$ with slack.

Finally, on times $[L^{a_1},L^{a_2}]$ with $0<a_1<a_2<1$, integration at $y=z/(2cL\log L)$ gives limiting intensity $z(a_2-a_1)$. The total intensity converges to $z$, hence no mark mass escapes. For the mixed process use the later cutoff for both types. The only common-edge exception is a positive signed parent of a tiny child. Its expected contribution is at most

$$
CL\int_0^{K/(cL)}\min(1,2y/u)\,du
=O_{C,K}\big((1+\log\log L)/\log L\big).
$$

This tends to zero and suffices for independent limiting processes. The power error in the manuscript applies only to the marginal minimum-gap void probability, for which the common-edge exception does not arise.
