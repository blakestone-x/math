# Independent cold audit: compact extreme set DSP without UDSP

Exact source the frozen manuscript source, 9,605 ASCII bytes SHA256 9095f5ff13a0f7d904531bcb51d4813c9cc62adf95c498205a39242ff0b4f67e independently recomputed (known abc SHA vector verified).
Decision: PASS mathematics and primary scope. No corrections to frozen source.

## Construction and exposed points
B convex hull of compact symmetric generating set, contains ± independent f+,f−,c1, hence full-dimensional norm unit ball. Every extreme is a generator; interior points of F or −F are not extreme. f+ exposed by x+y, since on C value 2−t−t⁴ with unique equality 2 at t=0, and on −C nonpositive. f− exposed by x−y: on C t−t⁴ lies in [0,1], on −C nonpositive, and f− uniquely attains 2 among endpoints. For t>0 the exposing functional x+2t²z takes value 1+t⁴−(r²−t²)² on c_r, uniquely maximized at r=t; F and −F/−C cannot tie. Opposites by symmetry. Thus extreme set is exactly the advertised compact set, including c0=f+, all exposed.

## Norm cones and genuine maximal faces
A norming functional at interior c_t must satisfy derivative zero, giving gamma=2 alpha t²+beta/(2t). Normalization and f± inequalities imply alpha>0; check alpha=0 forces beta=0 then gamma=0. Dividing by alpha gives precisely necessary interval lambda between −2t⁴/(4−t) and 2t³. Endpoint support is proved, not merely assumed:
- plus endpoint factorization -r(r−t)²(r+2t) verified by expansion, zeros only r=0,t. Negative curves bounded by zero; opposite F values ≤−1+lambda <1+lambda. Full exposed face exact [c_t,f+].
- minus subtraction is −(r²−t²)² + lambda/(2t)(r−t)², strict negative off r=t; at c_t value 1−lambda. Coefficient of z positive, and C values ≥lambda. Opposite C and F strictly below 1−lambda. Full exposed face [c_t,f−].
- every intermediate functional is convex combination of the endpoints before normalization and both are maximized at c_t. Equality set is the intersection of the respective exposed faces, which is {c_t}. Thus no other exposed faces contain c_t, no larger proper face can contain either of the two distinct segments. This is where maximality is essential, and the manuscript handles it.
- endpoint triangles T+,T−,H: primary generators evaluated z+y=r²+1−r; z−y=r²+r−1; x−z=1−r⁴−r². Exact support values of all generators and their negatives give the stated triangles, each 2-dimensional, hence maximal by supporting hyperplane dimension. T+ and T− intersect at z=1,y=0 uniquely c1; H and either T have z=0, then intersection of respective base edges is f+ or f−. Central symmetry completes all exposed extremes.

## DSP and quantitative obstruction
Primary arXiv:2612.39683v1 Lemma 2.10 and Proposition 2.11 (html lines 254–282) verified: maximal proper faces are exactly maximal sphere convex sets; D(e) union negatives of maximal faces containing e, D²(e) their intersection. Those identities apply directly; all extreme points above have singleton D². Nonextreme sphere point decomposes into distinct ball points and any face containing midpoint contains both, so reverse implication valid. For interior t, full face classification yields D(c_t) union of two negative segments; x-coordinate of every antipode ≤−1+t⁴. With a=f−, coordinate tests give ||a−v||≥2−t⁴ and ||a−c_t||≥2−t≥1. Thus no δ(1)>0 despite compact extreme set. All exact bounds and limit valid.

## Scope
PS Problem 10.9 (html lines 2367–2369) requests classification and states closedness necessary, combined with lower semicontinuity sufficient. This is a distinct counterexample to closedness sufficiency, not a solution of full classification. PS Proposition 9.19 used a different curve and nonclosed extremes; the manuscript credits that precursor. Conventional exact title/topic search found no matching closed-extreme counterexample; direct catalogue search not completed in audit. No priority assertion, no formal verification or publication claim.
