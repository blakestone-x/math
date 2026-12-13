# Independent internal review: eight active sites on an unpruned path

**PASS** for the precise analytic implication in theorem.md: 19 sites, nine distances, nine strict vertices, diameter graph P8 plus eleven isolates, m<w. I did not write this argument; I had reviewed the antecedents 2226 and 2230. This is not a formal proof, external review or a statement about the r=7 pruned branch.

## Exact candidate

Raw SHA-256 (including terminal line breaks):

    edc77e71f525e07378b0847ae7d676d0550a376b7245e1d4ea149e3e48cec20b  theorem.md
    7b95a597ab54254f317f97c110fdb2e75b004b1023c1261f850b51b5a573f317  verify.py
    eefd48dfc3b6c3744523b11e711d737e110e565fff29ed1fb67ce9ec227abfb6  replay.txt
    20c7bba8cacc2309b92347c1dd1f3575c52eee481e8c734094a371295bfc8c04  concatenation in that order

The author's checker reproduced replay.txt exactly. I checked its signs, alternating bounds, interpolation and numerical inequalities. My separate diagnostic is independent.py (run Python 3.10+ without -O; see independent.txt); the geometric arguments, not these diagnostics, establish the theorem.

## Critical gates

* I checked the scopes of 1773, 1838, 1867, 2226 and the local conclusions of 2230. The inactive strict vertex contributes h to the hull count, never to the ten-site nonvertex count. Among eleven inactives it adds one to the unsupported count exactly at h=0, or to the double count exactly at h=2, the latter only in the ordinary gaps. In particular j₀≥4 uses 1773 only when e=7. In the 1838 ordinary reading, the ten additional sites can include T with its two specified supports. The original palette stays in force and any extra diameters among the six letters are permitted.
* There are no split pivots, so the two slots in 2230 are exactly the possibilities at 3 and 6; its unsupported-site inequality applies even at i=3 since T is then unsupported. Substituting b−F=3−i+α gives s≤i+2+L/2. In the exceptional both-slot case λ must exceed τ. A marked gap flanked by selected turns two apart gives W zρ=p, forcing D+z≥p/m and thus 2z²+2z>3. The resulting ρ<.48 forces W>1. If neither 4 nor 5 is selected, marking all three central hinges gives an odd alternating interval with identical endpoint turns, impossible at λ>τ. Hence s≤i+2. The s=2 remainder uses eight centers among nonvertices, not merely eight actives. Independently screening even relaxed integer rows gave 607 rows after the initial tests, then 13 eight-center obstructions, 132 all-hinge and 220 single-missing-hinge rows.
* I reconstructed both concentric radii by rotating through two path steps and used D²=A²+C₀²+2AC₀cosδ to fix the sign of the projection. The radial scaling is positive. In (5), z<q leaves only tq or B(q) because z/m>2; the former contradicts the ratio of consecutive palette levels and the latter puts W_C in an empty interval since B(Q)/Q strictly decreases. The equal-angle chain does not presume tz realized: its eighth level at λ=π/9 is supplied by a pair of projections at difference one or two. Every selected pivot has partners at differences two, three and four. The bounds for difference one follow by multiplying 1−(tD)²<p by D², reducing to 2m²−m⁴<p².
* Reflecting at the missing hinge leaves run lengths k≤3 and 6−k. In a five-turn terminal run the fictitious endpoint changes only the initial angle about P₂. Its reduction is strict, with P₃ between the rays to P₁ and P₇; the new total turn is still below π. The four-turn uniform case has 0<a<b_* and 2τ+b_*<π/2. I checked its signed identity as well as all three two-angle words by Laurent polynomial interpolation, independently of the author's sine-frequency collection.
* In the central word the leg and hinge expressions differ by (1−g²)(1−gh_*+h_*²) with second factor D⁻². Thus g=1 and C=π/3, not a second trigonometric branch. Three selections among 2,4,5,7 include 2,4 after optional reversal. The two-step vectors for P₂P₆ meet at (3x+y)/2, larger than x+y and smaller than π/3, which gives the strict intermediate chord. Finally q−p=q(q−σ)>.17σ forces q>σ+m. The marked P₂P₅ and X₂'s exact supports give W<1−m≤X₂P₅<1, independently of any tangency in the lower triangle bound.

The reduction is valid for this branch; it does not settle the unrestricted nineteen-point case or Erdős #132.
