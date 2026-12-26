# Continuum limits of attachment–grafting trees: exact Poisson–Dirichlet tilt and caterpillar endpoint

Independent internal mathematical audits passed, December 26, 2026. Priority provisional; no external peer review.

## 1. Source, statement and notation

S. Ö. Stefánsson, *Markov branching in the vertex splitting model*, J. Stat. Mech. (2012) P04018, arXiv:1103.3445, https://arxiv.org/pdf/1103.3445, §7 (PDF p17), explicitly asks to confirm that the continuum scaling-limit theory of Haas and Miermont applies to the attachment-and-grafting (AG) model introduced in that paper. This companion answers that finite-size scaling question by identifying the exact limiting dislocation measure for each nondegenerate AG parameter, plus a separate random-interval scaling law at the growing-caterpillar endpoint. It is distinct from the full quenched infinite-volume dimension result in the companion dimension manuscript. We use the source Markov branching law and the existing general scaling theorem, not claim novel general fragmentation theory.

Let \(0<\alpha<1\), \(D\in\{3,4,\ldots\}\cup\{\infty\}\), and \(\gamma\in[0,1]\), with γ active only for infinite D. Put
\[
 \eta=\begin{cases}-(1-\alpha)/(D-2),&D<\infty,\\1-\gamma,&D=\infty.\end{cases}
\]
Thus η<1 except the caterpillar endpoint D=∞, γ=0. Let T_N be the AG rooted planar tree with N edges (root convention: distinguished vertex of degree one). Equip it with graph metric and uniform probability on all N+1 vertices, and forget its planar order in the metric-space limit.

For \(\eta<1\), let \(\vartheta=1-\alpha-\eta\) and let P be the following law on decreasing unit mass partitions \(S^\downarrow=\{s_1\ge s_2\ge\cdots\ge0,\ \sum_i s_i\le1\}\):

- If \(0\le\eta<1\), \(P=\mathrm{PD}(\eta,\vartheta)\), where \(\vartheta>-\eta\).
- If η<0 (finite D), \(P\) is the law of the ranked symmetric Dirichlet distribution on D−1 coordinates with each parameter −η, padded with zeros. Equivalently the finite-atom negative-discount Poisson–Dirichlet convention \(\mathrm{PD}(\eta,-(D-1)\eta)=\mathrm{PD}(\eta,\vartheta)\).

In both cases P has sum one almost surely and \(s_1<1\) almost surely. Define the measure
\[
 \begin{split}
 C_{\alpha,\eta}&=\frac{\Gamma(1-\eta)}{\Gamma(2-\alpha-\eta)},\\
 B(s)&=1-\eta-\alpha+\alpha\sum_{i\ge1}\frac{s_i}{1-s_i},
 \qquad(s_1<1),\\
 \mathcal N_{\alpha,\eta}(ds)&=C_{\alpha,\eta}B(s)P(ds).
 \end{split}
\tag{1}
\]
It is a nonzero conservative dislocation measure with no erosion, possibly of infinite total mass, satisfying \(\int (1-s_1)\mathcal N_{\alpha,\eta}(ds)<\infty\).

**Theorem.**
1. For η<1,
\[
 (T_N,N^{-\alpha}d_{\rm gr},\rho,\mu_N)
 \ \xRightarrow[N\to\infty]{\mathrm{rooted\ GHP}}\
 \mathcal T_{\alpha,\mathcal N_{\alpha,\eta}},
\tag{2}
\]
the self-similar continuum fragmentation tree with self-similarity index −α and dislocation measure (1), in the convention of Haas–Miermont.
2. At η=1 (D=∞, γ=0), let \(D_\alpha(t)\) be the standard positive α-stable subordinator with Laplace transform \(\mathbb E e^{-sD_\alpha(t)}=e^{-t s^\alpha}\), and \(E_\alpha(u)=\inf\{t\ge0:D_\alpha(t)>u\}\) its continuous inverse, with \(E_\alpha(0)=0\). Then
\[
 (T_N,N^{-\alpha}d_{\rm gr},\rho,\mu_N)
 \ \Rightarrow\
 \left([0,E_\alpha(1)],|\cdot|,0,(E_\alpha)_\#\mathrm{Leb}_{[0,1]}\right).
\tag{3}
\]
The limiting interval generally has atoms in its probability measure. It is not claimed to be a conservative fragmentation CRT of the class in (2).
3. At α=1, the tree is a path of N edges, all admissible other parameters, so N^(-1) metric with its uniform vertex probability converges to the deterministic unit interval with Lebesgue probability. α=0 is outside the positive-index claim: the AG paper notes its preferential-attachment regime and its single-spine Theorem4.1 assumes α>0.

We prove (2) by exact finite-size split law factorization into a Poisson–Dirichlet sample and a scalar tilt and verify directly all hypotheses of the existing vertex-indexed Markov branching scaling theorem. For (3) we derive an exact iid Sibuya renewal decrement representation along the finite caterpillar's spine; the limiting measure follows from the inverse process, not from a conservative fragmentation theorem.

## 2. Reduction to vertex-indexed Markov branching

Use the original AG source's root joining operation §2 and its Markov branching (3.1). Removing the distinguished degree-one root and rooting at its neighbor yields a tree \(\widehat T_N\) with N vertices. Conditional on r subtree sizes \(n_1,\ldots,n_r\ge1\) summing to N−1, these subtrees of \(\widehat T_N\) are independent with laws \(\widehat T_{n_i}\): the corresponding T_{n_i} in the source share the removed joining-root vertex, and deleting that root in each gives the correct child subtree of n_i vertices. Thus forgetting plane order gives exactly the vertex-indexed Q-type Markov branching family in Haas–Miermont arXiv:1003.3632, §1.2.2. Its first-split distribution \(q_m\) (m=N−1) is the law of the ranked child counts divided by no factor until one explicitly embeds it in \(S^\downarrow\). For m=1 it is deterministically (1), as required by that theorem. Sorting the ordered composition does not change its probability after summing over all distinct permutations; given sorted sizes, forgetting order and using exchangeability among equal sizes retains the appropriate independent-subtree construction.

After deletion, the rooted Gromov–Hausdorff distance between the rescaled original and reduced tree is at most N^(-α): embed both in the original tree, delete a single unit edge/leaf, move the root by one unit edge. The uniform empirical probabilities agree in total variation up to at most 1/(N+1) after embedding; in particular their Prokhorov distance is at most that. Thus their rooted GHP discrepancy tends to zero. We can work with the uniformly vertex-weighted reduced tree throughout.

The first-split law for r children in ordered composition is, using total original-tree edges N and \(\eta\ne0\), exactly the original AG Proposition3.2 (3.5), equivalently Stefánsson–Zohren 1202.5388 (75):
\[
 q_{r+1}(n_1,\ldots,n_r)
 =\frac{((1-\alpha)/\eta)_{r-1}}{r!}
 \frac{\Gamma(1-\eta)\Gamma(N)}{\eta\Gamma(N-\eta)}
 \prod_{i=1}^r\frac{\eta\Gamma(n_i-\eta)}{\Gamma(1-\eta)\Gamma(n_i+1)}
 B_N(n_1,\ldots,n_r),
\tag{4}
\]
where
\[
 B_N(n)=1-\eta-\alpha+\alpha\sum_{i=1}^r\frac{n_i}{N-n_i}.
\tag{5}
\]
Rising factorials are polynomial, also at negative integer (1−α)/η when D is finite; compositions with unattainable degree have zero probability. At η=0 the limit formula follows from the finite N continuous growth transition probabilities, and is treated explicitly below. At η=1 similarly use the limit from γ>0; the first deterministic one-edge-to-two-edge growth is defined in the original model independently of any zero total weight at that initial step.

## 3. Poisson–Dirichlet factorization

Use the Ewens–Pitman sampling formula in nonnegative discount, and its finite symmetric Dirichlet version for negative discount, with discount η and concentration \(\vartheta\). Standard references: J. Pitman, *Combinatorial Stochastic Processes*, Springer Lecture Notes in Mathematics 1875 (2006), §3.2 and Theorem3.2/eq.(3.6), and Pitman–Winkel, *Spinal partitions and invariance under re-rooting of continuum random trees*, for the PD EPPF. For completeness the probability of a specified set partition of m=N−1 labels whose block sizes are \(n_1,\ldots,n_r\) is
\[
 \frac{\prod_{j=1}^{r-1}(\vartheta+j\eta)}
      {(\vartheta+1)_{m-1}}\,
 \prod_{i=1}^r (1-\eta)_{n_i-1}.
\tag{6}
\]
For η<0, put κ=−η>0 and R=D−1, so \(\vartheta=R\kappa\). The Dirichlet multinomial integral gives probability of a particular partition as \((R)_r^{\rm falling}\prod_i(\kappa)_{n_i}/(R\kappa)_m\). Cancelling the common κ factors gives exactly (6). This also shows zero probability if r>R. For η≥0 (6) is the standard Pitman EPPF, with underlying independent sampling from the paintbox masses P in §1.

Randomly order the r blocks of the sampled partition uniformly, independently of the sample. The probability of a specified ordered vector of counts is
\[
 Q_{m,\eta,\vartheta}(n)
 =\frac{m!}{r!\prod_i n_i!}
   \frac{\prod_{j=1}^{r-1}(\vartheta+j\eta)}
        {(\vartheta+1)_{m-1}}\,
   \prod_i(1-\eta)_{n_i-1}.
\tag{7}
\]
Indeed, the number of ordered set partitions with that vector of block sizes equals m!/\(\prod_i n_i!\), and each ordering of any given set partition has conditional probability 1/r!. Formula (7) therefore handles ties of block sizes without additional symmetry factors.

Our choice \(\vartheta=1-\alpha-\eta\) implies
\[
 \prod_{j=1}^{r-1}(\vartheta+j\eta)
 =\prod_{j=0}^{r-2}(1-\alpha+j\eta)
 =\eta^{r-1}((1-\alpha)/\eta)_{r-1}
\]
for η≠0 (the finite product expression is used at η=0). Also \((1-\eta)_{n_i-1}=\Gamma(n_i-\eta)/\Gamma(1-\eta)\), and \((\vartheta+1)_{m-1}=\Gamma(m+\vartheta)/\Gamma(1+\vartheta)=\Gamma(N-\alpha-\eta)/\Gamma(2-\alpha-\eta)\). Inserting this in (7) and comparing with (4) proves, exactly for every N≥2 and ordered composition,
\[
 q_{r+1}(n)=C_N B_N(n)Q_{N-1,\eta,\vartheta}(n),\qquad
 C_N=\frac{\Gamma(1-\eta)\Gamma(N-\alpha-\eta)}
            {\Gamma(2-\alpha-\eta)\Gamma(N-\eta)}.
\tag{8}
\]
This identity includes η=0 by continuity: the polynomial finite product tends to (1−α)^{r−1}, the Gamma factors are finite, and the original q_{r+1} has exact continuous limit because finite-size AG laws are built by finitely many continuous growth transitions; the initial single-edge growth is deterministic. Equivalently its explicit zero-eta split law is
\(q_{r+1}(n)= (1-\alpha)^{r-1}B_N(n)/(r!\prod_i n_i)\).
For negative discount the polynomial interpretation avoids any ambiguous quotient at Gamma poles. The parameter restrictions imply \(2-\alpha-\eta>0\) and N−α−η>0 for N≥2; hence all scalar normalizers in (8) are positive and finite.

By Gamma ratios, \(N^\alpha C_N\to C_{\alpha,\eta}\) in (1).

## 4. Convergence of weighted first-split measures

Let \(m=N-1\). Under the paintbox law P, take iid samples from its masses and let \(s^{(m)}\) be the sampled block counts, ranked and divided by m. Conditional on the masses, empirical frequencies converge almost surely in \(\ell^1\) to the masses: for finitely many labels use the strong law and control the remaining total mass by choosing a sufficiently large finite set. Decreasing rearrangement preserves this convergence, since sorting is nonexpansive in \(\ell^1\) for nonnegative summable lists (the finite inequality follows by exchanging reversed ranks, then truncate). Thus \(s^{(m)}\to S\) almost surely in \(\ell^1\), where \(S\sim P\), \(\sum_i S_i=1\) and \(S_1<1\) a.s. For nonnegative discount PD, the stick-breaking GEM representation has strictly positive first two masses and total one almost surely; for finite Dirichlet, all D−1≥2 coordinates are positive a.s. The placement of sampled blocks in random order does not matter after ranking.

For any unit mass partition \(s\) obtained from m counts, (5) rewrites
\[
 B_N(s)=1-\eta-\alpha+
       \alpha\sum_i\frac{s_i}{1+1/m-s_i}.
\tag{9}
\]
Since \(\sum_i s_i=1\), \(B_N(s)\ge1-\eta-\alpha/N>0\) eventually. Crucially,
\[
 0\le (1-s_1)B_N(s)
 \le |1-\eta-\alpha|+\alpha
\tag{10}
\]
for all sufficiently large N and all compositions. This follows from \((1-s_1)/(1+1/m-s_i)\le1\) and \(\sum_i s_i=1\), including the trivial split s_1=1 (whose weighted value is zero).

Almost surely \(S_1<1\). Consequently for sufficiently large m along each convergent sample, all \(s_i^{(m)}\le1-\delta\) for some sample-dependent δ>0. On that interval the function \(v/(1-v)\) is Lipschitz and vanishes at zero. The difference made by replacing \(1+1/m-v\) by \(1-v\) in each denominator summed over i is at most C_\delta/m because \(\sum_i s_i^{(m)}=1\). It follows from \(\ell^1\) convergence that \(B_N(s^{(m)})\to B(S)\) almost surely. For every bounded continuous f on \(S^\downarrow\) in the topology of the Haas–Miermont theorem (coordinate convergence, weaker than \(\ell^1\)),
\[
 \begin{aligned}
 &m^\alpha\int f(s)(1-s_1)\bar q_m(ds)\\
 &\qquad =m^\alpha C_{m+1}
   \mathbb E_{P,\mathrm{sampling}}\big[
       f(s^{(m)})(1-s_1^{(m)})B_{m+1}(s^{(m)})\big]\\
 &\qquad \longrightarrow C_{\alpha,\eta}
       \mathbb E_P[f(S)(1-S_1)B(S)]
       =\int f(s)(1-s_1)\mathcal N_{\alpha,\eta}(ds),
 \end{aligned}
\tag{11}
\]
where \(\bar q_m\) is the law of the ranked AG split proportions, and the limit follows by dominated convergence using (10). This is exactly finite-measure weak convergence, including convergence of total masses (f=1) and no need for any unweighted split-law convergence at the trivial partition.

We verify the remaining dislocation hypotheses, not merely assume them. For a unit mass sequence s with \(s_1<1\),
\(\sum_i s_i/(1-s_i)\ge\sum_i s_i=1\); thus \(B(s)\ge1-\eta>0\). The measure in (1) is nonnegative, nonzero and σ-finite: on \(\{s_1\le1-\varepsilon\}\) the sum is at most 1/ε, and the union of these sets has full P mass. It gives zero mass to the trivial sequence (1,0,...) and to \(\sum s_i<1\), by the paintbox support. The same inequality as (10) in the limit gives \(\int(1-s_1)\mathcal N_{\alpha,\eta}(ds)\le C_{\alpha,\eta}(|1-\eta-\alpha|+\alpha)<\infty\). The integral is strictly positive because the weighted density is strictly positive P-a.s.

This gives a valid conservative fragmentation pair \((-\alpha,\mathcal N_{\alpha,\eta})\), with no erosion, exactly in Haas–Miermont's definition §1.4. Their main assumption (H), arXiv:1003.3632 §1.5 (3), is convergence (11) with exponent γ=α and slowly varying function ℓ≡1. Their Theorem6 on the next lines applies to vertex-indexed Q^q_N, \(0<\gamma<1\) (ours \(0<\alpha<1\)), with uniform vertex probability and rooted GHP convergence after metric scaling \(1/(N^\gamma\ell(N))\). All conditions now checked, including q1((1))=1 from §2. Theorem6 proves (2) for the reduced tree and hence the original.

The same convergence (11) also implies the simpler macroscopic split condition used in the companion dimension proof: choose a small δ>0 such that the limit weighted measure assigns positive mass to \(s_1<1-\delta\); this follows from P-a.s. \(s_1<1\) and B>0, using a countable union. On such a set one obtains a probability lower bound of order m^(−α) by weak convergence (open-set lower bound) and the fact \(1-s_1\le1\). Thus the exact tilt gives a unified alternative to the direct split-probability estimates in all η<1 regimes. Existing general height-moment method is credited to Haas–Miermont Lemma33, not claimed novel; the specific AG tilt and scaling identification are the new candidate.

## 5. The caterpillar endpoint: an exact renewal path

Assume η=1, \(0<\alpha<1\); write θ=1−α. For each fixed N≥3, take η→1 from below in the original split law (4). This limit is justified by finite-N continuity of the growth rule as above; from N≥2 the total weight denominator \(n-\eta\) remains positive as η→1, and the initial transition is deterministic even at η=1.

The product factors in (4) satisfy \(p_1(\eta)=\eta\to1\) and, for fixed j≥2, \(p_j(\eta)=\eta\Gamma(j-\eta)/(\Gamma(1-\eta)\Gamma(j+1))\sim(1-\eta)/[j(j-1)]\). Also \(\Gamma(1-\eta)\Gamma(N)/(\eta\Gamma(N-\eta))\sim(N-1)/(1-\eta)\). Thus any composition with at least two children of size ≥2 has probability tending to zero. Consider \(r\le N-2\), one large child of size \(q=N-r\ge2\), and r−1 children of size one. The bracket limit in (5) simplifies exactly to
\[
 \alpha\left[-1+\frac{q}{r}+\frac{r-1}{N-1}\right]
   =\frac{\alpha q(q-1)}{r(N-1)}.
\]
The combined prefactor and child product outside the rising factorial in (4) tends to \((N-1)/(q(q-1))\). Hence the probability of each specified ordered composition with that one large child is
\[
 \frac{\alpha(\theta)_{r-1}}{r!\,r}.
\]
Summing over its r possible positions, the probability of this multiset of children is
\[
 p_r^{(\alpha)}=\frac{\alpha(1-\alpha)_{r-1}}{r!},
 \qquad 1\le r\le N-2.
\tag{12}
\]
All remaining probability is the unique all-leaves composition with r=N−1; its probability is \(\sum_{j\ge N-1}p_j^{(\alpha)}\) because the Sibuya masses (12) sum to1. At N=2 that terminal all-leaves split is deterministic. This derives the precise law, including all endpoint terms, without assuming a heuristic spine.

After dropping the original degree-one root, Markov branching now gives the following exact construction up to planar order. At a current rooted subtree of n≥2 vertices, draw an independent Sibuya(α) positive integer J with masses (12). If J≤n−2, attach J−1 side leaves at the current root and continue along its single remaining large child of size n−J vertices. The root and its side leaves occupy exactly J vertices of the original N-vertex reduced tree. If J≥n−1, attach n−1 leaves and finish; this entire terminal group occupies the remaining n vertices. Independence of successive J is legitimate because the continuing subtree has law \(\widehat T_{n-J}\) conditionally on the split, with the same recursion. This agrees with the known caterpillar geometry of original AG Theorem4.1 discussion, but identifies its exact finite-size decrement law.

Let \(J_i\) be iid Sibuya(α), \(S_0=0,S_j=\sum_{i=1}^j J_i\) and \(\tau_{N-1}=\min\{j:S_j\ge N-1\}\). The spine consists of vertices at graph depths \(0,\ldots,\tau_{N-1}-1\) (one may optionally extend to a terminal leaf; difference one edge). For each j<τ, the mass of all vertices projecting to depth j−1 is J_j/N; the terminal mass is \((N-S_{\tau-1})/N\). Every point is within one edge of this spine interval, and projection moves the uniform vertex measure by at most one edge. The rescaled metric space and its projection therefore have rooted GHP distance at most a constant times N^(-α) (if using graph vertex metric, fill the line edges; added points are within half a scaled edge).

Define \(\tau_N=\min\{j:S_j\ge N\}\). Since J_i≥1, \(\tau_N-\tau_{N-1}\in\{0,1\}\). On \((0,1]\) define the step inverse
\[
 E_N(u)=N^{-\alpha}\min\{j:S_j\ge Nu\},\qquad E_N(0)=0.
\tag{13}
\]
Its pushforward of unit Lebesgue measure places mass \(\min(J_j,N-S_{j-1})/N\) at position \(j/N^\alpha\), for \(j\le\tau_N\). Compare this probability with the projected spine probability above in the common real line. All nonterminal masses are shifted by exactly one step (from j−1 to j); when τ_N=τ_{N-1}, terminal mass is shifted by one as well; when τ_N=τ_{N-1}+1 the remaining one vertex's mass is shifted by at most two steps. Indeed the latter case requires integer \(S_{\tau_{N-1}}=N-1\). Thus there is a coupling of the two probabilities whose positional discrepancy is at most \(2N^{-\alpha}\). Their interval lengths also differ by at most \(2N^{-\alpha}\), and their roots agree at zero. It follows that the rescaled reduced caterpillar and \(([0,E_N(1)],|\cdot|,0,(E_N)_\#\mathrm{Leb})\) have rooted GHP distance tending deterministically to zero.

## 6. Inverse-stable limit of the renewal representation

The Sibuya generating function is \(1-(1-z)^\alpha\). Hence for every s>0,
\[
 \mathbb E e^{-sJ_1/N}=1-(1-e^{-s/N})^\alpha,\qquad
 N^\alpha(1-\mathbb E e^{-sJ_1/N})\to s^\alpha.
\tag{14}
\]
Independent increments and (14) imply finite-dimensional convergence of \(\big(N^{-1}S_{\lfloor N^\alpha t\rfloor}\big)_{t\ge0}\) to \(D_\alpha(t)\), the subordinator with Laplace exponent s^α. For example joint increments over finite deterministic time intervals are independent and their Laplace transforms converge separately to those of the corresponding stable increments. The positive α-stable subordinator is almost surely strictly increasing (its Lévy measure has infinite mass) and tends to infinity; its value at any positive deterministic time has a continuous density (standard positive stable law). These facts imply its inverse \(E_\alpha\) is continuous on [0,∞): a jump of the inverse would require a time interval on which the original function is constant; strict increase rules this out. Right continuity of the original at zero and at all times, and unboundedness, ensure the inverse is well defined and finite, with \(E_\alpha(0)=0\). Flat portions in the inverse caused by jumps of the subordinator do not violate continuity.

For fixed u>0 and t>0,
\[
 \{E_N(u)\le t\}
 =\{S_{\lfloor N^\alpha t\rfloor}\ge Nu\}.
\tag{15}
\]
Joint versions at finitely many u,t and the preceding finite-dimensional convergence give joint cdf convergence to the inverse-stable process. Indeed each threshold boundary \(D_\alpha(t)=u\) has probability zero; \(\{E_\alpha(u)\le t\}\) agrees almost surely with \(\{D_\alpha(t)\ge u\}\) at such deterministic t,u (any equality event harmless). At u=0 both processes are zero. Times t=0 pose no issue for u>0 because E_\alpha(u)>0 a.s. Thus all inverse-process finite-dimensional distributions converge on [0,1].

For clarity, inverse convergence holds in the uniform path metric despite E_N being step functions. Interpolate the function E_N at the jumps over u-grid of mesh 1/N (linear on each such interval with values E_N at the grid endpoints). The staircase is constant between successive grid endpoints except its value at zero, since S_j are integers. Consecutive u-grid values differ by at most \(N^{-\alpha}\), as J≥1; hence interpolation differs uniformly by at most \(N^{-\alpha}\). Both versions nondecreasing. For a deterministic grid of u mesh 1/L, their modulus on intervals of size ≤1/L is bounded by the maximum difference of grid values two steps apart plus this vanishing error. Finite-dimensional convergence bounds the limiting probability that this maximum exceeds any fixed ε by the corresponding probability for continuous E_\alpha (with a slightly lower threshold if necessary). As L→∞ that probability tends to zero by almost-sure uniform continuity. Their endpoints are tight by finite-dimensional convergence at u=1. This proves tightness of the interpolated processes in the uniform topology and convergence to E_\alpha, whose finite-dimensional distributions determine its continuous law; the original E_N are uniformly close. This is a self-contained inverse functional convergence argument from (14), avoiding invoking J1 convergence of the direct subordinator where not needed.

Under uniform path convergence, interval lengths \(E_N(1)\to E_\alpha(1)\), and the measures obtained by pushing Lebesgue forward under E_N converge weakly, with explicit same-u coupling bounded by the uniform path discrepancy. Thus the compact rooted interval metric-measure spaces converge in rooted GHP; apply this continuous mapping to the limiting random inverse paths using the interpolated version and the vanishing uniform discrepancy. Together with §5 and §2 this proves (3).

The endpoint α=1 was already identified by the AG source as a growing linear graph, and uniform vertex measure on its unit-length rescaled path converges immediately to unit Lebesgue probability.

## 7. Scope and prior checks

Primary AG arXiv:1103.3445 §7 continuum scaling question and its model distinction from Chen–Ford–Winkel's α−γ model directly checked (the latter adds leaves by a different growth rule and is not assumed equal); original §2(2.3)–(2.5) root and growth rules, Proposition3.2 (3.5) first split and Theorem4.1 caterpillar geometry also checked. Exact HM arXiv:1003.3632 §1.2.2 vertex-indexed family, §1.4 conservative dislocation definition, §1.5 (H) and Theorem6 PDF p13 checked directly. Their Lemma33 pp45–48 provides a prior polynomial height-tail method under scaling; no novelty for that. Pitman's EPPF and standard paintbox and Dirichlet constructions are prior; finite-discount factorization above is the explicit AG use. Chen–Winkel, Restricted exchangeable partitions and embedding of associated hierarchies in continuum random trees, Proposition 8 and Corollary 9 (https://www.stats.ox.ac.uk/~winkel/winkel16e.pdf), gives related skewed Poisson–Dirichlet continuum dislocation laws in the different α–γ growth model; such tilting concepts are prior and some special limiting laws may coincide. Standard inverse renewal functional scaling is prior in Meerschaert–Scheffler (2004), https://www.stt.msu.edu/~mcubed/limitctrw.pdf. Standard Sibuya/stable subordinator laws and inverse process tools are classical; the finite AG cutter law (12) and resulting endpoint metric-measure identification are the distinct candidate contribution.

Conventional targeted literature queries for exact AG source IDs, AG continuum scaling limit, Haas–Miermont AG, Poisson–Dirichlet AG/attachment–grafting, caterpillar renewal inverse stable and source author page (December26, 2026) gave original sources, related but different α−γ/Ford scaling papers, preferential attachment split trees and other Poisson–Dirichlet applications, no matching AG-specific all-parameter scaling identification. Specialist priority screen remains provisional. No external review or formal machine verification. An earlier equivalent calculation, if found, must be credited; the new theorem relies essentially on existing general scaling and exchangeable-partition theory. No claim for α=0 or for the general vertex splitting model absent Markov branching, nor for planar-order convergence or infinite-volume scaling limits.

