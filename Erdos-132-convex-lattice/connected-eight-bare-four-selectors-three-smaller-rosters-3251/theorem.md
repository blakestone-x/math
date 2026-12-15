# Three smaller-turn rosters on a bare four-selector eight-path

Let an original planar set have n=25 or 26 distinct sites with greatest and second-greatest distinct distances D>1 and one. A distance is rare if it occurs on at most n original unordered pairs. Suppose the diameter graph consists of a single bare eight-vertex path P₀,…,P₇ apart from isolates. Exactly four internal pivots have actual selectors, meaning original diameter-isolates unit from both diameter mates. Suppose one selecting displacement equals the original minimum m. In any proposed failure, the four selected full turns agree by the original transfer in [3218][3218]; denote their common value by θ.

**Theorem.** No such failure can have any of the following comparisons of its unselected full turns with θ:
1. One unselected turn is strictly smaller than θ and the other equals θ.
2. Both unselected turns are strictly smaller than θ and are at adjacent pivots.
3. Both unselected turns are strictly smaller than θ and occur at the two terminal internal pivots P₁ and P₆.

Original cuts (unit pairs of diameter-isolates) are allowed in the statement. Other nonadjacent smaller pairs, mixed smaller/larger comparisons, and original omitted leaves are not covered.

## 1. Original marks, the greatest switch, and scale

Suppose a failure. By [3218][3218], every actual selected displacement equals m and the actual palette has twelve realized distances. There is at least one original pin (diameter-isolate with no unit partner). The original scale transfer and [3217][3217] give m>1/10; the geometric estimates of [3103, §1][3103] give m<2/13 and D<1.143. Use ρ=√(1−1/D) and ψ=acos(1/D). The actual selector relation m<2(D−1)/√3 gives ρ>.28, so 2ψ≥2√2ρ>2.828·.28. The six real full turns plus their original wrap allowance 2ψ are at most π.

Let i be the original pin count, e the active unit count, and J the double-supported isolate count in the absence of a cut. The original [2946, §1][2946] unit ledger without cuts gives e+J≥9+i with i≥1 and J≤4+2=6, hence e≥4. The only candidate marks are the five literal three-step switches and the two same-row wraps [2265, §§1–2][2265]. With cuts, the sole ordinary gap is occupied and [1960, §2][1960] gives e=5−k_A, where k_A counts unused active marks. The original [2946, §1][2946] cut ledger gives g+i+k≤j_E≤4, with g≥1 and k≥k_A. Thus e≥1+g+i≥3, and all these active marks are switches.

For consecutive true turns a,b write F(a,b) for their actual three-step chord. Its square is

    D²[1−8 sin(a/2) sin(b/2) cos((a+b)/2)].

It is strictly decreasing in either turn in the true range (0,π/3), by [2265, §3][2265]. Every literal switch chord is a true nondiameter and at most one. Consequently only the greatest switch class can be marked, and a failure with the above unit lower bounds has at least one marked switch.

## 2. The first two cases are analytical

In case 1 let p<θ be the smaller turn. Only switches touching p can be marked, since those chords are strictly longer than F(θ,θ). There are at most two such switches, ruling out a cut. Without cuts e≥4 forces p to be interior, both switches touching p to be marked, and both wraps unit.

To compare these wraps, fix D and θ and use the ideal equal-turn coordinates Q_k=(−1)^k R exp(ikθ), R=D/[2cos(θ/2)]. Align their prefix to the original path through the exception j. The actual tail after j rotates about Q_j by δ=p−θ<0, since precisely one advance of the original alternating diameter directions differs. By reversal the interior exception is at j=2 or j=3. The ideal angle between a pre-tail wrap ray and the corresponding later wrap ray, viewed from Q_j, is π+3θ for endpoint parity agreeing with j and 3θ for opposite parity. This follows by factoring the differences of the complex coordinates: the same-row difference has the sine half-difference with ray factors −i and +i, and the opposite-row differences have positive cosine half-differences. Those factors are positive because their largest index gap is five and θ<.471, by 5θ+p+2ψ≤π. Adding δ gives angles π+2θ+p and 2θ+p. Both stay on their original cosine monotonicity branches, since 0<2θ+p<3θ<π. The same-parity wrap therefore grows while the opposite-parity wrap shrinks, relative to their common ideal length. They cannot both be unit. Thus case 1 is excluded.

In case 2, let p and q be the two adjacent strictly smaller turns. The original switch joining them has F(p,q), strictly greater than every other possible F(p,θ), F(q,θ) or F(θ,θ). At most one actual switch can mark, so e≤1 with a cut and e≤3 without. Both contradict the original lower bounds.

## 3. Both terminal smaller turns: saturated original marks

In case 3 only the two terminal smaller-turn switches can mark; the other three are strictly shorter. Cuts are therefore impossible. Without cuts e≥4 forces both terminal switches and both original wraps unit, i=1, e=4 and J=6. The two terminal turns are equal to a value p<θ by strict monotonicity of their unit equations F(p,θ). Both actual ordinary double-support junctions are present. As in [2265, §§1–2][2265] and [3222, §1][3222], their support pairs are {P₀,P₇} and {P₁,P₆}, not the two original active unit wraps P₀P₆ and P₁P₇.

The original core P₁,…,P₆ has four equal turns θ. Their alternating directions give the equal-radius rotation from [3222, §2][3222]. Choose its phase so that

    P_k=(−1)^k R exp(i(k−7/2)θ) for 1≤k≤6,     D=2R cos(θ/2).

The positive relative row phase is excluded by the disjoint-sector crossing argument in 3222. The four true selected sites have the same ray phases as their core pivots P₂,…,P₅ and scalar radius X=R−m, with m=D cos(θ/2)−√(1−D²sin²(θ/2)). These are the actual near intersections; no unselected selector is measured.

The true shape has reflection P_(7−j)=−conj(P_j), including the two original terminal sites. To see the latter directly, orient the actual alternating diameter vectors so that E₁=P₁−P₂=−D exp(−2iθ) and E₅=P₅−P₆=−D exp(2iθ). The two terminal advances are p, so

    P₀−P₁=D exp(−i(2θ+p)),     P₇−P₆=−D exp(i(2θ+p)).

They establish the asserted reflection. The ordinary center pairs ({P₀,P₇}, {P₁,P₆}) therefore have the form z,−conj(z). Their two unit circle intersections lie on the imaginary axis at imaginary coordinates Im(z)±√(1−Re(z)²). Both signs at each actual ordinary site are tested.

## 4. A scalar equation and exact replay

The angle budget 4θ+2p+2ψ≤π gives θ<.588 because 2ψ>2.828·.28. In particular θ<π/5 and s=sin(θ/2) lies in (0,.3). Put x=cos(θ/2), U=sin θ, W=cos θ, V=sin2θ and W₂=cos2θ. The core chord from P₁ to P₆ points along the positive real axis with length D a, where

    a=cos(5θ/2)/x=4W²−2W−1>0.

The actual unit wrap P₀P₆ thus has square divided by D² equal to 1+a²−2a cos(2θ+p). The marked terminal switch square divided by D² is 1+4s²−4sx sin p−4s² cos p. Equating them gives

    A cos p+B sin p=C,
    A=4s²−2aW₂,    B=4sx+2aV,    C=4s²−a².

At the actual θ we have B>0. Both signs of the true circle-line solutions are enclosed:

    (cos p,sin p) = ((AC±BL)/H, (BC∓AL)/H),
    H=A²+B²,       L=√(H−C²).

The original D² is the reciprocal of the common normalized unit square. The interval checker intersects the two enclosures of that square before taking the reciprocal. Both strict smaller-turn and physical scale predicates are imposed only as necessary conditions. The true angle sum is checked by lower bounds on 8asin(s)+2asin(sin p)+4asin(ρ/√2); for 0≤z<1 we use z(1+z²/6+3z⁴/40+5z⁶/112)≤asin z.

The exact [checker](verify.py) tests the two line-circle signs and four ordinary-axis signs over the closed scalar domain [0,.3]. At a true assignment the measured list consists of eight original actives, four true selectors and both original ordinary double contacts. Interval arithmetic rounds outward on grid 2^−44, both children contain the split point, and a nonpositive enclosing denominator defers the branch rather than certifying rejection. Measured distances obey the actual minimum and diameter bounds and the unit ceiling for nondiameters. Thirteen strictly disjoint interval squares would give thirteen actual ranks, contradicting the original twelve. All signs need only enclose a true assignment, not ensure feasibility.

The eight boards close in 313 interval visits through maximum depth 9. The diagnostic counts for scale/angle, geometry and ranks are [61,38,117]. Run `python3 -IB verify.py | cmp - replay.txt`. Exact public references are locked in [antecedents.tsv](antecedents.tsv). The earlier local scale charts are not rerun here.

[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[3103]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[3217]: https://github.com/blakestone-x/math/blob/26de0e0c99d5efac3f312da0c8b2c735f133b784/Erdos-132-convex-lattice/local-selected-eight-100-108-3217/theorem.md
[3218]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md
[3222]: https://github.com/blakestone-x/math/blob/3dbdbbaa704314958735c8ad4082d48f8119034d/Erdos-132-convex-lattice/connected-eight-two-bare-rosters-3222/theorem.md
