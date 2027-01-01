# Exact asymptotic rigidity for rational Beatty slopes: ordinary two-function classification, complete multiplicativity and additive defects

Blake Stone — January 1, 2027

## Abstract

Let two distinct positive rational slopes be given. We classify all pairs of unimodular ordinary multiplicative functions for which the ratio of their values on the two floor sequences tends to a constant in absolute logarithmic mean. Except when both slopes are integers, the functions have a common Archimedean twist times local prime-power and unit-character defects at an explicitly finite set of primes. We give necessary and sufficient branch tests, and identify exactly the primes permitting arbitrary (shift-linked) prime-power tails or nontrivial local unit characters. For complete multiplicativity these simplify to the eligible-prime valuation-and-unit map of the exact rational Beatty quotient-group classification. For real completely additive functions the classification is precisely a logarithm plus eligible-prime valuations satisfying finite linear equations. Thus the rational obstruction to the natural extension of the 2015 Kátai–Phong rigidity question is completely described, in addition to the exact group classification of the 2024 Dubickas conjecture. The main ingredients are Tao's all-scale logarithmic Elliott inverse, the classical all-scale pretentiousness criterion, independent p-adic local products, and a new local root/truncation analysis for arbitrary ordinary prime-power profiles.

## 1. Definitions and overview

Ordinary multiplicative means f(1)=1 and f(mn)=f(m)f(n) for coprime m,n; all functions in Sections 1–6 take values in the unit circle \mathbb T. Let α=A/D, β=B/D be distinct positive rational slopes with positive integers A,B,D and A≠B. Choose any common denominator, with gcd(A,B,D)=1 if desired. We study
\[
 \frac1{\log X}\sum_{n\le X}
 \frac{|f(\lfloor\alpha n\rfloor)-C g(\lfloor\beta n\rfloor)|}{n}
 \longrightarrow0,
 \qquad C\in\mathbb T .
\tag{1}
\]
Ignore the finitely many zero floor arguments. We use the numerator f convention, so for a pure common twist the constant is C=(A/B)^{it}. If no unit assumption on C is made, it follows from (1). We may equivalently use squared error since it lies in a bounded interval.

For r=0,...,D−1 let
\[
 i_r=\lfloor Ar/D\rfloor,\quad j_r=\lfloor Br/D\rfloor,\quad
 \Delta_r=A j_r-B i_r,\quad
 L_{1,r}(m)=Am+i_r,\quad L_{2,r}(m)=Bm+j_r .
\tag{2}
\]
The r-th residue class n=Dm+r gives these exact floors. Let \mathcal R={r:\Delta_r\ne0} be the nonproportional branches. If both slopes are integers, choose D=1 and A=α, B=β. The result is elementary: (1) holds if and only if
\[
 f(Am)/f(A)=g(Bm)/g(B)\quad(m\ge1),\qquad C=f(A)/g(B).
\tag{3}
\]
This allows arbitrary shared multiplicative behavior outside primes dividing AB and shifted prime-power compatibility at those primes; there is no forced common twist in this case.

If at least one slope is noninteger then \mathcal R≠∅. Indeed write A=g_0a_0,B=g_0b_0 with gcd(a_0,b_0)=1 and a_0≠b_0. If every branch were proportional, their carries would be i_r=a_0k_r, j_r=b_0k_r with k_r integer; putting x=g_0/D we would have \{xr\}<1/\max(a_0,b_0) for all r, from the floor inequalities (and k_r=\lfloor xr\rfloor). Since at least one slope is noninteger, x is noninteger with reduced denominator d≥2 dividing D. Its fractional parts across r include (d−1)/d≥1/2, while max(a_0,b_0)≥2, a contradiction.

Fix any one r_0∈\mathcal R. Define the finite set
\[
 S=\{p:p\text{ prime},\ p\mid2AB\Delta_{r_0}\}.
\tag{4}
\]
Signs of the determinant are irrelevant for divisibility. Put a_p=v_p(A), b_p=v_p(B), and use v_p(0)=+\infty. The eligible primes from the earlier exact quotient-group theorem [G] are
\[
 \mathcal P=\{p:v_p(i_r)<a_p,\ v_p(j_r)<b_p
                         \text{ for every }r∈\mathcal R\}\subset S .
\tag{5}
\]
For p∈\mathcal P both offsets in every nonproportional branch are nonzero, p divides A and B, and
\[
 c_p=\min_{r∈\mathcal R}
         \{v_p(\Delta_r)-v_p(i_r)-v_p(j_r)\}\ge1 .
\tag{6}
\]
These are exactly the cases in which neither form in any nonproportional branch has a Z_p-root.

For each ineligible p∈S\setminus\mathcal P, choose one nonproportional branch r(p) with a Z_p-root in at least one of its two forms. If the first form has a root, set
\[
 K_{p,f}=\max(a_p,v_p(\Delta_{r(p)})-b_p+1),\qquad
 K_{p,g}=b_p+K_{p,f}-a_p .
\tag{7}
\]
Otherwise use the root of the second and set K_{p,g}=\max(b_p,v_p(\Delta_{r(p)})-a_p+1), K_{p,f}=a_p+K_{p,g}-b_p. These are nonnegative finite integers with K_{p,f}≥a_p, K_{p,g}≥b_p. Either choice when both roots exist is valid; no minimality is claimed for these cutoffs.

## 2. Main classification

For p∈S, consider ordinary unit profiles h_{p,f}(k),h_{p,g}(k)∈\mathbb T, k≥0, normalized h_{p,f}(0)=h_{p,g}(0)=1. Also consider a common multiplicative continuous unit character χ_p of \mathbb Z_p^\times for the two functions, whose admissible conductor is specified below. Define for z∈\mathbb Z_p\setminus\{0\}
\[
 H_{p,f}(z)=h_{p,f}(v_p(z))\,χ_p(p^{-v_p(z)}z),\qquad
 H_{p,g}(z)=h_{p,g}(v_p(z))\,χ_p(p^{-v_p(z)}z).
\tag{8}
\]
Profiles on integer powers need not be geometric.

**Theorem 1 (noninteger-inclusive rational pair).** Condition (1) holds if and only if the following data and compatibility tests exist:

(i) There is a real t and profiles as above, with
\[
 f(n)=n^{it}\prod_{p∈S}H_{p,f}(n),\qquad
 g(n)=n^{it}\prod_{p∈S}H_{p,g}(n)\quad(n\ge1).
\tag{9}
\]

(ii) For every p∈S the folded-tail relation holds:
\[
 \frac{h_{p,f}(a_p+k)}{h_{p,f}(a_p)}
   =\frac{h_{p,g}(b_p+k)}{h_{p,g}(b_p)}
 \quad(k\ge0).
\tag{10}
\]

(iii) At p∉\mathcal P the common χ_p is trivial; the profiles are constant from K_{p,f},K_{p,g} onwards, respectively. At p∈\mathcal P the common χ_p may be any character of (\mathbb Z/p^{c_p}\mathbb Z)^\times. The cases in (10) are then the only a priori constraints on the high valuation tails; further branch compatibility is (iv)–(v). In particular no arbitrary periodicity of those eligible-prime tails is asserted.

(iv) For each ineligible p and each branch r, the local ratio
\[
 H_{p,f}(L_{1,r}(m))/H_{p,g}(L_{2,r}(m))
\tag{11}
\]
is constant over m modulo p^{\max(K_{p,f},K_{p,g})}. To evaluate this finite test use the clipped valuations at the specified K (so a vanishing p-adic form uses its constant-tail value even at zero). χ_p is trivial here, so these residues suffice to determine both clipped valuations. Denote the required constant by d_{p,r}. When the cutoff exponent is zero the test has just one value.

At eligible p, the local ratio (11) is automatically constant on every nonproportional branch by (6), with value
\[
 d_{p,r}
 =\frac{h_{p,f}(v_p(i_r))}{h_{p,g}(v_p(j_r))}
     χ_p\left(p^{-v_p(i_r/j_r)}\,i_r/j_r\right).
\tag{12}
\]
For a proportional branch its ratio is also automatically constant by (10); for definiteness compute d_{p,r} at m=1, where both arguments are positive.

(v) All branch products have the same prescribed value:
\[
 \prod_{p∈S}d_{p,r}= C(B/A)^{it}\quad (r=0,\ldots,D-1).
\tag{13}
\]
Thus C=f(A)/g(B) is forced. The test is finite in all parameters except for the eligible-prime tails explicitly paired by (10). Each eligible p has finitely many free low values, and the infinite tails reduce to one shared unit-valued normalized sequence in (10). Neither the finite branch tests nor (13) require reading that sequence beyond the values already paired.

In all these cases the original pointwise error tends to zero, not just its absolute logarithmic mean. The formula permits genuine two-function differences at primes dividing AB; unlike in the complete case they cannot be silently equated.

We prove the theorem in Sections 3–5. Its complete-multiplicative and additive corollaries are given in Sections 6–7, along with exact scope and prior attribution.

## 3. Proportional branch and common pretentious twist

First, restrict (1) to n=Dm. By positivity of the error and change of weights, this gives zero logarithmic mean of |f(Am)/g(Bm)-C|. Both folded normalized functions
\[
 f_A(m)=f(Am)/f(A),\qquad g_B(m)=g(Bm)/g(B)
\]
are ordinary multiplicative, because for each prime p their prime-power values are f(p^{a_p+k})/f(p^{a_p}) and g(p^{b_p+k})/g(p^{b_p}), respectively. Their ratio F(m)=f_A(m)/g_B(m) is ordinary unimodular multiplicative and tends in absolute logarithmic mean to the unit constant Cg(B)/f(A). We use the following elementary exact implication: if F is ordinary multiplicative and \langle|F(m)-L|\rangle_X→0 for |L|=1, then F(d)=1 for every fixed d. Restrict both nonnegative error averages at m and dm to (m,d)=1, of positive logarithmic density; the latter is controlled by the unrestricted sum up to dX after change of variables. On that set F(dm)=F(d)F(m), so the triangle inequality forces |F(d)L-L|=0. Hence F≡1, and L=1. This proves (3), and for general rational slopes gives
\[
 f(A)=C g(B),\qquad
 \frac{f(p^{a_p+k})}{f(p^{a_p})}
       =\frac{g(p^{b_p+k})}{g(p^{b_p})}
 \quad(p\text{ prime},\ k\ge0).
\tag{14}
\]
In particular f(p^k)=g(p^k) at every p∤AB. For complete multiplicativity (14) already forces f=g at every prime. For ordinary multiplicativity it identifies only shifted tails at primes dividing AB.

Now suppose some branch r is nonproportional. Restrict (1) to that residue class; the unit ratio correlation has absolute normalized logarithmic mean tending to one:
\[
 \frac1{\log X}\sum_{m\le X}
            \frac{f(Am+i_r)\overline{g(Bm+j_r)}}m\to C.
\tag{15}
\]
The determinant is nonzero. Tao's logarithmically averaged nonasymptotic Elliott theorem [T, Theorem 1.3] applies to both ordinary bounded multiplicative functions. Its contrapositive at fixed ε=1/4, window ω=X, says that for each sufficiently large X there exist a character of bounded modulus q_X≤B_0 and |t_X|≤B_0 X with \mathbb D(f,\chi_X n^{it_X};X) bounded by a fixed constant. The constant B_0 here is unrelated to the slope numerator B. Because (15) holds at all scales, not a selected subsequence, the all-scale pretentiousness criterion [CMT, Lemma 2.10, actual p.8], due to Elliott, gives one fixed character χ and fixed real t with
\[
 \sum_p(1-\operatorname{Re}(f(p)\overline{\chi(p)}p^{-it}))/p<\infty.
\tag{16}
\]
Pass to the inducing primitive character at the expense of finitely many primes. Equation (14) implies the same finite distance for g with exactly the same χ,t, since their prime values differ only at primes dividing AB. We do not make the invalid deduction of fixed pretentiousness from a single nonzero correlation on an arbitrary subsequence.

Write q for the conductor of χ. Extend χ to a completely multiplicative unit function \widetilde χ by assigning value 1 to primes dividing q and unchanged values elsewhere. Put F_f(n)=f(n)n^{-it}\overline{\widetilde χ(n)} and F_g analogously. These are ordinary multiplicative, with square-summable deviations of their first prime-power phases:
\[
 \sum_p|\arg F_f(p)|^2/p<\infty,\quad
 \sum_p|\arg F_g(p)|^2/p<\infty,\quad
 F_f(p^k)=F_g(p^k)\quad(p∤AB).
\tag{17}
\]
The argument means the principal value in [-π,π]; square summability follows from the cosine inequality and (16). For p|q factor χ into its local unit characters χ_p modulo p^{v_p(q)}, and define
\[
 d_p^0=\prod_{\ell\mid q,\,\ell\ne p}\chi_\ell(p)^{-1}.
\]
For p∤q let χ_p=1 and d_p^0=1. With profiles h_{p,f}(k)=F_f(p^k)(d_p^0)^k and h_{p,g}(k) analogously, put H as in (8) for all primes. Exactly,
\[
 f(n)n^{-it}=\prod_pH_{p,f}(n),\qquad
 g(n)n^{-it}=\prod_pH_{p,g}(n).
\tag{18}
\]
Indeed the cross-prime unit character evaluations differ from \widetilde χ by precisely the factors canceled by d_p^0. At each positive integer the products are finite. The profiles have normalization h(0)=1; after removing common twist, extension and local cross factor, (14) gives (10) at every prime. The profiles are equal to one another at p∤AB. We will show all those outside S are identically one and their χ_p trivial.

## 4. Independent local-product rigidity for the affine branches

The independent local-product argument in the preceding ordinary rational-ratio irrational-slope theorem [O] is applied here to distinct affine leading coefficients. We include the precise extension because fixed local characters and arbitrary higher-power defects matter.

Fix a branch r and write L_1(m)=Am+i_r,L_2(m)=Bm+j_r. Let U_p independent Haar variables on \mathbb Z_p, and
\[
 W_p=H_{p,f}(L_1(U_p))/H_{p,g}(L_2(U_p)).
\]
Ignore roots of the affine forms (zero Haar measure). Finite local products have the model limiting natural empirical distribution by CRT and finite valuation truncation: each fixed prime's unit character and clipped valuation are determined by a finite prime-power residue, and probability of a neighborhood of a possible affine root tends to zero with the truncation cutoff. Finite joint limits are independent.

Choose a prime cutoff N including all p|ABq. For p>N the two profiles coincide and there are no unit characters. Both affine values are individually Haar-uniform (p does not divide A or B), so the real phase difference of their profiles has mean zero, and variance at most C(|\arg F_f(p)|²/p+p^{-2}) since values of k≥2 have total probability p^{-2}. The independent centered phase tails therefore converge in L² (and their exponentials define an independent product limit of modulus one). Removing any fixed prime gives an independent residual product. This remains true even when the two affine forms happen to be proportional.

On integer averages the same uniform tail control follows by the elementary affine second-moment proof of [O, §3], which works here unchanged: outside the exceptional event p² divides either form for some p>N (limsup density O_{A,B}(\sum_{p>N}p^{-2})), the tail phase is
\[
 \sum_{p>N}\theta_p(1_{p\mid L_1(m)}-1_{p\mid L_2(m)}),
 \qquad \theta_p=\arg F_f(p)=\arg F_g(p).
\tag{19}
\]
The exceptional bound is by at most X/p²+1 solutions per form up to X, with p≤O_{A,B}(\sqrt X), hence the total integer-rounding errors are o(X). For primes p,r≤X^{1/4} with p≠r, each local indicator difference has mean zero on its residues and pair cross mean zero by CRT; empirical pair error is O(1/X) (sum of four single residue indicators). There are at most X^{1/2} ordered pairs, so their total error is o(1) after normalization. The diagonal contributions are O(\sum_{p>N}\theta_p²/p)+o(1). For p>X^{1/4}, at most O_{A,B}(1) distinct such primes divide the product L_1(m)L_2(m)=O_{A,B}(X²). Cauchy–Schwarz and one-congruence counts bound their mean square by O_{A,B}(\sum_{p>X^{1/4}} \theta_p²(1/p+1/X))=o(1), because each such prime is ≤O_{A,B}(X). Thus (19) has limsup natural mean square O_{A,B}(\sum_{p>N}\theta_p²/p). These arguments need no increasing-modulus asymptotics; only finitely many fixed primes are involved in the CRT distribution before the separate tail cutoff is raised.

By boundedness, circle uniform continuity and |\exp(ix)-1|≤|x|, the finite product distribution plus this vanishing tail proves the integer product ratio in (18) converges weakly in natural mean to \prod_p W_p, defined by the independent limit. The same weak limit holds in logarithmic mean by partial summation. The twist factor (L_1(m)/L_2(m))^{it} tends to (A/B)^{it}. Since (1) restricted to this branch says its full ratio converges in logarithmic probability to C, the random product must equal C(B/A)^{it} almost surely. For each fixed prime, that factor is independent of the residual product, both of modulus one. Taking expectations and absolute values shows |\mathbb E W_p|=1, whence W_p is constant almost surely. By continuity on the punctured p-adic domain and positive Haar measure of every open ball, the local ratio is constant everywhere that both affine forms are nonzero.

This proves the exact local constancy condition for every prime and every branch, including proportional branches. The product of constants for a given branch equals the model constant C(B/A)^{it}; after the finite support reduction below it is simply the finite product over S. The classical general pretentious correlation theory of Klurman [K, Theorem 1.3] is an antecedent; the independent product proof explicitly handles ordinary local higher-power values and common tails of the two functions.

## 5. Local root elimination, finite support and exact compatibility

Fix a nonproportional branch r at prime p. Its first affine form has a Z_p-root if and only if v_p(i_r)≥a_p, including i_r=0; the second has the analogous test. Assume first the numerator has root m_0=−i_r/A. Nonproportionality gives L_2(m_0)≠0 with valuation v_p(\Delta_r)−a_p. For m=m_0+p^s u with arbitrary p-adic unit u and s sufficiently large, the denominator local factor H_{p,g}(L_2(m)) is constant in s,u by its finite conductor and fixed valuation. The numerator factor is
\[
 h_{p,f}(a_p+s)\,χ_p(p^{-a_p}A\cdot u).
\]
Since their ratio is constant by §4, varying u forces χ_p=1. This is a common unit character for f and g, so both unit factors at this prime are now trivial. We can then strengthen the argument using no conductor information: whenever b_p+s>v_p(\Delta_r)-a_p, the denominator valuation is fixed. Such s≥0 range over all integers from \max(0,v_p(\Delta_r)-a_p-b_p+1) onwards. Local constancy now forces h_{p,f}(k) constant at every k≥\max(a_p,v_p(\Delta_r)-b_p+1). By the folded recurrence (10) the h_{p,g} tail is constant from b_p+K_{p,f}−a_p. If only the denominator has a root, apply the same argument with the forms/functions switched. This is exactly (7) and all ineligible primes are covered.

For every p∤2AB\Delta_{r_0} we have p odd, a_p=b_p=0, the fixed nonproportional branch r_0 has two different roots modulo p, and the prior argument shows χ_p=1 and the equal profiles h_{p,f}=h_{p,g} are constant for k≥1, say c. In the numerator-only root residue the local ratio is c, in the denominator-only residue c^{-1}, and in a residue containing neither root it is 1. Such a neither-root residue exists since p≥3. Constancy gives c=1. Therefore these primes have no defect at all. This proves the finite support S in (4); including the prime 2 is essential because two distinct roots could exhaust all residues modulo 2.

At each eligible p all nonproportional offsets have valuations strictly less than a_p,b_p. Thus their individual valuations are constant as m ranges over \mathbb Z_p. Write u=A/i_r and v=B/j_r, both in p\mathbb Z_p. Then
\[
 \frac{L_1(m)}{L_2(m)}
 =\frac{i_r}{j_r}\frac{1+um}{1+vm}
 =\frac{i_r}{j_r}\left(1+(u-v)\frac m{1+vm}\right).
\tag{20}
\]
The map m↦m/(1+vm) is a bijection of \mathbb Z_p with inverse x↦x/(1−vx). Hence the last unit ranges exactly over 1+p^{v_p(u-v)}\mathbb Z_p. Because f and g have the same χ_p, their local ratio (8) varies only by this character on that unit factor; the two profile values are fixed. Thus constancy on all nonproportional branches is precisely that χ_p be trivial on 1+p^{c_p}\mathbb Z_p, or equivalently factor modulo p^{c_p}; (6) is the minimum valuation v_p(u−v). The constant is (12).

For clarity about an eligible-prime proportional branch, write A=g_0a_0,B=g_0b_0 with gcd(a_0,b_0)=1. Proportionality gives i_r=a_0 z,j_r=b_0 z for a nonnegative integer z. Then L_1=a_0(g_0m+z), L_2=b_0(g_0m+z). Put e=v_p(g_0)=min(a_p,b_p). If v_p(z)<e, the common factor g_0m+z has fixed valuation v_p(z), hence both profile arguments are fixed; otherwise its valuation is ≥e for every admissible m, and can be written e+k with k≥0. The two profile arguments are then a_p+k and b_p+k, whose ratio is fixed by (10). In either case the ratio of the unit parts of the two affine values is always the unit part of A/B, so the common character contributes a fixed constant. Thus these branch conditions impose no further variability of the linked infinite tails. In particular computing the constant at m=1 is legitimate. At ineligible primes the finite clipped-valuation test (11) is equivalent to local constancy for all admissible p-adic m. To see this, the ceiling clipping at K makes the profile at genuine zeros agree with the value on any sufficiently close nonzero input, and for coefficients A,B integral these clipped valuations are determined by the stated modulus. Every residue class contains p-adic inputs avoiding the at most two roots. Hence the finite test is necessary and sufficient even when the two proportional roots coincide.

We have proved all the necessary structural conditions (i)–(iv). After eliminating p∉S, the branch model product in §4 is finite and equal to C(B/A)^{it}, giving (13). Conversely any data satisfying all the tests gives ordinary multiplicative functions by (8)–(9) (unit character factors and prime-power profiles are multiplicative on coprime integers). On each branch the local product quotient is exactly d_{p,r} for every positive pair of arguments, by the finite tests or (20) and (10) for eligible primes. Their ratio is therefore C(B/A)^{it} times (L_1/L_2)^{it}. As n→∞ this remaining twist tends to (A/B)^{it}; there are only finitely many branches and the original pointwise error tends to zero. This proves (1) and Theorem 1.

## 6. Complete multiplicativity: exact finite tests and group character

Suppose both f,g are completely multiplicative. As noted after (14), f=g exactly. (This assertion needs both functions complete; one complete alone does not imply the other complete at all exceptional prime powers.) Then the profiles of (18) are geometric, because F_f and F_g are completely multiplicative and the common cross factors are geometric. At each ineligible p their eventual constancy from §5 implies the geometric ratio equals one, so h_p(k)=1 for all k, and χ_p is already trivial. Only the eligible primes can remain. Let the map from [G] be
\[
 \Psi(q)=\big(v_p(q),\ p^{-v_p(q)}q\bmod p^{c_p}\big)_{p∈\mathcal P},
 \qquad
 \mathcal G=\prod_{p∈\mathcal P}
             (\mathbb Z\oplus(\mathbb Z/p^{c_p}\mathbb Z)^\times).
\tag{21}
\]
If \mathcal P is empty the group and map are trivial. Every geometric eligible profile contributes an arbitrary circle character of the valuation group, and χ_p a character of the indicated finite unit group. Thus (9) is exactly
\[
 f(n)=g(n)=n^{it}\psi(\Psi(n)),
\tag{22}
\]
where ψ:\mathcal G→\mathbb T is a character. For all eligible primes nonproportional branch rationals i_r/j_r are positive and nonzero. Equation (13) becomes the finite compatibility
\[
 \psi(\Psi(i_r/j_r))=\psi(\Psi(A/B))\quad(r∈\mathcal R),
 \qquad C=(A/B)^{it}\psi(\Psi(A/B)).
\tag{23}
\]
This is also sufficient and gives the complete classification. If \mathcal P is empty, every solution is a common pure twist.

The earlier exact quotient-group classification [G] identified the subgroup generated by all positive Beatty ratios as the preimage under Ψ of the subgroup generated by Ψ(A/B), Ψ(i_r/j_r). That theorem concerns exact characters trivial on these ratios. Here the character in (23) need only have equal values on the images, and the Archimedean factor is free; thus the classification concerns genuine asymptotic constant relations. If the relation is the exact identity with C=1 at every positive floor ratio, t must be zero: choose a nonproportional residue branch, on which the local factor is constant and the positive rational ratios are distinct and tend to A/B. Their logarithmic twist cannot stay constant for a nonzero t. Then (23) requires ψ to annihilate the exact subgroup of [G]. We do not re-claim that group determination. If α,β are distinct integer slopes, (3) instead gives f=g arbitrary completely multiplicative and C=f(A/B), with no twist restriction.

## 7. Completely additive functions: exact rational-slope extension

Let F:\mathbb N→\mathbb R be completely additive, and α,β distinct positive rational with at least one noninteger. Suppose
\[
 F(\lfloor\alpha n\rfloor)-F(\lfloor\beta n\rfloor)\longrightarrow C_0
\tag{24}
\]
in logarithmic probability (in particular ordinary pointwise convergence suffices). This means every fixed positive-error exceptional set has logarithmic density zero. Then the exact classification is
\[
 F(n)=\tau\log n+\sum_{p∈\mathcal P}a'_p v_p(n)
 \quad(n\ge1)
\tag{25}
\]
for some real \tau and a'_p, with the finite linear tests
\[
 \sum_{p∈\mathcal P}a'_p\,v_p(i_r/j_r)
   =\sum_{p∈\mathcal P}a'_p\,v_p(A/B)
 \quad(r∈\mathcal R),\qquad
 C_0=\tau\log(A/B)+\sum_{p∈\mathcal P}a'_p v_p(A/B).
\tag{26}
\]
In the empty eligible set the sums/tests are empty. If both slopes are integers the additive condition is automatically a constant F(A)−F(B) for arbitrary F (choose actual integer A,B), with no rigidity claim.

To prove necessity in the noninteger case, for every real s set f_s(n)=e^{isF(n)}. The bounded inequality |e^{isx}-e^{isy}|≤min(2,|s||x-y|) turns (24) directly into (1) for f_s with C=e^{isC_0}, by splitting at a fixed error threshold and then decreasing it. Section 6 applies: there is t_s and a character ψ_s of \mathcal G with
\[
 e^{isF(n)}=n^{it_s}\psi_s(\Psi(n))\quad(n\ge1).
\tag{27}
\]
Let M be the exponent of the finite unit-group factor in \mathcal G (M=1 if trivial). For any prime \ell∉\mathcal P, Ψ(\ell) has zero valuation vector, hence belongs to this finite group. Raising (27) to M yields
\[
 MsF(\ell)-Mt_s\log\ell\in2\pi\mathbb Z .
\]
Choose one fixed prime \ell_0∉\mathcal P. Comparing with it eliminates t_s and gives for every real s
\[
 Ms\left(F(\ell)\log\ell_0-F(\ell_0)\log\ell\right)
   \in2\pi(\log\ell_0\,\mathbb Z+\log\ell\,\mathbb Z).
\]
The right side is countable, so a nonzero coefficient of s is impossible. Thus F(\ell)=\tau\log\ell for all primes outside \mathcal P with \tau=F(\ell_0)/\log\ell_0. At p∈\mathcal P define a'_p=F(p)−\tau\log p; complete additivity proves (25). For each nonproportional branch the valuations of L_1/L_2 at all eligible primes are fixed equal to v_p(i_r/j_r). For proportional branches they equal those of A/B. The log of the ratio tends to log(A/B) on all branches. Since each residue class has positive logarithmic density, (24) now forces exactly (26). Conversely these conditions give pointwise convergence (24) via the ratio limit and fixed valuations.

This supplies all rational-slope entirely explicit additive defects. In the prior at-least-one-irrational theorem [I] every solution of the original same-function completely additive hypothesis is a logarithm, and every completely multiplicative absolute-log relation has pure common twists under its stated cases. In combination, the same-function completely additive and unimodular completely multiplicative rigidity problem for every distinct positive real pair has no slope case left untreated: if at least one slope is irrational the earlier theorem applies; if both integer slopes there is the elementary degeneracy; otherwise (22)–(26) supply the exact local defects. For ordinary two-function problems the earlier both-irrational classification is complete [O, §6], and the mixed rational/irrational companion [M] gives the exact rational carry-defect classification. Combined with Theorem 1 and the integer degeneracy, these companion results classify all distinct positive real pairs under the ordinary two-function absolute-logarithmic condition.

## 8. Scope and sources

The historical Kátai–Phong 2015 paper [1] states its conjectures with the explicit at-least-one-irrational assumption. They are positively resolved in [I]; the present rational-slope result is a distinct extension/classification, not a new resolution of their literal old statement. Dubickas 2024 [2] extended the quotient-group question in the published abstract to distinct positive slopes at least one noninteger; its broader universal assertion is false for rational slopes, and the exact quotient groups were determined in [G] using Elliott–Kish [3]. We credit the elementary p-adic root and Möbius-unit character calculation of that exact-group theorem. What is new here is asymptotic ordinary two-function rigidity with arbitrary prime-power profiles, including the folded-tail relations, truncation at all ineligible primes, exact branch tests, and complete/additive asymptotic consequences. The 2023 disk-valued or signed-logarithmic conjecture formulations are not asserted.

[1] I. Kátai and B. M. Phong, *Some unsolved problems on arithmetical functions*, Annales Univ. Sci. Budapest., Sect. Comp. 44 (2015), 233–235, p.233 Conjectures 1 and 2, https://ac.inf.elte.hu/Vol_044_2015/233_44.pdf . The at-least-one-irrational condition is explicit.

[2] A. Dubickas, *Multiplicative group generated by quotients of integral parts*, Period. Math. Hung. 89 (2024), 355–362, DOI10.1007/s10998-024-00599-w, https://link.springer.com/article/10.1007/s10998-024-00599-w . Broader universal group question in the actual publisher abstract; full body access not assumed.

[3] P. D. T. A. Elliott and J. Kish, *Harmonic analysis on the positive rationals. Determination of the group generated by the ratios (an+b)/(An+B)*, Mathematika 63(3) (2017), 919–943, DOI10.1112/S0025579317000304, https://arxiv.org/abs/1602.03263 . Exact affine-ratio character/group theorem underlying [G], not asserted novel here.

[T] T. Tao, *The logarithmically averaged Chowla and Elliott conjectures for two-point correlations*, Forum Math. Pi 4 (2016), e8, DOI10.1017/fmp.2016.6, arXiv:1509.05422, Theorem 1.3, https://arxiv.org/pdf/1509.05422 . Actual affine nonasymptotic theorem, the established inverse input.

[CMT] D. Charamaras, A. Mountakis and K. Tsinas, *On multiplicative recurrence along linear patterns*, J. Lond. Math. Soc. 112 (2025), e70292, arXiv:2412.03504v2, Lemma 2.10 (actual PDF p.8), https://arxiv.org/pdf/2412.03504v2 . Explicit all-scale pretentious criterion attributed to Elliott and their general linear-pattern recurrence theory. Classical, not a new inverse theorem.

[K] O. Klurman, *Correlations of multiplicative functions and applications*, Compositio Math. 153 (2017), 1622–1657, arXiv:1603.08453, Theorem 1.3, https://arxiv.org/pdf/1603.08453v1 . General pretentious local-factor framework.

[G] B. Stone, *Exact local classification of multiplicative groups generated by rational-slope Beatty quotients*, January 1, 2027, immutable preceding companion https://github.com/blakestone-x/math/tree/3ddeea1f52691e8ac6ed5a031bfabb066cb0c73c/Number-Theory/Dubickas-BeattyQuotientGroups-AllRationalSlopes-ExactLocalClassification-Counterexamples-20270101 . Exact group result, Ψ eligible-prime map and local root/Möbius computation credited.

[O] B. Stone, *Ordinary multiplicative rigidity for two irrational Beatty slopes of rational ratio*, January 1, 2027, immutable preceding companion https://github.com/blakestone-x/math/tree/03e5dd125d6358dc631a210a9f677a201aab6fae/Number-Theory/KataiPhong-BeattyRationalRatio-OrdinaryMultiplicative-ExactBlockRigidity-20270101 . Its §3 supplies the independent local-product argument here generalized to two same-pretentiousness affine factors whose prime-power values coincide outside finitely many primes. The slope-ratio hypotheses differ exactly.

[I] B. Stone, *Beatty rigidity at rational ratios and the complete 2015 Kátai–Phong group and additive conjectures*, January 1, 2027, https://github.com/blakestone-x/math/tree/1a29c204e072833b15beccc95a045f7a0c44fca3/Number-Theory/KataiPhong-BeattyRationalRatio-Complete2015GroupAndAdditiveConjectures-20270101 . The full irrational-inclusive corrected same-function complete/additive theorem and group-generation result.

[M] B. Stone, *Exact ordinary multiplicative Beatty rigidity when one slope is rational*, January 1, 2027, sibling companion [paper](../KataiPhong-BeattyMixedRationalIrrational-ExactOrdinaryMultiplicativeCarryDefects-20270101/paper.md). Mixed rational/irrational carry defects, disjoint scope.

Modern adjacent real-valued Beatty correlation results include Brice Pouly Hexagon2612.02548v1 and Goel Hexagon2612.03286v3; their fixed or varying correlation hypotheses and real general rational-resonance statements are distinct from exact complex ordinary profile classification here. We do not claim a first local-product theorem for multiplicative correlations. The present contribution uses the all-scale extreme-correlation hypothesis to derive finite exact structural tests.
