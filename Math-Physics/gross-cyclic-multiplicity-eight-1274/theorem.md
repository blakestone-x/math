# Literal cyclic short chords: multiplicity eight suffices

Use the [finite-jet theorem](../gross-cyclic-finite-jet-1272/theorem.md),
its literal cyclic sum (including repeated diagonals at four points),
zero-transfer coefficient prescription and real mixed weights
ρ=vvᵀ, σ symmetric, not necessarily positive. No claim is made here
about other conventions or physical realizations.

**Result.** In that theorem replace the level-{0,1} Hankel test by its
leading 3×3 block, using multiplicities 4 through 8. In fact only
the pure level-one 3×3 test and selected mixed M₆ inequalities are
needed at the first step. The unchanged steps at levels {1,n}, n≥2,
still require only 4 through 6. Thus the same finite-jet and analytic
conclusions follow with multiplicities at most eight.

## Squarefree calculation

Set a=g′(0), b=−g′(1), c=1+a+b. Write rₘ=R_{1,…,1} with m=N−3
indices. Modulo the individual variable squares the expression
whose coefficients give the residues is

    (1+a x₁)(1+a xₘ)(1+b x₁⋯xₘ)
      · ∏ᵢ (1+xᵢ)(1+b xᵢ(1−xᵢ₋₁)(1−xᵢ₊₁)),

where x₀=xₘ₊₁=0. Indeed the denominators in each short-chord
correction affect only powers divisible by xᵢ², and each term in
the exponent separately squares to zero. The ends coincide for m=1.

To compute rₘ, the global product term contributes b. In addition,
sum over subsets S of sites selected from the local b terms. Each
subset contributes b^|S| times the product over unselected i of

    1 − #{neighbors of i in S} + a (1_{i=1}+1_{i=m}).

This extracts the required first power at every unselected site;
selected sites already supply their variable. It gives

    r₁ = 2c−1,
    r₂ = c²−b,
    r₃ = (1+b)c²−4bc+2b,
    r₄ = c²+b(1−2c)+b²(c−2)²,
    r₅ = c²+b(1−2c)+b²(2c−c²)+b³(c−2)².

At m=3, separating by the middle level and indexing the endpoints
in the order 0,1 gives

    (R_{i,0,j}) = ((1,c),(c,c²)),
    (R_{i,1,j}) = ((1+b,(1+b)c−2b),((1+b)c−2b,r₃)).

## Forcing the first jets

First choose v=(1,1)ᵀ and σ=((−cx,x),(x,y)), x,y arbitrary real.
In M₆ the middle-zero contribution is (−cx+cx)²=0. The other
contribution is the quadratic form of the middle-one matrix on
(x,y). Positivity for every x,y forces its determinant

    (1+b)r₃−((1+b)c−2b)² = 2b(1−b)

to be nonnegative. Hence 0≤b≤1.

Now use only level one with unit weights. Compress the positive
semidefinite Hankel matrix (r_{1+i+j}) for 0≤i,j≤2 to the vectors
(1,−1,0), (0,1,−1). Put p=c−1, q=c−2. Substitution gives the entries

    A=r₁−2r₂+r₃ = bq²−p²,
    B=r₂−2r₃+r₄ = bq(bq−2p),
    E=r₃−2r₄+r₅ = b(B−A).

Thus, using p−q=1,

    AE−B² = −b(p²−bpq+bq²)² = −b((c−1)²−b(c−2))².

For 0<b≤1 the squared expression cannot vanish: if c≤2 its
inner difference is positive, and for c>2 it is bounded below
by c²−3c+3>0. This contradicts positivity unless b=0.
Then r₁r₃−r₂²=−c²(c−1)² and r₁=2c−1≥0 force c=1, hence a=0.
This supplies the base of the cited induction.

## What the smaller leading block misses

For the first level alone, the leading 2×2 tests using 4,5,6 do
not suffice, even with every allowed weight. For 0<b<1 take

    g(x)=b x(1−x)(2x−1),

so a=−b and c=1. Set v=(u,w)ᵀ and σ=((x,y),(y,z)).
Writing U=xu+yw and W=yu+(1−b)zw, the same coefficients yield

    M₄=u²+w²,     M₅=uU+wW,
    M₆=U²+W²+b(yu)²+b(1−b)(zw)².

Cauchy–Schwarz gives the required positive semidefinite 2×2
matrix. The same holds for general real positive semidefinite ρ
by summing rank-one contributions at fixed σ. This example does
not assert positive extendability to any larger block, satisfaction
of higher-level constraints or a physical spectrum.

Run `python3 verify.py` to check the polynomial identities. Each
entry rₘ has degree at most m in a,b. Even the full 3×3 determinant
has degree at most nine: each permutation product has total index
sum nine. All other checked identities have degree at most nine as
well. Thus a 10×10 integer grid proves the bivariate identities by
successive polynomial interpolation, not numerical sampling.
