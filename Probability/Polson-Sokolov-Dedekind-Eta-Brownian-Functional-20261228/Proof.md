# Dedekind eta extreme value as a single Brownian local-time functional

Internally independently audited mathematical result, 28 December 2026. Explicit positive answer to the Brownian-functional alternative of Polson–Sokolov Open Problem31.1, with a constructed additive local-time functional of a single standard Brownian path. It is not a simple first passage/last exit time of a one-dimensional autonomous diffusion, and no such stronger claim or impossibility is made. The word “natural” in the question is informal; the construction uses no inverse-CDF or auxiliary uniform-variable trick, no arbitrary random weights and no independent auxiliary Brownian paths. All deterministic levels are explicit rational combinations of π and generalized pentagonal spectral rates. The classical eta Laplace transform is prior, explicitly credited; the spectral factorization/application and local-time realization are candidate distinct content.

## 1. Primary question and priority

Nicholas Polson and Vadim Sokolov, *On Langlands Conjectures: Probabilistic Methods* (2026, edition1), Open Problem31.1, p572 (source label prob:ch11brownian), direct author results list https://vsokolov.org/books/langlands/results.html lines1859–1865, currently status open. Actual book source https://github.com/VadimSokolov/langlands/blob/v1.4.0/book/chapters/ch11.tex (author v1.4.0 source). The question defines M=max_{n≥1} E_n/(2π n), iid Exp(1) E_n, and M*=max of 24 independent copies, and asks to find a natural Brownian/Bessel functional for M or M*, alternatively prove nonexistence among first passage and last exit times of one-dimensional diffusions. Preceding Prop31.9 already expresses squared Brownian-bridge Kolmogorov maximum as an exponential maximum and gives a distributional identity with independent copies of M. Credit prior, not our local-time construction.

Mandatory classical prior: M. L. Glasser, “Some Integrals of the Dedekind η-Function”, arXiv:0812.1992v1, https://arxiv.org/pdf/0812.1992, PDF p2 Eq(5) gives exactly the eta Laplace transform used below and Eq(14) its eta-cubed counterpart. Also Morris Ang, Guillaume Remy, Xin Sun, “The moduli of annuli in random conformal geometry”, arXiv:2203.12398v3, https://arxiv.org/html/2203.12398, Appendix A Eqs(A.1),(A.3),(A.4), directly same identity, attributing to Borodin–Salminen Handbook of Brownian Motion (2002), Section11 Appendix2. No novelty claimed for this transform or its elementary pentagonal derivation. Piet Van Mieghem, “Weight of a link in a shortest path tree and the Dedekind Eta function”, 2009, https://repository.tudelft.nl/file/File_eb69375c-434b-4a85-9293-c069bc4eb3b9, Section5 Eq(29) uses the square eta product as limit of a different random network maximal interattachment law, and Eq(31) records Euler pentagonal expansion; not a direct one-Brownian local-time functional. Classical local-time transforms/gambler's ruin are standard; a self-contained derivation provided. No first claim of those principles.

Direct exact repo query “Polson Sokolov Dedekind eta” at current main returned no result; author problem list still marked open and direct indexed exact-title/Problem31.1, Dedekind eta local time/Brownian maximum exponentials, WRS/Hexagon/MathDB/aiXiv queries found above prior but not this single-path explicit local-time formula. Priority provisional; independent audit required before any public claim. No implication for automorphy or Langlands conjectures.


**Additional source attribution:** The book's own accompanying exercises (chapter 11 source, lines 1293 and 1301–1308 at v1.4.0) already give the exact mean 2/√3−3/π, the pentagonal-sum/cosecant transform, first negative zero and obstruction to a pure sum of exponentials. Those are prior, not discoveries here. The claimed distinct contribution is the single-Brownian record-slab atom-plus-exponential construction, with priority provisional. See https://github.com/VadimSokolov/langlands/blob/v1.4.0/book/chapters/ch11.tex.

## 2. Target distribution and exact additive spectral law

Let E_n iid standard exponentials. M is finite a.s.: for every fixed t>0, expected number of n with E_n>2πnt is Σe^{-2πnt}<∞, and tail P(M>t)≤Σe^{-2πnt}=e^{-2πt}/(1−e^{-2πt}), which tends to0. Its CDF for t>0 is
```
F_M(t)=∏_{n≥1}(1−e^{-2πnt}) = e^{πt/12} η(it).
```
No atom at0. Write, n≥1,
```
λ_{n,-}=π n(3n−1),     λ_{n,+}=π n(3n+1),
μ_n=π(3n²−1/12).
```
Strictly positive λ_-<μ<λ_+ since μ−λ_-=π(n−1/12)>0, λ_+−μ=π(n+1/12)>0. Exact Laplace transform
```
E exp(−sM) = ∏_{n≥1} (1+s/μ_n)/[(1+s/λ_{n,-})(1+s/λ_{n,+})],  s≥0.   (1)
```
Thus if A_n~Exp(λ_{n,+}), and B_n independent with law
```
P(B_n=0)=λ_{n,-}/μ_n, 
P(B_n>0)=1−λ_{n,-}/μ_n, conditional B_n>0 ~ Exp(λ_{n,-}),
```
all A_n,B_n mutually independent, then
```
M =_d Σ_{n≥1}(A_n+B_n).                                      (2)
```
Positive summability follows E(A_n+B_n)=1/λ_{n,+}+1/λ_{n,-}−1/μ_n = O(n^-2), so sum finite a.s. and in L1. The series of logs in (1) converges absolutely for s≥0 and uniformly on compact s sets avoiding poles/zeros by λ,μ order n². This is an additive distributional representation of a maximal exponential statistic, not the original maximum restated.

## 3. Proof of factorization, exact normalizations

For s>0, integration by parts E e^-sM=s∫_0∞ e^-st F_M(t)dt. Put κ=π/12, z=s−κ, x²=πz/3. Classical Glasser Eq(5)/ARS Eq(A.4) for z>0 gives
```
L_M(s) = s√(π/z) sinh(2x)/cosh(3x)
       = (2πs/√3) sinh x/[x(2cosh(2x)−1)].                  (3)
```
Indeed cosh3x=cosh x(4cosh²x−3)=cosh x(2cosh2x−1). The identity extends to s≥0 by normalized product below; no branch ambiguity since hyperbolic combinations even in x. The apparent pole at s=0 is cancelled by prefactor s. For self-contained check, Euler pentagonal identity gives
```
L_M(s)=s Σ_{k∈Z} (−1)^k/[s+π k(3k−1)].
```
Interchange valid for s>0 since summed absolute term integrals finite (denominators quadratic, k0 finite). For s>κ, complete square with b²=(s−κ)/(3π)>0: denominator=3π[(k−1/6)²+b²]. Standard partial-fraction expansion Σ_{k∈Z}(−1)^k/(k−w)=−π csc(πw) (symmetric sum, combined difference absolutely convergent), or residues, gives
```
Σ_{k∈Z} (−1)^k/[(k−1/6)²+b²]
  =(π/b) cos(π/6) sinh(πb)/[sin²(π/6)+sinh²(πb)].
```
Use x=πb, cosπ/6=√3/2, sinπ/6=1/2, and sin²+sinh²=(2cosh2x−1)/4. This yields (3) directly. Again this is classical transform, included to prevent factor errors, not new identity.

Now sin product, with a=π/6,
```
sinh x/x=∏_{n≥1}(1+x²/(π²n²)),
2cosh2x−1=4 sin(a+ix) sin(a−ix)
   =4(a²+x²) ∏_{n≥1}
       [((πn−a)²+x²)((πn+a)²+x²)/(π⁴n⁴)].
```
The identity uses cos2a=1/2 and ordinary Euler sine product; all paired factors absolutely convergent for fixed x. Since a²+x²=πs/3, cancel s exactly. Remaining numerator at x²=π(s−κ)/3 gives factors proportional to s+μ_n, denominator proportional to s+λ_{n,-},s+λ_{n,+}. Normalize each by its strictly positive s=0 value; the resulting product differs from L only by common constant. At s=0 normalized product equals1, by continuity and uniform convergence near zero; L_M(0)=1 by dominated convergence. As a direct check, each n ratio at s=0 is [1−1/(36n²)]/[1−1/(9n²)], whose product from the sine products at π/6 and π/3 is 2/√3, exactly cancelling prefactor √3/2 after the s cancellation. Analytic identity for s>κ then extends to s>0 by real analyticity or identity theorem, both sides analytic in Re s>0 (denominator zeros strictly negative after cancellation); continuity at0. This proves (1). Each factor rearranged:
```
(1+s/μ_n)/(1+s/λ_-) =
 λ_-/μ_n + (1−λ_-/μ_n) λ_-/(s+λ_-),
(1+s/λ_+)^-1 = λ_+/(s+λ_+).
```
Thus (2) follows uniqueness of nonnegative Laplace transforms and monotone convergence. All labels exact.

## 4. Single standard Brownian functional

Let W be one standard Brownian motion on real line started at0, with continuous symmetric semimartingale local time L_t^y normalized by occupation
```
∫_0^t f(W_v) dv = ∫_R f(y) L_t^y dy
```
for bounded Borel f. This is the Tanaka normalization |W_t−y|=|W_0−y|+∫sgn(W_v−y)dW_v+L_t^y.

Define deterministic positive increments and offsets
```
b_n^+ = 1/(2λ_{n,+}),
a_n = 1/(2μ_n),
b_n^- = 1/(2λ_{n,-})−1/(2μ_n)>0.
```
Set deterministic increasing levels x_0=0 and
```
x_{2n−1}=x_{2n−2}+b_n^+,
x_{2n}=x_{2n−1}+b_n^-.
```
All increments positive and upper level x_∞=Σ(b_n^++b_n^-) finite by n^-2 bounds. Let τ_j=inf{t≥0: W_t=x_j}, τ_0=0. Then τ_j increasing and τ_j↑τ_∞=inf{t≥0:W_t=x_∞}<∞ a.s. Indeed Brownian hits every positive level a.s.; τ_j≤τ_∞ and continuity gives W_{lim τ_j}=x_∞, hence equality. Define the explicit nonnegative additive local-time functional
```
T_eta(W)= Σ_{n≥1} [
     L_{τ_{2n−1}}^{x_{2n−2}} − L_{τ_{2n−2}}^{x_{2n−2}}
   + L_{τ_{2n}}^{x_{2n−1}−a_n} − L_{τ_{2n−1}}^{x_{2n−1}−a_n}
   ].
                                                                    (4)
```
Every summand arises from actual local times of this single path before hitting the finite deterministic x_∞. No weights, extra random variables, probability-integral transforms or independent paths enter (4). Levels may overlap with earlier levels, but increments use disjoint chronologically ordered stopped path slabs, so independence comes from strong Markov at τ_j, not from spatial disjointness. The functional is measurable by a countable monotone sum of nonnegative local time increments, jointly continuous canonical Brownian version. 

We prove `T_eta(W)=_d M`. To see local-time laws, consider Brownian started at0 stopped at first b>0. For symmetric local time at0, for every q≥0,
```
E_0 exp(−q L_{τ_b}^0)=1/(1+2bq).
```
Proof: bounded piecewise-linear u(x) on (−∞,b], constant c for x≤0 and c+(1−c)x/b for 0≤x≤b; u(b)=1, derivative jump (1−c)/b=2qc by choosing c=(1+2bq)^−1. Tanaka generalized Itô formula on stopped process e^{-qL^0}u(W) cancels local-time term exactly (half derivative jump times L, against −q u(0)L). Bounded martingale after localization, then bounded convergence at τ_b finite almost surely gives desired identity. Hence local time Exp(rate1/(2b)). 

For level −a, a>0, starting0 and stopping first b, the probability of hitting −a first is b/(a+b), by standard Brownian interval exit/gambler's ruin (optional stopping bounded on [−a,b]). If no hit, local time at −a zero, including arrival at b. On hit, local time zero at first hit of −a (continuity and support on level set) and subsequent local time there until b is Exp(rate1/[2(a+b)]) by strong Markov and translation of previous result. Thus distribution is an atom0 mixture and exponential conditional on hitting. 

At each odd slab starting x_{2n−2}, local time at its lower starting level until next upper level is Exp(rate1/(2b_n^+)) = Exp(λ_+). At each even slab start x_{2n−1}, record target x_{2n−1}−a_n, stop next upper separated by b_n^-; probability of prior hit target = b_n^-/(a_n+b_n^-)=1−λ_-/μ, and conditional local time law is Exp(rate1/[2(a_n+b_n^-)])=Exp(λ_-). All these slab variables independent by the Brownian strong Markov property at the deterministic-level first passage times and additivity of local time under stopping and restarting (same occupation normalization). Thus exactly A_n,B_n distribution from (2), proving (4) has law M. In particular E total local time sum=2 x_∞<∞, so the displayed infinite sum finite a.s. (also L1). No need to assume a stopped Brownian path has uniformly bounded count of slab visits; the series expectation establishes finiteness.

If one wishes M* in the source, take 24 independent copies of this explicit Brownian functional and maximum; alternatively 24 successive level-shifted copies on one Brownian path over [0,24x_∞] independent by strong Markov. The question only demands one of M or M*, so M already sufficient.

## 5. Additional exact consequences and honest limitations

Equation(2) immediately gives infinite divisibility, since atom-plus-exponential component has Laplace ratio (1+s/μ)/(1+s/λ) and exponent representable by positive Lévy density (e^{-λ t}−e^{-μ t})/t dt. The full Lévy measure is
```
ν(dt)= [Σ_{n≥1}(e^{-λ_{n,-}t}+e^{-λ_{n,+}t}−e^{-μ_n t})] dt/t.
```
Each summand positive, small-t integrability follows Σ1/λ<∞ and Tonelli on t∧1, large-t similarly. No generalized gamma convolution or self-decomposability asserted. All cumulants:
```
κ_j(M)=(j−1)!Σ_{n≥1}(λ_-^-j + λ_+^-j − μ_n^-j), j≥1.
```
Finite by n^-2j. In particular using cotangent partial fractions,
E M=(2/(3π)) Σ (n²−1/9)^−1 − (1/(3π)) Σ(n²−1/36)^−1
    =2/√3−3/π,
using Σ(n²−a²)^−1=(1/(2a²))−π cot(πa)/(2a) for a∈(0,1). Consequently the entire Brownian path observed up to deterministic level x_∞=1/√3−3/(2π). Distribution of M is nontrivial, with exact expected total slab increment equal twice this level. These consequences are elementary from spectral product; no novelty inflation.

For context only, prior transform also gives a compact *heat-flux* relation: let reflected standard BM on [0,3ℓ] (reflection0, absorbing upper) started uniformly on [0,2ℓ], ℓ²=π/6; passage time T has Laplace transform sinh(2x)/(2x cosh3x), x²=π z/3, by solving Neumann/Dirichlet ODE and averaging starting point. Equation(3) gives F_M(t)=(2π/√3)e^{κt}f_T(t) with normalization checked directly via L_M(s)=s∫e^-st F_M; this is prior-derived transform interpretation, not equality in law with T. Factor check: sqrt(π/z)=π/(√3 x), and integrating T LT numerator 1/(2x) yields ratio factor 2π/√3. Initial density smooth enough away endpoints; standard hitting-time density. This is not needed for Brownian functional (4), and no claim that M is actual first passage of a standard one-dimensional diffusion is based on it.

The constructed functional is a transparent record-level segmented Brownian local-time statistic, inspired by generalized pentagonal spectral factors. It may be considered engineered rather than a classical bridge extremum; source's informal naturalness criterion cannot be mathematically enforced. We solve its literal explicit Brownian-functional alternative, not the more restrictive autonomous 1D diffusion first-passage/last-exit question, which remains unaddressed. No claim that the Langlands program itself is advanced. Audit and priority scrutiny required before publicity.
