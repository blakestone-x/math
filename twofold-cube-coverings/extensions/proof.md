# Antipodal polynomial bounds for twofold coverings

AI-generated proof proposal for review, December 2026. The comparisons below concern the formula in [Yang's draft](https://github.com/SeverinVisionary/oeis-a004045/blob/main/PAPER.md) and the six rows in the [first draft](../Coverings.pdf). No priority claim is made.

For even n ≥ 8 put N = 2ⁿ. Let B = I + A₁ be the closed radius-one ball matrix of the binary cube, Aᵢ the distance-i matrix and P the antipodal permutation. Suppose the indicator f of m words satisfies Bf ≥ 2 everywhere. Put g = Bf − 2, E = (n+1)m − 2N, S = ‖g‖² and O = #{x with g(x) odd}. The file bounds.txt gives lower bounds on m in the 'proved' column. Its final column is the positive integer DN(L−U) at one less than the claimed size. Smaller coverings could be enlarged. Run python3 bounds.py with assertions enabled to reproduce the table using only integer arithmetic.

## Parity and the upper bound

As B² = (n+1)I + 2(A₁ + A₂), Bg ≡ f mod 2. Hence h = Bg − f is nonnegative. Each codeword sees at least one odd g, giving m ≤ 2O + E. In particular T = (3E−m)/2 is a nonnegative integer. A site with excess k uses cost k−1 when k is odd and 3k/2 when k is even. Total cost is at most T by counting the incidences more precisely as m ≤ Σ_{k odd}(2+k), summing over sites. A positive even k can be replaced by k+1 at no greater cost, increasing the bonus k(k−1). This replacement concerns an upper relaxation with the cost constraint alone. For odd k the cost t = k−1 ranges over even numbers from 0 to n−2 and the bonus is t(t+1). Moving two units from a smaller positive cost to a larger unsaturated cost increases total bonus. Therefore for T = q(n−2)+r with 0 ≤ r < n−2, and s the largest even integer ≤ r,

    S ≤ U = E + q(n−2)(n−1) + s(s+1).

## Spectral lower bounds

The commuting symmetric matrices P and B have Walsh eigenvalues (−1)^j and ℓ = n+1−2j at weight j, directly by flipping coordinates. Set t = (−1)^j ℓ. Then t ≡ n+1 mod 4. Restrict first to j ≥ 1. On this subspace g and h have coefficients ℓ and ℓ²−1 times those of f. The squared norm of centered f is m(1−m/N). The sums of g and h are E and (n+1)E−m respectively. Put R = fᵀPg, so 0 ≤ R ≤ E.

For 4 dividing n take D=n−5, c=2(n−2), a=D+c. We have

    Dt² − a − (t³−t) + ct = (t−1)(t+3)(n−3−t) ≥ 0.

Indeed t ≤ n−3 and t ≡ 1 mod 4. Weight the inequality by squared Fourier coefficients of f, using orthonormal characters. The cubic term gives the centered hᵀPg. Since hᵀPg ≥ 0 and R ≤ E, this yields

    DS ≥ DL = a m(1−m/N) + D E²/N − ((n+1)E−m)E/N − c E(1−m/N).

For n ≡ 2 mod 4 take D=n²−5n+9, c=2(D+n−9), a=D+n+c. We have

    Dt² − a − t²(t²−n−1) − ct = (t+1)(t−3)(n−3−t)(n−1+t) ≥ 0.

Here 1−n ≤ t ≤ n−3 and t ≡ 3 mod 4. The quartic term gives the centered 2gᵀ(A₁+A₂)g. To bound this form, the function F(k)=k²−2k+(k mod 2) is superadditive on nonnegative integers because F(p+q)−F(p)−F(q) = 2pq−2 if both are odd and 2pq otherwise. Thus ΣF(Bg) ≥ (n+1)ΣF(g), giving

    2gᵀ(A₁+A₂)g ≥ (n+1)O−m ≥ (n+1)(m−E)/2−m.

Using also R ≥ 0 gives

    DS ≥ DL = a m(1−m/N) + D E²/N − n(n+1)E²/N − c Em/N + (n+1)(m−E)/2−m.

The cubic and quartic factorizations combine the antipodal quadratic estimate with a parity constraint on neighboring excesses.

## Asymptotic consequence

Put x=m/N, e=E/N. A shorter proof uses only t² ≥ 3−2t for 4 dividing n and t² ≥ 3+2t otherwise. Thus S/N ≥ 3x(1−x)+e²−2e(1−x) in the first case and S/N ≥ 3x(1−x)+e²−2ex in the second. With m the floor of N[6/(3n+2)+d/n³], subtract the upper bound e+(n−1)(3e−x)/2 and multiply by n. The limits are respectively 4−3d/2 and 16/3−3d/2. Indeed nx tends to 2, ne tends to 2/3 and n²(3e−x) tends to 3d. Choosing any fixed positive d below 8/3 or 32/9 respectively excludes this size for all sufficiently large lengths in the corresponding progression. Consequently the liminf of n³ times the density improvement over 6/(3n+2) is at least 8/3 and 32/9 respectively.

## A uniform consequence

For all even \(n\ge8\) one has
\[
 \frac{K(n,1,2)}{2^n}>\frac6{3n+2}+\frac1{n^3}.
\]
In particular the rounded lower bound in Yang's general formula is strictly improved for every even \(n\ge10\), since \(2^n>n^3\) from 10 onward. At 8 the stronger finite certificate in the computational note recovers Yang's separate 61.

To prove this, write \(x=m/2^n\), \(e=(n+1)x-2\) and \(x_0=6/(3n+2)\). The odd-site incidence count gives \(x\ge x_0\). The elementary quadratic bound and the linear upper estimate in the asymptotic section force \(G(x)\le0\), where
\[
 G=3x(1-x)+e^2-2ey-e-(n-1)(3e-x)/2,
 \qquad y=\begin{cases}1-x&4\mid n,\\x&n\equiv2\pmod4.\end{cases}
\]
The quadratic coefficients are respectively \(n(n+4)\) and \(n^2-4\), both positive. In the same order,
\[
 G(x_0)=\frac{4(9n-14)}{(3n+2)^2},\quad\frac{48(n-2)}{(3n+2)^2},
\]
\[
 G'(x_0)=-\frac{9n^3+21n^2-28n+28}{2(3n+2)},\quad
 -\frac{3(3n^3+3n^2+28)}{2(3n+2)}.
\]
Both values exceed \(2/n\) and both slopes exceed \(-2n^2\) for \(n\ge8\), by clearing denominators. The tangent is therefore positive throughout \([x_0,x_0+n^{-3}]\). Convexity proves the claim. This also independently recovers the liminf constants by taking \(n^3G(x_0)/[-G'(x_0)]\), whose limits are \(8/3\) and \(32/9\). No floor approximation is needed.

## Further directions

The two signs exploit different inequalities on R. Near saturation in the first requires positive excess to occur almost entirely opposite codewords, with little h at the opposite points. Near saturation in the second requires the opposite behavior and very few violations of equality in the superadditivity inequality. One possible next step is to count overlaps between these restrictions and nearly full excess stars. 

## Independent arithmetic check

Run python3 direct.py alongside bounds.txt. This verifies all 17 gaps from full-space powers vᵢ=fᵀ(PB)ⁱf, recovering the eigenvalue t from coefficients of the sphere generating polynomial. The constant-mode slack is retained explicitly. It computes the original doubled-cost integer knapsack by recurrence until the increment on translation by the final item's cost equals that item's bonus for a window as long as the largest cost. The recurrence depends only on that window, so translation with the same increment persists by induction. These are two implementations of the same argument. A separate internal review reproduced the factorization and the parity bound. Independent expert review is pending.
