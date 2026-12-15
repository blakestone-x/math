# A larger exceptional turn on a bare five-selector eight-path

Normalize the greatest and second-greatest original distinct distances to D>1 and one. A distance is **rare** if at most n original unordered pairs realize it. Suppose that n=25 or 26, the original diameter graph is one bare path P₀,…,P₇ apart from isolates, and no pair of original diameter-isolates has distance one (there is no cut). An actual selector is an original isolate unit from both actual diameter mates of its internal pivot. There are exactly five distinct actual selected pivots. Write m for the original minimum.

**Theorem.** If all five actual selecting displacements equal m≥1/9 and the remaining actual turn is strictly larger than the five selected turns, then the original set has two distinct rare distances.

**Corollary.** In the above original bare no-cut scope with exactly five actual selected pivots, the original set has two distinct rare distances if at least one actual selecting displacement q satisfies M=1/q≤9. The corollary includes all positions and comparisons of the unselected turn. It does not cover hidden original leaves, a cut, any other selector count, or larger M in the larger-turn comparison.

## 1. True switches and scale

Suppose a failure. By [3218][3218] there are exactly twelve original ranks and at least one original pin, an isolate having no original unit partner. Its common-minimum transfer and the strictly monotone near-intersection formula give a common full selected turn θ at all five selected pivots. Write p>θ for the unselected turn, with its pivot index k∈{1,2,3} after possible reversal. All turns are actual, positive and below π/3 by [3103 §1][3103]. Write e for the number of original active unit pairs, J for the number of original isolates with two actual unit supports, and i for the pin count. The original uncut ledger of [2946 §1][2946] gives e+J≥9+i with J≤7 and i≥1. Thus e≥3. There are at most two ordinary active wrap marks. The other possible active unit slots of [2265 §§1–3][2265] are the five literal three-step switches. Hence some switch is unit. Its length is

    F(a,b)² = D²[1−8 sin(a/2) sin(b/2) cos((a+b)/2)]

for the two real turns, and decreases strictly in either turn. Some switches have two θ turns; the others have turns θ,p and are shorter. All are original nondiameters of length at most one. Therefore F(θ,θ)=1 and each θ,θ switch is actually marked. The alternating three-edge sum gives D=(2 cosθ−1)⁻¹, so for z=θ/2, x=cos z, σ=D−1, and ρ²=1−1/D, we have 4sin²z=ρ² and 4D sin²z=σ.

The genuine [3103 §1][3103] scale bounds give D<1.143 and m<2/13<.154, hence θ<.356, x>.984 and sin z<.178. In the actual near-selector identity, D²+m²−1=2Dm cos z. This follows from the two true mates and the common radial bisector, or the formula in [3218][3218]. Its other quadratic branch in D is negative, as m<1. Thus D=m cos z+√(1−m²sin²z), and

    D−1 ≥ m cos z−m²sin² z > .984/9−(.154·.178)² > .10858.

Since (2cos(.314)−1)⁻¹<1.10858, θ>.314. The common true selector span is Dρ, so c₀=√(1−D²ρ²/4)=√(1−Dσ/4)>.979. The near identity in the span coordinates is D²=1+m²+2mc₀, giving σ≥mc₀. These elementary numerical comparisons and the ensuing strict constants are checked by [verify.js](verify.js).

## 2. Shared real distances in an equal-turn block

An unchanged equal-θ block is a portion of the alternating circular configuration Q_j=(−1)^j R exp(ijθ), where R=D/(2x); this follows by summing the rotated alternating diameter steps as in [3265 §2][3265]. Its internal true selectors are at radius r=R−m on the same radial rays. Here .554<R<.581, .394<r<.481, r/R>.718, θ is in (.314,.356), and D=(2cosθ−1)⁻¹. In particular all local bounds of [3265 §2][3265] apply. Its proof of the core ranks uses only that local circular block, the true near relation and a unit θ,θ switch; it does not require the rest of the path to have the turn pattern or original unit roster of 3265.

For k=1,2 the actual P₂,…,P₇ and Y₃,…,Y₆ provide all the labels of that proof: d₁,…,d₅, at least two ranks among d₆,C,d₇, then d₈,d₉,1,D, in the order stated there. There are at least eleven ranks; the largest chosen subunit rank is
    d₉=√(1−m/R+m²) < √(1−1/(9·.581)+1/81)<.907,
using 1/9≤m<.154 and monotonic decrease of 1−m/.581+m² on that interval. For k=3 only the sub-block P₃,…,P₇ with Y₄,Y₅,Y₆ is used initially. It gives the nine ranks
    m=P₄Y₄ < d₂=Y₄Y₆ < d₃=P₃Y₅ < d₄=P₃P₅
         < d₆=P₃P₇ < d₈=Y₄Y₅ < d₉=P₃Y₆ < 1=P₃P₆ < D=P₃P₄.
These have exactly the same formulas in the two blocks: d₂=2r sinθ, d₃²=m²+4Rr sin²θ, d₄=2R sinθ=2D sin z, d₆=2R sin2θ, d₈=2r x, and d₉²=1−m/R+m². The comparisons follow from the same local inequalities of [3265 §2][3265]; d₆>d₄ also follows directly since 2θ<π/2. Referencing these local ranks does not use the bare four-selector conclusion of 3265 as an antecedent.

At the exceptional pivot k, put T=P_(k−1)P_(k+1)=2D sin(p/2)>d₄. When k=2 or 3 the actual selector at k+1 has its inward offset η=asin(m sin z) at its true mate P_k. Indeed the common near selection is at the true mate-ray bisector; from P_k its unit ray is offset from the diameter ray to P_(k+1) by η toward the other true mate at P_k. In the alternating positive-turn orientation the angle of these two original extreme mate rays at P_k equals p. Thus for S=P_(k−1)Y_(k+1) the actual triangle has
    S²=σ²+4D sin²((p−η)/2).
The equal-turn version is d₃²=σ²+4D sin²((θ−η)/2), using the same original selector construction in the constant-turn block. Since p>θ>η and both angles are on their increasing acute branches, S>d₃. Moreover
    T²−S² > 4Dσ sin²(p/2)−σ² > 4Dσ sin²z−σ²=0.
Therefore d₃<S<T. If S=d₄, the equal formula d₄²=4D² sin²z=Dσ forces sin²((p−η)/2)=sin²z, hence exactly p−θ=η. Also η<.028, as m sin z<.154·.178<sin(.028).

## 3. Exception at index one or two

Let U be P₀P₆ for k=1, or P₁P₇ for k=2. In either case the actual six-edge wrap has p as its first turn and four later turns θ. In the first-edge gauge its alternating sum divided by D is 1−L exp(i(p+2θ)), with L=1−2cosθ+2cos2θ (sum the last five alternating terms). The ideal equal-θ wrap length, used for comparisons, is
    B₀ = 2R sin(3θ) = D sin(3θ)/x.
The true p+2θ lies in (0,π) since p<π/3 and θ<.356. Since L>0, increasing p strictly increases U, so U>B₀. The nondiameter U is at most one. As in [3265 §3][3265], with X=ρ²<.126, L=1−3X+X², squaring U≤1 yields
    cos(p+2θ) ≥ (1+L²−D⁻²)/(2L) > .47.
For clarity the strict right comparison is equivalent to .06−1.18X+9.06X²−6X³+X⁴>0, given by completing the square and bounding the last negative term. Since cos(1.087)<.47, p<1.087−2θ<.49. Thus T<2(1.143)(.245)=.56007<sin(.597)<d₅, using 2θ>.628>.597 and the d₅ formula in 3265 (sin2θ is the strict lower bound). The actual T lies in (d₄,d₅) and adds a twelfth rank. Meanwhile
    B₀ > 1.10858 sin(.942)/cos(.157) > .907 > d₉
by θ>.314 and θ<.356, in the ranges of increasing sine and decreasing cosine.

For k=1 the other actual wrap is formed wholly within the true constant-turn core, so is exactly B₀. Since B₀<U≤1, it adds the thirteenth rank. For k=2, if U<1 it is the thirteenth rank. Suppose instead U=1. The k=2 same-parity wrap A=P₀P₆ strictly shrinks as p grows from θ: the two ideal rays from Q₂ to Q₀,Q₆ have positive directed angular difference π+3θ modulo 2π, by the sine half-difference formula of [3245 §2][3245]; rotating the true suffix adds p−θ. On the actual interval π<π+p+2θ<2π the cosine increases, so the true squared chord strictly decreases. Thus A<B₀<U. If S≠d₄ then the actual S lies strictly in (d₃,T) and is new (d₄ is the only chosen core rank inside this interval). Otherwise p−θ=η by §2. Both real wraps differ from B₀ by at most η: rotate the suffix about P₂ through η and bound each endpoint's travel by η times its distance to P₂. These two suffix distances are original nondiameters, each at most one. Thus A≥U−2η>1−.056>d₉. This original A<1 gives the thirteenth rank in the remaining equality case.

## 4. Exception at index three

This case uses the nine base ranks of §2 and four new levels, not an additional selector. In the true P₀P₆ wrap, the alternating sum splits into two three-edge sums of equal magnitude D(2cosθ−1)=1, separated in argument by p+2θ and subtracted. Hence the true wrap length is 2sin((p+2θ)/2)≤1. As 0<p+2θ<π, this gives p+2θ≤π/3 and, since p>θ, forces θ<π/9. Put ε=p−θ (positive), so ε<22/21−3(.314)<.106 and p<.420. The bound θ<π/9 gives D<1.138. Then m≤σ/.979<.141, R<.579, and
    r=R−m ≥ D/2−(D−1)/.979 > 1.138/2−.138/.979>.428.
In the last bound the middle expression decreases with D. Since R>.554 we have d₈=√[(1−m/R)(1−m²)]>.854.

The actual T satisfies
    d₄<T ≤ D p ≤ (π/3−2θ)/(2cosθ−1) < .466.
The last function decreases for .314<θ<π/9: the derivative has the sign of −(2cosθ−1)+(π/3−2θ)sinθ, negative since 2cosθ−1>.878, π/3−2θ<.420, sinθ<.35. At θ=.314 its value is less than 1.109(22/21−.628)<.466. In particular T<d₆, since d₆>2(.554)sin(.628)>.650.

The original Y₂,Y₄ each lie on P₃'s unit circle, offset inward by η from their respective diameter rays to P₂,P₄, so their chord is Q=2sin((p−2η)/2), with the angle positive. At p=θ its formula gives the same local equal-turn rank d₂; hence Q>d₂. If S≠d₄ then S is new in (d₃,T), since T<d₆. If S=d₄ then p−θ=η, so Q²=4sin²((θ−η)/2)<d₃²; here Q is new in (d₂,d₃). In either case we have two new levels at or below T, including T itself.

For a third new level use the original N=Y₁Y₅. To compute it, take the ideal unchanged coordinates with Q₃ on the positive real ray at R. The ideal Y₁,Y₅ are then r exp(−2iθ), r exp(2iθ); their radius vectors about Q₃ are −G−iH and −G+iH with G=R−r cos2θ>0, H=r sin2θ>0. The first is the actual initial vector about P₃, and the second is rotated through ε. Factoring their difference gives
    N = 2 |H cos(ε/2)−G sin(ε/2)|.
We have G<.579−.428(.764)<.253, H>.428(.587). With ε/2<.053 the expression inside the absolute value is positive and gives N>.474. Also N<2H<d₆. Thus N is a new original rank in (T,d₆).

For the fourth new level set V=P₀P₄. In the E₀ gauge the true normalized four-edge sum is (1−exp(iθ))+exp(2iθ)(1−exp(ip)). Its squared length divided by 4D² equals
    sin²z + sin²(p/2) + 2sin z sin(p/2) cos((3θ+p)/2).
It grows strictly in p on the range given above: sin²(p/2) increases, and the derivative of sin(p/2) cos((3θ+p)/2) is (1/2)cos((3θ+2p)/2)>0. Its ideal value for p=θ is d₆²/(4D²); hence V>d₆. The unnormalized upper bound by the two chord lengths gives
    V≤2D (sin z+sin(p/2))≤2D (z+p/2)≤2(1.138)(π/6−.157)<.835<d₈.
Thus V is new in (d₆,d₈). This gives at least thirteen original distinct distances also for k=3, completing the theorem.

## 5. Corollary and exact verification

In a no-cut failure any actual nonminimum selecting displacement is already excluded by [3228][3228]. Therefore all five actual displacements equal m and the existence of one q≥1/9 implies m≥1/9. If the unselected turn equals the selected turn, apply [3236][3236]; if it is smaller, apply [3245][3245], which includes every actual exceptional position up to reversal in this bare no-cut scope. If it is larger, the present theorem applies. This is the complete comparison join only in the stated original bare, exactly-five-selector, no-cut, M≤9 setting.

Run `node verify.js | cmp - replay.txt` for the exact rational and alternating-Taylor arithmetic. The elementary bounds 3<π<22/7 follow, for example, by the inscribed regular hexagon and the positive integral of x⁴(1−x)⁴/(1+x²) on [0,1], equal to 22/7−π. The proof is analytical; no interval cover or native scan is part of this theorem. [Antecedents](antecedents.tsv) give immutable original references.

[3245]: https://github.com/blakestone-x/math/blob/9b10bad786de2abfc5c110eaa0542a5f030ce791/Erdos-132-convex-lattice/connected-eight-bare-five-selectors-smaller-turn-3245/theorem.md
[3236]: https://github.com/blakestone-x/math/blob/c9aa371d3233b2450dfe2613a8d577e3c0123309/Erdos-132-convex-lattice/connected-eight-bare-five-selectors-equal-turn-3236/theorem.md
[3228]: https://github.com/blakestone-x/math/blob/0a887a1c58af9cec8fd09229eb8fde22a58a8583/Erdos-132-convex-lattice/connected-eight-nonminimum-selected-no-cut-3228/theorem.md
[3265]: https://github.com/blakestone-x/math/blob/d3e692b0514c411fbc93df6dc39d2c1b9cf6ea45/Erdos-132-convex-lattice/connected-eight-bare-four-selectors-complete-3265/theorem.md
[3218]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[3103]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
