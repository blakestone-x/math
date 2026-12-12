# Interlacing the starts: a power-law count of disjoint successful targets

This corollary uses the [finite cascade](README.md) and its notation.
It assumes the same exact genus-one equations. We first state the
population alternative for finite parameters; a fixed population
bound then yields a stronger count by taking much larger K.

## 1. Finite alternative

Use the common, all-residue constants D=32Q³KN, R=1+1/(5QC),
κ=3/(2000C), W=1/(2000Q²KNa), b=4√(N/K) and assume the stronger
feasibility inequality

    2 D^(J−1) ≤ W.

Define

    q=1+4b,     P=1+floor(log 2/log q),    t_i=q^i   (0≤i<P),
    s_{i,j}=100 K a t_i D^j,    X_{i,j}=1/(200πa t_i D^j)   (0≤j<J).

Then at least one of the following holds:

* The scalar mass on the **open** interval (0,G) is at least
  κ R^(J−1)/2, where G=2Q²N · 200 K a D^(J−1)≤1/10.
* For **every** i there is a j such that X_{i,j} succeeds in
  the sense of (1) of the finite cascade, using s_{i,j}. Thus
  at least P targets succeed simultaneously for all spin residues
  and all allowed references. Their containing bands are disjoint.
  In particular some one rung j holds at least ceil(P/J) such
  targets, all in the same factor-two range
  [1/(400πa D^j), 1/(200πa D^j)].

Here the targets are chosen from a predetermined array; the
successful rung can depend on i. The witnessing intervals can still
depend on the residue and reference. Each successful comparison
has additive excess strictly greater than

    E = 3/(320000 Q √K a D^(2(J−1))).                           (1)

**Proof.** Each t_i is in [1,2], so every s_{i,j} is in the
permitted range. Fix a start i. The common lower scalar cutoff
at rung j+1 is still 2a plus the upper cutoff at rung j. In the
proof of the finite cascade the failure source now equals
κ D^(−j)/t_i; the multiplier R is unchanged. If all J tests
for this start fail, the first source and subsequent multipliers
alone force scalar mass at least κ R^(J−1)/t_i on the open
interval up to 2Q²N s_{i,J−1}≤G. Otherwise this start has
a successful rung. This argument is applied separately at each
start: there is **no** summation of masses in overlapping scalar
bands from different starts.

Within a rung the ratio of larger to smaller distinct targets
is at least q, and between rungs it is at least D/2. Both exceed
(1+b)/(1−b): indeed (1+4b)(1−b)−(1+b)=2b(1−2b)>0 for
0<b≤.4, and D/2>3. Hence the target bands are disjoint.
The rung count follows by pigeonhole. Finally the additive
term in the comparison is B_r K^(3/2) a/(2Q s_{i,j}²);
use B_r≥3/4 and s_{i,j}≤200 K a D^(J−1) to obtain (1),
with strictness from the original comparison.

## 2. Fixed population bound

Fix Q and a finite positive M₀, and consider any family with
F(0,1)≤M₀ as a→0. Choose once and for all an integer J≥1 with

    κ R^(J−1)/2 > exp(π/5) M₀,

and set K=ceil(a^(−1/(3J))). For all sufficiently small a
these are feasible: K≥100N and

    4000 Q² K N a D^(J−1) = O_{Q,J}(a^(2/3) N^J) → 0,

which implies 2D^(J−1)≤W. In particular the largest s_{i,j} is
O_{Q,J}(a^(2/3) N^(J−1)) and G→0. The scalar mass below G is
at most exp(π/5) F(0,1), so the success alternative is forced.

Since log(1+4b)≤4b,

    P ≥ (log 2)/(4b) ≥ (log 2) a^(−1/(6J))/(16√N).

Thus there are at least this many disjoint successful target bands,
of relative half-width b→0, with every target tending to infinity
(the smallest is at least 1/(400πa D^(J−1))). Even on a single
rung one loses at most the fixed factor J in the count. Also

    E ≍_{Q,J} a^(−1/3−1/(2J)) / N^(2J−2) → ∞,

by substituting K into (1). This concerns excess over the padded
reference on a witnessing interval, not a bound at a single
dimension. The power in the target count depends on Q and M₀
through J. Neither a uniform power over all populations nor
existence of such a family is asserted.

Run `python3 interlace-check.py` for finite rational checks of the
parameters, source, separation and exponents.
