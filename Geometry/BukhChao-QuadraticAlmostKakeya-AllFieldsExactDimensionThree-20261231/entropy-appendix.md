# Exact mean-slice entropy for two-dimensional quadratic finite-field maps

## Source and statement

The public research repository https://github.com/munimtechnologies/kakeya-small-fields, consulted 31 December 2026, studies fixed-field asymptotic Kakeya sizes. In its actual README §§3–4, the scalar maps g_t(u)=u²+t u, shifted-square block balancing and exact one-coordinate entropy bound are explicit. Its §6 defines, for P:F_q^k→F_q^k and uniform X∈F_q^k,

    h(P)=q^{-1} Σ_{s∈F_q} H_2(P(X)+sX),    h_k=min_P h(P),

where H_2 is Shannon entropy in bits. It identifies the asymptotic growth base with inf_k 2^{h_k/k} and asks whether h_k=k h_1 for every k. Its §4 proves h_1=log₂q−(q−1)/q; §8 Theorem 4 gives the quotient entropy lower bound h(P)≥h_{k−ℓ}+h_ℓ for maps respecting a linear quotient. In particular the triangular case follows from that earlier entropy result. Its §9 reports an exact exhaustive search for general maps when k=2,q=3, not for general fields.

We prove the exact minimum over the full class of bivariate quadratic polynomial maps, including nontriangular maps, over all finite fields. This is a restricted answer to the entropy question, not the full h_2 problem over arbitrary functions. The q=2 value is elementary for all functions, and the q=3 case is already covered by the source's exhaustive all-functions result. No first claim for these two values is made.

**Theorem.** If P:F_q²→F_q² is given by coordinate polynomials of total degree at most two and X is uniform, then

    h(P)≥2log₂q−2+2/q=2h_1.                             (1)

The bound is attained by the pair of coordinatewise squares. For every q≥3, equality within this polynomial class holds precisely for maps that in a common linear basis consist of two separate univariate quadratic polynomials, both with nonzero quadratic coefficient, and arbitrary linear diagonal coefficients and constant vector. In characteristic two no requirement that the two linear coefficients differ is needed for entropy (unlike the exact support-cardinality minimum).

## Proof

We use the exact collision dichotomies in the preceding paper *Exact minimal size of quadratic almost-Kakeya sets in dimension three over every finite field* (31 December 2026), which are purely algebraic.

For each s, let a(s,x) be the size of the output fibre containing x under the map x↦s x+P(x). Because X is uniform on q² inputs,

    H_2(sX+P(X))=2log₂q−E_X log₂ a(s,X).

If N counts the ordered equal-output pairs of inputs to (s,x)↦(s,sx+P(x)), then E_{s,X}a(s,X)=N/q³ for uniform independent s,X. Concavity of the logarithm consequently implies

    h(P)≥2log₂q−log₂(N/q³).                             (2)

For odd q, the preceding paper's §3.2–3.3 says that a nonaffine quadratic map is either simultaneously separable in a common basis (its first and second components depend only on the corresponding input coordinates), or N≤3q³−2q². In the latter case, (2) is strictly greater than the right-hand side of (1). To check this set z=1/q∈(0,1/3]. The function 2−2z−log₂(3−2z) is decreasing there because its derivative is −2+2/((3−2z)ln 2)<0, and its endpoint value is positive since 2^{4/3}>7/3 (cube both sides). Thus log₂(3−2/q)<2−2/q.

For even q≥4, the preceding paper's §4.1–4.2 says that the nonaffine map is either simultaneously separable, or N≤q²(3q−1): the latter bound includes the stronger bound 3q³−2q² for nonzero polar form. The same argument with z∈(0,1/4] shows 2−2z−log₂(3−z)>0: the derivative is −2+1/((3−z)ln 2)<0 and at z=1/4 positivity follows from 2^{3/2}>11/4 (square both sides). Hence again strictness in (1). These comparisons do not use the cardinality-rounding steps in the preceding paper.

For affine P, the s-slice entropy equals rank(sI+A) log₂ q. A 2×2 matrix pencil sI+A has either no singular slopes, one singular slope of rank≥0, or two distinct singular slopes each of rank one. Consequently h(P)≥(2−2/q)log₂q. For q≥3 this is strictly greater than 2log₂q−2+2/q because log₂q<q−1. (For the last inequality, 2^{q−1}>q for integers q≥3 follows from induction.)

For the simultaneously separable case, a common invertible basis change preserves uniformity and entropy. At each s the two output coordinates are independent functions of separate independent inputs. If the corresponding univariate quadratic coefficient is nonzero, in odd characteristic its map at every s has one singleton fibre and (q−1)/2 double fibres, yielding entropy log₂q−(q−1)/q=h_1. In characteristic two the map is bijective at exactly one slope and two-to-one at every other slope, yielding the same mean entropy h_1. A univariate affine map instead has mean entropy (1−1/q)log₂q>h_1 for q≥3, because log₂q<q−1. Thus the pair attains equality exactly when both univariate quadratic coefficients are nonzero.

Finally for q=2, no degree restriction is needed. The random vectors U=P(X) and V=X+P(X) satisfy U+V=X in characteristic two. As X is a function of (U,V), entropy subadditivity gives H_2(U)+H_2(V)≥H_2(X)=2. Averaging over the two slopes gives h(P)≥1=2h_1. The coordinatewise square map attains it (P(X)=X). No extremizer classification for q=2 is claimed.

This proves the theorem with the claimed scope. The original scalar entropy bound, shifted-square balancing, and quotient/triangular entropy mechanism are credited to the recent repository above. The new component is the degree-two nontriangular bivariate restriction, derived from the collision dichotomy. No claim is made that quadratic maps are extremal among all maps or that the general Kakeya asymptotic growth-base problem is solved.