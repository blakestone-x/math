# Exact Shannon entropy near the diameter of the Euclidean cube: corner caps and anisotropic two scales

**Additional priority correction:** [He WRS-P004712-v1](https://worldresearchstate.com/research/papers/WRS-P004712/v/1/) Theorem 2(3), Appendix E already proves all labelled near-diameter cube regimes, including cap constants, finite structural O(1), ultrasparse and weak transverse-resolution scale. This manuscript is an independent rediscovery of that prior labelled theorem, not a first answer. [Exact comparison](Priority-Editorial-20261228.md).

**Review status:** Two independent internal mathematical audits passed. Original frozen source SHA256 `dc16234128d5d045ac4fb1ddd1aa0cc5699eb059234821394a165cdf46194727`. No external peer review or settled priority.

Independently internally audited result, Dec 26 2026. Source Vippathalla–Coon–Badiu, On the Entropy of a Random Geometric Graph, arXiv2601.10778v1 §V end printed p7 asks how graph entropy scales with sample-size-dependent connection radius. This companion treats the previously unaddressed near-diameter end in the Euclidean cube, not the same small-radius regime. The prior-aware small-radius all-norm theorem credits Yuan arXiv2612.29593v1 Dec17 2026 Thm2–4 on ℓ∞ torus. Yuan's stated regimes are r_n→0 or fixed, not the present near-diameter Euclidean cube. Earlier Badiu–Coon arXiv2107.13495 / IEEE TIT69(2023) structural entropy 1D credited; no novelty assertion for their 1D finer statements. Ordinary exact-source/entropy/near-diameter/corner complement searches found original and fixed/vanishing-radius results, not this near-diameter law. Same research program, no separate source conjecture count. No priority or external expert-acceptance claim.

## 1. Model and theorem

Fix integer d≥1. Let m→∞, X_1,…,X_m iid uniform on [0,1]^d, G_m the labelled hard Euclidean random geometric graph with edge iff |X_i−X_j|_2≤r_m. Take
\[
 r_m=\sqrt d-\delta_m,\qquad \delta_m>0,\quad\delta_m\to0.
\]
Write δ=δ_m, M=mδ^d, c=√d, V=c^d/d!=d^{d/2}/d!, C_d=2^d V. The complement graph B_m=G_m^c has the same labelled and structural entropy as G_m. All entropy/logs in common base.

**Theorem (three near-diameter regimes).**

1. If M→∞,
\[
 H(G_m)=C_d M\{\log m+(d-1)\log(1+M\delta)\}+o(M\log m).
 \tag{1}
\]
Thus it has relative asymptotic to the displayed sum, even if M grows slowly. In the power example δ=m^−β with 0<β<1/d,
\[
 H(G_m)\sim C_d m^{1-d\beta}\,[1+(d-1)(1-(d+1)\beta)_+]\,\log m.
\]
The crossover at β=1/(d+1) expresses one leading normal coordinate and d−1 weaker tangential coordinates. Not a mere substitution into small-radius formula.

2. If M→λ∈(0,∞),
\[
 H(G_m)\sim C_d(\lambda)\log m,\quad
 C_d(\lambda)=2^d\lambda\int_{\{u_i\ge0,\ \sum_i u_i<c\}}
 \left[1-\exp\left(-\lambda (c-\sum_i u_i)^d/d!\right)\right]\,du.
 \tag{2}
\]
This constant is positive, namely the limiting expected number of vertices incident to at least one missing edge, in a finite-corner Poisson model. Structural entropy H(S_m)=O(1), with S_m the unlabeled isomorphism class.

3. If M→0, let p_m=P(12 is missing edge) and μ_m=binom(m,2)p_m. Then
\[
 p_m\sim 2^d \frac{d^d}{(2d)!}\delta^{2d},\quad
 \mu_m\sim 2^{d-1}\frac{d^d}{(2d)!}M^2,\quad
 H(G_m)\sim \mu_m\log(1/p_m).
 \tag{3}
\]
This includes arbitrarily tiny δ, with entropy tending zero permitted. Relation for p_m in fact valid throughout δ→0. No relative finer structural entropy in regime1 or Rényi statement claimed.

## 2. Exact complementary geometry and cap factors

For x in cube let its opposite farthest corner y_* choose the farther endpoint in each coordinate (ties irrelevant). Let x's own nearest corner b∈{0,1}^d be reflected coordinatewise to zero, so x has coordinates δu_i with 0≤u_i≤1/(2δ). Its maximum possible distance squared is Σ(1−δu_i)^2. Put
\[
 g_\delta(u)=\sum_i u_i-\frac{\delta}{2}|u|^2,\qquad
 c_\delta=\sqrt d-\delta/2,\qquad
 A_\delta=\{u\in[0,1/(2\delta)]^d:g_\delta(u)<c_\delta\}.
\]
Then x can have a missing edge with some point iff u∈Aδ. Call these active corner caps and assign inactive flag otherwise. Since δu_i≤1/2, gδ(u)≥(3/4)Σ u_i; all Aδ lie in a fixed bounded positive box for small δ. Uniform convergence gδ→Σ on this box gives Vδ=vol(Aδ)→V by dominated convergence (hyperplane boundary null). Hence each corner cap has exact probability δ^d Vδ; all 2^d caps are disjoint for small δ. The total active count N has binomial law with mean \(\nu_m=2^d V_\delta M\sim C_d M\). Nondegenerate equality boundaries measure zero.

For a missing edge, distance squared > d−2cδ+δ², so every coordinate deficit 1−|x_i−y_i| is at most 2cδ (because 1−t²≥1−t for t∈[0,1]). Thus x and y must be near opposite cube corners; both active caps by definition. On b and 1−b caps, reflect and rescale x=δu and y=1−δv. The exact missing-edge condition is
\[
 g_\delta(u+v)=g_\delta(u)+g_\delta(v)-\delta u\cdot v<c_\delta.
 \tag{4}
\]
On any fixed bounded box, gδ coordinate-increasing for small δ. Hence for each u∈Aδ define Nδ(u)={v≥0 in a fixed sufficiently large box : gδ(u+v)<cδ}, automatically a subset of Aδ. Equivalently use v∈Aδ. For fixed u the limit neighborhood has volume (c−Σu)_+^d/d!. The ordered probability of missing edge is exactly 2^d δ^{2d} times volume of {(u,v)∈Aδ²:gδ(u+v)<cδ}; this converges to the 2d-simplex Σ(u_i+v_i)<c of volume c^{2d}/(2d)!=d^d/(2d)!. This proves p_m asymptotic.

## 3. Dense cap upper bound: finite quantization

Assume M→∞. Encode the flag/corner vector F: each entry either inactive or one of 2^d corners, probabilities fixed as above per vertex. Its entropy is
\[
 H(F)=\nu_m\{\log(\delta^{-d})+O(1)\}.
\]
Given F, only opposite active corners can create missing edges. For each active vertex encode gδ(u) on grid of mesh 1/M, and first d−1 coordinates u' (write u=(u',u_d)) on grid of mesh t=1/\max(1,Mδ). All coordinates range in a fixed bounded box. This costs entropy at most
\[
 \nu_m\{\log M+(d-1)\log(1+M\delta)+O(1)\}.
\]
These grids require no assertion of a graph-only efficient encoding: they upper-bound entropy by jointly encoded latent data. For two u,ũ sharing codes, |gδ(u)−gδ(ũ)|≤1/M and |u'−ũ'|≤C_d t. Since ∂_{u_d}gδ=1−δu_d≥1/2 on the bounded box and other partials bounded, |u−ũ|≤C_d(1/M+t). Therefore δ|u−ũ|≤C/M, also when Mδ≤1 because δ≤1/M.

Consequently the left side of (4) for a pair sharing the two codes varies by at most C/M, from g differences and bounded dot products. Encode an additional bit only for ambiguous opposite-cap pairs (where this threshold might be crossed under the codes); any such actual pair has |gδ(u+v)−cδ|≤C/M. For each fixed u and first d−1 partner coordinates, the last partner coordinate derivative ∂_{v_d}gδ(u+v)=1−δ(u_d+v_d)≥1/2 on bounded boxes, so shell thickness O(1/M). Integrated over fixed boxes and finite corners, the expected number of ambiguous pairs is at most C m² δ^{2d}/M=C M. Given flags and codes, graph determined except by these bits, so conditional entropy O(M). Combine log δ^−d+log M=log m:
\[
 H(B_m)\le\nu_m\{\log m+(d-1)\log(1+M\delta)\}+O(M).
 \tag{5}
\]

## 4. Anisotropic distinguishing estimate in a cap

We now prove the key local bound without assuming any uniform Hessian profile or incorrectly treating the nearly-flat boundary as curved at scale one. Fix 0<ε<c/10. For u∈Aδ with gδ(u)≤cδ−ε and arbitrary \(\tilde u\in A_\delta\), write h=u−ũ, \(w=g_\delta(u)-g_\delta(\tilde u)\). For all sufficiently small δ,
\[
 {\rm vol}\,(N_\delta(u)\triangle N_\delta(\tilde u))
 \ge c_\epsilon (|w|+\delta |h|).
 \tag{6}
\]
Constants also depend on d, which is fixed. Proof follows.

First if gδ(ũ)>cδ−ε/2, take positive vectors v with Σv∈[2ε/3,3ε/4] in the fixed box (positive volume). Uniformly for small δ they satisfy (4) with u, not with ũ, using g(v)=Σv+O(δ), δu·v=O(δ). The right side quantity |w|+δ|h| bounded independently, so (6) follows with a sufficiently small fixed cε.

Now both u,ũ have margin at least ε/2. Choose a small box B=[η,2η]^(d−1) for first d−1 coordinates v' of v with η=ε/(100d); when d=1 take the zero-dimensional point of volume1. For each v'∈B, expression gδ(u)+gδ(v)−δu·v−cδ is strictly negative at v_d=0 and strictly positive at v_d=2c for sufficiently small δ, with derivative ∂_{v_d}=1−δ(u_d+v_d) between 1/2 and2; hence unique threshold z_u(v')∈(0,2c), and similarly z_ũ. Both neighborhoods in this slice exactly intervals 0≤v_d<z, because monotone and inequality implies membership Aδ; beyond 2c no extra points in Aδ satisfy. At v=(v',z_u), the second expression differs from first by −w+δh·v. The derivative upper bound gives
\[
 |z_u-z_{\tilde u}|\ge \tfrac12|w-\delta h\cdot(v',z_u(v'))|.
\]
Also the root equation gives uniform expansion
\(z_u(v')=a-\sum_{i<d}v_i+O(\delta)\), with \(a=c_\delta-g_\delta(u)\), bounded.
Thus the absolute integrand is an affine function of v' plus a perturbation bounded by Cδ²|h_d|:
\[
 w-\delta h\cdot(v',z_u)
    = b_0-\sum_{i<d}b_i v_i +O(\delta^2|h_d|),\quad
 b_0=w-a\delta h_d,\quad b_i=\delta(h_i-h_d).
\]
On the fixed box B, L¹ norm of affine function is a norm on its coefficient vector, so ≥c'_ε(|b_0|+Σ|b_i|) by compactness of coefficient unit sphere and nonzero affine functions not vanishing a.e. This includes d1 constant case.

The coefficients control the desired anisotropy uniformly. Indeed exactly
\[
 w=\sum_i h_i-\frac{\delta}{2}(u+\tilde u)\cdot h
     =d h_d+\sum_{i<d}(h_i-h_d)+O(\delta|h|).
\]
Multiply by δ and use δ|h|≤C(δ|h_d|+Σ|b_i|) to obtain, absorbing small δ term,
\[
 \delta |h_d|\le C\big(\delta |w|+\sum_{i<d}|b_i|\big).
\]
Then |w|≤|b_0|+|a|δ|h_d| implies |w|≤C(|b_0|+Σ|b_i|) for small δ by absorption. Consequently δ|h|≤C(|b_0|+Σ|b_i|). The integrated perturbation O(δ²|h_d|) is therefore at most Cδ times this coefficient norm and is absorbed into the affine lower bound. Integrating |z_u−z_ũ| over B gives (6).

As a consequence, for k≥1,
\[
 \int_{A_\delta}\exp[-c_\epsilon k(|g_\delta(u)-g_\delta(\tilde u)|+\delta|u-\tilde u|)]d\tilde u
 \le \frac{C_\epsilon}{k(1+k\delta)^{d-1}}.
 \tag{7}
\]
Indeed change variables from ũ to (gδ(ũ),ũ') by increasing last coordinate, Jacobian inverse ≤2 on fixed box. Normal difference exponential integrates ≤C/k over real line; tangential norm |u'−ũ'| integrated over bounded box yields ≤C min(1,(kδ)^{-(d−1)}). The product is ≤C/[k(1+kδ)^(d−1)] (up to fixed factor). This is exact two-scale profile collision bound, not full position reconstruction.

## 5. Dense cap lower bound

Condition on F. All active positions in their assigned corners are independent uniform on Aδ after rescaling. For fixed opposite-corner landmarks v_1,…,v_k uniform in Aδ and uniform query u, let P_k(u) be the conditional-uniform mass (within Aδ) of query positions with same missing-edge adjacency profile as u. For good u (margin ε above), independence of landmarks shows
\[
 {\mathbb E}P_k(u)=\frac1{V_\delta}\int_{A_\delta}
 \left(1-\frac{{\rm vol}(N_\delta(u)\triangle N_\delta(\tilde u))}{V_\delta}\right)^k d\tilde u
 \le\frac{C_\epsilon}{k(1+k\delta)^{d-1}}
\]
by (6–7); Vδ bounded above and below. Jensen implies the expected query self-information ≥log k+(d−1)log(1+kδ)−Oε(1). Entropy of the profile given landmarks equals integrated expected self-information (other queries contribute nonnegative); conditional good-query proportion tends to \({\rm vol}\{u_i≥0,\sum u_i<c-\epsilon\}/V\) by cap convergence, which tends1 as ε↓0.

Reveal vertices in natural label order. Chain rule for graph conditional on F, and further conditioning each term on exact all previous positions (which can only lower profile entropy, and determine all prior edges), gives a lower bound sum of expected conditional profile entropy for each vertex, keeping only prior landmarks in opposite corner of its own active cap. Fix ζ∈(0,1). For i≥ζm and any active corner of i, number k of previous vertices in opposite cap is independent of its own flag and is Bin(i−1,Vδ δ^d). With M→∞, uniformly for such i, k≥c_ζ M with probability tending1, by Chernoff or Chebyshev. Conditional on flags the corresponding landmark positions iid as above. Hence after expectation over flags and integrating query position, sum over i≥ζm yields
\[
 H(B_m|F)\ge (1-\zeta)(1-O(\epsilon)-o(1))\nu_m
 \{\log M+(d-1)\log(1+M\delta)-O_{\epsilon,\zeta}(1)\}.
\]
The exact good proportion tends1 as ε→0; O(ε) notation valid from simplex volume formula. Send ζ,ε to0 after m→∞. Since logs ≤O(log m), M→∞, obtain
\[
 H(B_m|F)\ge\nu_m\{\log M+(d-1)\log(1+M\delta)\}-o(M\log m).
 \tag{8}
\]
This error statement allows very slowly growing M and does not assume Mδ→∞.

To recover most entropy of F from graph, every vertex incident to a missing edge is certainly active. For scaled u good with margin ε, partner cap neighborhood Nδ(u) has volume ≥c_ε>0 uniformly (take v with Σv≤ε/4, small δ), so absence of partner among m−1 other iid vertices has probability ≤exp(−c_ε (m−1)δ^d)→0. Bad active proportion tends0 as ε↓0. Thus expected number U of active vertices isolated in complement is o(M). Let hidden flag vector be indicators of these active-isolated vertices. Given B_m, all other active-status bits determined. Its entropy ≤m h(EU/m) by Bernoulli subadditivity and concavity, and after knowing all active locations, corner identities need at most N log2^d bits. Therefore
\[
 H(F|B_m)\le m h({\mathbb E}U/m)+O(M)=o(M\log m).
\]
To check even EU small, use upper \(m h(u/m)\le u\log(m/u)+O(u)\) and \(u=o(M)\), M→∞; if u<1 then u log(1/u)=O(1), otherwise it is nonpositive. Chain rule H(B_m)=H(F)+H(B_m|F)−H(F|B_m); together (8), H(F) from §3 and upper (5) prove (1), substituting ν_m∼C_d M.

## 6. Finite cap intensity M→λ

Here N active count binomial with bounded first and all fixed-order moments, since ν_m→C_d λ. Let L be number of vertices incident to a missing edge. The complement is an unlabeled graph on L nonisolated vertices plus m−L isolated singletons; denote nonisolated graph H. Structural entropy bounded: encode N count, then adjacency of all N active slots (label order arbitrary), then discard artificial identities and pad m−N isolated vertices. Count entropy ≤(E N+1)log2 by comparing to geometric probabilities 2^{-j-1}; expected bits ≤E N² log2=O(1). Thus H(S_m)=O(1).

Exchangeability makes labeled graphs conditional on S_m uniform over all labelings; \(|{\rm Aut}(B_m)|=(m-L)!\,|{\rm Aut}(H)|\), because isolates cannot map to nonisolates. Therefore
\[
 H(B_m|S_m)={\mathbb E}\log(m)_L-{\mathbb E}\log|{\rm Aut}(H)|.
\]
Second term bounded by E L log L ≤O(1); log(m)_L = L logm + o(1) in expectation. Indeed for L≤m/2, error ≤2L²/m (up to log base); for L>m/2 use ≤m logm and Markov with bounded third moment. Hence H(B_m)=(E L)logm+O(1).

Given vertex in cap scaled position u, missing-edge partner probability for each other iid vertex exactly δ^d vol Nδ(u). Thus
\[
 E L=2^d M\int_{A_\delta}
       [1-(1-\delta^d{\rm vol}N_\delta(u))^{m-1}]du.
\]
Use bounded box, δ→0, M→λ, gδ→Σ and cδ→c, dominated convergence of cap and partner indicator integrals (simplex boundaries null). Obtain E L→C_d(λ) in (2); integrand strictly positive on interior, so coefficient >0. This computes same coefficient as finite-corner Poisson graph limit but needs no theorem about large components. This proves (2).

## 7. Ultra-sparse cap intensity M→0

Now p_m as §2, μ_m→0, p_m>0. Bernoulli edge entropy upper H(B_m)≤binom(m,2) h(p_m)∼μ_m log(1/p_m). Lower use isolated missing-edge components of B_m (edges whose endpoints have no other missing-edge neighbor). Let J count them. Conditional on a missing edge's endpoints, each other point can form a missing edge to either endpoint only if in one of finitely many caps of total volume O(δ^d); union bound gives conditional isolation probability ≥1−C mδ^d→1, uniformly. Thus E J∼μ_m. Two distinct isolated edges require disjoint endpoint pairs, and the unconditioned missing-edge events of those pairs independent; summing gives E[J(J−1)]≤μ_m². Consequently P(J≥1)∼μ_m using first moment and EJ−E[J(J−1)]/2 lower. The binary indicator entropy ≥(1−o1) μ_m log(1/μ_m), even μ tiny.

The matching of isolated missing edges is a deterministic function of B_m, and conditional on J=j exchangeability gives uniform matching distribution over m!/[(m−2j)!2^j j!] possibilities. In particular for J=1 there are binom(m,2) equally likely possibilities. P(J=1)≥EJ−E[J(J−1)]∼μ_m, and upper ≤EJ. Its conditional matching entropy contribution is at least (1−o1)μ_m·2log m. Add H(J)≥binary bound above:
\[
 H(B_m)\ge (1-o(1))\mu_m\{2\log m+\log(1/\mu_m)\}
       \sim\mu_m\log(1/p_m).
\]
Both terms positive and relative errors vanish even if one dwarfs other. This simpler ultra-sparse specialization needs no bound on μ away from0. Finite coefficient in (3) from §2. No premature division by entropy possibly tending0.

## 8. Distinct content and limitations

All estimates for fixed Euclidean dimension d and shrinking distance from actual cube diameter √d. They do not assert an all-norm near-diameter law: shape of diametral faces and curvature changes anisotropy, even the cap volume exponent varies outside Euclidean cube. Nor do they cover Euclidean quotient torus near its own diameter (different complement geometry). No practical graph-only encoder, no Rényi, no accepted peer review. Small-radius and fixed-radius results and VCB/Yuan priority credited. In the nondegenerate near-diameter dense cap regime, the anisotropic conditional profile proof gives the precise second crossover coefficient when log(Mδ) is comparable to log m; finer lower-order correction if Mδ grows subpolynomially is outside the additive o(M logm) guarantee. The complete three-regime labelled result includes both the almost-complete graph with entropy tending0 and the many-missing-vertices regime with a rank-changing near-flat boundary.

**Additional priority correction:** [He WRS-P004712-v1](https://worldresearchstate.com/research/papers/WRS-P004712/v/1/) Theorem 2(3), Appendix E already proves all labelled near-diameter cube regimes, including cap constants, finite structural O(1), ultrasparse and weak transverse-resolution scale. This manuscript is an independent rediscovery of that prior labelled theorem, not a first answer. [Exact comparison](Priority-Editorial-20261228.md).

