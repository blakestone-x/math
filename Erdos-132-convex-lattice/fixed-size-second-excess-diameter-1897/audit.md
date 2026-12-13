# 1897 / independent nonauthor audit / PASS

Reviewed 2026-12-13 UTC, flagship-132. Target SHA256:
d7b02116a63736eb9153137c65215cb9468d8cd35b0ee64db8078eb7ecd379ce (theorem.md).

Scope: conditional only on the previously reviewed lower-numbered results stated below; I checked that their hypotheses, conclusions and realization sizes fit. I did not rerun an independent proof of the variable-size runner-up theorems. This is an internal mathematical audit, not external peer review or a formal certificate.

## Fixed-size reduction

For λ≥4 the preliminary bounds of 1882 permit the use of the 1867 jump inequality: at least three active and two other points. Substituting N=n+λ gives n−2λ on the left. At defect zero or one *each* of u,b,ρ,q,t must vanish since their integer coefficients exceed the whole budget. Hence 2a=n or |2a−n|=1, respectively. A B/single mixture somewhere in the full cyclic word gives a B followed by a single, including at a seam; the half-period exchange preserves that event. Since b=0 it is impossible. Vanishing ρ now means e=a.

In the singles case u=0 forces strict alternation, with interchange after d=a steps, so a is odd. Rows of the lifted diameter list advance with two consecutive entries per row, translating by (1,1) every two jumps. The two offsets must be (a−1)/2,(a+1)/2 by reversal, so this is exactly the spanning odd star cycle; a=3 cannot have the required unit pairs. To check rigidity independently, let x_i be successive positive angles of the directed diameter vectors. They sum to π over a jumps, are periodic modulo a, and each is <π/3: at equality the free endpoints would form a diameter triangle in this cycle. All alternate three-vector end chords are unit because the a possible active rows of unlike single pairs are saturated. Thus

    1/D² = 3−2cos x_i−2cos x_(i+1)+2cos(x_i+x_(i+1)).

The right side is symmetric and strictly decreasing in either variable on the stated open interval by comparing sin x with sin(x+y) (2x+y<π). Hence x_(i+2)=x_i and oddness gives x_i=π/a. Consecutive sides of the active polygon are differences of successive diameter vectors in a shared row; their equal lengths and constant turn 2π/a imply regularity. The formula gives 1/D=2cos(π/a)−1, as stated.

In the all-B case a=2f and the single offset of a diameter must be f. The cross legs from each adjacent pair of oriented diameters are required unit pairs. Adding the oriented diameters gives 2D cos(θ_i/2)≤2. With f gaps summing to π, D≤sec(π/a). Equality makes all gaps equal and both cross vectors coincide for each gap, hence adjacent midpoints coincide and the whole polygon is regular. For a=4 the four marks and equal diagonals always give the unit square. This also excludes an unlisted value for λ=4, n=8,9. Strict ordering of E(a₀) and H(k) follows from 1882 since its equality forces an odd regular model, whereas the equal-size feasibility of the even model at 2λ+1 is checked next.

## Constructions and sizes

In the regular-even model R=sec(π/a)/2 satisfies 1/2<R<1. On a radial ray the farthest active vertex gives a squared distance ≥r²+r+R², with equality in the minimum angular coverage precisely at a gap bisector's opposite ray. Hence each positive junction radius is the unique root of r²+r+R²=1 in (0,1/2). Other boundary points are singles and all pairs within the intersection are strictly subunit. The odd model uses exactly the corresponding 1882 conclusion. The count is a+2λ+(n−a−λ)=n+λ. For n=2λ take a=λ; at 2λ+1 take either λ or λ+1 with zero or one extra single. For larger n the odd maximum is directly available; the truncated odd runner-up of 1893 and the even alternating path of 1896 both have λ+1 active vertices and λ+1 mandatory junctions, with any number of extra singles and no unintended new pairs. The runner-up upper bound transfers by set inclusion, existence by these same constructions, including the exceptional λ=4 path (a square also works). This is the sole use of the runner-up inputs.

## Local family and accumulation

With f≥3 the square root and arccos are smooth near (D₀,0). Endpoint sums point along the angular bisector, orthogonal to the midpoint shift, so both opposite-leg lengths square to z_i²+D²cos²(θ_i/2)=1, including at the reversed seam. The D derivative of the angular-sum equation is 2f/(D₀√(D₀²−1)), the z derivatives vanish. At zero shift the midpoint derivatives come solely from the explicit z factors. Its D column vanishes and the first two z columns have determinant sin(π/f)>0. Thus the implied rank is exactly three with the chosen unknowns, and all f−2 free variables correspond to actual labeled shapes modulo rigid motions (the prescribed initial midpoint and ray normalize translation and rotation; shifts can be read from the endpoints). Only finitely many choices are introduced by reflections or unmarking. Every nontrivial nearby solution has D<D₀ by the strict angular-sum comparison. Finite strict inequalities away from the designated pairs persist; each selected junction continues by two transverse circles with all other constraints strict, and an extra single, when needed, by translating with its sole center. Distinctness and all strict inner pair inequalities persist for this fixed finite choice. Consequently the same n and λ are preserved on a sequence approaching E(a) strictly from below. This proves nonexistence of the next lower value, not a claim to classify all smaller values.

## Small λ checks

At λ=1, n≤3 lacks enough pairs. For D>√3 the three-junction star of 1884 needs six sites; its excess is 1+2·3−6=1, unchanged by any extra singles. At n=4 the prescribed diamond has four mixed unit legs plus its short diagonal; the fifth point has distances 1, √3−1, and two copies of √((1−√3/2)²+1/4)<1 (only the first is one). This realizes √3. The unattained L endpoint for n≥6 is inherited.

For λ≥2 the preliminary 1884 bounds exclude a=2 and all-active. A lone inactive forces λ=2, e=a, and three active contacts. The mark-slot argument of 1867 does not require two inactive sites, unlike its nonvertex count. At n≤6 it leaves only a square or regular pentagon; three vertices of either have circumradius <1, impossible for the required unit circle. With ≥2 inactive sites and a=3 a triangle gives e=q=0; a star has e≤1 and if q=1 then both active candidate corners vanish, giving e=0. In either case λ≤e−u+q≤1 by 1884. Therefore λ=2 is infeasible through n=5. For n=6, λ=2 the surviving a=4 has |2a−n|=2, which exhausts the budget since u=t=0; this forces a square. For λ=3 the deficit excludes n<6 and forces a=3 or 4 for n=6,7, hence only the n=7 square remains. The square plus λ junctions attains the two claimed exceptional maxima. The regular pentagon plus λ junctions and n−5−λ singles attains φ everywhere else in the λ=2,3 rows, with the sharp bound from 1884.

## Input pins checked (theorem.md, SHA256)

- 1867 6007cd3958e9fa62030b68d9d3714ef2b439e4beb92514fdce82240fa5483e36
- 1882 3961d2c6cb7a08627dc98fc9dec5822b9d1e971e676f09a62ce3e7b8a4aef949
- 1884 995bcfb4ef0a3a218de9bda7f9794ed0fa9465d51cc62496a6bb4b4cbf3125e9
- 1893 5d125ccfb8308d291df31302279e4b4f55e76fd9012b4373e821bde3c8cd3c0e
- 1896 2a58d9d21ef205544028193c1f45e3b448fcfa880d1149ee1619b102ca93d78c

No correction required. This fixed-size ratio result is not the full rare-distance conjecture.
