# Nonmonotone normalized heat diffusion on finite p-groups for every prime p

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `0cf419a211bcefe2b6bb7096c1c59c3cfaa50f9ab7c4e9190b6a83a4670fe7e2`. No external review or settled priority.

26 December 2026. Independent internal mathematical reviews passed. Source Tasuku Kubo and Ryuya Namba, "Monotonic normalized heat diffusion for regular bipartite graphs with four eigenvalues," arXiv:2103.08149v3 (27 Jan 2022), printed p12 final explicit open question: whether every finite nilpotent Cayley graph satisfies monotonic normalized heat diffusion (MNHD). Direct https://arxiv.org/pdf/2103.08149#page=12. We give a negative answer via the already existing counterexample of Oded Regev and Igor Shinkar, "A counterexample to monotonicity of relative mass in random walks," Electron. Commun. Probab.21 (2016), DOI10.1214/16-ECP4392, arXiv:1506.08631, direct https://arxiv.org/pdf/1506.08631 §§2–3 pp3–6, and make the nilpotent property of their construction explicit. In fact their weighted lamplighter is a finite 2-group and their unweighting can preserve that property (take N a power 2, with inverse-closed shifts specified below). Thus the original yes/no question is a PRIOR-DERIVED negative answer, not a first independent counterexample to MNHD. We also prove the stronger existence for EVERY prime by a Hamming-base/cyclic-lamp extension and a rigorously inverse-closed simple Cayley lifting. No priority claim on this extension until independent source comparison; indexed conventional and direct exact repository ID searches found no matching result (repo 2103.08149 zero, prior specialized indexed named question queries retrieved original and related 2025 Liu–Zhang arXiv2505.04314 diameter-three work, not nilpotent solution). No assertion that every regular four-eigenvalue graph fails or that its separate question is solved.

## Statement

For every prime p there exists a finite p-group G and an inverse-closed generating set S⊂G\{e} such that the resulting simple undirected Cayley graph has vertices u,v and times 0<t1<t2 with
  H_{t1}(u,v)/H_{t1}(u,u) > H_{t2}(u,v)/H_{t2}(u,u).
H_t=e^(−tL) is the heat kernel for the combinatorial Laplacian. Since every finite p-group is nilpotent, this answers Kubo–Namba's final question negatively, already implied by the p=2 specialization of Regev–Shinkar. The normalized Laplacian on regular graphs changes times by a common constant only.

## 1. Hamming-base bridge occupancy is nonmonotone

Fix p and let B=(Z/pZ)^d. Its continuous-time translation-invariant base walk Z jumps in each coordinate at rate 1/d, each jump adds a uniformly chosen nonzero residue in that coordinate. The coordinates are independent and the total jump rate is one. A single coordinate is a complete-graph walk with nonzero eigenvalue p/((p−1)d), repeated p−1 times. Equivalently its generator is the rate p/((p−1)d) uniform-reset generator, because reset to current state is allowed. Thus
  r_d(t)=P(Z_t=0)=f(t/d)^d,  f(x)=1/p+(1−1/p)exp(−a x),  a=p/(p−1).
Define the conditional origin occupation
  C_d(t)=E[∫_0^t 1{Z_s=0} ds | Z_t=0]
        =∫_0^t r_d(s) r_d(t−s)/r_d(t) ds
by Tonelli and independent increments/Markov property.

At t=√d the probability of no actual jumps is e^(−√d). Taylor expansion f(x)=1−x+O_p(x²) for x near0 implies log f(x)=−x+O_p(x²) there. Thus for large d, r_d(√d)≤e^(−√d+C_p) for finite constant C_p. On the no-jump trajectory occupation is √d, hence
  C_d(√d)≥e^(−C_p)√d →∞.

At t=d let h(x)=f(x)f(1−x)/f(1) for 0≤x≤1. Explicit expansion gives
  f(x)f(1−x)=b²+c² e^(−a)+bc[e^(−a x)+e^(−a(1−x))],
where b=1/p, c=1−1/p positive. Hence h is convex and symmetric around 1/2, h(0)=h(1)=1, and
  f(1)−f(1/2)²=bc(1−e^(−a/2))²>0.
Set Δ=1−h(1/2)>0. Convex chord comparison on [0,1/2] gives h(x)≤1−2Δ x. Therefore
  C_d(d)=2d∫_0^(1/2) h(x)^d dx
         ≤2d∫_0^(1/2)e^(−2Δ d x) dx ≤1/Δ,
uniform in dimension. Choose an integer d sufficiently large so √d<d and C_d(√d)>C_d(d). This is the Regev–Shinkar origin-bridge mechanism, here extended from binary hypercube to every finite alphabet p (p=2 exactly their mechanism).

## 2. Weighted lamplighter group is a p-group

Let F=(Z/pZ)^B be the additive group of lamp configurations. Let B act on F by spatial coordinate shifts, and set W=F⋊B. In coordinates (f,x) the group law is (f,x)(g,y)=(f+shift_x(g), x+y). Its order is p^(p^d+d), a power of p. It is therefore a finite p-group, in particular nilpotent. Its generating moves correspond to base step (0,y) for y nonzero in one coordinate, and local lamp increment (±δ_0,0) (one generator for p=2). Right multiplication by a lamp generator changes the lamp at the walker's current position only. These generators form an inverse-closed set and generate W: base translations generate B, and conjugating a lamp generator by any base element gives the generator at that location.

Use weight 1/[d(p−1)] on each directed base generator (so total base rate one) and total lamp rate ε>0, equally divided between ±δ_0 for odd p, or a single rate ε for p=2. These symmetric positive weights define a reversible continuous-time Cayley walk. Base path is independent of the Poisson lamp-clock count Y_t of rate ε, and lamp signs independent of both. Let u=(0,0) and v=(δ_0,0). Let q_p=1 for p=2, 1/2 for p>2. With no lamp events the endpoint u occurs exactly if Z_t=0. One lamp event cannot give u, and gives v only if Z_t=0, the event occurs at the origin and its increment is positive. By conditioning on the base path, the event of one lamp clock in [0,t] occurring while at origin has probability ε e^(−ε t)∫_0^t1{Z_s=0}ds. Thus
  p_ε(t;u,u)=e^(−εt)r_d(t)+E_0,
  p_ε(t;u,v)=q_p ε e^(−εt)r_d(t)C_d(t)+E_1,
with 0≤E_j≤P(Pois(εt)≥2)≤(εt)^2/2 (bound by expected second falling factorial/2). For fixed d,t>0, r_d(t)>0, so division yields
  p_ε(t;u,v)/p_ε(t;u,u)=q_p ε C_d(t)+O_{d,p,t}(ε²).
Since the two fixed times from §1 have strict C_d drop, for all sufficiently small positive ε their ratios are strictly reversed. Choose rational ε in that interval.

This already gives a weighted Cayley counterexample on a finite p-group for every prime. For p=2, the entire mechanism, including the weighted group, is directly Regev–Shinkar's published construction §3; explicitly recognizing its p-power order is elementary.

## 3. Preserve simple undirected Cayley structure and p-power order

Multiply all rational weights by a common positive integer to obtain integer generator rates w_s with w_s=w_(s^-1). This merely rescales time and preserves the strict violation. Let the weighted group now be W, its generator set S, and choose N=p^m sufficiently large (in particular N>2 max_s w_s+2). Construct H=W×Z/NZ. It is again a finite p-group. Add to its generating set:
 (i) every (e,z) with z≠0;
 (ii) for each s∈S, exactly w_s generators (s,z) with z∈A_s, where A_s⊂Z/NZ has cardinality w_s, and A_(s^-1)=−A_s.
This is always possible: choose arbitrary A_s for one representative of each inverse pair and the negatives for the other. For an involutive s=s^-1, possible only when p=2, choose pairs ±z distinct and nonzero, and add z=0 if w_s is odd. Our bound on N ensures enough pairs (and we need not use the order-two shift N/2). Thus the resulting generating set is inverse-closed, no identity, no duplicate element, and generates H (clique generators permit every second-coordinate adjustment, and first-coordinate projections generate W). Its undirected Cayley graph is connected, regular, simple and unweighted. This explicitly supplies the inverse closure when one starts from an involutive weighted generator (Regev–Shinkar's general positive-shift wording can simply be replaced by these symmetric sets).

Give each individual H generator rate one, corresponding exactly to combinatorial Laplacian heat kernel. Separate the independent Poisson clocks into clique generators (i) and external generators (ii). The first-coordinate projection of the external walk is exactly the integer-rate W walk, because precisely w_s clocks project onto s. The clique clocks contribute an independent Z/N random walk with all nonzero jumps at rate one each. Its generator is N times the difference between uniform reset and identity, so its distribution at t starting from0 is
  K_N(t;z)=1/N+e^(−Nt)(1{z=0}−1/N).
The external clocks' second-coordinate increments may depend on their chosen generators, but condition on ALL external clocks and increments, including their induced first-coordinate path. Since clique generators commute with every element in the direct product, their net shift is independently added to the external shift. Consequently for all t>0 and x,y∈W,
  | N P_H(t;(x,0),(y,0)) − P_W(t;x,y)| ≤ N e^(−Nt).
Indeed conditionally on external endpoint and shift, multiply its endpoint indicator by N K_N(t; minus shift), whose difference from1 in absolute value is at most N e^(−Nt); average. For each fixed weighted time with P_W(t;x,x)>0 the ratio in H accordingly converges to the weighted ratio. Let N run through powers of p, which tend to infinity while preserving nilpotence. At the two fixed violation times for the integer-weight walk, choose one sufficiently large such power N so both ratios are within less than one third of the strict gap. Then H has the required nonmonotone normalized diffusion.

No weighted or multigraph loophole remains. If continuous-time walks use one total jump per unit time on a regular unweighted graph, simply rescale t by the degree to obtain its corresponding ratio comparison; strict order is unchanged.

## Attribution and scope

Kubo–Namba's question in the final paragraph p12 is answered negatively by the already published binary lamplighter mechanism after retaining a p-power clique lift. This is an explicit prior-derived solution of a later stated question, not novelty of the underlying mechanism or binary counterexample. The every-prime extension uses the same mechanism but a different Hamming/cyclic model; precise proof above, provisional priority. The general all-four-Laplacian-eigenvalue problem is separate and not resolved by this construction, which may have many eigenvalues. No assertion about infinite nilpotent groups, fixed nilpotence class or graph degree, or a hardware heat device. Source primary Regev–Shinkar arXiv:1506.08631 §2 Lemma2.1 and §3 are explicitly credited; prior Price abelian result and Nica three-eigenvalue theorem remain valid. Independent mathematical and priority audits requested.
