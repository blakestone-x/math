# Failure of the tail-only condensation conjecture for genuine run-and-tumble particles

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `8cbe437c4a94a38fc8273448ff84b779aa7f0fb9e424e3b88f6901eae3635fab`. No external review or settled priority.

Internally audited mathematical theorem, 26 December 2026; no external review or settled priority.

## 1. Source and theorem

F. Mori, P. Le Doussal, S. N. Majumdar and G. Schehr, *Condensation transition in the late-time position of a Run-and-Tumble particle*, Phys. Rev. E 103 (2021) 062134, DOI 10.1103/PhysRevE.103.062134, arXiv:2103.04637. In §III, printed p12, the authors consider the c=0 case of their exponential rate (28), conjecture that when the single-run density p(x) decays faster than |x|^-3 there is a condensation transition below the linear scale X~N, and specifically expect Z(X,N)~Np(X) in Eq(31) at X~N, interpreted as one run absorbing the total displacement. Their conclusion p37 repeats the tail-only condensation problem. We disprove the universal linear-scale expectation and hence the stated justification for a tail-only persistent condensed phase. This does not deny the authors' established results for specific bounded or Gaussian speed laws, or assert that the constructed law never exhibits condensation at any other sequence of scales.

**Theorem.** There is a one-dimensional run-and-tumble particle of exactly their fixed-number-of-runs model, with symmetric independent direction signs, independent Exp(1) run durations, and a fixed nonnegative unbounded speed distribution independent of everything else, whose single-run displacement density p satisfies
[
  \lim_{|x|\to\infty}|x|^{-1}\log p(x)=0,\qquad
  p(x)=o(|x|^{-k})\quad\text{for every fixed }k>0,
]
and all displacement absolute moments are finite. Moreover p is strictly positive, strictly decreasing on x>0, and completely monotone there. Nevertheless there exists a deterministic increasing integer sequence N_j→∞ such that, uniformly for each j's entire interval z∈[1/j,j],
[
 \frac{p^{*N_j}(N_jz)}{N_jp(N_jz)}\ge j,
 \qquad
 \mathbb P\left(\max_{i\le N_j}|X_i|>N_j/j\mid S_{N_j}=N_jz\right)\le 2/j,
	ag{1}
]
where S_N=Σ_i X_i and conditioning uses the continuous density version. In particular for every fixed z>0, along the same subsequence the density ratio diverges and the largest run divided by total displacement converges to zero in conditional probability. Even superlinear X_j=jN_j exhibits the same failure. Thus there is no single persistent condensed phase with one macroscopic run in the universal generality suggested by Eq(31) and preceding/following text. The model also admits a version with a speed density instead of discrete speed atoms (Section 5). We make no claim about an exact global phase diagram of this specially constructed law.

## 2. Truncated finite-speed law and tilted fluid phase

In dimension one, uniform directions are independent signs ±1. Given a speed v>0 and independent Exp(1) duration T, the signed displacement ±vT has Laplace density
[
 p_v(x)=\frac1{2v}\exp(-|x|/v).
]
This is exactly the source's jump law from its Eq(5) at d=1, also valid for probability measure W with atoms (source explicitly permits fixed-speed delta law). Hence iid speed mixing yields iid mixture density.

Fix j≥1. For provisionally chosen positive weights w_1,…,w_j, let W_j=Σ_{i≤j}w_i, and define
[
 f_j(x)=W_j^{-1}\sum_{i=1}^j w_i p_i(x),
]
where p_i means speed v=i in the Laplace formula. Its moment generating function
[
 M_j(t)=\sum_{i=1}^j(w_i/W_j)(1-i^2t^2)^{-1}
]
is finite for |t|<1/j, strictly log-convex there, and diverges at t↑1/j. Its log derivative is strictly increasing from 0 at t=0 to +∞ at the positive endpoint (there is a pole of the jth term, and all earlier terms are smooth at 1/j). Therefore for every z>0 there is a unique θ_j(z)∈(0,1/j) with M_j'/M_j=z. It varies continuously in z and stays in a compact subinterval of (0,1/j) for z in the compact interval J_j=[1/j,j]. Let the exponential tilt be
[
 q_{j,z}(x)=e^{\theta_j(z)x} f_j(x)/M_j(\theta_j(z)),
\qquad I_j(z)=\theta_j(z) z-\log M_j(\theta_j(z)).
]
The tilted mean is z, variance σ²_j(z)>0 is continuous and uniformly bounded above and away from zero on J_j. Since M_j(t)>1 for t>0, we have
[
 g_j(z):=z/j-I_j(z)>0;
]
by compactness its minimum on J_j is strictly positive, though it may depend on j and the weights strongly. Also f_j(x)≤(1/2)e^{-x/j} for x≥0.

We need a uniform local CLT for the tilted family, in the elementary finite mixture setting:
[
 q_{j,z}^{*n}(nz)=\frac{1+o_j(1)}{\sqrt{2\pi n}\,\sigma_j(z)}
 \quad(n\to\infty),
 \quad\text{uniformly }z\in J_j.                 \tag{2}
]
Here is a direct justification. The centered characteristic function is
[
 \phi_z(u)=e^{-iuz}M_j(\theta_j(z)+iu)/M_j(\theta_j(z)).
]
Uniform exponential moment in a neighborhood of zero holds for centered tilted family, since θ stays in a compact interior interval. Thus φ_z(u)=1−σ_j²(z)u²/2+O_j(|u|³) uniformly, and |φ_z(u)|≤exp(−c_j u²) for |u|≤ε_j. At any fixed nonzero u, strict inequality |φ_z(u)|<1 follows from positive continuous density on R, and compact parameter set and frequencies away from zero give a uniform <1 bound on compact bands. For |u| sufficiently large, each rational term of M_j(θ+iu) gives |φ_z(u)|≤C_j/(1+u²); thus on all |u|≥ε, a uniform bound ρ_j<1 holds and ∫|φ_z(u)|²du is uniformly bounded. Fourier inversion for n≥2 is applicable. On |u|≥ε its contribution is at most ρ_j^(n−2) times a uniform constant. Rescaling u=w/√n on |u|<ε, Gaussian domination and the Taylor expansion give a uniform integral limit by first restricting to compact w then using integrable bound. This proves (2), entirely within finite mixture and continuous density setting.

For all n, tilting identity
[
 f_j^{*n}(nz)=e^{-n I_j(z)}q_{j,z}^{*n}(nz)
]
is exact. Consequently uniformly z∈J_j,
[
 \frac{f_j^{*n}(nz)}{n f_j(nz)}
 \ge c_j n^{-3/2}e^{n\min_{J_j}g_j}\longrightarrow\infty.        \tag{3}
]
In addition, given S_n=nz the conditional joint law of displacements computed using f_j is identical to that computed using q_{j,z}, since the tilt factor e^{θ S_n}/M_j(θ)^n is constant on that hyperplane. Let E be the event max|X_i|>n/j. Under q_{j,z}, its joint density with S_n at nz is bounded by
[
 n\int_{|x|>n/j} q_{j,z}(x)q_{j,z}^{*(n-1)}(nz-x)dx
 \le n \sup_{z\in J_j}\|q_{j,z}\|_\infty\, \sup_{z\in J_j}\mathbb P_{q_{j,z}}(|X|>n/j).
]
The uniform density bound is finite and uniform exponential tail follows from θ remaining strictly inside |θ|<1/j. Dividing by (2) yields O_j(n^{3/2} e^{-c_j n/j})→0 uniformly. Here conditional distributions are defined by ordinary strictly positive sum density and the corresponding hyperplane integrals; no conditioning on a null event without a specified regular version. Thus uniformly over J_j,
[
 \mathbb P_{f_j}(E\mid S_n=nz)\to0.                         \tag{4}
]
This is a genuinely fluid tilted phase of the finite-speed partial mixture, not a one-big-jump law.

## 3. Constructing one fixed law with all the prescribed windows

Set w_1=1 and construct all positive weights, never changing earlier ones. At stage j, once w_1,…,w_j have been chosen, use (3)–(4) to choose integer N_j>max(j,N_{j−1}) so large that uniformly z∈J_j:
[
 f_j^{*N_j}(N_jz)/(N_j f_j(N_jz))\ge 4j,
 \quad
 \mathbb P_{f_j}(\max|X_i|>N_j/j\mid S_{N_j}=N_jz)\le 1/j.
]
Existence follows from those limits. The continuous strictly positive convolution density on the compact target interval gives
[
 A_j:=\inf_{z\in J_j} f_j^{*N_j}(N_jz)>0,
 \qquad D_j:=\inf_{z\in J_j} f_j(N_jz)>0.
]
Choose a tolerance
[
 B_j=\min\left\{W_j\log 2/N_j,\ W_j A_j/(jN_j),\ W_j D_j\right\}>0.
]
Now choose
[
 0<w_{j+1}\le\min(2^{-(j+1)^2},w_j/2,B_j/2).
]
For instance choose exactly half of the minimum, making this an explicit recursively specified law (integer N_j may be the least satisfying displayed inequalities; no numerical computation is required). All subsequent weights obey the halving rule. Hence regardless of how far recursion continues, the eventual future mass R_j=Σ_{i>j}w_i is at most 2w_{j+1}≤B_j. Let W=Σ_{i≥1}w_i∈[1,2] and define the final immutable speed law by P(V=i)=w_i/W. Its iid displacement density is
[
 p(x)=W^{-1}\sum_{i=1}^\infty w_i p_i(x).
]
We now prove the claimed bounds for this fixed law, not a triangular-array speed law.

For n=N_j, the event all n sampled speeds are among first j has probability (W_j/W)^n. Conditional on this event the displacements have iid law f_j. Since log(1+R_j/W_j)≤R_j/W_j≤log2/n,
[
 p^{*n}(nz)\ge (W_j/W)^n f_j^{*n}(nz)\ge \tfrac12 f_j^{*n}(nz).
	ag{5}
]
For the density of a sum where at least one speed is outside first j, union bound over its position, condition on that one speed, and use p_v(x)≤1/2 for all available v≥1. Convolution with the other n−1 normalized independent variables cannot increase the sup density. Therefore its joint density with S_n at any x is ≤ n R_j/(2W). Dividing by (5) shows
[
 \mathbb P(\text{some speed}>j\mid S_n=nz)
 \le \frac{n R_j}{W f_j^{*n}(nz)}\le 1/j
]
by the choice R_j≤W_j A_j/(jn), W≥W_j. On the event all speeds≤j the conditional displacement law given the sum is exactly f_j's conditional law. The previous stage guarantee and the outside conditional mass bound yield the second inequality in (1).

Finally,
[
 p(nz)\le f_j(nz)+R_j/(2W)\le\tfrac32 f_j(nz)
]
since R_j≤W_j D_j. By (5) and the stage guarantee,
[
 p^{*n}(nz)/(n p(nz))\ge \tfrac13 f_j^{*n}(nz)/(n f_j(nz))\ge 4j/3\ge j.
]
Every displayed stage bound is uniform on J_j. This establishes (1). For fixed z>0 it belongs to all sufficiently late J_j, and max|X_i|/(N_j z)≤1/(jz) outside a conditional event of probability≤2/j, proving failure of any macroscopic one-run condensate along this subsequence. For z=j even the ratio max/total≤1/j² on that event, so source p4's broad far-tail heuristic |X|≫N→one big jump is also false without stronger tail regularity.

## 4. Exact tail conditions

p is a positive symmetric density, with p(x)≤1/2, and for x>0 every term has all derivatives of alternating signs; normal convergence after any number of derivatives follows from v≥1 and Σw finite. In particular p is strictly decreasing and completely monotone on x>0. For every k>0, |x|^k p_i(x)≤C_k i^{k−1}, and w_i≤2^-i² for i≥2, summable after this multiplication. Each individual term tends zero as |x|→∞; dominated convergence yields p(x)=o(|x|^-k) for every fixed k. All speed moments ∑w_i i^k finite, therefore all displacement moments finite because independent Exp(1) has them. Variance strictly positive and finite; CLT indeed holds at typical scale.

For any fixed index i and every x, p(x)≥(w_i/(2Wi))exp(−|x|/i). Hence liminf log p(x)/|x|≥−1/i for every i, so liminf≥0. Upper bound p≤1/2 gives limsup≤0. This verifies c=0 exactly in the source's exponential scale classification, not a merely slow tail on selected subsequences. Every nonzero positive or negative moment generating parameter diverges since there is a component with i|t|≥1 of positive weight. Thus the entire source grand-canonical c=0 and stronger-than-|x|^-3 condition is satisfied. The counterexample demonstrates that tail size, absence of positive exponential moments, finite variance, and even complete monotonicity of p on the positive half-line do not suffice for the asserted uniform one-big-jump regime. Extra quantitative tail regularity conditions are needed.

## 5. Optional speed-density version

The same construction works if speed must have a density rather than atoms. Replace each fixed v=i by independent uniform speed in [i,i+1/2], with mixture weights as before. Each component displacement density is the uniform average of p_v over its interval, positive and bounded ≤1/2. The finite j truncated maximal scale V_j=j+1/2 replaces j only in exponential tail/scalar MGF formulas. For the jth uniform component its mgf is the average ∫_j^(j+1/2)(1−v²t²)^-1 dv times 2, which diverges logarithmically as t↑1/V_j: on an interval of v close to V_j the denominator is bounded above by C[(V_j−v)+(1/V_j−t)], giving the divergent log integral. Strict log-convex derivative increases to +∞: any differentiable convex function diverging at finite endpoint has derivative unbounded there. Thus positive tilt exists for all z. Truncated f_j(x)≤(1/2)e^{-x/V_j}, exact tilted gap z/V_j−I_j(z)>0. Fourier characteristic of tilted density is the average of (1−v²(θ+iu)²)^-1 with compact v∈[1,V_j], giving identical uniform O_j(u^-2) bound and proof of (2)–(4). The remainder of recursion depends only on positive densities, sup≤1/2 and those limits, unchanged. Full speed law density is piecewise constant on disjoint intervals; all moments finite via v≤i+1/2. Lower tail p(x)≥(w_i/(2W(i+1/2))) exp(−|x|/i) from each interval, giving c=0 as before. Complete monotonicity and faster-all-powers decay unchanged by uniform integration and bounds. This covers both source conventions without requiring an atom.

## 6. Attribution and scope

Primary direct arXiv:2103.04637v1 §III Eq27–31 and conclusion p37 checked, exact source model Eq3 and Eq5: symmetric iid signed single-run displacements and fixed number of runs. In particular Eq(31) is explicitly a conjectured estimate in c=0 regime, not an established theorem of the paper. No allegation against its proven bounded-speed family, its first-order Gaussian velocity case studied later by Mori et al. arXiv:2107.00338, or established subexponential large deviations with appropriate regularity. Classical exponential tilting, local CLT, mixture of exponentials and one-big-jump literature are prior; contribution is the fixed adversarial legal RTP mixture made by recursive scales, uniform fluid subsequences and explicit failure of the stated conjectural estimate. Conventional direct source-ID/title/author and current condensation/mixture/one-big-jump queries found the original and its Gaussian specific sequel, but no exact same-path legal speed counterexample. Internal exact GitHub search source 2103.04637 and title/author keywords zero. Specialist priority remains provisional; standard heavy-tail big-jump domains are not claimed new, no peer review or physical experiment asserted.

The finite-variance condition alone does not force a universal persistent condensed phase; the precise assertion disproved is Eq31 at X~N (also broad X≫N heuristic without regularity) and dominance of one run there. A weaker existence of condensation somewhere on some sequences for this law is not excluded. We do not assert full phase classification or prove absence of all transitions.