# Uniform degree-local random-completion optimality and quantitative stability for every tree
Dec22. New universal local theorem for Zhao–Wang–Zhou arXiv:2612.25514v1 Conj6.1. Every tree and every probability, around the entire class of regular graphons of optimal density, with only degree-uniform closeness required (not graphon cut or sup closeness to a constant). Exact Hessian polynomial distance-count reduction, universal sign bound and finite integer checker for m=4..80. Independent cold audit requested. Not full global conjecture. Earlier all-path solution and high-p all-tree theorem distinct (1409 etc).

## 1. Statement
For every finite tree T with m≥2 edges and p∈(0,1), let q=1−p, r=q^(1/(m−1)), c=r^m=q r, rho=p r/(1−r^m)=1−1/(1+r+...+r^(m−1)), Lambda=p^m/(1−r^m)^(m−1). There exist δ,κ>0 depending only on m,p (not T or regular base graphon) such that every W∈[0,1] symmetric with ||d_W−rho||_∞≤δ satisfies
 Ψ_T,p(W)=t(T,p+qW)−t(T,W) ≤ Lambda−κ ∫(d_W−rho)^2.
Equality with Lambda iff W is rho-regular. In particular Conj6.1 holds locally among graphons of uniformly near-optimal degree, including far-from-constant regular graphons and heterogeneous edge structures. This is stronger than constant-base Hessian and applies to all trees.

## 2. Exact Hessian at arbitrary regular base
Let W0 be any rho-regular graphon, A0 its integral operator, P=A0/rho leaves 1 invariant and self-adjoint contraction. Write U=W−W0 signed perturbation, f=U1, a=∫f, f0=f−a. P preserves mean-zero. By symmetry and leaf integration, first-order coefficient of gain in W0+sU vanishes: m[q(p+q rho)^(m−1)−rho^(m−1)] a=0 by scalar optimum.

For each unordered pair of distinct marked source edges e,f, let ℓ=dist(e,f) be shortest distance between their endpoint sets (zero if adjacent). The two-edge contribution to t(T,W0+sU) at order s² is rho^(m−2)〈f,P^ℓ f〉: restrict to minimal source path containing both marked edges, prune other W0-only branches giving rho factors; marked extreme edges integrate to row function f; intervening ℓ unmarked edges are A0 powers. For adjacent marked edges, ℓ=0 and ∫f². Let Q_T(z)=Σ_{unordered edge pairs} z^ℓ =Σ_{i≥0} Q_i z^i, where Q_i number of unoriented simple vertex paths of length i+2. Thus Q0=Σ_v binom(deg(v),2)≥m−1, total coefficients C=binom(m,2).

For filled base Wp0=p+qW0, normalized degree operator Pp=c P+(1−c)J, J projection to constants, because q rho/(p+q rho)=c. Filled perturbation qU, coefficient ratio q²(p+q rho)^(m−2)/rho^(m−2)=c. Therefore exact quadratic gain coefficient is
 −rho^(m−2){ (1−c) C a² + 〈f0,[Q_T(P)−c Q_T(cP)] f0〉 }.
Spectrum of P on mean-zero lies in [−tmax,1], tmax=min(1,(1−rho)/rho)=min(1,1/R), R=Σ_{j=1}^{m−1}r^j. Indeed P contraction, and complement kernel regular degree 1−rho has norm≤1−rho by stationary Markov (or Schur), and on mean-zero acts as −A0. Thus negative eigenvalues bounded exactly as stated.

## 3. Universal strict sign polynomial
We prove Q_T(λ)−c Q_T(cλ)>0 for all λ∈[−min(1,1/R),1]. Positive λ immediate since Q0>0 and coefficients nonnegative. m=2 gives constant Q=1. m=3 star Q=3, path Q=2+λ, then negative λ=−t gives difference (1−c)[2−(1+c)t]>0 for 0≤t≤1, c<1.

For any tree, Q_T(λ)≥(m−1)/2 on entire [-1,1]. This follows from 1409's universal tree entropy lower t(T,W)≥e^m+(m−1)e^(m−1)Var(d)/2, or derive via stationary tree sampling and exp Jensen. To verify scalar Q universally, take an equal two-block rho0=1/4 regular graphon with diagonal W00=W11=rho0(1+λ), offdiag rho0(1−λ), for λ∈(−1,1). Perturb by sU with U(x,y)=g(x)+g(y), g=+1/−1 on blocks, so U1=g, mean degree fixed, sufficiently small s admissible because all base entries interior [0,1]. Exact two-edge coefficient is rho0^(m−2)Q_T(λ)∥g∥² and entropy bound gives comparison. Extend endpoints by continuity.
If c≤1/m, then c Q_T(cλ)≤cC≤(m−1)/2≤Q_T(λ). Strict: c<1/m immediate; when c=1/m and any Q_i for i>0 positive, Q_T(cλ)<C because |cλ|<1. Otherwise Q_T constant C and difference positive. So this branch complete.

Now m≥4, c≥1/m, t=−λ∈[0,1/R]. Need bounds:
Q1=Σ_{uv∈E}(d_u−1)(d_v−1)≤A_m Q0, A_m=min(√m,(m−1)/4).
First bound: vector b_v=d_v−1 nonnegative, Q1=bᵀA_T b/2≤√m ||b||²/2≤√m Q0, since bipartite adjacency operator norm is rectangular offdiag incidence adjacency norm≤Hilbert–Schmidt √m. Second bound: for bipartition A,B, Q1≤(Σ_A b_v)(Σ_B b_v)≤(m−1)^2/4 because Σ_v b_v=m−1, divide Q0≥m−1.
Also R≥r+r²+r³≥4^(−1/4)+4^(−1/2)+4^(−3/4)>√2 for m≥4, c≥1/m (m^(−1/m) nondecreasing for m≥3). So t<1/√2. In alternating sum
[Q_T(−t)−cQ_T(−ct)]/(1−c) = Σ_i Q_i(−t)^i (1+c+...+c^i),
keep Q0 and discard all positive even i≥2. For i=1 use above Q1 bound. For odd i≥3, t^i(1+c+...+c^i) decreases as i advances by2: ratio≤t²(i+3)/(i+1)<1, since averages of first i+3 decreasing geometric terms ≤ averages of first i+1. Thus bound all i≥3 negative terms by i=3 coefficient times total Q_i≤C−Q0. Using C/Q0≤m/2 yields
 [Q_T(−t)−cQ_T(−ct)]/((1−c)Q0) ≥
 1−(1+c) A_m/R−(1+c+c²+c³)(m/2−1)/R³.   (★)

Both subtracted terms attain max on c∈[1/m,1) at c=1/m. To see this, write R=Σ_{j=1}^{m−1} c^(j/m), pair complementary exponents x and 1−x (middle exponent1/2 singleton). The logarithmic derivative with respect to log c of each pair is, writing L=−log c≥0,
 1/2−(1/2−x)tanh((1/2−x)L) ≥1/2−(1/2)tanh(L/2)=c/(1+c),
because y tanh(yL) increasing y≥0. Weighted average establishes R'/R≥(log(1+c))'. Also (1/3) d/d(log c) log(1+c+c²+c³)≤c/(1+c), by cross multiplication (difference 2c−2c³≥0). Hence (1+c)/R and (1+c+c²+c³)/R³ both nonincreasing in c.

It remains to show (★) strictly positive at c=1/m. For 4≤m≤80, exact checker random-completion-all-tree-local-hessian-checker-1518.js verifies using rational lower root r_L=k/10^6≤m^(−1/m), k maximal by exact binary search, and lower R_L=(r_L−1/m)/(1−r_L). Replace A_m by upper min(ceil√m,(m−1)/4) and R by R_L, all rational. All 77 inequalities pass via integer cross multiplication. For m≥81, ln m≤√m/2 (at81 and derivative, ln81<4.5), r=m^(−1/m)≥1−ln(m)/m, so
 R=(r−1/m)/(1−r)≥(m−ln m−1)/ln m≥2√m−1−2/√m≥(3/2)√m.
Then first term at most (1+1/81)·2/3=164/243; second at most (81/80)·(4/(27√m))≤1/60; sum <1. This proves strict sign universally. Every bound depends only on m (not T) and p; compact feasible λ range and finitely many unlabeled m-edge trees give positive minimum for fixed m,p.

## 4. Uniform higher-order control
In any monomial of order k≥3 in perturbation U for t(T,W0+U), take the minimal source subtree containing its k marked U-edges. Prune all unmarked W0 branches outside this subtree (constant rho factors). The subtree has at least two leaf vertices, their incident edges must be marked U (otherwise minimality fails), and they are distinct edges since k≥3. Integrating those two leaves gives f factors at their neighbors (possibly same, yielding f²). Bound remaining k−2 U factors by ||U||_∞^(k−2) and all W0 factors by1. Cauchy (if distinct neighbor variables, L1²≤L2²; same neighbor L2 exact) gives absolute monomial ≤||U||_∞^(k−2)||f||₂². Same argument at filled base (regular degree p+q rho, perturb qU; q≤1). Thus sum of remainders ≤C_m ||U||_∞ ||f||₂² when ||U||_∞≤1. Quadratic coefficient §2–3 ≤−2κ ||f||₂² for κ>0 depending m,p. Taking ||U||∞ sufficiently small forces Ψ(W)≤Lambda−κ∥f∥₂². This is uniform over all rho-regular W0 and all admissible W0+U in sup norm.

## 5. From degree proximity alone
Suppose ||d_W−rho||∞≤δ, e=∫W. Choose η=3δ/min(rho,1−rho), small (<1). Define W1=(1−η)W+η rho, so W1 takes values in [ηrho,1−η(1−rho)]. Let g=d_{W1}−rho=(1−η)(d_W−rho), a=∫g. Set
 W0(x,y)=W1(x,y)−g(x)−g(y)+a.
Then W0 symmetric and degree rho exactly. The additive correction in modulus≤3δ≤η min(rho,1−rho), hence W0∈[0,1]. Also ∥W−W0∥∞≤η+3δ=O_p(δ). Choose δ so this is within §4 uniform sup neighborhood. For this U=W−W0, f=d_W−rho, completing claimed quantitative inequality. If d_W regular at rho, leaf integration gives equality; otherwise positive ∫ f² and strict. This proof avoids any assumption W close to constant in edge values.

## Scope and prior art
Primary Zhao–Wang–Zhou arXiv:2612.25514v1, §6 Conj6.1 (full all-tree global conjecture still open), scalar formulas from primary Thm1.2. Tree entropy lower standard, previously applied high-p result 1409 with proof. New contribution exact distance-polynomial Hessian sign and uniform degree-local theorem at all p. This does not solve global irregular graphons or allow tiny L1 degree variation without sup guard. Exact finite integer checker is only 77 parameter inequalities, not enumerating trees. Internal independent audit requested; not external peer review.

## Audit correction to entropy lower in §3
Boyer correctly notes that the coarse strong-convex coefficient from 1409 alone yields Q≥(m−1)rho0/2 rather than (m−1)/2. Use exact local Taylor expansion in the two-block test: e=rho0 fixed, d=e+s g, ∫g=0, and ∫d log d=e log e+s²||g||₂²/(2e)+O(s³), since second derivative of x log x is 1/e at e. The stationary tree entropy lower e·exp((m−1)/e ∫d log d) therefore has quadratic coefficient (m−1)e^{m−2}||g||₂²/2. Compare to exact pair-edge Hessian rho0^{m−2}Q_T(λ)||g||². This proves desired Q≥(m−1)/2 rigorously. All other arguments unchanged.
