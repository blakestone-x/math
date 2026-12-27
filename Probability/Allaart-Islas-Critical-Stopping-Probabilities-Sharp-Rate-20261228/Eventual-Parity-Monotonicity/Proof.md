# Eventual strict parity monotonicity of Allaart critical probabilities

Two independent internal mathematical/source audits passed. Companion to the [exact first-order note](../Proof.md). Same research program; no additional named solution or external acceptance. Eventual even-subsequence monotonicity is proved, but the finite initial range is not certified, so no full Conj2.2 claim.

## 1. Source and claim

Allaart, *How to stop near the top in a random walk?*, RIMS Kôkyûroku 1682 (2010), Conj2.2 https://www.kurims.kyoto-u.ac.jp/~kyodo/kokyuroku/contents/pdf/1682-05.pdf, asks p_{2m}≤p_{2m+2} for every m≥2. Islas arXiv:1711.08857 https://arxiv.org/pdf/1711.08857 printed p.7 restates it as Conj2.4 and derives other interlacings, explicitly noting more complex high-index parity oscillations p.14. Islas arXiv:2610.26670v2 has already answered the separate convergence conjecture. We show:

    p_n=1/2−c_*/sqrt(n)−a_*/n−b_{e(n)}/n^{3/2}+o(n^−3/2),

where e(n)=n mod2, c_*>0 and a_* are common to both parities, while b_0,b_1 are finite constants given by explicit finite-offset obstacle roots below. In particular

    p_{n+2}−p_n ∼ c_* n^−3/2 >0

as n→∞ along either parity. This proves the even conjecture eventually, not every finite n. Odd eventual strict monotonicity sharpens the known weak inequality. No explicit effective threshold for n is claimed. The first-order c_* is the previous candidate's unique Gaussian root, and its independent verification is required as a dependency.

## 2. Third-order lattice expansions exist with smooth parity coefficients

Use the notation of the dependency: δ=.5−p, d=2δ sqrt(l), ε=1/sqrt(l), g(d)=2φ(d)+2dΦ(d). The second-order expansion for fixed positive a is

    P_p(M_l<a)=a ε g(d)−a² d ε² g(d)+O(ε³).

We need one more coefficient, allowed to depend on parity. For each fixed compact d-range and fixed a≥1, we prove

    P_p(M_l<a)=a ε g(d)−a² d ε² g(d)
              +ε³ C_{a,e(l)}(d)+o(ε³),                       (1)

with smooth explicitly defined C. This uniform expansion is elementary, but the order of the remainder and parity matter.

For lattice endpoint s≡l mod2 and z=sε, the symmetric Stirling expansion refined to order l^−1 and the exponential tilt of the dependency yield the biased local formula

    P_p(S_l=s)=2ε φ(z+d)[1+ε² R_d(z)+O_D(ε⁴(1+|z|^8))],
    R_d(z)=−1/4+z²/2−z⁴/12−d⁴/4−d³ z/3,

uniformly for |z|≤l^{1/16}, d bounded. To derive: symmetric log-binomial exponent contributes −z²/2−z⁴/(12l)+O((1+z^6)/l²); Stirling prefactor contributes z²/(2l)−1/(4l)+O((1+z^4)/l²). Bias tilt exponent is −d²/2−dz−d⁴/(4l)−d³z/(3l)+O_D((1+|z|)/l²). Expanding the small correction gives the displayed relative error, since its square is O(ε⁴(1+|z|^8)). True and Gaussian tails outside the window are exponentially small (Hoeffding with bounded d). Summing absolute errors over the lattice is O_D(ε⁴).

For fixed lattice s, Taylor expansion gives

    P_p(S_l=s)=2ε φ(d)+2s ε² φ'(d)
                   +ε³[s² φ''(d)+2φ(d)R_d(0)]+O(ε⁴).      (2)

For CDF F_p(k) at a fixed integer k, put L=1+largest parity-lattice integer ≤k. The midpoint Euler–Maclaurin estimate for the above lattice pmf gives

    F_p(k)=Φ(d)+L ε φ(d)
       +ε²[(L²/2−1/6)φ'(d)+J(d)]+o(ε²),
    J(d)=∫_{−∞}^0 φ(z+d)R_d(z) dz.                           (3)

Indeed sum of leading normal density at mesh h=2ε through the last lattice point equals integral through its right midpoint Lε minus h² f'(Lε)/24+O(h⁴), where f(z)=φ(z+d). This follows by fourth-order midpoint Taylor in each cell, summing second derivatives and approximating their midpoint sum by the integral with O(h²) error; all derivatives have uniformly integrable polynomial Gaussian envelopes. The second-order density correction contributes ε² times its integral through zero with o(ε²) error. Tail and local remainder as above. Smoothness of J by dominated differentiation.

Use exact biased reflection as in dependency:

    P_p(M_l<a)=(1−ρ^a)F_p(−a−1)+P_p(−a≤S_l≤a−1),
    ρ=p/q.

Here 1−ρ^a=2adε−2a²d²ε²+[(4a³+2a)/3]d³ε³+O(ε⁴). Let L continuity endpoint for −a−1 and let A_{a,e}={s∈Z:−a≤s≤a−1,s≡e mod2}, size a. The cancellation of second-order parity was already proved in the dependency from L−average(A_{a,e})=−a. Combining (2)–(3), the third coefficient is explicitly

    C_{a,e}(d)=2ad[(L²/2−1/6)φ'(d)+J(d)]
                  −2a²d² L φ(d)+[(4a³+2a)/3]d³ Φ(d)
                  +φ''(d) Σ_{s∈A_{a,e}} s² +2a φ(d)R_d(0).

All terms smooth. Formula (1) follows uniformly, and we need not simplify C.

For reflected deficit starting at one, its CDF at fixed j≥0 differs from start zero by subtracting P_p(M_l=0,S_l=−j). For matching parity this equals P_p(S_l=−j)*[2(j+1)/(l+j+2)], by the exact symmetric binomial reflection ratio and common biased weight. Thus its third-order coefficient is 4(j+1)φ(d), zero for opposite parity. The start-zero CDF is P_q(M_l<j+1) and uses (1) with −d. Hence each fixed deficit endpoint j has a smooth parity-specific third-order coefficient, following from CDF differences; previous first two orders unchanged.

## 3. Baseline third-order expansion

Use the same feasible terminal-three baseline (prior Allaart 2010 Theorem2.1, Islas 2015 dissertation §2.2 p27 and 2017 arXiv:1711.08857 p12) H_n(j)=E_j[V_3(Z_{n−3})], B_n=U_n−H_n(1). All V_3(j) for j≤4 polynomial in p below .5, and zero above; verified in the dependency. Set t=nδ². Combining (1) with reflected CDF expansions, replacing l=n−3 by n via Taylor in d and ε (the parity shift e(l)=1−e(n) is fixed), and expanding the terminal polynomial weights through quadratic order in δ, gives

    B_n=δ b(t)+δ² b_1(t)+δ³ b_{2,e(n)}(t)+o(δ³),            (4)

uniformly for t in any compact subset of (0,∞) as δ→0+. These b_2 functions are smooth and explicitly given by the just-specified finite sums and substitutions. This follows without any asymptotic claim about the optimizer: the baseline is fixed. The functions b and b_1 from the dependency are common to both parities,

    b(t)=2[5−Φ(d)−φ(d)/d], d=2sqrt(t),
    b_1(t)= A'(.5)g(−d)/sqrt(t)−[4d g(d)+D(.5)d g(−d)]/t,

where A=Σ V_3(j), D=Σ(2j+1)V_3(j). The unique zero t_*=c_*² of b has B:=b'(t_*)>0.

Define

    a_* = −b_1(t_*)/(2B).

For fixed s∈R, put x=1/sqrt(n), δ=c_* x+a_* x²+s x³. Expand t=nδ²=t_*+2c_* a_* x+(a_*²+2c_*s)x²+O(x³). The δ²-scale term in (4) cancels by choice of a_*. Dividing by δ³ gives

    B_n/δ³ → λ(s)+β_e,     λ(s)=2Bs/c_*,

    β_e = [3c_* a_*² B+2c_*³ a_*² b''(t_*)+
            2c_* a_* b_1(t_*)+2c_*³ a_* b_1'(t_*)]/c_*³
            + b_{2,e}(t_*).

Here e=e(n) fixed. This identity follows directly by Taylor multiplication. More generally, for every fixed offset k≥0, since t_{n−k}=t_n−kδ² with the SAME bias,

    B_{n−k}/δ³ → λ(s)+β_{e−k mod2}−kB.                      (5)

Uniform over s in compact sets for each fixed k.

Also only a bounded final range of offsets can have B_{n−k}>0, uniformly for s compact and large n. To verify: as in dependency, choose η>0 small, for mδ²≤η all B_m<0 (uniform two-order estimate for large m, continuity for finitely many small m at .5). On [η,t_n], derivative of smooth leading function δ b(t)+δ² b_1(t) bounded below by c δ for some c>0, since b'>0 on that compact. The smooth third coefficients and uniform remainder in (4) give a uniform O(δ³) error after the first two terms. Since their value at t_n is O(δ³), for m=n−k it is at most O(δ³)−c k δ³. Hence for all k larger than a fixed K (depending on the compact set of s), B_m<0. This proves uniform finite-offset localization, essential to the next step.

## 4. Exact harmonic excess recursion and limiting obstacle

Let Δ_m=V_m(1)−H_m(1) for m≥3 (zero at m=3). At m>3, exercising immediately gives excess B_m. Upon choosing continuation, future exercise before terminal3 can occur only at deficit1, as explained in dependency. Let σ≥2 be the first strictly positive return time to deficit1 for the reflected walk started there (possibly infinite if p<.5). Before first return, no additional exercise is necessary, and reaching terminal3 yields no extra gain relative to H. Optional stopping of the harmonic baseline and the Markov property at the first return give the EXACT recursion

    Δ_m = max{ B_m, Σ_{j=2}^{m−4} P_p(σ=j) Δ_{m−j} },       (6)

empty sum zero. Terms with remaining horizon3 have Δ3=0; if no return before that, continue to terminal3. Thus Δ_m≥0, and if B_k≤0 for every 4≤k≤m, then Δ_m=0 by induction. This is equivalent to the original source critical-state return recursion, but expressed with a fixed harmonic reference.

Fix parity e of n, and λ=λ(s). Define rewards

    r_k(λ)=λ+β_{e−k mod2}−kB, k≥0.

Let a_j=P_{p=.5}(σ=j). This is a probability distribution on j≥2; total mass one by fair recurrence and return from state zero. Its mean is infinite: with probability 1/2 the first step reaches deficit2, and the fair simple random walk starting at2 requires infinite expected time to hit1. The latter follows, for example, by stopping instead at {1,L} and using expected gambler's ruin duration L−2→∞ from2. Also its support is unbounded.

For each λ choose integer K large enough so all r_k<0 for k>K. Define d_k(λ)=0 for k>K and recursively decreasing k from K to 0 by

    d_k(λ)=max{ r_k(λ), Σ_{j≥2} a_j d_{k+j}(λ) }.

This definition is independent of any larger cutoff, since extra rewards are negative and continuation sums there zero. It is finite and yields d_k≥0. By the finite-offset localization for actual B_m, Δ_{n−k}=0 for k>K uniformly over s compact; using (5), convergence of each fixed finite return probability P_p(σ=j)→a_j (finite path polynomial) and finite backwards induction in (6) proves

    Δ_{n−k}/δ³ → d_k(λ)   for every fixed k≥0.

In particular the normalized immediate-stop minus forced-continuation comparison at n converges to

    J_e(λ)= r_0(λ)−Σ_{j≥2} a_j d_j(λ).                      (7)

We now establish that J_e has a unique zero.

On any compact λ-interval choose one K. Every d_k is nondecreasing and 1-Lipschitz there by backwards induction: reward has slope1 and weighted nonnegative sum has slopes bounded by Σ_j a_j≤1. Thus for λ_2>λ_1,

    J_e(λ_2)−J_e(λ_1) ≥ (1−Σ_{j=2}^K a_j)(λ_2−λ_1)>0,

because σ has unbounded support. Continuity follows. For λ≪0 all rewards negative, so J_e(λ)<0. For the opposite limit let C=max(β_0,β_1). From the recursion d_j≤max(0,sup_{k≥j}r_k)≤(λ+C−jB)_+. Consequently, for sufficiently large λ,

    J_e(λ) ≥ λ+β_e−E[(λ+C−Bσ)_+]
           = β_e−C + E min{λ+C,Bσ} →∞

by infinite mean and monotone convergence. Hence unique finite root λ_e, given by (7) using finitely many offsets at that root, as claimed. This proof does not require numerical root selection or any finite monotonicity theorem.

## 5. Recovering the critical probability and eventual monotonicity

Set b_e=c_* λ_e/(2B). For any s<b_e, λ(s)<λ_e and (7) is negative, so at p=.5−[c_*/sqrt(n)+a_*/n+s/n^1.5] continuing strictly dominates for all sufficiently large n of parity e. Allaart critical threshold then gives p>p_n, i.e. .5−p_n greater than the displayed bias. For s>b_e, (7) positive, stopping strictly optimal, p≤p_n, reversing inequality. Squeeze s→b_e from both sides. Therefore

    .5−p_n = c_*/sqrt(n)+a_*/n+b_e/n^1.5+o(n^−1.5)

along each parity, and, since only two parities, globally with e=e(n). For n,n+2 of the same parity, subtract expansions: difference of leading term yields p_{n+2}−p_n = c_* n^−1.5+o(n^−1.5), since a_*/n difference O(n^-2) and fixed b_e/n^1.5 difference O(n^-2.5). Thus eventual strict same-parity monotonicity.

We do not obtain a numerical effective starting index and do not claim full finite Conj2.2. The eventual result is distinct from previous convergence and odd monotonicity. Direct source 1711.08857 Conj2.4, 2.5 and p.14 confirms open even monotonicity at publication and complicated oscillation patterns; new result rests on earlier candidate and this separate parity third-order/finite-offset analysis. Current exact-source, live repo and topical prior screen as in dependency. Two independent mathematical/source audits passed; no external acceptance or priority certainty. 
