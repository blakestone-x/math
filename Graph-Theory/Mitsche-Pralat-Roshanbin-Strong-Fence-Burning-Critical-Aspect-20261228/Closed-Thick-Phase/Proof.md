# Exact thick critical phase of ordinary strong-fence graph burning by complete mixability

Independently internally audited companion, 28 Dec 2026. Dependency: exact 14584-byte parent Mitsche-Pralat-Roshanbin-StrongFence-GraphBurning-AllCriticalAspects-Exact-ConfigurationLP-ContinuumLimit-ClosedThinPhase-Review-20261228.md. The parent proves b(P_m⊠P_n)/√n→B(c) for m/√n→c>0, with B(c)=inf{τ:K(c,τ)≥1}; K is the continuous fractional configuration optimum with item-intensity dominating resource μ_τ(ds)=s ds/2 on (0,2τ), configurations finite multisets of positive sizes with sum≥c. It gives B(c)=sqrt(1+c²/8) for 0<c≤√8. The present exact additional phase is

**B(c)=(3c/4)^(1/3) for every c≥4√3.**

This is a fixed finite aspect result all the way to c=4√3, not the old m/√n→∞ regime. The intermediate interval √8<c<4√3 still has the parent's effective exact LP characterization; no elementary formula for all of it is asserted.

## 1. Complete-mixability prior

B. Wang and R. Wang, The complete mixability and convex minimization problems with monotone marginal densities, J. Multivariate Analysis 102 (2011), 1344–1360, DOI https://doi.org/10.1016/j.jmva.2011.05.002; primary author PDF https://sas.uwaterloo.ca/~wang/papers/2011Wang-Wang-JMVA.pdf, Theorem 2.4 and Corollary 2.9 (physical page 13, lines 445–466 in web text). Precisely, if a probability density is nondecreasing on [a,b], zero outside, and its mean u satisfies u≤b−(b−a)/k, then it is k-completely mixable: there exist k identically distributed random variables with that density whose sum is exactly ku almost surely. The reflected version is for nonincreasing densities. This is the prior theorem; the present application is a variable-cardinality splitting of the triangular resource law. The graph source and 2018 thick-grid / 2021 strong-fence gap are credited in the parent, and targeted direct searches did not locate the present mixing-based fixed critical phase. Priority provisional.

**Earlier packing prior:** Krause–Larmore–Volper (1987), DOI10.1016/0020-0190(87)90212-2, triangular distributions with reciprocal integer means, and Rhee–Talagrand (1988), DOI10.1145/44483.44487, monotone-density perfect packing at fixed cardinality, are also credited as underlying prior. The present variable-cardinality resource decomposition and strong-fence transfer are distinct.

## 2. Zero-waste partition of a triangular resource

For x≥2, consider the probability resource density f(u)=2u on [0,1]. We construct a positive measure on finite configurations with every sum exactly x and aggregate item intensity exactly f(u)du. The configuration mass must then be (2/3)/x by integration of sums against the measure. This is the maximum possible mass for configurations with sum≥x because aggregate total size is 2/3.

Let k=floor(3x/2)≥3 and a=3x/k−2, so 0≤a<2/k≤2/3. Set

β=(2−ka)/[(a+2)(1−a)²].

The denominator is positive, numerator positive (except an unused limiting endpoint), and β≤1 because

(a+2)(1−a)²−(2−ka)=(k−3)a+a³≥0.

Split f as the sum of two nonnegative increasing component densities

f_H(u)=2β(u−a)_+,
f_L(u)=2u−2β(u−a)_+, 0≤u≤1.

The first is increasing on [a,1] and zero below a, the second is continuous increasing on [0,1] with slopes 2 and 2(1−β) (nonnegative), zero outside. Both are ordinary absolutely continuous finite measures. Their respective masses are

q=∫f_H=β(1−a)²=(2−ka)/(a+2),
p=1−q=(k+1)a/(a+2).

At a=0 one has q=1, β=1 and f_L≡0; simply omit that component. For a>0 both masses are positive because a<2/k. Every x giving an integer 3x/2 is covered by a=0, including x=2. No division by a vanishing component is needed.

The normalized high law is triangular on [a,1], with mean u_H=a+2(1−a)/3=(a+2)/3=x/k. By the Wang–Wang increasing-density condition, it is k-completely mixable because

1−u_H=(1−a)/3≥(1−a)/k.

The total first moment of f is 2/3, and q u_H=(2−ka)/3. Therefore for p>0 the normalized low law has mean

u_L=(2/3−q u_H)/p=ka/(3p)=k(a+2)/(3(k+1))=x/(k+1).

This is ≤2/3 because x<2(k+1)/3. Hence u_L≤1−1/(k+1), since k+1≥4, and the normalized low law is (k+1)-completely mixable by the same theorem. This includes β=1 endpoints (the low component is then absent, or its nonnegative flat segment would still be allowed).

Take the k-variate complete-mix distribution of the high law, regard it as a sorted multiset, and give it total measure q/k. Its configuration sum is x, and its aggregate item intensity equals f_H(u)du. Take analogously the (k+1)-variate low mix with total measure p/(k+1), if p>0. Its sum is also x and intensity equals f_L(u)du. Adding the two gives every configuration exactly sum x and total resource equality. The mass is

q/k+p/(k+1)=(2−ka)/(k(a+2))+a/(a+2)=2/[k(a+2)]=2/(3x).

Thus the upper bound by total size is exactly attained by this variable-cardinality coupling for every real x≥2, not merely discrete integer means. No independent items are assumed; the complete-mixability couplings are deliberately dependent.

## 3. Transfer to strong-fence phase

In the parent's configuration LP put u=s/(2τ), x=c/(2τ). The resource s ds/2 becomes 2τ² u du, i.e. τ² times f(u)du. Transform the zero-waste configuration construction of Section 2 by s=2τu and multiply its total measure by τ². It is feasible for the original LP whenever x≥2, using the full item resource, with mass

K(c,τ)=τ²·2/(3x)=4τ³/(3c) if c/(2τ)≥2.

For every c,τ the right side is an upper bound on K simply because each configuration must cover c and ∫_0^(2τ) s² ds/2=4τ³/3. At τ_*=(3c/4)^(1/3), x=c/(2τ_*) satisfies x³=c²/6. Thus x≥2 iff c²≥48 iff c≥4√3. In that range K(c,τ_*)=1 by the exact construction, while K(c,τ)<1 for every τ<τ_* by the area bound alone. By the already established parent asymptotic threshold equivalence,

b(P_m⊠P_n)=(1+o(1))(3c/4)^(1/3)√n    when m/√n→c≥4√3.

As in the parent, the continuum configurations become legal finite square covers using slack and binning, not an assumed exact tiling by unequal discrete squares. This companion requires that parent proof; it adds only the exact new closed phase through a prior-aware coupling theorem.

## 4. Limitations

No assertion of a closed intermediate phase formula or first thick m≫√n asymptotic. The construction is for ordinary burning of strong grids, not liminal burning or Cartesian L1 fences. No claim that the Wang–Wang theorem is new. The recognized source gap and exact all-aspect LP are in the parent; this is a stronger explicit phase within the same program. Pending independent cold review.
