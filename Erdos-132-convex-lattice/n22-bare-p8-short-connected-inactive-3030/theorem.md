# Original bare retained P8 at a short minimum with connected inactive minimum graph (3030)

Let S have 22 distinct planar sites. Normalize the top two lengths to D>1 and 1, and put σ=D−1, p=D²−1, w=√(D²−1/4)−√3/2 and m=min positive length. A length is rare when at most 22 original unordered pairs realize it. Suppose the original diameter graph has exactly one edge-bearing component, the **bare** eight-vertex path P_0,…,P_7 (no omitted original leaves). Assume no original unit pair joins two diameter-isolates, m≤w/√2, and the minimum-distance graph on the fourteen actual diameter-isolates is connected. Then two different lengths are rare.

The connectedness assumption is on the actual inactive minimum graph, not on the already connected active tree. The theorem does not close the bare short-minimum configurations with a disconnected inactive minimum graph.

## 1. The original six-turn angular inequalities

Assume failure. D is rare from its seven pairs, so each other positive length, in particular the unit and the minimum, occurs at least 23 times. There are at most ten original positive lengths because 7+10·23>231. The bare path has actual oriented diameters E_j=(−1)^j(P_(j+1)−P_j), j=0,…,6. By [2265 §§1–3][rows] their directions, after reflection if needed, increase strictly through six turns x_1,…,x_6 in (0,π/3), with total Θ less than π. In particular this uses actual step order, not turns of a projected path. The turn x_i is the angle between E_(i−1) and E_i, and the actual extreme-mate span at P_i is 2D sin(x_i/2).

For two adjacent turns x,y, the corresponding actual three-step chord is a non-diameter (the original graph is the path), hence at most one. Its alternating-vector squared-norm identity is equivalent to
    8D² sin(x/2) sin(y/2) cos((x+y)/2) ≥ p.
For fixed xy, both factors are maximized at x=y=√(xy): for the sine product use concavity of log sin t as a function of log t (the derivative t cot t decreases on the interval), and for the cosine factor use arithmetic-geometric mean and monotonicity. The equal-angle expression is 4D²(1−cos z)cos z, strictly increasing for 0<z<π/3 and equal to p at τ=arccos((D+1)/(2D)). Hence xy≥τ².

The first and last oriented diameters join the same two retained rows. Their vector difference is a signed sum of the two actual within-row terminal chords, P_0P_6 and P_1P_7. Neither is a diameter. Each is therefore at most one, whether marked as unit or not, and |E_6−E_0|=2D sin(Θ/2)≤2. Since 0<Θ<π, this gives Θ≤π−2ψ with ψ=arccos(1/D). Pairing the six turns as (x_1,x_2),(x_3,x_4),(x_5,x_6), any pair has sum ≥2τ. For a chosen turn x, its mate in this pairing is ≥τ²/x and the other two pairs have sum at least 4τ, so
    6τ+2ψ ≤ π,       x+τ²/x ≤ π−2ψ−4τ.                        (1)
This holds even for the two terminal interior pivots.

The first inequality gives D<1.143. Indeed at D=1143/1000, cosine lower bounds give τ>711/2000 and ψ>1011/2000, and the displayed lower sum 3.144 exceeds 22/7; both angles increase with D. Consequently w<.162 and m<.115, as in [2780][prior], so D+3m<√3. Also w/√2<σ, since its negation in p=w²+√3w=σ²+2σ gives a strict contradiction.

## 2. A uniform margin on actual inward seam displacements

For an actual selected seam at pivot P_i, define q_i as its distance to the pivot. By [2265 §§1–2][rows] and the actual inward unit intersection,
    q_i = D cos(x_i/2) − √(1−D² sin²(x_i/2)).
In particular σ<q_i<w. For fixed D this quantity is increasing in x_i in its domain: rationalize its positive numerator p and note both denominator terms decrease. For fixed x_i it increases in D because D cos(x_i/2) increases and the square root decreases.

We show that in each subrange one may choose Q so all actual q_i≤Q and D>(2+4√2)Q. If D≤1.130 use Q=w. The ratio D/w=√(1+√3/w+1/w²) decreases as D and w increase, and w(1.130)<.1475 by substitution into w²+√3w. Thus D/w>1.130/.1475>2+4√2.

For larger D use the following rational table, with τ_0,ψ_0 strict lower bounds at the lower endpoint. The turn caps X strictly satisfy X+τ_0²/X>22/7−2ψ_0−4τ_0 and X>τ_0. The function x+τ_0²/x increases for x≥X, so (1) forbids x≥X. All τ_0,ψ_0 lower bounds follow by evaluating a lower alternating Taylor polynomial for cosine at the listed arguments.
    
     D interval       τ_0      ψ_0      X        Q
    [1.130,1.136]     .3408    .4843    .629     .145
    [1.136,1.139]     .3477    .4943    .543     .146
    [1.139,1.143]     .3511    .4992    .489     .1485

At respective upper endpoint D_1 and turn bound X, let c_0=1−X²/8≤cos(X/2). The verified rational inequality
    2 D_1 c_0 Q > D_1²−1+Q²,       D_1 c_0>Q
implies q(D_1,X)<Q by squaring the positive inequality √(D_1² cos²(X/2)−(D_1²−1))>D_1 cos(X/2)−Q. The radicand is positive, already at lower c_0 as verified. Monotonicity bounds each q_i. Each lower endpoint D_0 also satisfies D_0>(2+4√2)Q. The companion rational script checks these and the preceding comparisons using π<22/7 and √2<99/70.

## 3. Original minimum contacts, selected seams, and the outer walk

An original minimum pair incident with an active site must join true sibling leaves: each mate C of one endpoint is at distance ≥D−m>1 from the other and hence also its diameter mate. Interchanging gives an identical nonempty mate set of size one, since the forest has no cycle. The bare P8 has no sibling leaves, so every minimum pair is between isolates. Thus the connected inactive minimum graph on fourteen sites has at least 23 edges, and outer walk length at most (3·14−3−23)m=16m, by the planar minimum-contact Euler bound. Minimum segments have no proper crossings or overlaps, and all supported isolates are strictly exposed, so they appear on this outer walk.

Let i count pins and J actual double-supported isolates. The original support geometry of [2265 §§1–2][rows] gives at most seven original active unit pairs and at most two ordinary doubles. The no-cut unit ledger μ(1)=e+(14−i)+J and μ(1)≥23 imply J≥2+i, and hence there are at least i actual selected internal seams. To see i≥4, use the local normal results of [2249 §2][normal] as in [2780][prior], with D+3m<√3: supported minimum pairs join consecutive supported vertices; each pin has at most three supported minimum neighbors, and those that attain three form an independent set in the pin-only minimum graph. For i≤3 the total of pin-related edges is ≤3i+K−T, where K is the pin graph edge count and T a minimum cover size. For i=0,1,2,3 these bounds are at most 0,3,6,10, respectively; adding an edge increases T by at most one, so the maximum of K−T is at the complete graph. Adding at most 14−i supported pairs gives ≤21, a contradiction. This proves the required at least four selected seams.

Now the exact original transfer [2946 §5][transfer] applies: n=22, the original one-component tree has an actual selected seam and at most ten lengths, and we are assuming failure. It gives, for every actual selected seam, q_i=m or q_i≥√2m. Its first option is impossible since q_i>σ>m. Therefore m≤Q/√2. Four or more of the six internal pivots include adjacent selected pivots, which are original diameter mates. Their associated isolates are distinct (each has precisely its actual pair of supports) and have mutual distance at least D−2Q>4√2 Q≥8m. Both are exposed vertices of the connected inactive minimum graph, so its outer walk has length greater than 16m, by the two subwalks between those vertices. This contradicts the 16m upper bound.

[rows]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[prior]: https://github.com/blakestone-x/math/blob/952335c6ca00a93f5e2d7a2d666d965c8c22f276/Erdos-132-convex-lattice/retained-p8-no-cut-small-minimum-2780/theorem.md
[normal]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md#2-minimum-pairs
[transfer]: https://github.com/blakestone-x/math/blob/4542eb9ce520bd9e2eaee64645f421f5c3096495/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md

Run `python3 verify.py` for the exact rational interval checks and finite selector check. Expected output is `replay.txt`. No geometric search is used.
