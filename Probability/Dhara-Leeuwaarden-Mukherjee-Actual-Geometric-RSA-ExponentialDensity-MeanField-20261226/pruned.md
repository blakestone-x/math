# Pruned chronological ancestor exploration: actual geometric adsorption mean-field law up to exponentially increasing mean degree

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [pruned-probability-audit.md](pruned-probability-audit.md), [geometry-audit.md](geometry-audit.md). Frozen pre-status SHA-256 f8cff2cbaf6c186ecc4f242bfe3bedce94fd5b384a080cbf77fbf8d6a7ce0b96. Historical candidate wording describes the pre-audit state. Prior literature explicitly credited; research priority remains provisional. No external peer review or full Lean proof claim. See [priority review](priority-screen.md). 

Candidate companion, 26 December 2026. Same Dhara–van Leeuwaarden–Mukherjee finite-input geometric RSA program, source arXiv:1611.05019, DOI10.1007/s10955-018-2019-8. Preserve linear-density manuscript separately. This is an actual stronger growing-density window, not an infinite-time saturation statement or separate named-source solution. Prior normal local tree approximation (Penrose1996), exact ER greedy fraction, and BLL rearrangement credited in linear manuscript. No new priority claim for Poisson thinning or tree recursion. Direct conventional searches found those works but no exact pruned-exploration quantitative all-body exponential-density theorem; priority provisional.

**Theorem.** As in the parent linear manuscript, let K be any centrally symmetric convex body in R^d, Poisson attempted centers of intensity c/|K| with independent uniform marks in [0,1], conflict displacement in K, and a_{d,K,c}(t) actual Palm acceptance probability of root mark t. There exist universal constants C,d0 such that for every d≥d0, 0≤c≤exp(d/200), all K and t∈[0,1],
\[
\left|a_{d,K,c}(t)-\frac1{1+ct}\right|\le C(1+d)e^{-d/100},
\quad
\left|(1+ct)a_{d,K,c}(t)-1\right|\le C(1+d)e^{-d/200}.
\tag{1}
\]
Consequently
\[
J_{d,K}(c)=\frac{\log(1+c)}c\,[1+O((1+d)e^{-d/200})]
\tag{2}
\]
uniform in this range, with c=0 interpreted continuously. This includes mean degree exponential in d with small positive exponent. For each fixed d,K,c, actual binomial torus model's limiting acceptance fraction equals the Palm J as proved in parent §5 by decreasing-path stabilization. Dimension may then increase along arbitrary shape and density sequences in (1). No simultaneous finite n,d bound or claim on saturated packing when c→∞ at fixed d.

The key new mechanism is that determining the root status does NOT require exploring its entire ancestor tree, whose expected size e^{ct} is enormous. One can evaluate children in increasing chronological marks and stop upon finding an accepted child. Expected evaluated vertices are exactly 1+ct, and expected all generated candidates (including unqueried children) exactly 1+(1+ct)log(1+ct). This allows an exponential density window with elementary high-dimensional collision control.

## 1. Ideal temporal tree and exact exploration identities

In the parent's ideal tree, each vertex with mark t has a Poisson process of earlier child marks in [0,t), rate c. Distinct child subtrees independent conditional their marks. It is a finite tree almost surely, since generation r expectation (ct)^r/r!, total expected size e^{ct}. Each vertex's acceptance bit is defined recursively as1 iff all children rejected. The ideal probability a(t)=exp(−c∫_0^t a(s)ds)=1/(1+ct).

Evaluation algorithm: when asked for bit at vertex v, generate its whole list of earlier children (marks and displacements), sort by increasing marks, then recursively ask for each child's bit until encountering the first accepted child. If one found, return rejection and do not evaluate any later children. If no child accepted, evaluate all and return acceptance. This algorithm is deterministic given complete abstract marked tree, regardless of spatial positions. It always gives exact ideal bit, by finite recursion. Crucially, a child's decision to be queried depends only on acceptance outcomes of earlier siblings, not on its own descendants. Its status and exploration cost are functions of its own independent subtree. This is also true when its parent was queried adaptively by earlier outcomes elsewhere.

Let H(t) be expected number of queried vertices when evaluating a root of mark t, including the root. All expectations finite, bounded by full tree total expectation e^{ct}. By standard Poisson thinning, accepted children of a root form an inhomogeneous Poisson process with rate c a(s), because independent subtrees supply independent marks of acceptance. Campbell/Mecke for a candidate child at s says probability it is queried equals
\[
\Pr(\text{no earlier child accepted})=\exp(-c\int_0^s a(u)du)=a(s).
\]
Conditional on this event, its own subtree is independent of those earlier children, and its expected query cost remains H(s). Therefore
\[
H(t)=1+c\int_0^t a(s)H(s)ds.
\]
This is an exact integral identity derived before any spatial coupling, including rejected and accepted child subtrees. Absolute continuity and H(0)=1 give H'=cH/(1+ct), hence
\[
H(t)=1+ct.
\tag{3}
\]

Now let G(t) be expected total number of generated vertices when evaluating this root, including root and every child in lists of queried nodes, whether evaluated or not. There is no repeated node identity in the abstract tree. This too is finite because generated vertices are within full finite tree. The initial root and its entire list contribute mean1+ct. For each queried child at s, additional generated vertices in its subtree have expectation G(s)−1, since that child already counted once in root's list. Thus exact
\[
G(t)=1+ct+c\int_0^t a(s)\{G(s)-1\}ds.
\tag{4}
\]
With g=G−1, derivative g'=c+c g/(1+ct), g(0)=0. Integrating derivative of g/(1+ct) gives c/(1+ct), yielding
\[
G(t)=1+(1+ct)\log(1+ct).
\tag{5}
\]
At c=0 the formulas H=G=1 correctly hold. This is sharper than bounding generated children by c times queried vertices, and counts unqueried siblings necessary for geometric coupling.

The queried set, generated vertex set, their marks and recursion order all depend only on abstract tree (marks and genealogy). When displacements attached iid uniform K independently of full abstract tree, the generated subtree inherits independent positions along its edges conditional on its abstract marked structure and selection. In particular stopping rule never uses spatial locations or discovered overlap events in the ideal law.

## 2. Coupling actual geometric evaluation without leaking into the ideal selection rule

Use exact deferred-reveal coupling of parent §4, but query only vertices called by the evaluation algorithm above, and in its depth-first recursive order rather than breadth-first. For precision:

- Maintain union D of already explored marked-space regions, real Poisson points therein. Before first failure, every generated ideal vertex other than root corresponds bijectively to a distinct already revealed Poisson point, including vertices not queried for descendants. The actual root fixed independently has later mark than every descendant and is not in earlier-query regions.
- When ideal recursion calls a new vertex v at X_v,t_v, its query region is R_v=(X_v+K)×[0,t_v). This call depends on previously revealed ideal marks and acceptance outcomes only. Current exploration history also includes actual points, coordinates and auxiliary coins, so R_v is measurable there.
- While no failure yet, if any already revealed real earlier point lies in R_v, flag failure: generate correct ideal list independently as ordinary fresh relative-displacement/mark PPP on R_v; continue from now on purely ideal recursion. If no known point, reveal real PPP on R_v\D using conditional Poisson independent increments; independently fill R_v∩D with ghost PPP at same intensity. Their union gives the full ideal child list. Any ghost triggers failure, otherwise every listed point is a new real earlier neighbor and bijection persists. On failure after list generation retain that ideal list, then continue entirely ideal.
- After any failure, do not alter the ideal recursion's choice or terminate it early; keep evaluating solely according to ideal bits and order. Spatial failure is recorded for comparison only. This matters: conditioning on no failure could corrupt spatial mark independence. The unconditional distribution of each new ideal list given full previous history has the correct relative Poisson law, since disjoint fresh region and independent ghost region partition current region; in known-point branch it is sampled independently outright. Thus marginally it is exactly the ideal model of §1, including its geometry-independent pruning. In particular one may view it as pre-generated full marked ideal tree with independent displacement assignments, restricted to queried child lists.
- On no failure every actual earlier-neighbor list of each queried vertex is exactly recovered. Unqueried later siblings cannot affect an already found accepted child; actual vertex status equals ideal at each recursively evaluated vertex by finite recursion. On intended rejection, stopping after first accepted earlier neighbor is valid with no knowledge of later siblings. On acceptance, all earlier neighbors were evaluated and rejected. Thus no need to reveal descendants of generated-but-unqueried points unless later explicitly queried. Existence of actual acceptance by finite ancestor paths established in parent §3 remains valid for each fixed c—even exponentially large but finite c at each d.

The conditional actual Poisson restriction property survives adaptive recursion and auxiliary randomness: at every successful query fresh region outside known D is determined by history, PPP outside remains conditionally independent restriction to complement; newly revealed subset and remaining region are disjoint. Ghosts are independent given history, and ideal decisions computed from previously revealed ideal lists do not inspect real unexposed points. This induction is only needed before first failure; afterwards ideal uses independent lists, preserving marginal law. No assumption of independence after conditioning on future evaluation cost.

A known-point failure gives a non-parent conflict pair among already generated ideal vertices: point z cannot equal v (own mark excluded), cannot be v's later-mark parent, and cannot be v's not-yet-generated child. A ghost w also forms non-parent conflict with some earlier query z≠v because ghost lies in R_z∩R_v; z is already generated, while w's parent is v. Both w and z remain in generated ideal vertex set, even if ideal algorithm never recursively queries w. Hence first coupling failure is contained in event that some non-parent pair of generated ideal vertices has spatial displacement in K. No external relative collision estimate for adaptively overlapping regions is necessary; ghost itself supplies the witness.

Conditional on abstract generated subtree and its size N_gen, any non-parent pair has tree path length l≥2, difference sum of l independent uniform K vectors with possible signs. Parent §2 BLL bound proved uniformly every l≥2 and symmetric convex K:
\[
\Pr(U_1+\cdots+U_l\in K)\le q_d\le e^{-d/25}
\]
for large d. The same holds for signed sums by symmetry. Therefore for any deterministic integer M≥1,
\[
\Pr(\text{actual/ideal root status differs})
\le \Pr(N_{\rm gen}>M)+M^2 e^{-d/25}
\le \frac{1+(1+ct)\log(1+ct)}{M}+M^2e^{-d/25}.
\tag{6}
\]
Importantly the conditional pair bound is given the unconditional marked tree/pruning, not given successful coupling. Because algorithm selection depends exclusively on ideal marks/genealogy, it is independent of spatial edge increments. Union bound on generated vertices thus legitimate even when tree size random. No need to upper bound conditioned-on-success locations or assume unqueried points absent.

## 3. Quantitative exponential-density window

Take 0≤c≤exp(d/200), any t∈[0,1], M=ceil(exp(3d/200)). Then
\[
1+(1+ct)\log(1+ct)\le C(1+d)e^{d/200}.
\]
First term in (6) ≤C(1+d)e^{-d/100}. Second term ≤4 exp(6d/200−d/25)=4 exp(−d/100). This proves first error in (1). Since 1+ct≤1+c≤2e^{d/200}, multiply that inequality to get relative error ≤C(1+d)e^{-d/200}, uniformly t. Integrate
\[
a_{d,K,c}(t)=\frac{1+\varepsilon_{d,K,c}(t)}{1+ct},\quad
\sup_t|\varepsilon_{d,K,c}(t)|\le C(1+d)e^{-d/200}
\]
over uniform root time, obtaining (2) with same relative error. Constants universal because BLL bound and ideal expectation are geometry-free. When c=0 exact root accepted. No order-of-limits issue since every c finite for each d, and finite-input Palm identity only after thermodynamic limit for each fixed parameter tuple.

## 4. Scope

This strengthens the parent linear-density candidate through an exact geometry-independent pruned exploration identity and a rigorous coupling that counts every exposed but unqueried candidate. It does not extrapolate to c arbitrary exponential coefficient, c→∞ with d fixed, actual infinite-input saturation, or a simultaneous thermodynamic/high-d limit where n may be too small for geometry. Actual RSA variance/CLT constants are not claimed. The source full numerical characterization J(c,d) at every fixed d≥2 remains open; the mean-field asymptotic in the stated large-d growing finite-density regime is fully quantified. No extra named solve count. Await separate independent mathematical/source audit.
