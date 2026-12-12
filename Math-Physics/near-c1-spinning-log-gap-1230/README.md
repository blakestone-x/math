# A smaller forced scalar dimension for the same spinning cluster

Addendum to [the spinning-cluster criterion (1229)](../near-c1-spinning-clusters-1229/README.md).
This is a conditional genus-one bound, not a way to force the cluster.

Use the same modular spectrum: S and T, absolute thermal convergence,
a unique ordinary vacuum with the four signed terms, and only long
nonvacuum weights h,h̄>0 of integral spin with coefficient at least 1/4
per occupied pair. No parity or fixed lower gap is required. Write

    0 < a = (c−1)/24 ≤ 10⁻¹⁰⁰,   N = log₁₀(1/a),
    |p| < q ≤ 10^(N/100)   (p,q integers),   b = gcd(|p|,q),
    L = (q²−p²)/b,   E = L²N²,   η = b(q−|p|)/(1000 q E N).

**Claim.** If the total nonvacuum coefficient of spin pq within
|Δ−(p²+q²)/2|≤η, increased by one only for (p,q)=(0,2), is at least
four, some nonvacuum scalar satisfies

    Δ < g′ = log₁₀(E)/(4E).

For fixed p,q this is O(log N/N²) instead of O(1/N). At a=10⁻¹⁰⁰,
three scalar copies within 5·10⁻¹⁰ of Δ=2 force a scalar below
2.88·10⁻⁵, since E=40000 and 4¹²⁵<10⁷⁶.

## Proof

Keep the notation and proof of 1229, replacing g by g′. Here are all
changes. Write ℓ=log₁₀(E). Since q≤L≤q² and N≥100,

    10⁴ ≤ N² ≤ E ≤ N²·10^(.04N),   4 ≤ ℓ ≤ .08N,

using that log₁₀(N)/N decreases. Thus g′≤g/10<1/5, where g=N/(5E)
is the former threshold. In the absence of a scalar below g′ all
nonvacuum Δ≥g′ by integral spin. Also

    2aE ≤ 2N²·10^(−.96N) ≤ 2·100²·10⁻⁹⁶ < .1 ≤ .1g′E,

by logarithmic differentiation. In particular g′−2a≥.9g′.

For t=1/(10E), s=t/4 one has 1/s−s≥39E. The thermal denominator
correction in §1 is therefore at most

    40E exp(−52.65ℓ) < 40E⁻²⁰ < 1/2,

since 2π·.9·39/4>52.65 and 21 ln(10)<21·2.4<52.65.
This preserves P(s)≤M=240E. The positive peak and shift estimates
through (2) apply unchanged with g′ in the last exponential.

Only the third grid-error bound in §4 needs replacing. Since 1/t−s≥9E
and 2π·9/4>13.5>(11/2) ln(10),

    exp(−2πg′(1/t−s)) < E^(−11/2).

In 192(q/b)²N² B the third term is therefore at most

    192·2410 E³ E^(−11/2) ≤ 192·2410·10⁻¹⁰,

by (q/b)²N²≤E and M+3≤241E. Together with the first two bounds of
1229 this is still below .28, proving (3). A nonzero scalar projection
has L|u⁰|≥L√(2g′)=√(ℓ/2)/N>1/(2N); the nonscalar and vacuum checks
are unchanged. The sinc contradiction (4) now follows verbatim:
its tail exponent involves E and s, not g′. In particular the right
side is less than 10⁻¹⁹ times the left. This proves the claim.

Run `python3 verify.py` for exact checks of the changes only; the
modular test identities and unchanged estimates are those of 1229.
