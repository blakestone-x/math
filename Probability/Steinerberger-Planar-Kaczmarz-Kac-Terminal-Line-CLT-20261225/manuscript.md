# Terminal line multiplicities in the planar Kaczmarz–Kac walk: Gaussian fluctuations and asymptotically optimal conditioning

Internally reviewed companion manuscript, December 25, 2026. Both independent mathematical cold audits passed on the exact initial candidate (16,444 bytes; SHA-256 1a585701a8d391a512e71ffa64e6cf49090138247bc3ce137c9f8b8271d3a420). Receipts: Steinerberger-Planar-Kaczmarz-Kac-Walk-Terminal-Multiplicity-Geometry-Independent-Cold-Audit-20261225.md and Steinerberger-Planar-Kaczmarz-Terminal-Orthogonal-Line-CLT-Independent-Recovery4-Cold-Audit-20261225.md. This revision adds reviewed status and clarifies one integer boundary and its time-zero crossing, without changing the main theorem or proof mechanism. The original planar clustering and kinetic questions have prior solutions; this manuscript addresses a distinct statistic not supplied by those solutions. No human referee acceptance or established priority is asserted.

## 1. Source, prior, and theorem

Stefan Steinerberger, *Kaczmarz Kac Walk*, arXiv:2411.06614, §2.3, and *Some Open Problems*, updated March 31, 2026, §56, ask about the long-time behavior of the overdetermined planar row walk. Each step chooses an ordered pair i≠j uniformly, projects the unit row A_j onto the line perpendicular to A_i, normalizes, and leaves A_j unchanged if A_j=±A_i. The author's planar clustering and kinetic analysis questions are already answered in two prior papers by Zixuan He [2,3] in December 2026. In particular [2] proves exact finite absorption, the voter quotient, winning frame and consensus clock laws, and explicitly does not give the terminal signed multiplicities within the winning frame; [3] treats the printed and corrected angular equations and their limiting laws. We credit those results and do not duplicate or claim novelty for planar clustering or the mean-field correction.

This note determines the leading Gaussian fluctuations of the terminal multiplicities of the two **unoriented orthogonal lines** in the randomly selected winning frame (summing the counts on both antipodal signs of each line), and thereby the singular values and condition-number fluctuations. We do not claim the four separately oriented cluster-count laws.

Suppose m≥2 initially unit row vectors in R² have pairwise distinct frames, where a frame is the unordered pair consisting of the span of the vector and its orthogonal line. This is satisfied almost surely by independent initial angles from any atomless distribution on the circle. Consider the exact arithmetic walk, not a floating-point implementation. At the almost surely finite frame-consensus time, let J identify the winning original frame. Use the line of its original row as the plus line, and the perpendicular line as the minus line. Let N_+,N_- be the terminal number of rows on those two lines, and put D=N_+−N_-, N_++N_-=m.

**Theorem.** Under these hypotheses, as m→∞,
\[
 \frac{D}{\sqrt m}\ \Rightarrow\ \mathcal N(0,1/2),\qquad
 \frac{\mathbb E[D]}{\sqrt m}\to0,\quad \frac{\mathbb E[D^2]}m\to1/2.
 \tag{1}
\]
These conclusions hold conditional on the fixation of any specified original label; the conditional law does not depend on which label or the initial distinct frame angles. Consequently the same conclusions hold unconditionally. In particular
\[
 \sqrt m\left(\frac{N_+}{m}-\frac12\right)
       \Rightarrow \mathcal N(0,1/8).
\]
Let κ_m be the ratio of largest to smallest singular value of the terminal m×2 row matrix. Then
\[
 \kappa_m\to1\quad\text{in probability},\qquad
 \sqrt m(\kappa_m-1)\Rightarrow |Z|,\quad Z\sim\mathcal N(0,1/2). \tag{2}
\]
Thus the exact arithmetic planar row walk, with generic initial frames, produces an asymptotically optimally conditioned overdetermined system, with a sharp fluctuation scale. Equation (1) concerns the imbalance only; no convergence of moments of the rescaled condition number is asserted. No assumption about iid initial angles is needed apart from distinct frames.

A similar theorem holds when a specified class has an arbitrary initial count below m−m^{3/4} and we condition on its fixation, with arbitrary orientations in that class (using either of the two lines to define plus). The proof below makes this extension explicit, but cannot apply to classes initially at or extremely near consensus with an arbitrary highly imbalanced multiplicity, and no such claim is made.

## 2. From the prior voter quotient to a conditioned imbalance chain

A frame is unchanged when the source and target rows already lie in the same frame: parallel rows cause a skip and perpendicular rows are unchanged by the projection. When the frames differ, the target row after projection lies on the source row's perpendicular line, and hence adopts the source frame. Thus the frame classes evolve exactly as the classical neutral complete-graph voter chain, as in [2]. In particular, frame consensus occurs almost surely and the fixation chance of a given frame is its initial count divided by m (bounded martingale of class count, or classical voter duality). For completeness absorption at one frame follows because from any finite configuration there is positive probability at least \([m(m-1)]^{-(m-1)}\) of repeatedly selecting one fixed source and all other rows as successive targets, thereby reaching one frame; geometric repetition proves almost sure absorption. Once all rows lie in the same frame their actual vectors are all unchanged by every subsequent update. If initial rank is two (true for pairwise distinct frames), rank stays two, since each non-skipped normalized row replacement is an invertible linear row operation. Thus both lines remain occupied at frame consensus.

Fix a specified original frame and condition on its eventual fixation. Ignore all steps at which the size of this frame does not change; these cannot change its line counts either. Let K be its size, and D the plus-line count minus minus-line count within it. Before conditioning, the embedded active size chain is the simple symmetric nearest-neighbor random walk between 0 and m, since the probabilities of a cross-frame arrow into or out of this class are both K(m−K)/[m(m−1)]. Its chance of eventual fixation is K/m. Consequently the conditioned active size process K_j starts at K_0=1 in the pairwise distinct case and has transitions
\[
 \mathbb P(K_{j+1}=k+1\mid K_j=k)
    =\frac{k+1}{2k},\quad
 \mathbb P(K_{j+1}=k-1\mid K_j=k)
    =\frac{k-1}{2k},\quad 1\le k<m. \tag{3}
\]
This is the Doob h-transform by h(k)=k/m, stopped at m. The conditioning depends only on size, not orientation. Let \(\mathcal T=\inf\{j:K_j=m\}\).

On a birth of a class member, the source is uniform among the K current members; the new member is on the opposite line from its source. On a death, the removed row is also uniform among the K members. Thus in both cases D changes by minus the sign of a uniform member, with plus-members assigned sign+1 and minus-members sign−1. Given K=k, D=d, and either size transition,
\[
 \begin{split}
 &\mathbb P(D'\!-\!D=1)=\frac{k-d}{2k},\qquad
 \mathbb P(D'\!-\!D=-1)=\frac{k+d}{2k},\\
 &\mathbb E(D'\!-\!D)=-d/k,\qquad
 \mathbb E(D'^2)=(1-2/k)d^2+1. \tag{4}
 \end{split}
\]
The distributions of size transitions depend only on K, both before and after conditioning on fixation. Therefore (4) remains the exact conditional transition law for D given the **entire** realized K path up to fixation. Formally the joint transition factors as the kernel of K times the kernel of the D increment given (K,D), independent of the choice of up/down (the allowed range of D' is automatically correct). Factor the finite path likelihood accordingly. Subsequent K-transition probabilities depend only on K, so conditioning on the size path and its terminal time cancels the K factors and does not anticipate any D transition. This allows a weighted martingale argument at the random terminal time by first conditioning on the size trajectory.

## 3. The final size path stays close to m for many active updates

We show that, with probability \(1-o(m^{-1})\) under the conditioned size law, the last
\[
 L=\lceil m(\log m)^2\rceil
\]
active updates occur while K lies in \([m-w,m]\), where \(w=\lceil m^{3/4}\rceil\), and \(\mathcal T\ge L\). All estimates are for sufficiently large m, so w<m/2.

The conditioned drift from (3) is \(E(K_{j+1}-K_j\mid K_j=k)=1/k\). Hence before absorption
\[
 E(K_{j+1}^2-K_j^2\mid K_j=k)=2k/k+1=3.
\]
Applying this identity to the process stopped at \(\mathcal T\wedge n\) gives \(E(\mathcal T\wedge n)\le m^2/3\), uniformly in n and initial size. Letting n→∞ gives \(E\mathcal T\le m^2/3\), and in fact \(E\mathcal T=(m^2-K_0^2)/3\) by bounded convergence. In particular \(\mathbb P(\mathcal T>m^5)=O(m^{-3})\).

Assume K_0≤m-w, as is true for the all-distinct initial case and for any integer initial count below m−m^{3/4}. If \(\mathcal T<L\), or if one of the last L active times has K<m-w, then some upward crossing from level m-w to m occurs within L steps after a time at level m-w, while remaining at least m-w after that starting time. To see this, take the last visit to level m-w before fixation that is followed by an excursion reaching m without going below m-w. There is such a visit because jumps are nearest-neighbor and K_0≤m-w; if the initial size equals the threshold, the visit may be at time zero. If a below-threshold time occurs in the final window, that last entry also lies within the window. If the total time is shorter than L, the crossing is likewise within L.

For each fixed possible starting index a≤m^5, conditional on K_a=m-w, stop the subsequent K process at the first exit below m-w or absorption, and otherwise after L steps. While not stopped, its conditional increment drift is at most \(1/(m-w)\le2/m\). Center each increment by its conditional mean to obtain a martingale with increments bounded in absolute value by two. To reach m from m-w within L while staying in the interval, that martingale must attain at least \(w-2L/m\ge w/2\) for large m. The bounded-increment maximal Azuma inequality gives probability at most \(\exp(-c w^2/L)\) for an absolute c>0. This bound applies uniformly conditional on the information up to a. Union over at most m^5+1 starting positions and add the probability of total time beyond m^5. We conclude
\[
 \mathbb P\!\left(\mathcal T<L\ \text{or}\ 
       \min_{\mathcal T-L\le j\le\mathcal T}K_j<m-w\right)
 \le O(m^{-3})+(m^5+1)e^{-c w^2/L}=O(m^{-3}), \tag{5}
\]
since \(w^2/L\) grows as \(\sqrt m/(\log m)^2\), faster than log m. Call the complementary event the good size path event. The estimate applies uniformly over every allowed initial size below m-w.

## 4. Weighted martingale central limit theorem on the good size paths

Condition on an arbitrary deterministic good size path. Relabel its last L active transitions by j=0,…,L−1, with sizes k_j in [m−w,m−1], and imbalance process d_j with initial |d_0|≤m. We write (4) as
\[
 d_{j+1}=(1-1/k_j)d_j+\eta_{j+1},\quad
 E(\eta_{j+1}\mid\mathcal F_j)=0,\quad
 |\eta_{j+1}|\le2,\quad
 E(\eta_{j+1}^2\mid\mathcal F_j)=1-d_j^2/k_j^2. \tag{6}
\]
The filtration here is that of the imbalance conditional on this size path. Its initial distribution can be arbitrary subject to the bound; all subsequent estimates are uniform. Iteration yields
\[
 d_L=A d_0+\sum_{j=0}^{L-1}a_j\eta_{j+1},\quad
 A=\prod_{j=0}^{L-1}(1-1/k_j),\quad
 a_j=\prod_{u=j+1}^{L-1}(1-1/k_u). \tag{7}
\]
These weights are deterministic after path conditioning. The initial term is bounded by \(m(1-1/m)^L\le m e^{-L/m}\), which is o(√m) and indeed negligible in all polynomial scales. For the weights,
\[
 (1-1/(m-w))^{L-1-j}\le a_j\le(1-1/m)^{L-1-j}.
\]
The sums of squares of these two geometric bounds, divided by m, both tend to 1/2 since w/m→0 and L/m→∞. Thus uniformly over good paths,
\[
 \frac1m\sum_{j=0}^{L-1}a_j^2\to1/2. \tag{8}
\]
The conditional variance of the scaled martingale sum from (7) is
\[
 V_m=\frac1m\sum_j a_j^2(1-d_j^2/k_j^2).
\]
We show the correction tends to zero in conditional L^1, uniformly. The second moment recursion in (4), using \(k_j\ge m-w\ge2\) and \(k_j\le m\), gives
\[
 E d_j^2\le (1-2/m)^j m^2+m/2. \tag{9}
\]
For the second summand \(m/2\), the expected correction is at most
\[
 \frac{m}{2(m-w)^2}\cdot\frac1m\sum_j a_j^2=O(1/m).
\]
For the first summand in (9), use \(a_j^2\le(1-1/m)^{2(L-1-j)}\le e^{-2(L-1-j)/m}\) and \((1-2/m)^j\le e^{-2j/m}\). The expected correction is bounded by
\[
 \frac1m\frac{m^2}{(m-w)^2}L e^{-2(L-1)/m}=o(1).
\]
Hence \(V_m\to1/2\) in conditional L^1, by (8), uniformly over all good paths and initial imbalance laws.

The martingale array in (7) normalized by √m has increments bounded by \(2/\sqrt m\), so the conditional Lindeberg condition is automatic. The standard martingale triangular-array central limit theorem gives convergence to \(\mathcal N(0,1/2)\) for any sequence of deterministic good paths and allowed initial laws, together with bracket convergence as just proved. This implies uniform convergence of expectations of each bounded continuous test function over those paths and initial laws: otherwise a sequence of counterexamples would still obey the same martingale CLT. Similarly, the normalized martingale sum has second moment \(E V_m\to1/2\) uniformly by martingale orthogonality. The initial term in (7) vanishes uniformly in L² after normalization, so the same CLT, first and second moment statements hold for d_L/√m along every good path.

By (5), the bad paths have probability O(m^-3); since terminal |D|≤m deterministically, they contribute at most \(m\,O(m^{-3})=o(1)\) to E[D²/m], and negligible normalized means. Integrating over all conditioned paths proves (1), including its moment assertions. The conditional path kernels and estimates are independent of the initial frame angles, so for pairwise distinct frames these results are identical for every specified winning label. Mixing over the winning labels preserves them. For a general specified initially smaller class as in the theorem, the same proof applies with arbitrary D_0 and the appropriate initial K_0.

## 5. Singular values

At absorption, in the orthonormal coordinate basis of the winning frame, every unit row lies exactly on one of the two coordinate axes with arbitrary sign. The matrix A^T A is diagonal with entries N_+,N_-. The singular values are therefore their square roots, and since the rank is two,
\[
 \kappa_m=\sqrt{\frac{m+|D|}{m-|D|}}.
\]
By (1), |D|/m tends to zero in probability and |D|/√m has the half-normal weak limit. The expansion \( \sqrt{(1+x)/(1-x)}=1+x+O(x^2)\) at zero, applied on the events x=|D|/m≤1/2 (probability tending to one), proves (2). This conclusion answers the terminal conditioning statistic, distinct from the earlier frame-location and absorption-clock theory. It neither asserts an exact finite-m multiplicity law nor mistakes the unoriented line masses for the four separate signed angular masses.

## 6. Prior and scope

[1] S. Steinerberger, *Kaczmarz Kac Walk*, arXiv:2411.06614v1 (November 10, 2024), https://arxiv.org/abs/2411.06614 ; see physical pp2,6,9–10, exact algorithm and planar discussion. His *Some Open Problems*, updated March 31, 2026, §56, https://faculty.washington.edu/steinerb/openproblems.pdf further highlights this planar observation and kinetic question. The square/full-column-rank convergence problem has separate results, including Shah and Detharega arXiv:2411.16101, credited in the source's update. We do not address dimensions n≥3 or square-matrix convergence.

[2] Zixuan He, *Finite absorption and clocks of Kaczmarz–Kac row walks*, WRS-P005177-v1, December 10, 2026, https://worldresearchstate.com/research/papers/WRS-P005177/v/1/ . Direct prior comparison by another worker confirms its exact frame voter quotient, joint consensus/winning-frame law, absorption-time scale and corrected kinetic equation. It explicitly does not provide signed multiplicities within the winning frame. We use its quotient as known and make no claim to have first solved the finite clustering or consensus-time problem.

[3] Zixuan He, *Exact nonlinear relaxation of two planar Kaczmarz angular laws*, WRS-P004538-v1, December 10, 2026, https://worldresearchstate.com/research/papers/WRS-P004538/v/1/ . Prior full analysis of the printed and corrected mean-field PDE, no singularity from bounded density, and sharp relaxation results. This paper does not treat those already answered questions.

The new candidate scope is the terminal unoriented-line count imbalance CLT, linear variance and rescaled condition number. Direct WRS comparison of the original source and these prior works confirms their different stated scope; indexed searches for planar Kaczmarz–Kac voter multiplicity CLT and related singular-value law produced no matching theorem. Priority remains provisional; two independent internal mathematical audits passed, as recorded above. No human review, machine-checked proof, or practical floating-point performance claim.
