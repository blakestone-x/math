# Non-symmetric quarter-plane: unique positive harmonic ray and automatic welding under K1–K2

**Candidate companion, independent review required.** This extends the symmetric HRT finite-variance positive-ray candidate to the non-symmetric geometry allowed by Hoang. No assertion that K1 or K2 can be dropped, nor that all signed harmonic functions have the same growth. The prior queue includes recent cone Martin theory, so novelty is provisional.

## 1. Precise source and theorem

Viet Hung Hoang, *Discrete harmonic functions for non-symmetric Laplace operators in the quarter plane*, Markov Processes and Related Fields 28 (2022), 605–653, https://arxiv.org/pdf/2201.09985v2 and https://www.math-mprf.org/journal/articles/id1652/. The source's H1–H4 are coordinate increments at most 1, characteristic function of modulus 1 only at the origin on the Fourier torus, finite second moments, and zero means. Our theorem in fact uses the slightly weaker assumption that the characteristic function equals 1 only at the origin. To apply the source's geometry lemmas, lazify the increment law, replacing it by the mixture of the given law with a mass at zero, of weights 1/2 each. Its characteristic function is (1+φ)/2, whose modulus equals 1 if and only if φ=1. The lazy kernel is precisely K/2, so the zero set, projections, root branches, K1–K2, and boundary pairing are unchanged. Its covariance scales by 1/2, preserving the angles and all ratios used below. Its harmonic equation is also identical. Thus all source lemmas apply to the lazy law, while the probabilistic estimates can use the original rate-one Poissonized law under the weaker assumption. In what follows H2′ denotes this weaker assumption; H2 refers to the literal source version. K1 is the nonselfintersecting kernel projection pair with opposite orientations and nonzero parametrization derivatives away the tip (source pp.11–12, Lemmas5–6). K2 is the pair of strict inequalities minus the covariance less than each coordinate variance (p.13). K3 is its asymptotic power assumption on the derivative of the real shift at infinity (p.24), for which source Lemma14 gives a sufficient fourth-moment/nonzero-jet condition. The source's Theorems2–3 construct a signed harmonic basis under K1–K3. We do not claim their entire signed basis construction here.

Write Q={1,2,...}² and kill on leaving Q. Let
\[
 K(x,y)=xy-\mathbb E[x^{1-\xi_1}y^{1-\xi_2}],\qquad
 H(x,y)=\sum_{i,j\ge1} h(i,j)x^{i-1}y^{j-1}.
\]
Under H1,H2′,H3,H4 and K1–K2, there exists a nonzero nonnegative harmonic function, and all nonzero nonnegative harmonic functions constitute one strictly positive ray. Moreover the source's kernel-curve boundary pairing admits conformal welding into complementary Jordan domains by maps \(\psi_i\) from the two bounded projection domains, matching on the paired boundaries and sending the common tip to infinity, without K3. Each map satisfies uniformly as z→1 in its domain
\[
 \lim \frac{\log|\psi_i(z)|}{\log(1/|1-z|)}=\beta,
 \quad
 \beta=\frac{\pi}{\arccos(-\operatorname{Cov}(\xi_1,\xi_2)/\sqrt{\operatorname{Var}\xi_1\operatorname{Var}\xi_2})}>1.
\]
Both maps extend analytically to the open unit disk, and a nonzero constant times
\[
  [\psi_1(x)-\psi_2(y)]/K(x,y)
\]
is the generating function of the positive ray (removable zeros interpreted analytically). No exact corner asymptotic equivalent is needed. For the original K3-class this identifies the degree-one harmonic generator up to the arbitrary conformal affine normalization.

Primary Lemmas5–6,8–9 give Jordan geometry, orientation, regularity away the tip, and a holomorphic continuation of the pairing X from the second curve to the first, crossing the interior/exterior sides. Those lemmas use H1–H4,K1 (K2 gives strict nondegeneracy of the two angles); they precede K3. The proof below uses only these statements, not the source's K3-dependent welding or corner equivalent.

## 2. Probabilistic growth bound, no exchange symmetry

Here use the full dyadic killed-heat argument already written in companion candidate
Proof.md (24306 B SHA256 841df7577f1e6eeb22086621c2b5ef0d233b0093b3232767e9a4eca92919c214), §§3–4. Its only uses of exchange symmetry were the availability of an interior advancing word and exchanging the coordinate roles for reverse seeding. Here are the replacements, with the argument summarized to specify exactly the dependency.

The covariance is nonsingular: a nonzero real direction of zero variance would have zero scalar increments almost surely by centering, contradicting H2′ at sufficiently small nonzero Fourier vector. Thus the whitening produces wedge angle θ in (0,π), β=π/θ. Since S=ξ1+ξ2 has positive variance and mean zero, some step has positive sum; the only possibilities are (1,0),(0,1),(1,1). If (1,1) is available, repeat it. If only (1,0) among these is available, some step (a,1) exists because ξ2 is centered nonconstant. From any point in Q, take enough (1,0) steps followed by (a,1) to produce displacement (1,1) without leaving Q. The alternative (0,1) is identical with coordinates interchanged. The resulting finite positive-probability word advances both coordinates from every point. The reversed walk has a fixed positive normal step for each face, again by nonconstant centered coordinates; its other coordinate can be protected by starting far along the face. All constants may be chosen uniformly over the two faces.

Poissonize at rate one. Finite-variance invariance gives the same forward dyadic block probability ≥c L^{-β} to advance between whitened interior compact sets at spatial scales r and Lr in time L²r², for arbitrarily large fixed L, all sufficiently large r. This uses the killed Brownian wedge Bessel heat kernel for a starting compact at distance O(1/L) on the scaled wedge and target fixed interior compact; the Brownian event is a positive-margin continuous-path event, and convergence is uniform by compactness. Iterating at deterministic geometric blocks gives a forward probability ≥cε R^{-β-ε}. In the reverse direction, when the endpoint is within δR of one face and at distance ≍R from the vertex, a scalar Brownian normal interval block from height r to height Lr, with bounded horizontal displacement D Lr, costs ≥c'/L. Its normal/horizontal Brownian correlation is harmless by orthogonal independent Gaussian decomposition. With δ small, the sum of horizontal displacements is less than the initial distance to the other face; the final height lies between constant multiples of R. Iterating after a fixed finite seed if needed yields probability ≥cε R^{-1-ε}. Endpoints already in the interior need no such climb. Times used in both constructions are deterministic given the endpoint and bounded by CR². Pad their middle by times between cR² and CR² to obtain a common deterministic t_R.

For two endpoints in a fixed interior compact at scale R, the killed middle point-to-point transition is ≥cR^{-2} uniformly over these times. Indeed the Poissonized unrestricted LLT follows by Fourier inversion from Re φ<1 away zero (H2′ suffices, no discrete-time aperiodicity requirement) and the centered nonsingular quadratic expansion. In a sufficiently short time block with endpoints nearby the unrestricted mass ≥c/t; paths leaving a large interior ball are bounded on the first half by the maximal L² inequality times the uniform unrestricted second-half mass ≤C/t, and on the last half by the reversed argument. Choose short time relative to ball radius to make this exit contribution smaller than the LLT lower bound. Chain overlapping interior balls along the straight segment and sum intermediate lattice points; finitely many blocks suffice on the compact. Transposing the reverse killed kernel and multiplying all bounds gives, after reallocating ε,
\[
 \inf_{R\le\|y\|_\infty<2R} P^Q_{t_R}(x,y)\ge c_{x,\epsilon}R^{-\beta-3-\epsilon}.
\]
Every specified finite x is allowed. The finite positive advancing word provides the initial seed with fixed time/probability. This is exactly the preceding symmetric manuscript's dyadic proof with the above replacements; no Brownian asymptotic for the discrete cone is assumed.

If h is nonnegative harmonic, Tonelli gives P^Q_t h=h, since the discrete harmonic equation holds for every number of steps. Thus shell sums are O(R^{β+3+ε}), and positive coefficients imply
\[
 H(r,r)\le C_\epsilon(1-r)^{-\beta-3-\epsilon},\quad 0<r<1.
\tag{1}
\]
This makes H analytic in the open bidisk. Existence follows by the finite-box positive exit functions with value 1 upon leaving the large box into Q and zero on killing, normalized at the fixed x0=(1,1). They are nonzero by the advancing word. A killed walk need not be able to reach every fixed y from x0, and no such assumption is needed. The needed local boundedness is obtained by the coordinatewise monotonicity of the exit functions h_N. This monotonicity follows by using the same increment sequence, the upper-exit event from {1,...,N}² before killing is increasing in the starting coordinates, with an admissible upper crossing defined as the first time some coordinate exceeds N and both remain positive. If y≤(m,m), then h_N(y)≤h_N(m,m); the forward advancing word from x0 reaches (m,m) with fixed probability before exiting any sufficiently large box, so h_N(x0)≥c_m h_N(m,m). This provides the uniform bound for every fixed y. As positive increments in both coordinates are bounded above by 1, each live successor from a fixed point lies in a finite box; diagonal limits preserve harmonicity. The nonzero normalized limit h has h(x0)=1.

The uniqueness argument below establishes a nonnegative ray, but strict positivity at every point should not be inferred from inaccessible endpoints. It follows instead by forward advancement: if h(y)=0, positivity and harmonicity force h to vanish at every point reachable from y, including all y+(m,m). Starting at y, the large-shell killed lower bound applies to every endpoint in that shell, so h vanishes at all sufficiently large points. From any other fixed point x, the harmonic equation then propagates zero backwards only if every path eventually leaves the finite residual set or is killed; the finite substochastic transition on this set has spectral radius <1, because from each point the fixed forward word exits in bounded time with positive probability. Thus h≡0, contradiction. This also shows why no killed irreducibility assumption is needed.

## 3. Tip regularity from finite variance

Put S=ξ1+ξ2, D=ξ1−ξ2, and A=E S², B=E SD, C=E D². Positive definiteness gives AC−B²>0; K2 is |B|<A. For the kernel root near (1,1), source parametrization x=η(s)s, y=η(s)s^{-1}, s=e^{iv}, set η=e^{-q}. Then Re q≥0 and
\[
 G(q,v)=E e^{qS-ivD}-1=0.
\]
The assumption S≤2 and finite second moments imply continuous first and second derivatives up to Re q=0 for real v, by dominated convergence, and the uniform Taylor expansions
\[
 G=\tfrac12(Aq^2-2iBqv-Cv^2)+o(|q|^2+v^2),\
 G_q=Aq-iBv+o(|q|+|v|),\
 G_v=-iBq-Cv+o(|q|+|v|).
\]
For completeness q→0 by source continuity; the first expansion rules out |q|/|v|→∞ (divide by |q|²), so all subsequential ratios for v>0 solve the quadratic. Re q≥0 selects the unique root with positive real part:
\[
 q(v)/v\to d+iB/A,\qquad d=\sqrt{AC-B^2}/A>0.
\]
For v>0 small the root lies in Re q>0 and G_q≠0, so implicit differentiation (real v, holomorphic q) gives q'→d+iB/A. Hence the two parametrizations z1=e^{-q+iv}, z2=e^{-q-iv} have limiting derivatives −d+i(1−B/A), −d−i(1+B/A), respectively. Conjugation gives the other branch; the two angles are
\[
 \theta_1=2\arctan((1-B/A)/d),\quad
 \theta_2=2\arctan((1+B/A)/d).
\]
They lie strictly between 0 and π; source Remark7, or direct trig, gives (θ1+θ2)/2=θ. In each domain near 1 write polar coordinates for 1−z, with radius r and |φ|<ω_i(r), where ω_i(r)→θ_i/2. Along the boundary r_i(v)=|1−z_i(v)| obeys r_i(v)/v→a_i>0 and r_i'(v)→a_i. Its inverse v_i(r) therefore satisfies r v_i'/v_i→1. The derivative of the argument times r converges to 0, since the radial direction and curve velocity asymptotically coincide, so r ω_i'(r)→0. These polar descriptions hold on a small neighborhood because the curves are locally graphs of angle over radius and the opposite branches are conjugate. The bounded interior is the inward wedge, by orientation and inclusion in the unit disk. Uniformly there 1−|z|≍r.

## 4. Global welding without K3

Away the tip the two projection curves are smooth regular Jordan arcs by source Lemmas5–6; at the tip the preceding C¹ one-sided regular branches meet at nonzero angle. Thus the full compact curves are chord-arc: local arclength ≤C chord follows from graph charts and the nonzero angle across the corner, and pairs separated in curve parameter have a positive chord minimum by injectivity and compactness. The boundary pairing X and its inverse are bi-Lipschitz in arclength, because their common parameter has derivative magnitudes continuous/nonzero away the tip and finite nonzero one-sided limits there, with a finite chart cover. Equivalently they are bi-Lipschitz for chord distance. The orientation is reversed by K1.

Each chord-arc Jordan curve is a quasicircle (Ahlfors bounded-turning criterion); its Riemann map has a quasiconformal sphere extension, hence a quasisymmetric boundary parametrization. Composing the two parametrizations with X gives an orientation-reversing quasisymmetric circle identification. Use inversion on the exterior disk to reverse orientation and the standard quasisymmetric conformal welding theorem: extend the circle map quasiconformally on one side (Beurling–Ahlfors), set its Beltrami coefficient there and zero on the other, solve the sphere Beltrami equation, and compose with the disk parametrizations to obtain complementary conformal maps matching the boundary identification. This construction gives a quasicircle seam and Carathéodory homeomorphisms of the closures. Postcompose both by a Möbius transformation carrying the common tip to infinity. These are the desired ψ_i. No source K3 assumption is used.

At a finite seam point the seam is analytic. Indeed source Lemma9 extends X locally holomorphically with nonzero derivative, mapping the exterior of the second projection to the interior of the first. The local function J(y)=ψ2(y) on the interior, ψ1(X(y)) on the exterior, with matching boundary values, is continuous and holomorphic off the smooth source arc. Morera across that smooth arc makes it holomorphic; it is locally injective by the homeomorphic side images and opposite domains. Thus it is conformal and maps the smooth real-analytic kernel arc to a regular analytic seam. Alternatively smoothness of the arc is sufficient for the global gluing of continuous piecewise holomorphic functions, using J as its local coordinate. Only the tip is at infinity.

## 5. Asymptotically conformal corner sewing

Write β=2π/(θ1+θ2). Choose small common parameter v0>0 and truncate the two domains at r_i(v0). Map these two tip sectors to complementary sectors of the same disk, via
\[
 \Phi_i(z)=v_i(r)^\beta
 \exp\{i[c_i+\beta\theta_i\phi/(2\omega_i(r))]\},\qquad
 c_1=0,\ c_2=\pi.
\tag{2}
\]
The first image sector has angular width βθ1, the second βθ2; both together cover the disk. The pairing matches values because the first upper branch has φ negative and the second lower branch φ positive, and the boundary output angles agree modulo 2π; the other branch matches likewise. Radii coincide since the same v parameter is used. Each chart preserves orientation (multiplication by -1 in 1−z is conformal). In logarithmic polar coordinates (log r,φ), the derivative matrix has diagonal entries β r v_i'/v_i and βθ_i/(2ω_i), with one zero off-diagonal and the other bounded in magnitude by C|rω_i'|. It tends uniformly to βI as r→0. Since logarithmic coordinates are conformal on these sectors, the quasiconformal distortion of each Φ_i tends to 1 uniformly near the tip.

Set Ψ_i=1/ψ_i, using sphere coordinates; near the tip these are conformal and map the tip to 0. On the complementary images of the two truncated sectors define
\(G(w)=\Phi_i(\Psi_i^{-1}(w))\), and match boundary values and G(0)=0. The glued chart is a homeomorphism onto the disk: the two side images are disjoint complementary sectors, boundary pairing gives compatible homeomorphisms on their common radial sides, and the closure local homeomorphisms at the tip yield a neighborhood of 0 in the domain. On either side G is QC with distortion tending to 1. Across the seam away 0, the local straightening above gives a smooth arc, so the standard Sobolev gluing across a smooth arc gives QC (one may also straighten the quasicircle globally). Locally finite Dirichlet energy follows from bounded distortion and the area formula for the two injective pieces, since the image disk has finite area. Across the puncture 0 use removability of an isolated point for bounded QC homeomorphisms, or the same finite-energy removable-point argument. The seam has area zero (smooth away 0), so for every K>1 there is a neighborhood where the a.e. distortion is ≤K.

Local Mori Hölder estimates for this K-QC map and inverse imply
\(c|w|^K\le|G(w)|\le C|w|^{1/K}\).
Since by (2) |G(w)|≍r^β, these give
\[
 c_\delta r^{-\beta+\delta}\le|\psi_i(z)|\le C_\delta r^{-\beta-\delta}\quad(\delta>0)
\tag{3}
\]
uniformly in both tip sectors, by taking K sufficiently near 1. This is a two-sided logarithmic exponent, not an equivalent or derivative asymptotic. Finite variance suffices even without Dini convergence.

## 6. Entire-function rigidity without coordinate symmetry

The harmonic equation multiplied by x^{i-1}y^{j-1}, or indexed coefficient comparison, gives source functional equation
\[
 K(x,y)H(x,y)=A_1(x)+A_2(y)-a_0,\quad
 A_1(x)=K(x,0)H(x,0),\ A_2(y)=K(0,y)H(0,y),\ a_0=K(0,0)H(0,0).
\]
The skip-free positive assumption ensures no additional boundary terms. Define F(t)=A_1(ψ1^{-1}(t))−a0/2 in the first image and F(t)=−A_2(ψ2^{-1}(t))+a0/2 in the second. On the finite common boundary, K(X(y),y)=0 and H analytic there, hence these expressions match continuously. At each such point use the local analytic J established above to apply Morera across the smooth source arc, so F is entire. On the two domains,
\[
 K(x,y)H(x,y)=F(\psi_1(x))-F(\psi_2(y)).
\tag{4}
\]
Because K is bounded on the closed bidisk and coefficients h≥0, (1) gives |A_i(z)|≤C(1−|z|)^{-β−3−ε}. All t→∞ correspond uniformly to the tip in the relevant side, and 1−|z|≍r. The lower inequality in (3) bounds |F(t)|≤C(1+|t|)^{(β+3+ε)/(β−δ)}. Thus F is a polynomial.

Suppose its degree m≥2. Choose ε,δ>0 sufficiently small and a<1 close enough to 1 that
\(a(\beta+\delta)<\beta-\delta\) and
\(2(\beta-\delta)>\beta+3+\epsilon-2a\);
this is possible exactly because β>1. For small r>0 put x1=1−r, x2=y=1−r^a. All are real interior points of their respective domains by the local inward wedge. Subtract (4) for x1 and x2 at the common y. By (3), |ψ1(x2)|/|ψ1(x1)|→0, hence the polynomial difference on the right has absolute value at least c r^{-m(β−δ)}. Centering and finite second moments give K(x,y)=O((|1−x|+|1−y|)^2) on [0,1]² near (1,1): the first derivatives vanish and second derivatives are uniformly bounded by the corresponding second increment moments (nonnegative integer exponents). Thus the left difference has absolute value at most C r^{2a} H(1−r,1−r)≤C r^{-β−3−ε+2a}, a contradiction.

Therefore F(t)=at+b. If a=0, (4) implies K H identically zero on a product open set; by analyticity and nonzero K this forces h=0. Otherwise H=a(ψ1−ψ2)/K on the product domain. Every nonzero nonnegative harmonic function uses the same welded pair; their coefficients are proportional there, hence on the entire bidisk by analyticity. The scalar proportionality is positive real since the functions are nonnegative nonzero. Section2 proves existence and strict positivity. Finally fixing any y0 in the second interior in (4) gives the analytic continuation ψ1(x)=K(x,y0)H(x,y0)/a+ψ2(y0) to the whole open disk, and fixing x0 similarly gives ψ2. Thus the quotient is analytic after removable zeros in the entire bidisk and no separate near-origin continuation assumption is needed for the degree-one ray.

The argument does not require symmetry of h or of the increments. The symmetric companion instead used parity of the entire F; the present mixed difference replaces that condition.

## 7. Prior and scope

Classical finite higher moment cone Martin-boundary uniqueness results (Denisov–Wachtel; Duraj–Raschel–Tarrago–Wachtel arXiv2003.03647, Theorem4) and Raschel small-step quarter-plane formulas remain prior within their hypotheses. Hoang's paper itself already constructs the conformal welding and degree-one signed generator under K1–K3; the distinct candidate contributions here are automatic welding without K3 under the remaining hypotheses, a finite-variance logarithmic corner exponent via asymptotically conformal sewing, and positivity/uniqueness under this finite-variance nonsymmetric scope. No claim that the full general nonsymmetric quarter-plane without K1–K2 is resolved; no claim about higher signed polynomial generators. The indexed exact-source search and live math repository search for 2201.09985 returned original source and no matching repo file; specialist priority checks remain provisional. No external publication or formal verification claimed.
