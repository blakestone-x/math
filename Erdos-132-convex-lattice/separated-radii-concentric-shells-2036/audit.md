# Independent geometric and additive audit of 2036

**PASS on both the analytic n≥19 gate and the stated low-order transfer.** This is a fresh internal referee check, not external review or a claim of historical priority. Exact inputs in separated_v1:

- theorem.md 61d30cb835d98bc517c8ebeebc881bee182f23f845bf71634ea5d9f8e78221e1
- verify.py 0a3c6f10b6abbe7e15b793a9fc52deab88c46c53d841e8bda7ddc673da9cc500
- replay.txt 6200f951ade04ed6530302dcf5af200c0d1e48377859ddf13abbf91dde5537e0
- Concatenation in this order 8690a3cfc7756a4a70936ca2d5015867918818a5b91d6eeed37f5623e7a51fae.

I independently recomputed all hashes and ran python3 -IB verify.py | cmp - replay.txt with exact match.

## 1. Distance budget and missing angle

The diameter support switches give at most n unordered pairs; each endpoint pair is uniquely exposed in its direction. Under sole rarity the 1930 hypothesis (exactly one diametral pair, arbitrary planar sets of n≥5 sites) must fail. The pair count then gives 2L≤n−2/(n+1), hence the stated integer bound. At every nondiameter length at least one mixed or center pair must occur because each circle separately has degree at most two at that length. The minimum cannot be the diameter by n>3. Thus m≥1−t unless the center is present, in which case m≥min(t,1−t). With center and t<1/3, the realized center radius forces m=t. This permits at most six inner sites, hence at least twelve outer ones. Two incident shortest outer chords would force a realized chord in (t,1−t), strictly below every mixed distance and neither center radius. Without such incidence the total at t is at most a/2+2b≤n. This rules out exactly the small-ratio case needed for the spacing argument.

In the remaining cases m≥2−√3>π/12, so the same-color gaps strictly exceed 15 degrees, since even the unit chord at that angle is shorter than π/12. Rotate only the inner color by half a turn. If all mixed lengths were ≤2t, every opposite-color minor separation would satisfy cos ω≤(3t²−1)/(2t)<1/2, including t=√3−1 by 12<7√3. The colors would be disjoint. With a+b≥18 and both colors nonempty, two gaps strictly exceed 60 degrees and every other gap strictly exceeds 15 degrees. The sum exceeds a full turn, impossible. Thus a realized length is missing from the inner chord list, giving |V−V|≤2L−1 with zero included.

## 2. Outer arcs

For an outer step ≥120 degrees the only possible non-outer pairs at its length are mixed pairs on opposite rays when the step is exactly 120 degrees and t=√3−1. Even then the total ≤a+min(a,b)≤n makes it rare. In the absence of a step >120 degrees, choose one site at zero; in [−120,120] the span is ≤120 or equals 240, and the latter permits only zero between the extremes. Strict spacing gives a≤8.

For a diametral angle β>120 degrees, the only other partners of the two endpoints are P=2β and Q=360−β, both redundant at β=180. Intersecting the two open strict angular neighborhoods gives exactly the indicated C and E. Differences between a site of each fall strictly between 120 and 240 degrees, so the degree-two bound applies to both intervals when both are occupied. E alone has width ≤60. In the remaining C-only case, having no extra implies a unique diameter (all C chords shorter and no mixed or inner pair reaches β's length), contrary to 1930. Reflecting interchanges P and Q and fixes C as a set. A point u of C gives 2β−u>β and <360, forcing either the single value 3β−360 or u<2β−240. The variable interval has width at most β−120<60. With both extras their separation 3β−360 is positive, below 180 and unequal to β, hence below 120; then β<160 and the variable interval has width below 40. The respective counts 2+1+1+4 and 2+2+1+3 are valid inclusive upper bounds. No boundary or coincident extra has been lost.

## 3. Torsion obstruction

Here b≥10>a. If V projects to one torsion class, all its relative angles are rational in turns. This is precisely the more numerous shell hypothesis of 2027 even though V is the smaller-radius shell. The staged 2027 theorem has the same digest 4421d0e7… as in my prior independent audit. For several classes the quotient embeds in the finite-dimensional rational span of the finitely many images in R/Q, so lexicographic order is legitimate. Zero projected shift costs at least R different angles. For every nonminimal class j the difference from the least class costs at least max(b_j,b_1) distinct angles, in separate positive and negative classes. This yields both inequalities for S. Eliminating b_1 uses max(b−b_1,(k−1)b_1)≥(k−1)b/k. Thus S≥(2−1/k)b, while S≤b+7. For k≥3 this leaves only b=10,k=3, where R≥4 contradicts S≤17. For k=2, S≥3R and the odd b cap is b+6. The even survivors are precisely equal fibers r=5,6,7 and a=8 with center present.

Writing S=e+2d is exact: the projected nonzero difference has infinite order so cannot coincide with its negative. If d=r all translates against one fiber coincide and their differences yield at least r stabilizers of the other, enough for both to be cosets. Otherwise e=r, forcing both self-difference sets minimal and again both cosets of the unique order-r group. In the quotient by that group the two translates of the outer residue set cannot agree, since a finite nonempty set is not invariant under a nontorsion shift. Thus (q+1)r≤2r+8 gives q=2 since a=8>r. The larger outer portion has size >r/2, and the two together exceed r. Their self and cross differences therefore contain a whole subgroup and an entire disjoint translate, respectively. Each includes a residue within 180/r of a half-turn. These give two distinct minor angles because negation preserves the subgroup; both strictly exceed 120 degrees. They cannot both give the same diameter. This step uses actual occupied chords, not vacant positions.

## 4. Scope and checks

The 5≤n≤18 input is exactly the prior general-planar collection listed in 2027 §6, with its explicitly stated proof and finite classification dependencies. This review checks applicability; it does not claim an independent rerun of the historical finite classifications. For n≥19 the argument is analytic with 1930 and 2027 as stated. Together with the independently passed 2037 consequence for t>1/√2, the intervals overlap because (√3−1)²=4−2√3>1/2. They cover all two occupied concentric circles of distinct positive radii, plus an optional center, n≥5. They do not cover general point sets.

independent.py dcfaa686d4b67e93474ee3f68a79336b5a161a3f2cfbf9d107e981e242627a07, replay f1c17062a3165d14b6b7ab9fb4a7b619291ff8b75f30c7bae12c14b2a3c58a0d: 75 rational endpoint probes, 116,199 ordered population cases (10≤b≤14 from S≥3b/2), only (8,2r,1,r,r) for r=5,6,7, and 17 translated-grid endpoint/visibility probes. Finite checks supplement but are not used to justify continuous arguments.

Signed: independent internal geometry referee, 13 December 2026.
