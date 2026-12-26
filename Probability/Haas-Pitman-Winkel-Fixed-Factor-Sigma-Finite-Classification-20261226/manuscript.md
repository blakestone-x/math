# Fixed-factor classification for sigma-finite dislocation measures

## Abstract

We characterize the nonzero dislocation measures on ranked mass sequences that have a fixed probability factor under size-biased deletion, in the sense of the exchangeable partition rate factorization of Haas, Pitman and Winkel. For conservative dislocations, the only infinite nonbinary possibilities are positive multiples of the extended Poisson–Dirichlet measures PD*(α,θ), 0<α<1 and −2α<θ≤−α. The binary measures are unrestricted subject to the dislocation integrability condition, while the finite cases recover the known probability classification. Our proof extends the homogeneous recurrence of Gnedin, Haulk and Pitman to finite multiblock rates of a potentially infinite measure: a finite weighted first-pick marginal determines a beta measure without assuming finite total mass, and a second finite tilt proves uniqueness from the multiblock rates. We also classify the possible dissipative extensions of the same algebraic factorization: the sole additional case is the pure-dust atom. In the conservative setting, the result supplies the corresponding classification of dislocations whose fine spinal mass partition is an iid fragmentation of the coarse one.

## Introduction and relation to previous work

Primary question: Haas–Pitman–Winkel, *Spinal partitions and invariance under re-rooting of continuum random trees*, Ann. Probab. 37 (2009), 1381–1411, arXiv:0705.3602, Definition 2 and immediately following discussion (printed p.15 in arXiv reprint, journal p.1394), ask to classify measures admitting a fixed factor. The probability version (Pitman's Problem 3.7) was subsequently resolved by Gnedin–Haulk–Pitman, *Characterizations of exchangeable partitions and random discrete distributions by deletion properties*, arXiv:0909.3642, Theorem 3, Theorem 9, Lemma 10 and Corollary 5. Their theorem assumes a probability partition structure. We explicitly credit and extend their homogeneous algebraic recurrence to sigma-finite dislocation measures, including the infinite conservative case left outside that hypothesis. The probability classification and its homogeneous recurrence are thus prior results. The original HPW Lemma 7 gives existence of the extended PD* family; the contribution here is an explicit proof of exhaustiveness for possibly infinite dislocation measures.

## 1. Statement and notation

Let S↓ be the nonincreasing sequences s=(s_i) of nonnegative numbers with sum≤1. A nontrivial dislocation measure ν is sigma-finite, has no mass at e=(1,0,...), is nonzero, and satisfies ∫(1−s_1)ν(ds)<∞. The source principally assumes conservative dislocation, i.e., sum s_i=1 ν-a.e. For any s let p_s be the exchangeable partition probability function obtained by iid paintbox sampling, with unmatched mass d(s)=1−sum s_i appearing as singleton dust. Define the exchangeable partition rate
  p(n_1,...,n_k)=∫p_s(n_1,...,n_k)ν(ds)
for compositions of n. For k≥2 these rates are finite (proof below). The source fixed-factor condition (11) is existence of a probability measure hatν on S↓ with paintbox EPPF hat p such that
  p(n_1,...,n_k)=q(n:n_1) hat p(n_2,...,n_k)                   (1)
for every k≥2, where q(n:m) is the total rate of a designated first block with m out of n elements (hence determined by summing over all partitions of the remaining n−m elements).

**Classification theorem.** In the conservative setting, ν admits a factor if and only if it belongs to exactly one of the following classes, up to overall positive scale:
1. Any conservative binary dislocation measure, supported on (s,1−s,0,...) with 1/2≤s<1, satisfying the dislocation integrability condition. Its factor is δ_e.
2. The HPW extended Poisson–Dirichlet measure PD*(α,θ), with 0<α<1 and θ>−2α. Its factor is PD(α,θ+α). The measure is infinite precisely for −2α<θ≤−α, by HPW Lemma 7.
3. Ordinary PD(0,θ), θ>0 (Ewens family), factor PD(0,θ).
4. Ranked symmetric Dirichlet distribution on M≥3 parts, parameter a_0>0 in each coordinate. Its factor is ranked symmetric Dirichlet on M−1 parts with the same a_0.
5. Dirac measure at the M≥3 equal-part mass vector; factor Dirac at M−1 equal parts.

The distinct cases do not overlap except optional inclusion of M=2 in the already unrestricted binary case. In particular the only infinite nonbinary conservative dislocation measures giving iid fine-spinal fragmentation of the coarse partition are positive multiples of the existing PD*(α,θ) family with 0<α<1, −2α<θ≤−α. The spinal conclusion uses the equivalence in HPW Theorem 6 for any admissible self-similar fragmentation CRT; it is not a new tree construction.

Moreover, should (1) be used on the whole possibly dissipative S↓ without the source's conservative restriction, the only additional dislocation measures are positive multiples of the atom at the zero mass sequence (pure dust), with the same pure-dust factor. No mixture of pure dust and binary measures qualifies. This extended algebraic statement makes no claim about erosion or tree behavior outside the source hypotheses.

## 2. Finite rates, size-biased marginal and its residual

For each s put w(s)=1−∑s_i². Paintbox first two samples fall in distinct blocks with probability w(s), including dust. Since ∑s_i²≤s_1∑s_i≤s_1 and ∑s_i²≥s_1²,
  1−s_1≤w(s)≤2(1−s_1).
Thus p(1,1)=∫wν∈(0,∞), since ν nonzero and e excluded. Every specified partition with k≥2 has some designated pair of elements in distinct blocks, so its rate≤p(1,1). Symmetry and the addition rule
  p(n_1,...,n_k)=∑_{i=1}^k p(n_1,...,n_i+1,...,n_k)+p(n_1,...,n_k,1) (2)
hold by paintbox consistency and integration, with every term finite for k≥2. Never use p(n) if k=1; it may be infinite.

Define the size-biased marginal Borel measure μ on [0,1) by
  μ(dx)=∫[∑_{i:s_i>0}s_i δ_{s_i}(dx)+d(s)δ_0(dx)]ν(ds).        (3)
There is no mass at 1 because e excluded. It is sigma-finite because
  ∫(1−x)μ(dx)=∫[∑s_i(1−s_i)+d(s)]ν(ds)=p(1,1)<∞.
For 1≤m<n,
  q(n:m)=∫ x^(m−1)(1−x)^(n−m) μ(dx),                           (4)
with 0^0=1. This is the probability rate of a designated block of size m containing the first element: condition on its sampled color of positive mass x; if the first element is dust it is necessarily a singleton, and all remaining elements avoid it automatically. Summing all partitions of the remaining indices in (1) confirms exactly these q, since hat p is normalized.

For the dissipative degeneracies later, also define a joint measure M(dx,dR) by taking the chosen mass x in (3) and R the residual sequence: for a positive x=s_i, delete that coordinate and divide all others by 1−x (dust renormalized implicitly); for a dust choice x=0 use R=s. Then
  p(m,n_2,...,n_k)=∫ x^(m−1)(1−x)^L p_R(n_2,...,n_k) M(dx,dR), (5)
where L=∑_{i≥2}n_i, k≥2. Exactly as in HPW's conditional formula, extended to a dust first singleton.

We record an equivalent finite-measure form of factorization: define P(dx,dR)=(1−x)M(dx,dR)/p(1,1). This is a probability with x marginal (1−x)μ/p(1,1). Then (1) holds if and only if under P, x and R are independent and R∼hatν. Indeed substituting the independence immediately gives all (5). Conversely fix a composition λ of L≥1 and write f(R)=p_R(λ). Equations (1),(4),(5), for all m≥1, give
  ∫ x^(m−1)(1−x)^(L−1) f(R) P(dx,dR)
   = hat p(λ)∫ x^(m−1)(1−x)^(L−1)P(dx,dR).
These are all moments on [0,1] of two finite measures in x. Hausdorff moment uniqueness (polynomials dense in continuous functions) gives equality of measures, and since x<1, division by the positive weight (1−x)^(L−1) yields
  ∫_{x∈A} f(R)P(dx,dR)=P(x∈A)hat p(λ)
for all measurable A. For P(x∈A)>0 the conditional distribution of R given this event has all the EPPFs of hatν, therefore equals hatν by Kingman's paintbox uniqueness for probability measures. This proves independence without requiring regularity of conditional densities. It also gives uniqueness of the factor whenever ν nonzero. This extension is only necessary for the dissipative edge cases; the algebraic regular case below uses no such product conditioning.

## 3. Degenerate case p(2,2,1)=0

A paintbox can realize a composition (2,2,1) with positive probability exactly when there are two distinct positive mass components and positive mass outside their two colors (which may be dust). This follows from the nonnegative sum over products s_i²s_j²(1−s_i−s_j), i≠j. Thus p(2,2,1)=0 forces ν-a.e. s to be either exactly two positive components summing to 1, or at most one positive component. In the conservative setting only the first is possible because e excluded, and every such binary measure has fixed residual e, proving class 1.

For the extended dissipative setting, divide into conservative binary shapes, one proper positive component plus dust (0<s_1<1), and pure dust. If one-component proper dust shapes had positive ν mass, they contribute positive finite P mass to x=0 and R equal to such a proper shape: d(s)>0 and the weight 1−x equals 1. They also contribute positive P mass to x>0, since s_1(1−s_1)>0. On *all* events x>0 in these degenerate support types, R is either e (binary) or the zero mass sequence (positive component of a proper dust shape). Thus independence of x and R would force P(R proper dust)=0 since P(x>0)>0, contradicting the x=0 contribution. No such shapes are allowed. On remaining mixture of binary and pure dust, if both have positive ν mass then x>0 and x=0 both have positive P probability, with residual identically e in the former and identically zero in latter, again incompatible with independence. Pure dust alone is finite by dislocation condition and has pure-dust factor. This exhausts degeneracies including mixtures.

## 4. Regular case: a homogeneous recurrence on only finite rates

Assume p(2,2,1)>0 and factorization (1). The regularity implies μ((0,1))>0, so every q(n:m)>0 for 1≤m<n. It also implies, for every integer r≥1, there is a composition λ of r with p(3,2,λ)>0. To verify this, by the paintbox criterion there is positive ν measure of shapes with two positive components and positive leftover mass outside them. If there is positive measure of shapes with at least three positive colors, take λ=(r) and use three colors. Otherwise take λ=(1,...,1), r singleton parts from the dust outside two positive colors. In either case nonnegative product integrals strictly positive for that specified partition.

From (1), for any nonempty λ with total size L,
  p(m,λ)=q(m+L:m)/q(1+L:1) · p(1,λ).                         (6)
By exchangeability symmetry apply (6) twice to p(3,2,λ)=p(2,3,λ), reducing the first two entries independently to 1. The common factor p(1,1,λ)>0 can be cancelled by (6). The remaining identity is
  q(r+5:3)q(r+3:2)/q(r+3:1)=q(r+5:2)q(r+4:3)/q(r+4:1),        (7)
for every r≥1. This is the exact homogeneous recurrence used by Gnedin–Haulk–Pitman (proof of Lemma 10, their equation (33)), derived here entirely for finite multiblock rates. No normalization p(1)=1 or finite one-block rates enters. With x_n=q(n:1)>0 for n≥2, (4) implies
  q(m+1:2)=x_m−x_(m+1),
  q(m+2:3)=x_m−2x_(m+1)+x_(m+2) for m≥2.
Substituting into (7) and taking n=r+2≥3 gives
  (x_(n+1)−2x_(n+2)+x_(n+3))(x_n−x_(n+1))/x_(n+1)
  =(x_(n+2)−x_(n+3))(x_n−2x_(n+1)+x_(n+2))/x_(n+2).
Let y_n=x_(n+1)/x_n. Since μ has some mass in (0,1), and no mass at 1, 0<y_n<1. After division by x_n and cancellation this becomes
  (1−2y_(n+1)+y_(n+1)y_(n+2))(1−y_n)
   =(1−y_(n+2))(1−2y_n+y_n y_(n+1)).
For z_n=1/(1−y_n)>1, direct expansion reduces the equation to
  z_n−2z_(n+1)+z_(n+2)=0, n≥3.                               (8)
Thus z_n is affine in n≥3, and its slope is nonnegative because z_n>1 arbitrarily far along the sequence. Crucially sigma-finiteness changes the moment recovery and permissible intercept, which must be treated differently from probability EPPFs.

## 5. Weighted moment recovery, including infinite beta measure

First suppose z_n constant (slope zero). Then all y_n=y∈(0,1), and moments of the finite measure μ_2(dx)=(1−x)^2 μ(dx), with total x_3, satisfy
  ∫(1−x)^j μ_2(dx)=x_(3+j)=x_3 y^j, j≥0.
By uniqueness of moments on [0,1], μ_2 and hence μ are concentrated at x=1−y∈(0,1). From (3), dust mass must be zero ν-a.e. and every positive component equals 1−y ν-a.e.; all terms are nonnegative, so any violation would give μ mass elsewhere. Conservation implies (1−y)^−1=M integer, M≥3 by regularity. This is class 5, finite total mass since s_1 fixed below 1. Converse obvious by deleting an equal component.

Next suppose positive affine slope. Let a>0 be reciprocal slope and define θ so z_n=(n+θ)/a. Set b=θ+1−a, so
  y_n=(n+b−1)/(n+a+b−1), n≥3.
At n=3 positivity implies b+2>0. Hence the moments of μ_2 are
  ∫ (1−x)^j μ_2(dx)=x_3 (b+2)_j/(a+b+2)_j, j≥0,
where rising factorial (u)_j=u(u+1)...(u+j−1). These are the moments of (1−X) for X∼Beta(a,b+2), multiplied by x_3. Hausdorff uniqueness on [0,1] gives
  μ_2(dx)=[x_3/B(a,b+2)] x^(a−1)(1−x)^(b+1)dx.
Since μ has no mass at 1, de-weighting determines its entire measure:
  μ(dx)=C x^(a−1)(1−x)^(b−1)dx, 0<x<1,                       (9)
C=x_3/B(a,b+2)>0. In particular no atom at 0, so dust is absent by (3). Finiteness of ∫(1−x)μ forces b>−1 (integral near x=1 behaves as (1−x)^b); a>0 already. Total μ mass is finite exactly when b>0; by conservation total μ=total ν. The new infinite regimes are −1<b≤0, which must not be excluded as in the probability version.

For all 1≤m<n, (4) and (9) now give
  q(n:m)=C B(a+m−1,b+n−m).
These beta integrals are finite since a>0 and b+1>0. No division by a potentially infinite q(n:n) has occurred.

## 6. All multiblock rates and allowable parameters

For a composition λ of length k≥2 and total n, reduce each part in turn to 1 via (6). With the above beta integrals, replacing m by 1 in a composition with other parts summing to L multiplies the rate by the positive ratio
  q(m+L:m)/q(1+L:1)
    =(a)_(m−1) Γ(θ+L+1)/Γ(θ+L+m),  θ=a+b−1.
The Γ factors telescope as the total decreases from n to k, giving for every such composition
  p(n_1,...,n_k)= C_k/Γ(θ+n) ∏_{i=1}^k (a)_(n_i−1),
  C_k=Γ(θ+k)p(1^k).                                          (10)
This derivation is valid even if p(1^k)=0, because one multiplies successive identities without dividing by p(1^k). All Γ denominators are finite positive since θ=a+b−1>−2 and n≥2. Define α=1−a<1, so b=θ+α. Substitution of (10) in addition (2) at composition 1^k gives
  C_(k+1)=(θ+kα) C_k, k≥2.                                   (11)
Here C_2>0 and C_3>0 since p(2,2,1)>0 implies p(1,1,1)>0 by paintbox criterion. Hence θ+2α>0. All C_k are nonnegative.

If α>0, this condition is θ>−2α, and recurrence uniquely determines all C_k from C_2. The rates in HPW Lemma 7, equation (19), of PD*(α,θ) are
  p_*(n_1,...,n_k)= α^(k−1)Γ(k+θ/α)/Γ(n+θ)
                         ∏_{i}(1−α)_(n_i−1), k≥2.
Its coefficients C_k*=α^(k−1)Γ(k+θ/α)>0 obey (11). Thus our rates for all k≥2 are a single positive constant multiple of the HPW rate family. Their Lemma 7 explicitly proves this family exists as a conservative dislocation measure, integrates 1−s_1 iff θ>−2α, and has fixed probability factor PD(α,θ+α). The total mass is infinite iff θ≤−α, agreeing with b≤0. Class 2 follows once uniqueness of finite multiblock rates is checked in §7.

If α=0, recurrence and C_3>0 give θ>0. All C_k determined by C_2 with ratio θ. Ordinary Ewens PD(0,θ) EPPF is
  θ^k Γ(θ)/Γ(n+θ) ∏_{i}(n_i−1)!,
so this matches our rates up to scale, class 3. The known probability factor is again PD(0,θ) (also immediate from product EPPF by separating first factor).

If α<0, θ+2α>0 implies θ>0 and R=−θ/α>2. Unless R is an integer, positive C_k for all 2≤k≤ceil R and (11) force a strictly negative next C, impossible. Thus R=M integer≥3, and C_k positive up to k=M, zero thereafter. Write a_0=−α>0, θ=M a_0, and a=1+a_0. Finite symmetric Dirichlet on M parts with parameter a_0 has rates per prescribed partition
  (M)_k^fall Γ(Ma_0)/Γ(Ma_0+n) ∏_{i}(a_0)_(n_i)
 = (M)_k^fall Γ(Ma_0) a_0^k/Γ(Ma_0+n) ∏_{i}(1+a_0)_(n_i−1).
The coefficient recurrence ratio a_0(M−k)=θ+kα equals (11). Hence all multiblock rates match this law up to positive scale. Its known factor follows directly from the usual Dirichlet marginal-residual independence and symmetry of size-biased pick, or by separating EPPF factors; this is class 4. All such measures finite, consistent with b=(M−1)a_0>0.

This exhausts the positive-slope cases and the allowable infinite regime. No limiting α=1 is admitted because a>0; pure dust handled separately. Boundary θ=−2α would imply C_3=0 and hence binary or pure dust, already classified, not extra nonbinary limits. θ=−α is included and infinite by (9).

## 7. Uniqueness using only the finite multiblock rates

We supply a direct measure uniqueness argument, avoiding any invocation of probability EPPF uniqueness on an infinite measure itself. Suppose two dislocation measures ν,ν' have equal p(n_1,...,n_k) for all k≥2. Let the finite tilted measures be w(s)ν(ds) and w(s)ν'(ds), with w(s)=1−∑s_i² as in §2. For any specified partition π of [n], including one-block π, the integrated paintbox probability under the first tilt is
  ∫P_s(Π|_[n]=π) w(s)ν(ds)
  =∫P_s(Π|_[n]=π, n+1 and n+2 in distinct blocks)ν(ds).
The equality holds because conditional on s the paintbox samples on the first n and last two indices are independent and the last two are distinct with probability w(s). The right side is a finite sum of rates of partitions on [n+2] whose restriction is π and whose last two indices are in distinct blocks. Every term has at least two blocks, hence is finite and equals the corresponding ν' rate. Thus all finite-measure EPPFs of the two tilted measures agree, and their total masses p(1,1) agree and are nonzero. Normalize to probabilities and invoke Kingman's uniqueness to conclude wν=wν'. Since w>0 everywhere except e, which both dislocation measures exclude, division by w proves ν=ν'. If rates were proportional, apply the same to the scaled measure. This completes all classifications, including comparing the infinite-rate candidate with PD* without assigning any value to p(1) or p(n).

Converse for the HPW and probability families has already been identified in each case and credited to known formulas; binary and equal-part and pure-dust converses follow directly from residual shapes. The exact fixed-factor issue and all admissible parameters are therefore settled under the stated source scope.

## 8. Primary and prior sources, scope

- Haas, B.; Pitman, J.; Winkel, M. (2009), *Spinal partitions and invariance under re-rooting of continuum random trees*, Ann. Probab. 37, 1381–1411. arXiv:0705.3602 https://arxiv.org/pdf/0705.3602. Section 1.2 specifies nontrivial conservative no-erosion model, §2.3 EPRF Definition 1, Lemma 5, Definition 2 equation (11) and open question on printed p.15; Theorem 6 equivalence of fixed factor with iid shattering of spinal masses; §3.1 Lemma 7 equations (19)–(21) gives extended PD* family and existence/integrability/factor. The main new candidate is exhaustion in its genuinely infinite nonbinary category, with the whole classification presented for completeness.
- Gnedin, A.; Haulk, C.; Pitman, J. (2010), *Characterizations of exchangeable partitions and random discrete distributions by deletion properties*, in *Probability and Mathematical Genetics*, pp.264–298, arXiv:0909.3642 https://arxiv.org/pdf/0909.3642. Their Theorem 3/9 and Corollary 5 settle the probability version; Section 4 Lemma 10 and equations (32)–(33) supply the homogeneous algebraic reduction used here. The extension differs precisely by using only finite multiblock rates, recovering a beta *measure* through finite weighted moments permitting b≤0, and proving uniqueness under finite tilt. Their p(1)=1, p(n)→0 and normalization of first-stick distribution cannot be imposed for infinite ν. We do not claim their recurrence itself is new.
- Pitman, J. (2006), *Combinatorial Stochastic Processes*, Springer LNM 1875, Problem 3.7 (probability antecedent, solved by GHP).

Literature searches conducted on 26 December 2026, using exact source identifiers and titles and combinations of “sigma-finite dislocation measures”, “independent deletion”, “fixed factor”, and “Poisson–Dirichlet characterization”, located the original HPW paper, the later GHP probability characterization, and related work on regenerative fragmentations. No explicit matching classification of infinite dislocation measures was located in those indexed sources. Non-indexed manuscript archives were not comprehensively checked. It remains possible that this extension has been recorded elsewhere or regarded as implicit in GHP's recurrence; consequently no definitive priority claim is made. The probability conjecture was already solved by GHP and is not claimed as new.

**Verification status.** The mathematical argument has passed two independent internal AI-assisted audits. This is not external peer review or formal proof certification. The manuscript is presented for mathematical scrutiny.