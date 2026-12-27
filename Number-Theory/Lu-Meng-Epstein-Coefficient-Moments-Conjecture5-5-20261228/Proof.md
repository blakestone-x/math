# Higher coefficient moments of the planar Epstein zeta function: exact unattained infimum, including primitive arithmetic forms

Independently internally audited mathematical theorem. Source Zhipeng Lu and Xianchang Meng, *Asymptotic estimate on the distance energy of lattices*, Contributions to Discrete Mathematics 20(2) (2025),422–437, DOI 10.55016/ojs/cdm.v20i2.76744. Direct current final PDF https://cdm.ucalgary.ca/article/download/76744/58629/272969#page=8 physical p429 Eq(5.8) defines Z_{Q,k}(s)=Σ_{n≥1}r_Q(n)^k n^{-s}, r_Q(n)=#{(x,y)∈Z²:Q(x,y)=n}, for k≥3. Immediately following, Conjecture5.5 asserts Z_{Q,k}(s)≥Z_{Q_{−3},k}(s) for all k≥1,s>1, also suggesting extension after analytic continuation. It cites Cassels's ordinary Epstein minimum. Direct preprint arXiv2211.12682v1 (Nov23 2022) https://arxiv.org/abs/2211.12682, §5 Eq(5.11) and Conj5.5 identical; abstract latest one version with published metadata. Q_{−3}=x²+xy+y², their Eq(5.2), and earlier §5 considers arithmetic lattices scaled to covolume one. There is no explicit determinant condition in the printed conjecture, so distinguish literal integer-form statement and geometrically meaningful fixed-covolume version. We establish both negative, even normalized shapes of primitive integral forms. We do not assert anything about a narrower, unprinted restriction solely to principal maximal-order norm forms of variable discriminant, or a fixed integral discriminant (at −3 essentially one primitive equivalence class). No analytic continuation required.

Classical prior: Rankin, Cassels, Ennola, Diananda, Montgomery proved the usual Epstein zeta minimum over planar lattices of fixed covolume, unique up to isometries, for all real s>1; see Peter M. Gruber, *Regular hexagonal configurations*, Theorem6(i), direct author PDF https://www.dmg.tuwien.ac.at/gruber/gruber_arbeiten/hexagon.pdf physical p6 lines125–130. Rankin (1953), Cassels (1959), Ennola (1964), Diananda (1964), Montgomery (1988) all credited. Nonarithmetic planar lattices have at most four equal-length lattice vectors by Kühnlein (1996), already explicitly quoted by Lu–Meng p427 Lemma5.1 (linear single-distance count Cor5.2). These facts are prior. The result below concerns higher coefficient moments and loss of shell multiplicity under arithmetic shape perturbation, not ordinary zeta minimization or the moments of zeta values on vertical lines. Broad searches for exact Lu–Meng Conj5.5, coefficient moment hexagonal minimum, arXiv, WRS, LeftToSolve, AIProofWatch yielded source and unrelated vertical-line moments only; no exact competing result located. Live repo broad checks exact 2211.12682 and Epstein zeta found no matches; Lu Meng query found related earlier Erdős132 lattice-distance multiplicity work, not this conjecture. Priority provisional and no public edits.

## 1. Statement and conventions

For a positive definite real binary quadratic form q, denote by R_q={q(z):z∈Z²\{0}} its distinct positive values. Let r_q(u)=#{z:q(z)=u}. For k≥1,s>1 real define
  F_k(q;s)=Σ_{u∈R_q} r_q(u)^k/u^s.
This is exactly the source Dirichlet series for integer-valued q; the use of actual length-squared support R_q is the appropriate extension to scaled arithmetic and nonarithmetic real forms. In particular F_1(q;s)=Σ_{z≠0}q(z)^(−s) is usual Epstein zeta and F_k(cq;s)=c^(−s)F_k(q;s). If A is symmetric matrix of q, the physical covolume of its lattice is sqrt(det A). Fix any covolume c>0 and let q_h be a regular hexagonal form with that covolume (e.g. q_h=(2c/√3)(x²+xy+y²)).

For every real k>1 and s>1,
  inf_{q: det A=c²} F_k(q;s)=2^(k−1) F_1(q_h;s),
and the infimum is not attained. The same infimum and nonattainment hold when restricting q to positive scalar multiples of primitive positive definite integral forms (arithmetic lattices of the fixed covolume). In particular for each fixed k>1,s>1 there exist primitive arithmetic lattice shapes arbitrarily close to the regular hexagonal lattice in positive definite matrix coordinates with strictly smaller F_k. For k=1, the classical theorem yields exactly the attained hexagonal minimum. This resolves the natural normalized version negatively for every higher order, including all source's k≥3, not just one special exponent. Literal unnormalized primitive integral forms have infimum zero for every k≥1,s>1, also unattained. The source's extension after analytic continuation is not needed, since its asserted inequality already fails throughout the domain of absolute convergence.

## 2. Universal lower bound and impossibility of attainment

Every nonzero lattice vector has distinct negative vector of the same length, so r_q(u) is even and ≥2. Consequently
  F_k(q;s)=Σ_{z≠0} r_q(q(z))^(k−1) q(z)^(−s) ≥2^(k−1)F_1(q;s) ≥2^(k−1)F_1(q_h;s).
The second inequality is exactly the classical fixed-covolume Epstein minimization, not a new theorem. Equality for k>1 requires both classical equality (so q is isometric to q_h up to change of lattice basis) and r_q(u)=2 on all nonempty shells. But every nonzero regular hexagonal lattice vector lies in the orbit of size six under rotation by multiples of π/3; each orbit consists of distinct vectors of equal norm. Thus r_h(u)≥6 whenever nonzero, and
  F_k(q_h;s)≥6^(k−1)F_1(q_h;s)>2^(k−1)F_1(q_h;s).
No attainment possible. It suffices to produce a sequence of arithmetic shapes approaching the lower bound itself.

For comparison the result for *all real forms alone* is immediate: generic real coefficients have rational rank three, hence q(z)=q(w) forces x²=x'², y²=y'², xy=x'y', i.e. w=±z. Approximate q_h by such forms of fixed determinant (normalize scalar after choosing generic coefficients, preserving rational independence) and use uniform domination q(z)≥C|z|² near q_h; F_1 continuous for s>1. This simple observation alone does not address a possible arithmetic restriction of the source, so we now prove the stronger arithmetic approximation.

## 3. Explicit primitive integer approximants

For integers m≥2 define
  P_m(x,y)=m²(x²+xy+y²)+m x²+y²
          =a_m x²+b_mxy+d_m y²,
  a_m=m²+m, b_m=m², d_m=m²+1.
These are positive definite since the base hexagonal form is positive definite and the perturbations nonnegative. They are primitive because gcd(b_m,d_m)=1. Let A_m be their 2×2 symmetric matrices, off-diagonal b_m/2. As m→∞, A_m/m²→H_0=[[1,1/2],[1/2,1]], det H_0=3/4. Set λ_m=c/sqrt(det A_m)>0 and q_m=λ_m P_m. Then det of q_m matrix is c², q_m→q_h=(2c/√3)q_0, and λ_m∼(2c/√3)m^(−2). In particular fixed constants 0<C_1<C_2 give for every m≥2,z∈Z²
  C_1|z|²≤q_m(z)≤C_2|z|²,
and λ_m between positive constant multiples of m^(−2).

### 3.1 Exact splitting of all low shells

Let u=q_m(z)=q_m(w)≤η m, with η>0 a fixed constant small enough that η/C_1<1/4. Then each of x²,y²,x'²,y'² ≤u/C_1<m/4. Equality P_m(z)=P_m(w) gives
  m²(q_0(z)−q_0(w))+m(x²−x'²)+(y²−y'²)=0.
Reduce modulo m. The last difference has absolute value<m, so it is zero. Divide the remaining equality by m and reduce again modulo m; x²=x'². Then q_0(z)=q_0(w), giving xy=x'y'. These three equalities imply w=±z, including coordinate-zero cases: both zero only for the excluded zero vector, otherwise nonzero coordinates have equal absolute values and common sign flip wherever both are nonzero. Thus for every nonzero realized u≤ηm, r_{q_m}(u)=2, exactly. There are no other representatives at large coordinate norm since the lower ellipticity bound applies to all representatives.

### 3.2 Uniform subpower multiplicity above the splitting scale

We need control of the entire infinite remainder, not merely finitely many shells. For any positive definite integral form P=a x²+bxy+d y² with negative discriminant Δ=b²−4ad and any positive integer N, its representations inject into algebraic integers of norm 4aN in the imaginary quadratic number field K=Q(√Δ). The map is
  (x,y)↦(2ax+by)+y√Δ.
Its entries are algebraic integers (√Δ integral), it is injective as √Δ is nonreal and a>0, and its field norm is
  (2ax+by)²+|Δ|y²=4aP(x,y)=4aN.
Every nonzero algebraic integer β of norm M determines integral principal ideal (β) of ideal norm M. Two generators of the same ideal differ by a unit. An imaginary quadratic field has at most six units. Unique ideal factorization bounds the number of integral ideals of norm M by τ(M) independently of the field: for each rational prime p^e∥M, if split there are e+1 choices of prime-ideal exponents; if ramified only one; if inert zero or one depending on even exponent. Product ≤∏(e+1)=τ(M). It applies even if Δ is not fundamental or P has nonfundamental conductor, since we count in maximal ring of integers and only need an upper bound. This proves the uniform elementary estimate
  r_P(N)≤6 τ(4aN).
The classical divisor bound τ(j)≤C_δ j^δ for any δ>0 has an elementary prime-factor proof: for sufficiently large p, e+1≤p^(δe) for every e≥1 (since e+1≤2^e), and the finitely many small primes have uniformly bounded max_{e≥0}(e+1)/p^(δe). Product finite. No discriminant-dependent analytic theorem enters.

For P_m and q_m, if u=q_m(z)≥ηm and N=P_m(z)=u/λ_m is a positive integer, then
  4a_m N≤C m⁴ u≤C' u⁵.
The equality shells are identical under positive rescaling. For any ε>0 take δ=ε/5 and apply the uniform divisor estimate. It gives
  r_{q_m}(u)≤C_ε (1+u)^ε
uniformly for m≥2 and realized u≥ηm. Constants depend only on ε,c and the fixed η, never on discriminant or m. Together with exact multiplicity two below ηm, this gives a global uniform subpower envelope for these approximants.

### 3.3 Entire higher moment convergence

Rewrite the excess over the universal multiplicity-two lower bound as
  F_k(q_m;s)−2^(k−1)F_1(q_m;s)
   = Σ_{z≠0}[r_{q_m}(q_m(z))^(k−1)−2^(k−1)]q_m(z)^(−s).
For k>1 every summand nonnegative; it vanishes whenever q_m(z)≤ηm. Choose ε>0 with ε(k−1)<s−1. Using the preceding uniform high-shell bound, and C_1|z|²≤q_m(z)≤C_2|z|², the excess is at most
  C Σ_{|z|≥C'√m} |z|^{−2s+2ε(k−1)}.
Indeed q_m(z)>ηm implies lower bound |z|≥√(ηm/C_2), while the negative power exponent is controlled by the lower ellipticity bound. A planar annulus of radius j contains O(j+1) lattice points, hence this tail is O(m^{1−s+ε(k−1)})→0. This also proves absolute convergence uniformly in m for k≥1,s>1 (k=1 obvious). Separately F_1(q_m;s)→F_1(q_h;s) by pointwise convergence and summable domination C_1^(−s)|z|^(−2s). Therefore
  lim_m F_k(q_m;s)=2^(k−1)F_1(q_h;s).
Together with §2 it proves the exact infimum, nonattainment and normalized arithmetic counterexamples for every k>1,s>1. There is no single m asserted to work simultaneously for all s>1 or k>1; the sequence converges for every fixed pair. The source's arithmetic class is not silently replaced by a generic irrational construction.

## 4. Literal unnormalized integral-form statement

The conjecture uses integer sums without specifying that determinants are fixed; if read literally on primitive positive definite integral forms P, the same sequence is an even stronger counterexample. F_k(P_m;s)=λ_m^s F_k(q_m;s), since q_m=λ_mP_m and F_k(cq)=c^(−s)F_k(q). Here λ_m→0 and F_k(q_m;s) stays bounded by §3 for every fixed k≥1,s>1. Hence F_k(P_m;s)→0, while each F_k(P_m;s)>0 and F_k(q_0;s)>0. The literal infimum zero is unattained even in primitive forms, not merely from scaling a fixed form by a common integer factor. But this scale effect is not the substantive normalized counterexample; §3 resolves that independently.

## 5. Scope and conclusion

For general real planar lattices F_k is finite for every k≥1,s>1: nonarithmetic lattices have ≤4 representatives by Küh­nlein's criterion (prior); arithmetic form q=cP has finite bound r_P(N)≤6τ(4aN) and one may choose divisor exponent sufficiently small in the sum over z, since P(z)≍|z|² for fixed P. The normalized argument could also be phrased in covolume units of the unnormalized hexagonal q_0, where c=√3/2 and the ordinary reference exactly q_0. No ambiguity in scaling changes the theorem. We use the actual supported real squared lengths after rescaling, rather than deleting all noninteger shells.

The opposite phenomenon from the proposed minimum is that near any highly symmetric minimum of ordinary zeta, the extra multiplicity weight can discontinuously disappear. In this problem the resulting universal lower bound has a sharp infimum that cannot be attained, and explicit primitive integral shapes realize it asymptotically with no need for generic probability or computation. No first-priority guarantee or external acceptance claimed; two independent internal audit receipts accompany the proof. This does not answer their separate question about functional equations and closed forms for every individual arithmetic coefficient moment, and it does not alter their distance-energy maximization theorem.