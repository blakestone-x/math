# Actual geometric random sequential adsorption: exponential-accuracy mean-field limit in high dimension, uniformly over symmetric convex exclusion bodies

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [probability-audit.md](probability-audit.md), [geometry-audit.md](geometry-audit.md). Frozen pre-status SHA-256 56e09f17c1636c439bc0a7b6c148b85531510856f8f780c3304eae24a3567e65. Historical candidate wording describes the pre-audit state. Prior literature explicitly credited; research priority remains provisional. No external peer review or full Lean proof claim. See [priority review](priority-screen.md). Source pinpoint and literal dimensions wording corrected, as the geometry audit requests.

Candidate, 26 December 2026; internal audit and provisional priority gate only. This concerns actual finite-input geometric adsorption, not a surrogate graph or infinite-time saturation.

Primary S. Dhara, J. S. H. van Leeuwaarden, D. Mukherjee, *Corrected mean-field model for random sequential adsorption on random geometric graphs*, J. Stat. Phys. 173 (2018), 872–894, DOI10.1007/s10955-018-2019-8, arXiv:1611.05019, https://arxiv.org/pdf/1611.05019, journal https://link.springer.com/article/10.1007/s10955-018-2019-8. Source §1 pp.2–3 defines the fixed-input adsorption limiting fraction J(c,d) for actual periodic geometric graph with mean degree c=nV_d(2r), explicitly says explicit quantitative characterization in dimensions greater than two remains open, and its corrected clustered random graph CRG is a surrogate whose exact density only approximates J. Its §3 discusses high-d vanishing clustering and Erdős–Rényi approximation. We establish rigorous high-dimensional mean-field equivalence for the actual model, with uniform error and a growing finite density range. This is not a formula for every fixed d.

Prior: Penrose, *Continuum percolation and Euclidean minimal spanning trees in high dimensions*, Ann. Appl. Probab. 6 (1996), 283–320, https://projecteuclid.org/journals/annals-of-applied-probability/volume-6/issue-2/Continuum-percolation-and-Euclidean-minimal-spanning-trees-in-high-dimensions/10.1214/aoap/1034968142.pdf, proves Euclidean local branching approximation at fixed mean degree. Classical deposition on trees (Evans and later Penrose–Sudbury), Dhara–van Leeuwaarden–Mukherjee arXiv:1604.03918 J.Stat.Phys.2016 Erdős–Rényi exact greedy density log(1+c)/c, standard RSA stabilization laws all credited. Brascamp–Lieb–Luttinger, JFA 17 (1974) 227–237, DOI10.1016/0022-1236(74)90013-5, gives rearrangement; earlier internal all-body Lilypond proof uses same geometric idea and is credited as related method, not same dynamics. The current proof combines these ideas for quantitative actual finite-input RSA in changing dimension/body/density. Conventional author/source/actual high-d RSA searches yielded these priors and lattice RSA high-d approximations, no equivalent actual all-body uniform growing-density result seen. GitHub math live exact 1611.05019 and author query returned zero at main 2db7925541913395f57e477050afe95bae61ebec. Direct aiXiv search through current cloud returned HTTP403 on prior terms, not rerouted; not exhaustive.

## 1. Statement

For each d≥1 let K⊂R^d be any centrally symmetric convex body with nonempty interior centered at zero; K can vary arbitrarily with d. Work with a homogeneous Poisson process of attempted centers in R^d, intensity c/|K|, each with iid uniform arrival mark in [0,1]. Two centers conflict if displacement lies in K. Accept chronologically when no accepted earlier neighbor conflicts. If actual translated centrally symmetric solid particles have shape K/2, this is ordinary nonoverlap RSA. Boundaries of bodies/time ties have probability zero. Let a_{d,K,c}(t) be Palm acceptance probability of an independently added root at the origin with fixed mark t∈[0,1], and
\[
J_{d,K}(c)=\int_0^1 a_{d,K,c}(t)\,dt
\]
its acceptance fraction. For c=0 use a=J=1.

**Theorem.** There are universal constants C,d0 so that for every d≥d0, every such K, every 0≤c≤d/200, every t∈[0,1],
\[
\left|a_{d,K,c}(t)-\frac1{1+ct}\right|\le C e^{-d/200},\qquad
\left|\frac{J_{d,K}(c)}{\log(1+c)/c}-1\right|\le C(1+d)e^{-d/200}.
\tag{1}
\]
The fraction log(1+c)/c is interpreted as1 at c=0. In particular fixed c and arbitrary sequence K_d give exact limit log(1+c)/c, and growing c_d≤d/200 also give the relative mean-field approximation. If desired a weaker universal pure exponential relative error follows by absorbing polynomial factor. For fixed d,K,c this Palm fraction is the limiting accepted fraction in probability and expectation in the original binomial periodic input model, where n centers uniform on the unit torus conflict when their displacement lies in a scaled copy of K of volume c/n. Thus the sphere case K=Euclidean ball gives actual source J(c,d). Order of limits is thermodynamic n→∞ first (each fixed d,K,c), then growing dimension; no simultaneous arbitrary n,d claim. No assertion on c→∞ at fixed d or infinite-saturation packing.

## 2. Uniform geometric bound

Let U_1,...,U_l be independent uniform in K. For any l≥2,
\[
\Pr(U_1+\cdots+U_l\in K)\le q_d:=\Pr(V_1+V_2\in B_d),
\tag{2}
\]
where V_1,V_2 uniform in unit Euclidean ball. Indeed BLL multiple rearrangement applied to the product of l indicators 1_K(u_i) and 1_K(∑u_i), normalized by |K|^l, bounds this by the same l-step probability for equal-volume balls, rescaled to unit ball. For Euclidean balls, each l-step density is radial nonincreasing (convolution preserves this by layer-cake intersection of balls). Integration of any radial nonincreasing density on a translated unit ball is at most its centered integral, by layer cake and the maximal intersection of centered balls. Thus adding independent uniform ball increments cannot increase the centered unit-ball probability. This proves (2) uniformly in l and K, including l arbitrarily large. Independent signed sums obey same bound by K=−K.

For d sufficiently large,
\[
q_d\le e^{-d/25}.
\tag{3}
\]
For a direct conservative constant, if either |V_i|<0.95, probability≤2(0.95)^d. Otherwise |V_1+V_2|≤1 implies direction cosine≤(1−2(0.95)^2)/2<−0.4, because numerator negative and denominator 2|V_1||V_2|≤2. Uniform independent directions have cosine density proportional to (1−u²)^{(d−3)/2}; normalization O(√d), e.g. lower bound its integral over |u|≤1/√d. Hence tail ≤C√d·0.84^{(d−3)/2}. Both decay faster than e^{-d/25}. Combined inequality eventually (3). No shape regularity or Euclidean moment comparability of K was used.

## 3. Backward chronological dependency and ideal tree

Root fixed mark t. An ancestor path proceeds along conflict edges with strictly decreasing marks, hence no repeated vertices. By multivariate Poisson Mecke, expected number of length r paths from root is at most (ct)^r/r!: integrate each spatial displacement in K and ordered r independent marks below t. The sum over r finite; thus all ancestors of root are finite almost surely and its status well-defined by evaluation from earliest upward. This avoids infinite graph ambiguity even in percolating undirected regime.

The ideal marked tree has root mark t. A vertex with mark u has an independent Poisson process of child marks in [0,u) with rate c; each child much later in the exploration but earlier chronological mark. Attach iid uniform K displacements along each directed parent–child edge, independent of the abstract marked tree. The expected generation r size is (ct)^r/r! by induction (including root generation0), so total vertex count N has E N=e^{ct}, finite a.s.

Define ideal acceptance recursively: a vertex accepted iff none of its children (earlier neighbors) accepted. Given parent mark t, child acceptances are independent conditional marks and probability a(s) for a child with mark s. Poisson thinning gives a(t)=exp(−c∫_0^t a(s)ds). This bounded measurable function is continuous by its defining integral, differentiable with derivative −c a² and a(0)=1, hence a(t)=1/(1+ct). Integrating uniform root gives log(1+c)/c. This tree formula is classical ER/Poisson branching mean-field, not new by itself.

## 4. Exact deferred-reveal coupling up to an explicit error

We give a spatial coupling that does not assume independence of overlapping actual neighborhoods. Explore the ideal tree in any order depending only on already known tree parent/mark data, e.g. breadth first with ties ordered by marks. A queried ideal vertex v at location X_v mark t_v has query region
\[
R_v=(X_v+K)\times[0,t_v)
\]
in marked space. Actual root is fixed independently of marked PPP. Maintain the union D of previously queried regions and all actual Poisson points in D already revealed. Conditional on the exploration history (including independent auxiliary random variables), the unqueried complement remains a Poisson process restricted to that random complement. This is the usual sequential independent-increments property, justified inductively: at each step the new region is measurable in current history, reveal only its restriction outside D; conditional on history this is a fixed measurable subset of unqueried complement, and the remaining restriction retains the Poisson law. Root is not part of process and has later mark than every descended vertex, so never appears in queried regions.

For query v while coupling still intact, first check whether R_v contains any already revealed actual point other than v itself (v's own mark excluded). If it does, flag coupling failure; generate the ideal child list independently with the correct marked PPP law on R_v and from then on continue only ideal exploration. If not, reveal actual fresh PPP on R_v\D. Independently generate auxiliary PPP on R_v∩D with same intensity c/|K| in marked space. Their union forms the ideal child list; label any points from the auxiliary overlapping part ghosts. If there is any ghost, flag coupling failure after this query and continue only ideal. On absence of ghost, actual earlier neighbor list equals ideal child list exactly, with one-to-one labels of actual points to tree vertices. Update D and continue. In either branch, conditional on history before querying (including whether known point is detected, a measurable event), the generated ideal full list is homogeneous PPP on entire region R_v independent in displacement/mark law of previous lists. If coupling already failed just use independent ideal lists. Thus unconditional law of ideal marked tree with independent edge increments is exact; no conditioning on absence of failures is used for geometric probabilities below.

On a failure caused by known point: previously revealed actual point z corresponds to a distinct ideal vertex already generated. It is not v (mark equal), and is not its parent (parent mark later). It cannot be a child from v itself because v is queried for first time and there is no such earlier query. Thus (v,z) are non-parent pair in ideal tree, and their space displacement lies in K. A ghost failure: new ideal child w generated in R_v∩D is within K of some earlier query center z≠v, also already generated, and z cannot be w's parent (parent v). Hence again a non-parent pair. These implications remain true for the very first failure, which is all that matters. The ideal process continues after failure to preserve its unconditional distribution. On no failures exploration terminates (finite ideal tree), and actual root status equals ideal recursive status, because all actual earlier-neighbor lists exactly recovered. There is no undiscovered earlier conflict after a full query, and a later neighbor is irrelevant.

Conditional on abstract marked tree and its size N, all positions are sums of independent K increments, independent of tree and its marks. A non-parent pair has path length l≥2, difference a signed sum of l distinct independent increments. By symmetry and (2)–(3), each such pair conflicts with probability≤e^{-d/25}. Union bound and truncation at any integer M≥1 therefore give
\[
\Pr(\mathrm{root\ status\ differs})\le \Pr(N>M)+M^2 e^{-d/25}
\le e^{ct}/M+M^2 e^{-d/25}.
\tag{4}
\]
The bound already accounts for ghost points, since they themselves are tree vertices of the ideal full child list. No separate overlap-volume or conditioning estimate needed. Positions need not be conditionally independent given no failure, only given the unconditional abstract ideal tree.

Choose M=ceil(e^{d/100}); c≤d/200 gives e^{ct}/M≤e^{-d/200}, second term≤4e^{-d/50}. This is uniform t and K; proves pointwise error in (1). Integrating t and using log(1+c)/c≥1/(1+c), relative error≤(1+c)C e^{-d/200}≤C'(1+d)e^{-d/200}. No dependence on dimension through volume normalizations beyond the stated c.

## 5. Transfer to source actual finite-input model

For fixed d,K,c>0, take n iid uniform torus points, independent uniform marks; their order is uniform and has the same RSA accepted fraction as chronological iid centers. Exclusion set scale r_n K with r_n=(c/(n|K|))^{1/d}; for large n no wrap on a fixed rescaled bounded window. Pick a uniform root and translate to zero, divide local displacements by r_n. The binomial configuration in bounded windows converges to a Poisson process of intensity c/|K| with iid uniform marks, by ordinary binomial law of rare events and conditional uniform points. For any fixed path cutoff L the root's ancestor exploration through ≤L steps is contained in a bounded region LK. Its acceptance functional can be approximated by truncated recursion assigning arbitrary statuses at depth L; disagreement needs a decreasing-mark path of length L. Expected such paths in finite input ≤(n−1)_L(c/n)^L/L!≤c^L/L! by integrating iid ordered points and marks (conditional root mark ≤1), also exact Palm bound same on infinite PPP. Thus first take n→∞ at fixed L, then L→∞, giving convergence of single-root acceptance probability to J. For local convergence of status, boundary conflicts/mark ties have zero probability, so finite marked functional convergence valid.

For variance of fraction, choose two distinct uniform labels; for fixed cutoff L their root locations after rescaling have disjoint fixed-radius windows with probability tending1 (overlap probability O(1/n) with constants depending d,K,c,L). Joint marked binomial restrictions to disjoint windows tend to independent Poisson restrictions uniformly in root positions because volumes and uniform densities fixed under translations and multinomial rare-event law; the two special root marks are independent. Thus two truncated acceptance indicators asymptotically independent with same mean. Remove truncation using same path bound and union. Hence covariance tends0 and total accepted fraction variance→0; expectation already converges. Boundedness then yields convergence in probability and expectation. c=0 trivial. This recovers precisely the actual sphere source J(c,d) in appropriate equal-volume scaling; not the surrogate CRG.

## 6. Scope

The exact new candidate is the actual geometric Palm error bound and relative high-d law, uniform over changing symmetric convex bodies and c up to small linear d. Prior fixed-c Euclidean local tree + classical ER greedy law already imply a qualitative high-d limit by stabilization; do not claim that implication alone novel. Our explicit uniform collision bound for all path lengths from BLL, body uniformity, linear density window, and actual root coupling are substantive extensions. Infinite-time RSA saturation at fixed d, actual jamming fraction formula for every fixed d, CLT variance constants and simultaneous dimension/sample-size bounds remain outside the result. The source's use of the word jamming here is after all finite input attempts have been processed, exactly as in its definition of J_n(c,d), not saturation. Await independent audit.
