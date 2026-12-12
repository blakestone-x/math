# Exponential rate of the ordered-fan circle means

In the [theorem's notation](theorem.md) let g be nonzero and flat,
at any fixed spectator triple in (2). Then J is not identically
zero by §4. Define

    S=sup{u>0 : J(exp(−u))≠0} ∈ (0,∞].

With the **mean of the modulus** on r_n=n+1/2,

    limsup_{n→∞} log M_n(F_g) / r_n = S.                        (6)

No definiteness of the complex density is needed. This is a
limsup, not a claim of fixed-rate growth along every ray.

For finite S the Laplace representation in §2 bounds |H(w)|
by exp(S|w|) times the L¹ norm of L(u)=J(exp(−u)), extended
by zero for u<0. Together with the circle bound on F₀ this
gives the upper bound.

If the limsup were less than S, choose a positive τ strictly
between them. By the bound on F₀, M_n(H)≤C exp(τ r_n) for
all large n. Taking a circle with 1≤r_n−|w|<2 in Cauchy's formula
gives |H(w)|≤C'(1+|w|)exp(τ|w|). Choose τ<σ<S. We claim

    |H(−X+it)| ≤ C'' exp(σX)    for X≥0, t real.                (7)

Indeed H(w) exp(σw) is bounded on the imaginary axis by the
Laplace integral, and on the negative real axis by the previous
growth estimate. Apply the maximum principle in each left
quadrant: if θ₀ is its central angle, multiply by
exp(−ε (exp(−iθ₀)w)^(3/2)), using the principal power after
rotation. Its modulus is ≤ exp(−ε cos(3π/8)|w|^(3/2)), so the
outer arc tends uniformly to zero and the boundary rays retain
their bounds. The factor is continuous at the vertex. Let the
radius grow and then ε↓0. This proves (7).

Choose α with σ<α<S. On some compact interval inside (α,∞)
the real part of L after a fixed phase rotation is bounded below
by a positive constant, by continuity. Choose a nonnegative
nonzero smooth test ψ supported there. For X≥0 the Fourier
transform of exp(Xu)L(u) is H(−X+it), with phase exp(−itu).
Fourier inversion on ψ, followed by (7), gives

    c exp(αX) ≤ |∫ exp(Xu)L(u)ψ(u) du|
                 ≤ C'' exp(σX) ∫ |ψ̂(−t)| dt/(2π).

The integral on the right is finite by integration by parts;
all transforms are absolutely justified since L decays faster
than every fixed exponential. This contradiction proves (6)
even when S=∞. In particular the antisymmetric example in 1277
has E=1 and g' nonzero arbitrarily near 1, hence S=∞ at every
triple (2).
