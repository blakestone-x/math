# All trivariate Gaussian moment secants: complete dimension classification in every degree and component count

26 December 2026. Two independently assigned cold mathematical audits passed on exact frozen trivariate companion SHA256 0baadc2479eb5150ee00852a55f23e3537c421a89fbf3a2b83a8796b7ea0b4e1. All fourteen exact modular rank certificates independently reproduced and replayed. No settled first-priority or external-acceptance claim.

## 1. Source, prior and exact theorem

Améndola–Ranestad–Sturmfels, *Algebraic Identifiability of Gaussian Mixtures*, arXiv:1612.01129v2, https://arxiv.org/pdf/1612.01129 , Int. Math. Res. Not. 2018(21), 6556–6580, DOI10.1093/imrn/rnx090, Eq.(1), studies expected dimensions for moment secants. The bivariate Conjecture2 is the separate parent proof; this note extends the actual dimension classification to three variables. The n=3,d=3,k=2 case is genuinely defective, as already proved by ARS Theorem1/13. Peter Graham, *Gaussian mixture length at order three equals one plus slice rank for complex covariances*, Hexagon 2612.00466v1 https://hexagonmath.org/pdf/2612.00466v1 , published Dec2–3, 2026, DOI10.5281/zenodo.24758693, gives complete cubic classification in all dimensions, explicitly solving ARS Conj18; this exact result is prior and not a novelty claim here. His separate quartic paper Hexagon2612.00437v1 https://hexagonmath.org/pdf/2612.00437v1 , Dec3 2026, gives quartic results at n≥944 admissible k and the defect-one diagonal n≥8,k=n+3; neither asserts this all-degree trivariate theorem.

Close priors also include Blomenhofer arXiv:2307.03850 and Blomenhofer–Casarotti arXiv:2312.12335, which prove broad high-dimensional bounds and investigate degree 4–6 computationally, including small variable counts. ARS likewise reports extensive finite computations. We do not claim first low-degree experiments or rational identifiability. The contribution is the complete all-degree, all-component dimension result in three variables, using classical triple-point theorem for P³ and a finite exact positive-definite covariance certificate. The classical input is Ballico–Brambilla–Caruso–Sala, *Postulation of general quintuple fat point schemes in P³*, arXiv:1103.5317 https://arxiv.org/pdf/1103.5317 , J. Algebra 363 (2012), Theorem1 p2, directly checked rendered primary source, explicitly characteristic zero and good postulation for any general union of points of multiplicities 2,3,4,5 in degree d≥11. Their Remark14 notes stronger d≥9 threshold for multiplicities ≤4 based on Ballico–Brambilla and Dumnicki; we use definitive Theorem1 d≥11 and independently certify all smaller degrees, so need not rely on the stronger secondary statement.

Current exact primary searches for trivariate unrestricted Gaussian full moment secant classification found these sources, cubic and quartic specific priors and different common/centered covariance models; no matching all-degree theorem located. Live repository searches for “trivariate Gaussian”, “Gaussian mixture moment varieties through order four” and 1103.5317 all returned zero at this checkpoint. Specialty archive coverage remains incomplete; priority provisional.

Let G_{3,d} be the projective Zariski closure of all trivariate Gaussian moments of total order ≤d including zeroth moment one. Put \(B_d=\binom{d+3}{3}\) (ambient vector dimension). Each unrestricted Gaussian has three means and six symmetric covariance entries, hence nine parameters, with one additional cone weight.

**Theorem.** For every d≥2 and k≥1,
\[
 \dim \operatorname{Sec}_k(G_{3,d})=
 \begin{cases}
 17,& (d,k)=(3,2),\\
 \min\{10k-1,B_d-1\},&\text{otherwise}.
 \end{cases}
\]
For d=0,1 the image fills ambient dimension 0,3 respectively. The sole trivariate defect in the actual expected-dimension sense is the already known third-order two-component defect of two. For d≥4 all secants are nondefective, with no degree or component-count restrictions. On the normalized parameter space generic complex fibers have dimension \(10k-1-\dim\operatorname{Sec}_k(G_{3,d})\); in the third-order two-component case it is two. Thus algebraic finite-to-one identifiability holds whenever the parameter count fits and this exceptional pair is excluded. Neither rational identifiability, real/global uniqueness, noise stability, nor arbitrary higher ambient n is asserted.

## 2. Cone Jacobian and generic triple-point specialization

With \(\mu\in\mathbb C^3\), symmetric \(\Sigma\in\mathbb C^{3\times3}\) write
\[
 \exp(\mu\cdot t+\tfrac12t^T\Sigma t)
 =\sum_{\alpha\in\mathbb N^3}m_\alpha(\mu,\Sigma)t^\alpha/\alpha!.
\]
This is a formal polynomial moment generating function, equal to actual Gaussian moments for real means and real positive-definite covariances. The unrestricted cone mixture map is
\[
 \Phi_\alpha=\sum_{\ell=1}^k w_\ell m_\alpha(\mu^{(\ell)},\Sigma^{(\ell)}),\qquad |\alpha|\le d.
\]
As in the bivariate parent proof, its image closure is affine cone of the projective k-th secant: linear combinations of Gaussian moment vectors span secants, and positive real covariance, mean and weight parameter domain is nonempty Euclidean-open, Zariski dense. Normalizing by nonzero sum of weights removes exactly one scale dimension. In characteristic zero generic Jacobian rank equals affine image dimension.

Set w_\ell=1. At moment-column index α, the ten parameter rows per component, in order weight, means i=1..3, covariance (i,j) with 1≤i≤j≤3 lexicographic, are
\[
 m_\alpha,\quad
 \alpha_i m_{\alpha-e_i},\quad
 \begin{cases}
 \alpha_i(\alpha_i-1)m_{\alpha-2e_i}/2,&i=j,\\
 \alpha_i\alpha_j m_{\alpha-e_i-e_j},&i<j.
 \end{cases}
 \tag{1}
\]
Negative-index moments zero. Differentiation gives these rows, with a single off-diagonal covariance exponent coefficient \(t_i t_j\), not half. At zero covariance, \(m_\alpha=\mu^\alpha\); pairing polynomial of degree ≤d with Jacobian rows gives value and all first/second derivatives at each mean up to nonzero diagonal factors 1/2. Thus kernel exactly forms vanishing to third order at k generic affine points. Homogenizing gives triple-point system in P³ with each point imposing length ten; affine chart contains generic configurations.

For d≥11 Theorem1 of Ballico–Brambilla–Caruso–Sala applies with only triples (set their w=x=z=0,y=k). Good postulation means kernel dimension \(\max(0,B_d-10k)\), equivalently specialized rank \(\min(B_d,10k)\). This is maximal possible, so a nonzero minor in the full polynomial Gaussian map gives same generic rank. Zero covariance specialization is legal even though it is outside real positive definite open. No new fat-point theorem claimed. For d≤2 a single component already supplies all moments through quadratic order; mean and covariance recover arbitrary first/second moment prescriptions. All finite remaining degrees d=3,...,10 handled next, including explicitly credited cubic prior.

## 3. Two critical coefficient counts per degree suffice

For fixed d,k maximum possible rank is \(\min(B_d,10k)\). Put \(k_-=\lfloor B_d/10\rfloor\), \(k_+=\lceil B_d/10\rceil\). If witness matrix at k_- has full row rank 10k_-, then linearly independent rows remain so upon taking the first 10k rows for k≤k_-, proving full row rank for smaller component counts. If witness at k_+ has full column rank B_d, adding more arbitrary component rows preserves that submatrix and proves full column rank for every larger count. When bounds coincide only one witness needed. This uses no interpolation or generic parameter stability hypothesis.

At d=3, B_d=20 and k=2 witness cannot be full rank: ARS Theorem13 gives exactly affine rank18 (projective17). Graham's prior all-cubic classification gives full ambient for k≥3, one component dimension9. We independently check rank18 at k2 and rank20 at k3 for consistency, and use ARS for upper bound at defective pair. No first cubic solve claim.

## 4. Exact arithmetic certificate d=3,...,10

Generate 29 components by deterministic integer recurrence
\[
 z_0=271828,\qquad z_{t+1}=(1664525z_t+1013904223)\bmod 2^{32}.
\]
Use each successive residue once. For each component take nine successive draws: three means \(z\bmod101-50\); three diagonal covariance entries \(25+z\bmod50\); three off-diagonal entries \(z\bmod21-10\), order \(\Sigma_{12},\Sigma_{13},\Sigma_{23}\). First k components for each witness. Every covariance matrix real symmetric strictly diagonally dominant with positive diagonal: each diagonal≥25 and sum of absolute offdiagonal entries≤20, hence positive definite by the quadratic form inequality \(2|x_ix_j|\le x_i^2+x_j^2\). Weights one. This sequence is an explicit compact encoding of fixed integer witnesses, not a probabilistic proof.

Use prime P=1009 (trial division through sqrt confirms primality), and compute moments mod P by
\[
 m_0=1,\qquad
 m_\alpha=\mu_i m_{\alpha-e_i}
  +\sum_{j=1}^3(\alpha_j-\mathbf1_{j=i})\Sigma_{ij}m_{\alpha-e_i-e_j},
 \quad\alpha_i>0 ,
 \tag{2}
\]
choosing first positive i. Derive from \(\partial_{t_i}E=(\mu_i+\sum_j\Sigma_{ij}t_j)E\). Each term lower degree. Every derivative entry (1) integer for integer parameters, so modular nonzero minor proves actual complex rank at least that number.

Order moment columns by total degree h increasing, α1 increasing 0..h, then α2 increasing 0..h−α1, α3 determined. Order component rows as in (1). Perform finite-field Gaussian elimination scanning columns ascending, choosing first nonzero row at or below current pivot, swap, then clear below using modular inverses. Exact ranks and products of successive nonzero pivot values mod1009 (compact deterministic check of elimination, not asserted signed determinant of leading square minor):
\[
\begin{array}{r|r|r|r|r}
d&k&B_d&\mathrm{rank}&\text{pivot product}\\\hline
3&2&20&18&468\\
3&3&20&20&808\\
4&3&35&30&772\\
4&4&35&35&873\\
5&5&56&50&370\\
5&6&56&56&408\\
6&8&84&80&39\\
6&9&84&84&684\\
7&12&120&120&568\\
8&16&165&160&927\\
8&17&165&165&748\\
9&22&220&220&546\\
10&28&286&280&496\\
10&29&286&286&137
\end{array}
\]
Standalone exact checker saved alongside: Amendola-Ranestad-Sturmfels-Trivariate-Gaussian-All-LowDegree-Exact-Modular-Checker-20261226.js, 2756 UTF-8 bytes, SHA256 030ca3b971d07ba34165dff6502992621b123615908194044119b3e8c49be164. It verifies prime modulus, covariance dominance, recurrence and derivative matrix, each rank/pivot product and prints ALL 14 CASES PASS. Uses BigInt for exact 32-bit generator, integer Number arithmetic for residues (all products safely below 2^53: modular products ≤1008², moment recurrence at d≤10 has at most four terms each bounded by 75·10·1008 before reduction, derivative factors ≤100), explicit modular inverse check, no floating-point rank or tolerance. All fourteen cases actually executed successfully. Independent derivation can use exact integer moments with modular reduction or Wick pairing expansion to independently verify matrices. In every d=4,...,10 both floor/ceil witnesses have full required rank (only one in coincident cases). Section3 therefore proves all k in these degrees, completing theorem with Section2.

## 5. Interpretation and limitations

Projective dimension equals generic cone rank minus one because cone nonzero. On nonzero-total-weight chart weight rescaling identifies cone map as normalized moment map times scale; hence parameter dimension 10k−1 and image dimension stated give exact generic fiber dimension by fiber dimension theorem. Generic zero-dimensional fibers finite as finite-type affine schemes (underlying sets); this is algebraic identifiability, not rational uniqueness. The d3,k2 fiber defect two prior. At d≥4 normalized expected dimension exact all k; when parameters exceed ambient generic fibers positive-dimensional, not identifiability.

This is a complete low-dimensional trivariate classification companion, not a general n≥4 theorem or solution of printed quartic conjecture in arbitrary n. Earlier cubic results of ARS and Graham, Blomenhofer finite computations and large-n bounds, and classical P³ triple-point postulation explicitly credited. Two independent cold mathematical and exact-checker audits passed; no external acceptance or settled priority.
