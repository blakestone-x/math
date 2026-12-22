# Exact dyadic height growth in connected rational five-sphere graphs
Yang–Lei–Dai arXiv:2612.34316v1 prove dyadic denominator unbounded on vertices X5, and disconnected components bounded in dyadic denominator. Our audited proof settles connected cases v2(q)≤1 and exact disconnected component test. Here is a distinct metric theorem for all connected five-dimensional cases.

For rational x∈X5 define H(x)=max(0,−min_i v2(x_i)); use v2(0)=∞. This is the exponent of 2 in its primitive denominator. Fix q∈Q∩(0,4) with a=v2(q)≤1, c=1−q/2, D=1−c². Put k=max(0,1−a) and M0=k+1. Then d=v2(D)=−2k: if a≤0, v2(c)=a−1=−k and valuation of 1−c² is −2k; if a=1, c is dyadically even (possibly zero) and D is unit. We prove
          max{H(y):dist_{Γ5,q}(e1,y)≤r} = M0 r
for every integer r≥0. In particular connected Γ5,q has infinite graph diameter and explicitly dist(e1,y)≥ceil(H(y)/M0). No claim that every y attains the bound, only maximum per radius.

## 1 The height of a neighbor of e
If y=(c,u) is a q-neighbor of e, N(u)=D where u is its rational four-coordinate tail. For a nonzero rational four-tuple u let s=min v2(u_i). Scale all coordinates by 2^(−s) to primitive dyadically integral tuple with at least one odd coordinate. Its norm valuation is ≤2: a primitive tuple with one/three odds has odd norm; two odds gives valuation1 by mod4; four odds gives norm4 mod8 hence valuation2. Consequently −2k=v2(D)≤2s+2, so s≥−k−1 and H(y)≤M0.

This bound is attained by a q-neighbor y* for which 2^M0 y* has first coordinate even and all four other coordinates odd. Indeed D'=2^(2k)D is a positive rational dyadic unit. Write D'=A/B with positive odd integers A,B. Lagrange gives four integer squares summing to AB, hence a rational four-vector z with odd denominator B and norm D' after division by B. This vector has an odd number of odd dyadic coordinates. Regarded as Hamilton quaternion, multiply z on the left by (1+i+j+k)/2 (norm one). Each new coordinate is a signed sum of all four old coordinates divided by two, hence all are half-integral of valuation−1. The quaternion u=2^(−k)(1+i+j+k)z/2 has norm D and each coordinate valuation−k−1. Thus y*=(c,u) is rational and has the required mod2 scaled profile.

## 2 Height growth at any vertex: upper bound
For any x∈X5, set M=H(x), and find a rational orthogonal matrix g taking e1 to x and whose entries have dyadic valuations≥−M.

If M=0, the integral unit-norm vector x has exactly one odd coordinate x_j. Mod4 says odd count is 1 or5; 5 odd gives norm5 mod8, impossible. Choose σ∈{±1} such that v2(1−σ x_j)=1 (one of 1±x_j has valuation1). Let R be the reflection
       R=I−(σe_j−x)(σe_j−x)^T/(1−σ x_j),
which sends σe_j to x since squared length of its normal vector is 2(1−σ x_j). The numerator entries are divisible by4 dyadically, as σe_j−x all even, so R is integral. Compose with signed permutation P sending e1 to σe_j; g=RP integral.

If M≥1, choose pivot j with v2(x_j)=−M, and choose ordinary permutation P sending e1 to e_j. The same reflection with σ=1 has denominator valuation−M and numerator entries valuation≥−2M. Thus every entry of R, and of g=RP, has valuation≥−M.

Every q-neighbor y of x is g y' for a q-neighbor y' of e, by orthogonality. Section1 gives entries y' with valuation≥−M0, so H(y)≤M+M0. Inducting from H(e)=0 gives upper bound for every radius-r ball.

## 3 Exact increase and sharpness at every radius
Take M≥1 and X=2^M x primitive integral. Its integer-coordinate residues mod2 have exactly four odd entries: sum squares has valuation 2M≥2 and primitive excludes zero odd entries; mod4 forces four. The pivot j is an odd coordinate of X. For the reflection from §2, with σ=1,
    2^M R=2^M I−[(2^M e_j−X)(2^M e_j−X)^T]/(2^M−X_j) ≡ X X^T (mod2),
since denominator is odd. Hence 2^M g ≡ X X^T P modulo2.

For the fixed neighbor y* from §1, set Y*=2^M0 y*. Its mod2 coordinate profile is (0,1,1,1,1). Therefore P Y* has zero at pivot j and ones in all other positions. The dot product X^T P Y* is odd because X has four odd coordinates with the pivot one of them, leaving exactly three overlaps. It follows
      2^(M+M0) g y* ≡ X ≠0 mod2.
Thus y=g y* is a q-neighbor of x of exact height M+M0. Starting at e, y* already has height M0; inductively take these neighbors to obtain a length-r walk to exact height r M0 for every r. The upper bound proves these walks are geodesics from e and completes the radius-height formula.

## 4 Metric contrast
For d5 connected graphs all q v2(q)≤1, infinite diameter follows, even though every finite-radius ball has bounded primitive dyadic denominator. In disconnected d5 v2(q)≥2, the audited exact component equivalence proof 2009 gives uniform finite diameter for each component (by simultaneous real/dyadic approximation and four-edge local links); explicitly one may take 4 times a fixed integer exceeding 2π/√D, plus at most two edges between sign balls. Do not claim sharp finite diameter. For n≥6, Yang–Lei–Dai's real path discretization also immediately gives finite uniform diameter for each fixed q. D4 graph diameter is not settled by this argument.
Prior source did not state the exact radius-height theorem; targeted novelty search still needed. No external publication claimed.
The reflection upper-bound construction from §2 is independent of q. For the disconnected q with a=v2(q)≥2, v2(D)≥3; primitive four-square valuation argument shows tail of any e-neighbor is integral (indeed even in dyadic coordinates if v2(D)≥3), and c integral. Thus H(y)≤H(x) on every edge, and by symmetry equality. So primitive dyadic denominator exponent is exactly constant on every component, strengthening Yang–Lei–Dai's bound. The radius height formula about e1 extends to all q by slope zero in this disconnected regime. This does not say that equal dyadic heights alone imply component membership; the finer inner-product test is in 2009.
