# Independent audit of the angular runner-up theorem

**PASS.** Internal proof reconstruction with finite diagnostics, not formal verification or external peer review. The maximum below the global maximum is obtained for fixed odd excess and variable cardinality. For even excess this proves only the strict gap in the statement.

SHA-256 of candidate and proof inputs read:

* 1893: 5d125ccfb8308d291df31302279e4b4f55e76fd9012b4373e821bde3c8cd3c0e
* 1882: 3961d2c6cb7a08627dc98fc9dec5822b9d1e971e676f09a62ce3e7b8a4aef949
* 1867: 6007cd3958e9fa62030b68d9d3714ef2b439e4beb92514fdce82240fa5483e36
* 1549: 9f06e2fb8a229b3e818977476a2b76ac779a602f7a8d0e032fbd5993b3d7ab21

## Angular budget and all-single words

The hypotheses in the count section of 1882 allow the use of 1867. In the latter notation its (1) and (2) give λ≤a−2u−b−q−t−ρ=e−u+q−t. Its mark injection permits two slots at a B jump not occupied across, one per unlike consecutive pair of singles. Thus e=2s+v saturates every possible slot, including both cross legs of each B; a loop or duplicate slot would make that equality impossible. The reversed half-period swaps the two singles, not their angular costs. All angular estimates used here follow from 1882, including the strict B estimate after excluding a star.

With s=0 the number of switches v is odd and v≥λ+u. At v=k the only possibilities are complete alternation or one repeated adjacent symbol in a half-period. Complete alternation gives a=k, interchange after k steps advances the first coordinate by (k+1)/2 starting at an X, and by (k−1)/2 starting at a Y. Thus the graph is exactly the odd step cycle. There are at least k−1 unit pairs on these strictly convex vertices, so the second chord is one and 1549 forces regularity.

For one repetition, λ=k−1, all k slots are filled, and we can exchange halves so the repetition is XX. Its middle row contains a single diameter, while the column has at least three. The only unlike slots using this row as an end come from the neighboring YX and XY, since the reverse half-word gives the same slots. There are exactly two lost unit pairs on deleting this vertex; no diameter other than its sole incidence is lost and the pivot remains active. On compressing the row and its reversed column, the repeated XX and corresponding YY become single steps. The retained graph is the alternating step cycle on k strictly convex points with k−2 unit pairs, still with second chord one since k≥5. The threshold in 1549 is k−2, not k−1, so regularity follows even at k=5 and contradicts that retained count. This argument applies 1549 to the reduced active polygon only. Therefore below the maximum, s=0 implies W≥k+2. Equality uses every half-gap, forcing pure alternation and all equal angular increments by 1882.

## Words with simultaneous steps

For a run of h≥2 alternating singles, direct pairing gives cost at least h in units of g for even h; using the product constraints on the first three gives at least h−3+2√2 for odd h. In excess of h−1 the smaller gain is 2√2−2. Any v>0 supplies at least one such gain, while every simultaneous step strictly exceeds 2√2. This proves (4). For even λ, either s≥2 or s=1 and v>0; hence W>λ+4(√2−1). For odd λ, s≥2 with v>0 gives a strict gain above two, and v=0 requires 2s≥λ+1≥6. A single B with 2+v≥λ+1 gives a strict gain above one. The only remaining case is 2+v=λ, forcing u=q=0 and every slot filled.

## One-break path and classification

In this remaining case d=λ odd and a=d+1. The d entries after the break give a walk of d edges on d+1 labels covering all active vertices, hence no repetition. The two unit cross legs are the length-(d−1) end vectors of the walk starting at the first and second vertices; all consecutive length-three chords are also unit. Each adjacent gap is in (0,π/3) (otherwise the diameter graph would include a triangle). The squared normalized three-step length 3−2cos x−2cos y+2cos(x+y) decreases strictly in each variable there. The gaps therefore alternate A,B. Both length-(d−1) sums use the same nonzero geometric factor with ratio exp(i(A+B)) since their full traversed angular range is less than π. The factors multiplying it have moduli 2sin(A/2), 2sin(B/2), giving A=B=g. With d=2l+1, equality of that cross length to 1/D yields sin(lg)=(2cos g−1)cos(g/2)=cos(3g/2), so (d+2)g=π in the asserted angle ranges. The step (d+3)/2 is primitive modulo d+2; the d+1 vertices are exactly the one-deletion model. Since H decreases on (3,∞), this branch gives the stated global second value, not just a bound in one combinatorial type.

For h=λ+2≥7, the retained angular gaps in the two models are at most 4π/h. The sine ratio comparison in the proof gives cos(2θ)>2cos(3θ/2)−1. The lower bound on farthest squared distance is strictly increasing for z≥0 and already exceeds one at z=1/2. Thus all inactive-to-inactive distances are strictly less than one, and each opposite gap-midpoint ray gives exactly one two-contact junction. All inactive sites must lie in this disk intersection or they would supply another diameter endpoint or violate the normalized gap. The exact count λ=e−a+j−t now leaves j−t=h−2 on the full polygon, and j−t=h−1=a on the truncated polygon. Endpoint deletion leaves the other active sites on a spanning path; the prescribed boundary/interior choices cannot change those diameters. Both equality constructions work.

## Additional tests

Run python3 -IB independent.py. The checker reconstructs tilted half-words and their actual reversed continuations, tests diameter and candidate slot graphs by cyclic chord arithmetic and deletion, and independently sums run costs in integer pairs representing numbers in Q(√2). It checks 38 alternating, 912 one-repetition and 874 one-B graphs at odd parameters 5 through 41, and all ternary half-words of lengths 3 through 10 against their admissible integer budgets (183,306 even; 144,672 nonexceptional odd; 42 exceptional odd). These ranges are finite diagnostics, not a cutoff in the proof.
