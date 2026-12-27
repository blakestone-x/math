# The actual one-dimensional Ising heat-bath coupling has a Gumbel law: killed-voter duality and a universal finite-graph extinction theorem

Private frozen author candidate, 27 December 2026. Pending two independent mathematical/source audits and renewed priority screen. No external publication or priority assurance.

## 1. Primary source, distinction, and theorem

Collevecchio, Elçi, Garoni and Weigel, *On the coupling time of the heat-bath process for the Fortuin–Kasteleyn random-cluster model*, arXiv:1705.07189, https://arxiv.org/pdf/1705.07189 (42 pages), §7.1–7.2, physical p30, Conjecture 7.1. The source studies the actual monotone common-uniform Ising heat-bath coupling from all-minus and all-plus on the d-dimensional torus. Its four statements predict off-critical mean and standard deviation proportional to the coupon collector scales, critical-scale behavior, a universal subcritical standard-deviation/relaxation-time ratio \(\pi/\sqrt6\), and a standardized Gumbel law for \(\beta<\beta_c\). For the one-dimensional nearest-neighbor zero-field Ising ring, \(\beta_c=\infty\), so all fixed finite nonnegative \(\beta\) are the off-critical regime. Its §7.4 Eq(7.4)–(7.5), p32, already gives the exact relaxation time, and Monte Carlo supports the variance assertion in d=1. This manuscript establishes the entire finite-temperature d=1 part (i),(iii),(iv), with exact constants and next-order mean. No claim about d≥2 Ising, any finite-temperature critical point, or the different FK edge heat-bath Conjectures 2.4–2.8. The exact relaxation formula is prior, not a discovery here.

Related prior: Cox–Peres–Steif, *Cutoff for the noisy voter model*, Ann. Appl. Probab. 26 (2016), arXiv:1408.5122, already identifies noisy voter dynamics on the Ising ring and proves total-variation mixing cutoff; their dual coalescing walks with rerandomization are classical. Caddeo–Lubetzky, *The noisy voter model with general initial conditions*, arXiv:2507.16188 (2025), directly uses killed coalescing random walks in the CFTP construction, and studies TV mixing and initial configurations. These are credited. TV mixing occurs at the different half-logarithmic scale and is not the grand coupling extinction time proved here. Classical Gumbel extinction of independent subcritical branching families is also prior (e.g., Windridge, arXiv:1408.4768, J. Appl. Probab. 2016; Jagers et al., *On the path to extinction*, 2007). The method here concerns dependent coalescing populations with competition between lineages, including general doubly stochastic graphs. Poisson Poincaré is classical, Last–Penrose, *Lectures on the Poisson Process* (2017), Theorem 18.7. No claim to these general tools or to the noisy-voter marginal identification alone.

Source and conventional direct author/topic/known subsequent-paper searches found no exact grand-coupling Gumbel theorem in this scope; indexed specialist registries no exact hit, not exhaustive direct access. Live GitHub main exact source ID/title searches no overlap at selection. The author is proposing a new proof and theorem, not announcing settled priority.

### Graph-level statement

Let \(V_n\) be any finite set of n vertices, and \(P_n=(p_{xy})\) any doubly stochastic transition matrix on it, not necessarily irreducible, symmetric, local, of bounded degree, or convergent as n grows. Fix constants \(a>0,\gamma\ge0\) independent of n. The killed coalescing walk system starts with one particle at every vertex. At rate \(\gamma\) each particle jumps according to \(P_n\); when it jumps to an occupied distinct vertex, the two instantly merge into one. Each particle dies at rate \(a\). A self-loop jump is null. Let \(K_n(t)\) be its particle number, \(\mathcal T_n\) the extinction time, and
\[
 c_n=\lim_{t\to\infty}\frac{e^{at}}n E K_n(t).
\]
Then the limit exists and
\[
 a/(a+2\gamma)\le c_n\le1,\qquad
 0\le \frac{e^{at}}n E K_n(t)-c_n\le(\gamma/a)e^{-at}. \tag{1}
\]
For any sequence of such vertex sets and matrices with n→∞,
\[
 a\mathcal T_n-\log(nc_n)\ \Longrightarrow\ G,\qquad
 P(G\le x)=e^{-e^{-x}}, \tag{2}
\]
with convergence of all fixed positive absolute moments and all integer moments of the centered variables. In particular
\[
 E\mathcal T_n=\frac{\log n+\log c_n+\gamma_{\rm E}+o(1)}{a},
 \quad\mathrm{Var}(\mathcal T_n)\to\frac{\pi^2}{6 a^2}. \tag{3}
\]
The same extinction distribution applies to the dual killed voter process (site copies a neighbor with rate \(\gamma p_{xy}\) and independently is reset to 0 at rate a), started from all ones. It also applies to coupling-from-the-past depth for the usual noisy-voter random mapping (replace reset by common independently chosen color) and hence to its forward grand-coupling time in law. This does not assert that the forward voter *number* has the same process law as the coalescing number.

More precisely, place one atom for each physical death (not merger) at its calendar time t transformed to \(at-\log(n c_n)\). The coalescing system's point process converges locally vaguely on \(\mathbb R\) to a Poisson point process with intensity \(e^{-x}dx\); it also converges on every right half-line \([x,\infty)\) in finite-point-process law. In particular \(K_n((\log(nc_n)+x)/a)\Rightarrow\mathrm{Poisson}(e^{-x})\), jointly at finitely many fixed x as nested remaining counts, and the last finitely many physical-death times have the corresponding ordered Poisson limits. The latter joint process statement is about the backward dependency particles/CFTP, not the forward voter population.

### Ising statement

Fix \(0\le\beta<\infty\) and put
\[
 \gamma=\tanh(2\beta),\qquad a=1-\gamma>0 .
\]
Let \(T_n\) be the source discrete random-scan common-uniform coupling time on the n-cycle (one attempted site update per step), and let \(c=c(a,\gamma,\mathbb Z)\) be the limit in (1) per-site density for killed coalescing walks on the infinite line, or equivalently the singleton killed-voter survival amplitude. We show \(c_n\to c\in[a/(a+2\gamma),1]\) for the cycles. Then
\[
 \frac{a T_n}{n}-\log n-\log c\Longrightarrow G, \tag{4}
\]
with convergence of all centered fixed moments as above. In particular
\[
 E T_n=\frac n a\big[\log n+\log c+\gamma_{\rm E}+o(1)\big],\qquad
 \sqrt{\operatorname{Var}(T_n)}\sim \frac{\pi n}{\sqrt6\,a}. \tag{5}
\]
Since coupon collector mean and standard deviation are \(\sim n\log n\) and \(\sim\pi n/\sqrt6\), Conjecture 7.1(i) holds with \(C_1(\beta,1)=C_2(\beta,1)=1/a\). The source relaxation time \(t_{\rm rel}=n/a\) gives (iii) with \(C_4=\pi/\sqrt6\); moment convergence gives the claimed mean-zero unit-variance Gumbel in (iv). The \(\beta=0\) endpoint is the classical coupon collector, \(c=1\). No assertion at \(\beta=\infty\), where the two polarized zero-temperature endpoints never couple.

## 2. Coalescing system, comparison and density

Use independent Poisson arrows \(x\to y\) at rate \(\gamma p_{xy}\) for \(x\ne y\) and kill marks at each x at rate a. The graphical map for an arrow sends the occupancy set S to the image under the deterministic vertex map \(x\mapsto y,\ z\mapsto z\) for \(z\ne x\). The kill sends x to the cemetery; all other vertices are unchanged. The composition over a time interval is a partial map from each initial site to its unique final site or the cemetery. At collisions the two images coincide and count once. This gives exactly the described killed coalescing Markov process.

For comparisons, equivalently use a collection of n independent random walks with independent Exp(a) killing lifetimes, one per initial site. Each active walk follows its preassigned trajectory until killed or colliding with another active walk. On collision discard the arriving walk and keep the resident's own trajectory, for example. Active trajectories have the correct independent fresh jump and kill clocks until meeting, by the Markov and exponential memoryless properties; a survivor has an untouched conditional future. Hence this modified system has the coalescing law and at any time its occupied sites are a subset of the positions of the original independent live walks. In particular, writing \(I_x(t)=1_{\{x\text{ occupied}\}}\), double stochasticity of the independent walk semigroup gives
\[
 E I_x(t)\le e^{-at},\qquad
 E[I_x(t)I_y(t)]\le e^{-2at}\quad(x\ne y). \tag{6}
\]
For the pair bound, independent live walks' particle counts \(L_x,L_y\) satisfy
\[
 E[L_x L_y]=e^{-2at}\sum_{i\ne j}P_t(i,x)P_t(j,y)\le e^{-2at}
\]
since a single walk cannot occupy both distinct vertices and the column sums equal one. Here \(P_t=\exp(\gamma t(P_n-I))\); killing separated as factor \(e^{-at}\). No positive/negative association assumption for the interacting configuration is needed.

The generator for particle number has drift
\[
 \frac d{dt}E K_n(t)
 =-a E K_n(t)-\gamma\sum_{x\ne y} p_{xy}E[I_x(t)I_y(t)] .
\]
The first term is physical deaths, the second mergers. Consequently \(f_n(t)=n^{-1}e^{at} E K_n(t)\) is nonincreasing from 1, and by (6)
\[
 0\le f_n(t)-\lim_{s\to\infty}f_n(s)\le \gamma\int_t^\infty e^{-au}du=(\gamma/a)e^{-at}.
\]
Also the expected number of mergers after time t, over the entire future, is bounded by
\[
 n\gamma\int_t^\infty e^{-2au}du=\frac{n\gamma}{2a}e^{-2at}. \tag{7}
\]

For a uniform positive lower bound on the limit, apply graphical time-reversal duality to a singleton. The event that site x is occupied in the coalescing system at time t from full occupancy is that the preimage of x under the time-t partial map is nonempty. Scanning the Poisson maps in reverse time, this preimage evolves as a voter set started at x: an arrow \(v\to w\) now sets the membership of v equal to that of w, other sites unchanged; kill mark makes membership zero. The time-reversed Poisson environment has the same law, including for a directed kernel because ordered arrow labels are kept. Therefore \(E I_x(t)=P_x(M_t>0)\) for the number \(M_t\) of ones in voter dynamics initially the singleton x.

For any voter configuration S, the total rate of zero-to-one voter births equals total one-to-zero voter losses, since
\[
 \sum_{v\notin S,w\in S}p_{vw}=\sum_{v\in S,w\notin S}p_{vw}
\]
by double stochasticity (each is \(|S|-\sum_{v,w\in S}p_{vw}\)). Each is at most \(|S|\). Thus \(M\) has drift \(-a M\) and square-jump rate bounded by \((a+2\gamma)M\), with M initially one. Taking expectations gives
\[
 E M_t=e^{-at},\qquad
 E M_t^2\le e^{-2at}+\frac{a+2\gamma}{a}(e^{-at}-e^{-2at})
 \le\frac{a+2\gamma}{a}e^{-at}.
\]
Paley–Zygmund/Cauchy–Schwarz yields \(P_x(M_t>0)\ge [a/(a+2\gamma)]e^{-at}\), uniformly in every vertex and graph. Summing over x proves the positive lower bound in (1). All computations so far are finite-state, with no localization issues. They already ensure extinction a.s. because \(P(K_n(t)>0)\le n e^{-at}\to0\). Thus true absorption time is finite and all moments finite for each n.

## 3. Graph-independent concentration via Poisson add-one

Let \(F=K_n(s)\) as a bounded functional of the independent marked Poisson arrows and kills on \([0,s]\). The add-one difference at a mark (time u, source x, target y for arrow or kill flag) is zero unless x is occupied just before u in the original environment. If occupied, inserting that mark changes the occupancy set immediately after u by symmetric difference of size at most 2. For the rest of the original Poisson maps, the two sets are transported by the same partial map. Their symmetric difference at time s is contained in the images of those at most two changed sites. Each changed site's trajectory has survival probability \(e^{-a(s-u)}\) in the fresh graphical environment, regardless of location; it follows one walk with independent kill rate a. This is conditional on the entire pre-u history, including changed set. The final count difference has absolute value at most the final symmetric difference size \(J\le2\), so its square is bounded by \(2J\). Conditional expected square is therefore at most \(4 e^{-a(s-u)}\) when source occupied and zero otherwise.

Combining (6) at time u gives
\[
 E[(D_{u,x,y}F)^2]\le 4e^{-au}e^{-a(s-u)}=4e^{-as}.
\]
The same bound holds for kill marks (indeed at most one changed site). Deterministic u is a Poisson a.s. non-event time; this suffices for integration and the add-one formula. The future environment independent of pre-u history is essential; no independent descendant assumption between the two changed sites is used.

The standard Poisson Poincaré inequality (Last–Penrose 2017 Thm18.7) on the marked finite-intensity space bounds variance by integrating expected squared add-one differences, and total arrow-plus-kill mark intensity per calendar unit is at most \(n(a+\gamma)\). Hence
\[
 \mathrm{Var}(K_n(s))\le4(a+\gamma) n s e^{-as}. \tag{8}
\]
This works for arbitrary doubly stochastic matrices, without geometric locality, bounded degrees, regular graph growth, any mixing-time hypothesis for underlying walks, or any spatial decorrelation assumption. It is the key to uniform growing graph sequences.

## 4. Late independent thinning and the entire extinction window

Fix \(\kappa\in(1/2,1)\), for example \(3/4\), and take the burn-in \(s_n=\kappa\log n/a\). Then \(n e^{-as_n}=n^{1-\kappa}\to\infty\). By (1),
\[
 E K_n(s_n)/(n c_n e^{-as_n})\to1
\]
uniformly over the matrices, since \(c_n\ge c_*:=a/(a+2\gamma)>0\). By (8) and Chebyshev,
\[
 K_n(s_n)/(n c_n e^{-as_n})\to1
\]
in probability. In particular for all large n, with probability at least \(1-O((\log n)n^{\kappa-1})\), the count is at least \(c_* n e^{-as_n}/2\). The constants are independent of graph.

By (7), the probability of any merger after \(s_n\) is \(O(n^{1-2\kappa})=o(1)\). Resume the independent-trajectory coupling conditional on the configuration at \(s_n\), with fresh independent walk trajectories and independent Exp(a) killing lifetimes for those \(K_n(s_n)\) particles, and discard walkers only at mergers. Except on the event of a merger after \(s_n\), the true future particle counts and physical death times are exactly those of these independent exponential lifetimes. The probability bound is unconditional, uniform and covers the entire future. Therefore it is valid for deterministic future times or any count/death statistic, without incorrectly assuming independence conditional on the absence of a merger.

Write \(b_n=\log(nc_n)\), \(t_n(x)=(b_n+x)/a\), for fixed x, which exceeds \(s_n\) eventually. In the independent continuation the number surviving to \(t_n(x)\), given \(K_n(s_n)=k\), has binomial law with parameter
\[
 p_n(x)=e^{-a(t_n(x)-s_n)}=e^{-x}e^{as_n}/(n c_n).
\]
This tends to zero, and the random binomial mean \(K_n(s_n)p_n(x)\to e^{-x}\) in probability by concentration. Consequently the count tends to Poisson(\(e^{-x}\)) (conditional probability generating functions or elementary binomial Poisson approximation; bounded functions justify taking expectation). Because the true count differs with probability o(1), the same limit applies to it. Extinction probability at that time is exactly its zero-count probability, proving (2).

For the stated stronger point-process law, the transformed independent physical death time from each of these particles has density
\[
 \frac{e^{as_n}}{n c_n}e^{-z}1_{\{z\ge as_n-b_n\}}\,dz .
\]
The lower support endpoint tends to \(-\infty\). For a nonnegative compactly supported continuous \(f\) or on a fixed right half-line with bounded support/function for which \(\int(1-e^{-f})e^{-z}dz\) finite, the conditional Laplace functional is eventually
\[
 \left(1-\frac{e^{as_n}}{n c_n}\int(1-e^{-f(z)})e^{-z}dz\right)^{K_n(s_n)}
 \longrightarrow \exp\left(-\int(1-e^{-f(z)})e^{-z}dz\right)
\]
in probability and expectation. On any fixed right half-line the total count has bounded limiting mean and the mass beyond large finite x is uniformly tight by (6). The true point process agrees with this independent continuation on an event tending to one for all transformed points to the right of any fixed lower bound: early death points are far to the left, and late merger discrepancy probability vanishes. This proves the Poisson process limit and jointly nested count laws. The last finitely many physical deaths have ordered Poisson atom limits because counts above \(-R\) can be made arbitrarily large in probability by letting R increase after n, and count above \(R\) tends to zero uniformly. In particular final extinction is a physical death, consistent with (2).

## 5. Moment convergence, including left-tail control

Set \(Y_n=a\mathcal T_n-b_n\). For \(x\ge0\), (6) gives
\[
 P(Y_n>x)\le E K_n((b_n+x)/a)\le c_*^{-1}e^{-x}
\]
for all sufficiently large n. For the lower tail, let \(t=(b_n-x)/a\). If \(t\ge s_n\), on the high-count event \(K_n(s_n)\ge c_*n e^{-as_n}/2\), the conditional independent-continuation zero probability is at most
\[
 (1-e^{-a(t-s_n)})^{K_n(s_n)}
 \le \exp[-(c_*/(2c_n))e^x]\le\exp[-c_*e^x/2].
\]
The complement high-count and collision events have total probability
\[
 B_n=O((\log n)n^{\kappa-1}+n^{1-2\kappa}).
\]
If \(0\le t<s_n\), extinction by t implies zero count at burn-in, so it has probability at most the first of the same bad-event bounds. For \(t<0\) it is impossible. Therefore uniformly in \(x\ge0\),
\[
 P(Y_n<-x)\le\exp[-c_*e^x/2]+B_n
\]
for \(x\le b_n\), and zero for \(x>b_n\). Since \(b_n\le\log n\) and \(B_n(\log n)^p\to0\) for every fixed p, these inequalities imply uniform integrability of all fixed positive powers of \(|Y_n|\) along \(n\to\infty\), by integrating tail probabilities. Equation (2) and uniform integrability yield all stated moments. In particular standard Gumbel mean \(\gamma_{\rm E}\) and variance \(\pi^2/6\) give (3). No assertion that convergence of the CDF alone would suffice for (3).

## 6. Infinite-line amplitude and cycle limit

For each fixed t, by the graphical singleton-voter identity in Section 2, cycle mean density equals survival probability of the voter set from one site. As n→∞ this converges to the singleton survival probability on \(\mathbb Z\). A direct coupling is enough: identify the cycle and line graphical environment on a ball of radius R around the initial site, with n>2R+2; disagreement can only arise from a time-ordered nearest-neighbor arrow path carrying an occupied vertex at least distance R during \([0,t]\). The probability of such a path is at most \((\gamma t)^R/R!\) using at most \(2^R\) nearest-neighbor path choices and path arrows of rate \(\gamma/2\); time ordering gives the factorial volume for distinct ordered arrow times, also valid for repeated edges by the Poisson factorial moment formula. A larger harmless constant for boundary or endpoint rounding does not change its convergence to zero. Kill marks only decrease reach. Thus take R→∞ after n; finite singleton vote-set growth is dominated by a continuous-time linear Yule process, giving the usual well-defined infinite-line graphical dynamics. The same argument applies to fixed-dimensional nearest-neighbor tori and their infinite-lattice limits with total copying rate fixed.

Let \(\rho_\infty(t)\) denote this survival probability. The uniform bounds (1) for \(f_n(t)\) pass to fixed-time infinite limit \(f_\infty(t)=e^{at}\rho_\infty(t)\): it is nonincreasing and at least \(c_*\), with limiting \(c=f_\infty(\infty)>0\) and \(f_\infty(t)-c\le(\gamma/a)e^{-at}\). For clarity, first pass the two-time inequality \(0\le f_n(t)-f_n(u)\le(\gamma/a)e^{-at}\) to n→∞ for finite u≥t, then let u→∞. Finally
\[
 |c_n-c|\le |f_n(t)-f_\infty(t)|+2(\gamma/a)e^{-at}\to0
\]
by first taking n→∞ at fixed t and then t→∞. This identifies a true graph-independent line amplitude and the limiting second-order centering constant. It is a precise probabilistic characterization, not a claim of a closed elementary expression for c.

## 7. Actual Ising common-uniform, not just a different coupling with same marginals

On the n-cycle (n≥3), write spins as \(\sigma_x\in\{-1,+1\}\). The heat-bath probability of plus at site x is
\[
 p_+(\sigma)=\frac{1+\tanh(\beta(\sigma_{x-1}+\sigma_{x+1}))}{2}
 =\frac12+\frac{\gamma}{4}(\sigma_{x-1}+\sigma_{x+1}),\quad
 \gamma=\tanh(2\beta).
\]
The last equality uses the three possible neighbor sums \(-2,0,2\), and is special to this degree-two zero-field model. The source uses the same uniform threshold for both top and bottom chains at the selected site. Since the update map is increasing for ferromagnetic \(\beta\ge0\), the all-plus and all-minus chains remain ordered, and their coalescence time equals that of the full grand coupling. Let
\[
 D_x=(\sigma_x^{\rm top}-\sigma_x^{\rm bottom})/2\in\{0,1\}.
\]
Conditional on the entire coupled history and an update at x, the chance of a new discrepancy at x is exactly the length of the difference of the two ordered threshold intervals:
\[
 P(D_x^{\rm new}=1\mid \hbox{coupled state},x)=
 p_+(\sigma^{\rm top})-p_+(\sigma^{\rm bottom})
 =\frac\gamma2(D_{x-1}+D_{x+1}).
\]
All other discrepancies are unaltered. Consequently the discrepancy vector itself is Markov: its conditional transition probabilities depend only on its own state, even though the source's uniform coupling is not literally the same random maps as the choose-neighbor noisy voter graphical coupling. Poissonizing updates at rate one per site, this Markov transition is exactly equivalent to copying a uniformly selected neighbor at rate \(\gamma\) and resetting to zero at rate \(a=1-\gamma\). It starts at all ones and empty discrepancies is absorbing. Thus the *actual source* forward coupling time equals in distribution the extinction time of the killed voter system. For any fixed t, by trailing-backward graphical ancestry of all sites, that system has no ones at time t iff no coalescing dependency path survives through its length-t slab; the reversal of independent Poisson arrow and kill times has the forward killed coalescing law of Section 2. Therefore the forward killed voter extinction and coalescing extinction distribution agree. The same is classical for forward and backward monotone coupling times in general, as noted in source §2.3. This does not equate their whole population trajectories, only the extinction law. It also justifies the graph-level noisy voter CFTP statement: a forward site depends on its original color iff its unique backward ancestry survives; any survivors distinguish at least two monochromatic starts under the ordinary copy/rerandomize common-map construction.

Section 6 yields \(c_n\to c\) for this ring. Hence the calendar-time coupling \(T_n^{\rm c}\) obeys \(aT_n^{\rm c}-\log n-\log c\Rightarrow G\) with the proved moments. The source's discrete update index \(T_n\) uses an iid uniform site choice and random threshold uniforms. Couple the independent rate-one/site clocks by using a global Poisson process rate n and iid uniform site choices. The discrete chain, including its coupling time T_n, is independent of the iid global interarrival exponentials \(E_i\) of mean one. Thus
\[
 T_n^{\rm c}=\frac1n\sum_{i=1}^{T_n}E_i.
\]
For any fixed \(p\ge1\), conditional Jensen gives \(E(T_n/n)^p\le E(T_n^{\rm c})^p=O((\log n)^p)\). For any fixed \(p\ge2\), conditional independent centered-sum moment inequality (e.g. Rosenthal) gives
\[
 E|T_n^{\rm c}-T_n/n|^p
 \le C_p n^{-p}E(T_n^{p/2}+T_n)
 =O((\log n/n)^{p/2}+\log n/n^{p-1})\to0.
\]
Tonelli/conditional expectations justify these identities even before moments are known; the continuous variable has all moments from its extinction upper tail, so the discrete also does. For orders below 2 use the L² bound. This proves the discrete normalized law and moment convergence, not simply replacement by expected event count. The standard coupon collector comparisons and the source's already exact \(t_{\rm rel}=n/a\) now give every stated finite-temperature d=1 part of Conjecture 7.1.

## 8. Scope

The graph theorem concerns fixed positive killing rate and fixed finite copying rate as n grows, not joint zero-noise scaling or arbitrary non-doubly-stochastic kernels. All finite graph statements allow varying directed matrices; the limiting amplitude need not converge and is correctly retained as \(c_n\). The Ising application uses degree two and zero field; the common-uniform discrepancy linearization is not true for generic higher degree or field and no such extension is asserted. No statement of TV mixing cutoff is new or necessary. No separate named count for each moment or Poisson consequence.
