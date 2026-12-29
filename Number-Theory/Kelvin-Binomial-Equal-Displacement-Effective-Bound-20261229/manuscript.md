---
title: "An effective quadratic cutoff for equal-displacement repeated binomial coefficients"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "For integers t≥2 and 1≤k≤n−2t, we prove that equality of the binomial coefficients C(n,k) and C(n−t,k+t) forces n<15t²/8. The proof uses the centered factorial product, a controlled logarithmic expansion, a signed quartic correction, and an integer parity trap. A finite exact certificate handles the small displacement range. A separate exact search excludes all admissible solutions for 2≤t≤60. The result establishes effective finiteness for the equal positive displacement subproblem, not the general repeated-binomial-coefficient conjecture."
---

# Theorem and provenance

**Theorem.** For integers t≥2 and 1≤k≤n−2t,

$$
\binom{n}{k}=\binom{n-t}{k+t}\quad\Longrightarrow\quad n<\frac{15}{8}t^2 .
$$

In addition there are no solutions in that domain for 2≤t≤60. The bound is analytic for t≥19; an explicit finite certificate excludes the small parameters using a weaker preliminary analytic bound. The excluded k=0 is trivial boundary data, and t=1 is a different case with infinitely many known solutions. We do not claim absence of solutions for every t, arbitrary shifts, or finiteness of all repetitions of binomial coefficients.

Hugo Jenkins, *Repeated Binomial Coefficients and High-Degree Curves*, INTEGERS 16 (2016), A69, pp. 9–10, §4, explicitly leaves equal displacements a=b≠1 as an extension of the earlier results. His arXiv preprint §4 identifies why the equality of limiting slopes complicates that case; the special case t=2 is addressed qualitatively in §3. The MathOverflow question 518426 (4 December 2026, esam abd el fatah) reports an exact finite search to n<200t² and mentions an AI-assisted, unasserted, unreviewed bound confined to the canonical region n≥2k+3t. We credit this explicit quadratic-cutoff suggestion and the elementary monotone row search. Our theorem covers the entire stated domain and supplies explicit elementary inequalities without assuming the canonical region or that earlier estimate. Two scoped prior-art checks, including the published Jenkins paper, found no matching published universal effective bound; priority remains provisional.

# Centered products and preliminary bound

Convert by cancelling factorials:

$$
\prod_{i=0}^{t-1}(n-i)\prod_{i=1}^{t}(k+i)=\prod_{i=0}^{2t-1}(n-k-i).
$$

All factors positive in stated domain.
Set X=2n−t+1, Y=2k+t+1, Z=2(n−k)−2t+1; all positive integers, Z≥1, in fact n−k≥2t so Z≥2t+1. They satisfy X−Y=Z−1, X=Y+Z−1>Z. Define P_l(W)=∏_{j=0}^{l−1}(W+l−1−2j). Multiplication by 2 for each factor gives exactly P_t(X)P_t(Y)=P_{2t}(Z). Set D=XY−Z² ∈ Z.

# Step 1: comparability

Suppose Z≥32t. Since all factors positive, the centered product identity gives
 (X+t)(Y+t)≥(Z−2t)²,
 (X−t)(Y−t)≤(Z+2t)².
If Y<Z/2, then X+t<(49/32)Z, Y+t<(17/32)Z, so left product <833 Z²/1024, while (Z−2t)²≥900 Z²/1024, contradiction. Hence Y≥Z/2. Also X−t>Y−t>0 since X>Y, so (Y−t)²≤(Z+2t)² and Y≤Z+3t. In particular n=(X+t−1)/2≤Z+2t−1. The same upper bound Y≤Z+3t holds for all actual solutions because X−t>Y−t>0 throughout domain (Y=2k+t+1≥t+3).

# Step 2: exact controlled centered logarithm

For l≥1, offsets a_j=l−1−2j are symmetric in ± pairs. Their exact power sums are S₂=l(l²−1)/3, S₄=l(l²−1)(3l²−7)/15≤l⁵/5 (expand sums of integer powers, or check by induction step l→l+2 adding ±(l+1)). When W≥2(l−1) and W>0, every |a_j|/W≤1/2. Pairing offsets and expanding log(1−u²) gives
 log P_l(W)=l log W−S₂/(2W²)+R_l(W),
 |R_l(W)|≤ S₄/(3W⁴) ≤ l⁵/(15W⁴).
Indeed for one ± pair, |log(1−u²)+u²|≤u⁴/[2(1−u²)]≤(2/3)u⁴, and S₄ counts both members. Central zero offset contributes nothing. No numerical approximation in inequalities.

For Z≥32t comparability ensures X,Y≥2(t−1), Z≥2(2t−1). Apply expansion to product equality and divide by t. Put
 A=(t²−1)/6, B=(4t²−1)/3, L=log(XY/Z²).
Then
 L=A(1/X²+1/Y²)−B/Z²+E,
 |E|≤(t⁴/15)(1/X⁴+1/Y⁴+32/Z⁴)≤(49/15)t⁴/Z⁴,
using X>Z and Y≥Z/2. Consequently
 |L|≤[(13/6)+(49/15)/1024]t²/Z² <(9/4)t²/Z²≤9/4096<1/4.
Since D=Z²(e^L−1), the exponential inequalities |e^u−1|≤(4/3)|u| and |e^u−1−u|≤u² for |u|≤1/4 yield
 |D|≤3t²,
 |D−Z²L|≤(81/16)t⁴/Z².
Both elementary bounds follow from the absolutely convergent exponential series: for the first use ∑_{j≥1}|u|^j/j!≤|u|/(1−|u|), for second use j!≥2 when j≥2.

# Step 3: the crucial nonzero first-order correction

Put d=D/Z², u=1/Z; |d|≤3/1024. Exact algebra from X−Y=Z−1 gives X²+Y²=3Z²+2D−2Z+1 and hence
 R=Z²(1/X²+1/Y²)=(3+2d−2u+u²)/(1+d)².
Subtract 3−2u:
 R−(3−2u)=[(−4+4u)d−(3−2u)d²+u²]/(1+d)².
Here 0<u≤1, and actually u≤1/64. Thus
 |R−(3−2u)|≤(4|d|+3d²+u²)/(1−3/1024)²≤5|d|+2u²≤16t²/Z²
(the last because t≥2). All constants elementary rational comparisons, e.g. (4+9/1024)/(1−3/1024)²<5. Now multiply L equation by Z² and use D estimate:
 |D−(3A−B)+2A/Z|
 ≤(81/16 +49/15 + 16/6)t⁴/Z²
 = (2639/240)t⁴/Z² <11t⁴/Z².
Equivalently

$$
|D+\frac{5t^2+1}{6}+\frac{t^2-1}{3Z}|\le\frac{11t^4}{Z^2}.
$$

This is valid for every solution Z≥32t.

# Step 4: integer trap and explicit global bound

Assume Z≥48t². Then Z≥32t. Write D0=−(5t²+1)/6, δ=(t²−1)/(3Z)>0. Since t≥2, δ≥t²/(4Z), and 11t⁴/Z² ≤ (11/48)t²/Z < δ. Thus D<D0 strictly. Also
 |D−D0| ≤ δ+11t⁴/Z² ≤1/144+11/2304=27/2304<1/6.
But D integer and D0∈(1/6)Z cannot satisfy 0<D0−D<1/6. Contradiction. Therefore Z<48t². Step 1 upper bound on Y (valid entire domain) yields n≤Z+2t−1<48t²+2t−1≤49t². This establishes the preliminary cutoff.

The only t where δ vanishes is t=1, matching Singmaster's infinite Pell/Fibonacci configurations. This proof does not use Siegel, genus calculations, canonical side position, or ineffective approximation.


# Signed quartic refinement

Hereafter let D0=3A−B=−(5t²+1)/6 and δ=2A/Z=(t²−1)/(3Z). We use the preceding established bounds as a bootstrap for Z≥32t. In particular Z is odd, u≤1/64, t²/Z²≤1/1024, and all denominators remain positive.

# 1. Sharpen and sign L, then D

The preliminary R estimate gives 189/64≤R≤193/64: lower3−2/64−1/64, upper3+1/64. Thus
Z²L=A R−B+Z²E
≥−(323/384)t²−61/384−(49/15360)t²
≥−[323/384+61/1536+49/15360]t² > −(9/10)t²,
where t²≥4 and |Z²E|≤(49/(15*1024))t².
Upper ≤[(193/384)−5/4+49/15360]t²<0, using B=(4t²−1)/3≥(5/4)t² for t≥2 and A≤t²/6. Consequently
−(9/10)t²/Z² < L <0,
−(9/10)t² < D<0,
0≤D−Z²L≤(81/200)t⁴/Z².
Indeed D=Z²(e^L−1) and for L≤0, 1+L≤e^L≤1+L+L²/2 (Taylor with integral remainder bounded by1). This sharper bound also implies |d|≤(9/10)t²/Z²<1/1024.

# 2. One-sided quartic remainder: E always substantially negative

The preliminary centered expansion subtracted quadratic term. For symmetric offsets a_j=l−1−2j, S4=l(l²−1)(3l²−7)/15. If V=max|a_j|/W, then exact logarithmic series per ± pair gives remainder after quadratic term bounded
−S4/[4 W⁴(1−V²)] ≤ R_l(W) ≤ −S4/(4W⁴),
since for x∈[0,1), x²/2 ≤ Σ_{q≥2} x^q/q ≤ x²/[2(1−x)]. Here R_l denotes the remainder in log P_l(W)=l log W−S2/(2W²)+R_l(W), not earlier dimensionless R. For l=t,X or Y, and l=2t,Z, V≤2t/Z≤1/16 using Y≥Z/2. Therefore factor 1/(1−V²)≤256/255.

Set C=S4(t)/(4t)=(t²−1)(3t²−7)/60, J=S4(2t)/(4t)=(4t²−1)(12t²−7)/30. Since
E=R_{2t}(Z)/t−R_t(X)/t−R_t(Y)/t,
we have
E≥−(256/255) J/Z⁴ ≥−(161/100)t⁴/Z⁴
using J≤(8/5)t⁴ and (256/255)(8/5)=2048/1275<161/100.
For its upper bound, let T=Z⁴(1/X⁴+1/Y⁴)=R²−2/(1+d)². Since d<0 and R≤193/64, T≤(193/64)²−2<8. Thus
E≤[−J+(256/255)C T]/Z⁴≤[−J+(81/10)C]/Z⁴
because 8*256/255<81/10. Exactly
J−(81/10)C=(239/200)t⁴+(1/60)t²−427/600 ≥(23/20)t⁴.
Subtract RHS: (9/200)t⁴ + (1/60)t² −427/600 >0 for t≥2 (already true t2, coefficients positive). Therefore
−(161/100)t⁴/Z⁴ ≤ E ≤ −(23/20)t⁴/Z⁴.
This two-sided signed control is key; old unsigned error estimate lost cancellation.

# 3. One-sided R correction and D trap strictly below D0

The preliminary exact formula:
R−(3−2u)=[(−4+4u)d−(3−2u)d²+u²]/(1+d)².
Because d<0, |d|<1/1024, u≤1/64, numerator ≥ |d|(4−4u−3|d|)+u²>0. Upper numerator ≤4|d|+u² and denominator≥(1−1/1024)². Since (1−1/1024)^−2<41/40 and <11/10, upper bound (41/10)|d|+(11/10)u². Using |d|≤(9/10)t²/Z² and u²=1/Z²≤t²/(4Z²), obtain
0 ≤ R−(3−2u) ≤ [(369/100)+(11/40)]t²/Z² = (793/200)t²/Z² <4t²/Z².
Now exact D identity:
D−D0+δ = (D−Z²L) + A [R−(3−2u)] + Z²E.
First two terms nonnegative; upper respectively (81/200)t⁴/Z² and (2/3)t⁴/Z². Last between −(161/100)t⁴/Z² and −(23/20)t⁴/Z². Consequently

$$
-\frac{161t^4}{100Z^2}\le D-D_0+\delta\le-\frac{47t^4}{600Z^2}<0.
$$

In particular D<D0 strictly, and
0 < D0−D ≤ δ+(161/100)t⁴/Z².
This proves sign throughout Z≥32t, not merely beyond huge t² threshold.

# 4. Parity lattice gap and cutoff Z<9t²/4

Z odd. If t even, X,Y odd so D even; if t odd, X,Y even, D≡−1 mod4 in particular odd. For even t not divisible3, t²≡4 mod12, so D0 mod2 equals 1/2 (negative of 21/6 modulo2). Distance to any strictly smaller even integer ≥1/2. For even t divisible3, t²≡0 mod12, D0≡−1/6 mod2, distance to smaller even integer≥11/6. For odd t not divisible3, t²≡1 mod12, D0 odd integer so any strictly smaller odd integer ≥2 below. For odd t divisible3, t²≡9 mod12, D0≡−23/3 mod2=1/3, distance to smaller odd integer≥4/3. Thus universally for actual solution with D<D0, D0−D≥1/2. This improves original denominator-only 1/6 trap. (Stronger odd nondiv3 congruence D≡D0≡−1 mod4 gives gap4, not needed.)
If Z≥(9/4)t² as well as Z≥32t, then
D0−D≤4/27+(161/100)*(16/81)=4/27+2576/8100 <1/2.
Contradiction. Therefore every actual solution with Z≥32t has Z<9t²/4.

# 5. Convert cutoff to n < 15t²/8

Since D<0 in large Z case, Y(Y+Z−1)<Z². Solving quadratic gives
Y<[−Z+1+sqrt(5Z²−2Z+1)]/2<[(sqrt5−1)Z+1]/2<(5/8)Z+1/2,
using Z≥1 and sqrt5<9/4. Hence X=Y+Z−1<13Z/8−1/2 and
n=(X+t−1)/2<13Z/16+t/2−3/4 < (117/64)t²+t/2−3/4.
For t≥19, since (15/8−117/64)=3/64, (3/64)t²≥t/2 for t≥11, this is <15t²/8. If instead Z<32t, prior n≤Z+2t−1 <34t ≤15t²/8 for t≥19 (34/(15/8)=272/15≈18.133). Thus n<15t²/8 for every solution t≥19 by purely analytic proof.
For t2..18, preliminary n<49t² theorem and the exact finite search below exclude all solutions. Thus clean unconditional global theorem n<15t²/8 for all hypothetical t≥2. One may also state standalone purely analytic bound n<max(34t,117t²/64+t/2) for all t≥2 without any small-t computation.


# Exact small-parameter certificate

For each fixed t,n the ratio f(k)=C(n,k)/C(n−t,k+t) is strictly increasing on 1≤k≤n−2t. The quotient f(k+1)/f(k) equals (n−k)(k+t+1)/[(k+1)(n−2t−k)], whose numerator minus denominator is t(n+k+2)>0. Thus a binary search using exact positive integer products either finds equality or excludes the whole row. The elementary monotonicity was noted in [2]. The provided verify-t18.js checks every n from 2t+1 through 49t²−1 inclusive, 2≤t≤18, with no floating-point arithmetic. Exactly 102,935 rows and 1,208,762 integer comparisons, zero equality hits. This finishes the sharper bound for all t≥2.

An independent larger certificate verify-t60.js covers all 3,612,924 rows for t=2,…,60 under the preliminary bound. A floating initial guess only chooses where the monotone search begins; all exclusions and all root decisions use exact BigInt products and binary search when necessary, so rounding cannot skip a possible equality. Actual output has 11,192,055 exact product comparisons and zero equalities. A cold independent monotonic-threshold implementation covered the same 3,612,924 rows with 4,993,041 comparisons, also zero. A positive-control search for t=1 found the expected four examples within its tested interval. No claim is made for t>60 beyond the proved cutoff.

# Verification, limitations and further questions

Four independent reviews checked the two cutoffs, centered logarithm error estimates, exact signed quartic bound, residue classes and finite certificates. In particular the sharper bound follows without any unproved assumption for t≥19 and the small-displacement decision has no circular dependence on the sharper theorem. An attempted prime obstruction would need a prime in the length-t interval near n=O(t²) not shared by the opposite product; no general guarantee of that kind is supplied here. The exact finite proof and analytic theorem do not prove the more ambitious unrestricted nonexistence claim. No Lean proof or outside referee acceptance is claimed.

# References

[1] H. Jenkins, Repeated Binomial Coefficients and High-Degree Curves, INTEGERS 16 (2016), A69, especially §§3–4; preprint https://arxiv.org/abs/1411.4111.

[2] esam abd el fatah, No solution to equal-displacement repeated binomial coefficients with 2≤t≤60 below n=200t²: what is known?, MathOverflow 518426 (4 December 2026). https://mathoverflow.net/questions/518426.

[3] Matomäki, Radziwiłł, Shao, Tao and Teräväinen, 2022 interior binomial-coefficient multiplicity theorem (related but distinct from fixed displacement).

