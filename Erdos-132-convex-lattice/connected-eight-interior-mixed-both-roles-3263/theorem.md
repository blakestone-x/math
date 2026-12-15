# Both interior strict mixed assignments on the bare four-selector eight-path

Let an original planar set have n=25 or 26 distinct sites, greatest and second greatest distinct realized distances D>1 and one. A rare distance occurs on at most n original unordered pairs. Assume its original diameter graph is one bare eight-vertex path P₀,…,P₇ apart from isolates. Exactly four actual internal pivots have original selectors (isolates unit from both true diameter mates), and at least one selecting displacement equals the original minimum m. The two actual unselected full turns are p<θ<q, with θ the common selected turn.

**Theorem.** If the exceptional positions are {2,4} up to path reversal, in either actual assignment of p and q, the set has two rare distances.

The [separate mixed scope join](scope-join.md) identifies the adjacent smaller-terminal remainder. No assertion is made about that remainder, hidden leaves, or unrestricted P8.

## 1. Exact original switch count and angular scale

In a failure [3218][3218] gives exactly twelve original realized lengths, at least one actual pin, and all actual selecting displacements equal m. The scale transfer and [3217][3217] give m>1/10; [3103 §1][3103] gives m<2/13, D<1.143, θp≥ρ² for ρ=√(1−1/D), and 4θ+p+q+2ψ≤π, ψ=2asin(ρ/√2).

The original nonadjacent ledger of [3262 §1][3262] applies. The only marked switches are the two actual θ,p positions, strictly longer than every other candidate switch by [2265 §3][2265]. A true cut would require at least three actual marked switches, so there is no cut. Without it, [2946 §1][2946] gives e+J≥9+i with i≥1 original pins and J≤6 actual doubles. Thus both true same-row wraps A=P₀P₆ and B=P₁P₇ are unit, e=4, i=1 and J=6. Both actual ordinary doubles occur (support pairs {P₀,P₇},{P₆,P₁}), in addition to the four genuine selectors at 1,3,5,6. Their original support geometry is the [3254 §§3–4][3254] rolling description. Neither pin nor any conjectured isolate is measured.

The [3262 §1][3262] bootstrap yields .295<θ<.49 without an additional mark assumption in this roster: q>θ>p implies 4θ+p+q≥4θ+2p≥4θ+2ρ²/θ, with θ>ρ. The near selector supplies D−1≥m√(1−D²sin²(θ/2)), so the same successive .588,.5,.49 angular bounds apply. In particular s=sin(θ/2)∈[.146,.245].

## 2. Both wraps give an implicit monotone scalar

Write z=θ/2, r=a/2 for the original turn a at P₂ and t=b/2 for the original turn b at P₄. The intermediate original wrap identity of [3252 §2][3252] applies with opposite-signed exceptional deviations (not its distinct-smaller theorem). For this position word, equality of the two real unit wrap lengths gives
    sin(r+t)=2 sin z cos(z−r+t)=sin(2z−r+t)+sin(r−t).
Thus 2cos r sin t=sin(2z−r+t), and
    tan t=sin(2z−r)/(2cos r−cos(2z−r)).
The denominator is positive since true r<π/6; tan t>0 then implies r<θ=2z. The actual branch has t≥0 and t<π/6. On the enlarged trial range 0≤r≤θ it has 0≤t<θ, since at r=0 its tangent is sinθ/(2−cosθ)<tanθ and its derivative there and throughout is negative:
    t' = −k/R²,     k=2cosθ−1,
    R² = (2cos r−cos(2z−r))²+sin²(2z−r)
       = 3+2cos 2r−2cos 2z−2cos(2r−2z).
Here the numerator in the derivative of the arctangent is exactly 1−2cos(2z). At r=z the formula gives t=z. Therefore r<z is the original p at P₂ assignment, and r>z is the original p at P₄ assignment.

Write B₀=r−t and λ=θ+r+t. The normalized alternating vector A/D factors as
    (1−exp(iθ))exp(iλ)[2cosλ+exp(iB₀)].
Indeed its original unalternated edge phases 0,θ,θ+a,2θ+a,2θ+a+b,3θ+a+b pair into three differences. Thus the actual normalized square is E=4s²[1+4cos²λ+4cosλ cos B₀]. It must equal the marked θ,p switch normalized square
    F_w=1−8s sin w cos(z+w),
where w=r on the first assignment and w=t on the second. For fixed s,
    E' = 16s²[−sinλ(2cosλ+cos B₀)(1+t')−cosλ sin B₀(1−t')],
    dF_w/dw = −8s cos(z+2w).
On the entire trial s interval, z<.248, θ<.496 and λ≤2.5θ<1.24<π/2, because the smaller of r,t is at most z and the larger at most θ.

- On r≤z, B₀≤0, so the second term of E' is nonnegative. Here R² decreases and is at most R²(0)=5−4cosθ<1.493; k>.753 gives (1+t')₊<.496. Thus E'/(8s)>−.49·3·.496=−.72912. Since cos(z+2r)≥cos(3z)>cos(.744)>.735 by the directed cosine Taylor bound, E−F_r strictly increases in r.
- On r≥z, B₀≥0. If 1+t'≥0 then E'≤0 and d(F_t)/dr>0. Otherwise (−1−t')/|t'|=1−R²/k<.465: R² decreases on r∈[0,π/6] since its derivative is −4sin2r+4sin(2r−2z), and R²(π/6)≥4−2√3>.535; also k≤1. The potentially positive contribution E'/(8s|t'|) is therefore below .49·3·.465=.68355, which is smaller than cos(z+2t)>.735. Thus E−F_t strictly decreases in r.

These strict margins also hold on the dyadic endpoints surrounding the rational outer interval. Parameterize the two true inner branches by ℓ∈[0,1]: w₀=tan r equals ℓ tan z on the first role, and tan z+ℓ(tanθ−tan z) on the second. For fixed s each is increasing in ℓ. Thus the residual E−F_r for the first, or F_t−E for the second, strictly increases with ℓ. With w₀=tan r the formula for tan t is (sinθ−cosθ w₀)/(2−cosθ−sinθ w₀). All true half-angle cosines used to normalize sines and cosines are positive. This is a signed bracket in a single outer scalar, not a two-dimensional search.

## 3. Exact replay with genuine sites only

The verifier [verify.py](verify.py) uses closed outer dyadic boxes in s. Two bounded sign bisections for each role locate possible ℓ roots; they update their retained lower endpoint only on a fully negative interval residual and their retained upper endpoint only on a fully positive interval residual. Auxiliary trial endpoints need no certified signs and are not carried forward as the physical enclosure. A true root is thus preserved; impossibility may also follow from outward signs at the original trivial endpoints. All expressions are algebraic with outward-rounded integer arithmetic and square roots. The normalized F is at least 3/4 at a true point (as D<1.143), so its interval denominator can be safely clipped there. Any unresolved positive denominator instead retains that board.

Recover D=1/√F and m=D cos z−√(1−D²s²), generate the actual alternating turn word θ,a,θ,b,θ,θ starting with P₀=0 and P₁=D, and impose only the necessary actual wrap marks and bounds on m,D. At each genuine selecting pivot with mate midpoint C, the genuine near selector is P+[m/(D cos z)](C−P). Each genuine ordinary double is generated by both unit-circle intersection signs of its original pair; the squared center-distance lower clip 1/100 is safe since its true separation exceeds m>1/10. This produces eight boards: two actual role assignments and four ordinary sign choices per role. They measure the eight original actives and six genuine doubles only. The literal pin location and other original isolates are not used.

The code intersects each squared-distance interval with the original bounds m² to D² and caps nondiameters at one. Thirteen pairwise disjoint intervals for actual squared distances contradict exactly twelve original labels. The code greedily collects intervals in order of earliest upper endpoint, rejecting only on a certified contradiction. Bisection of the outer scalar uses closed halves; an unresolved cap reports OPEN.

The exact native output is
    CLOSED 8 405 11 [216, 113, 260]
giving boards, visited boxes, depth, and parameter/geometry/rank discard counts. See [replay.txt](replay.txt) and [antecedents.tsv](antecedents.tsv). Both actual interior mixed role assignments are therefore excluded in a failure.

[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[3103]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[3217]: https://github.com/blakestone-x/math/blob/26de0e0c99d5efac3f312da0c8b2c735f133b784/Erdos-132-convex-lattice/local-selected-eight-100-108-3217/theorem.md
[3218]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md
[3252]: https://github.com/blakestone-x/math/blob/5b96fa2c96ec215804581f992f302561e0d6a336/Erdos-132-convex-lattice/connected-eight-bare-four-selectors-distinct-smaller-wrap-3252/theorem.md
[3254]: https://github.com/blakestone-x/math/blob/b8dedb801c138266db8ca879c3730b1686696161/Erdos-132-convex-lattice/connected-eight-bare-four-selectors-equal-smaller-three-cases-3254/theorem.md
[3262]: https://github.com/blakestone-x/math/blob/027c7794d5accd3802065e31f1f4c6870a5759d5/Erdos-132-convex-lattice/connected-eight-mixed-larger-terminal-3262/theorem.md
