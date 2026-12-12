# Sources, comparisons and remaining questions

Literature pass: 2026-12-12. The claim in [theorem.md](theorem.md)
is for **global** Euclidean perimeter in **finite rectangles**, not
equilibrium or dynamic selection in a flow channel. Its contrast with
2/π is to a direct one-cell argument, **not an assertion that 2/π was
the best bound in the literature**.

* M. Lee, [Isoperimetric Regions in Spaces](https://scholar.rose-hulman.edu/rhumj/vol7/iss2/15/)
  (2006), studies isoperimetry on surfaces, including the strip. A
  semicircle of area a has paid length √(2πa), while a full transverse
  band costs 2, crossing at a=2/π. The sufficient rule at and above
  that point in a finite rectangle follows by counting its two ends
  as in the introduction. For a different rectangular one-cut problem
  see Y. Altshuler and A. Bruckstein,
  [On Short Cuts, or Fencing in Rectangular Strips](https://arxiv.org/abs/1011.5920).
* G. Lawlor and F. Morgan,
  [Paired calibrations applied to soap films, immiscible fluids, and surfaces or networks minimizing other norms](https://msp.org/pjm/1994/166-1/pjm-v166-n1-p04-p.pdf)
  (1994), are an antecedent for bounding the two contributions at
  each interface together. Here the charges depend on each face's
  wall contact and width, and use an absolute normal component and a
  one-dimensional concavity certificate.
* A. Braides, S. Conti and A. Garroni,
  [Density of polyhedral partitions](https://arxiv.org/abs/2105.14530),
  Thm. 2.1 and Cors. 2.4–2.5, provide the approximation input. The
  [repository density argument](../four-equal-areas-minimum-perimeter-1453/density.md)
  explains the exact-area and generic-vertex corrections.
* J. Corneli et al.,
  [The Double Bubble Problem on the Flat Two-Torus](https://arxiv.org/abs/math/0308262),
  include infinite strip and cylinder cases. T. C. Hales,
  [The Honeycomb Conjecture](https://arxiv.org/abs/math/9906042), handles
  planar tilings under different hypotheses. Neither theorem is used
  here. Counting an interface in a free-wall strip differs from charging
  a perimeter in the plane.
* S. J. Cox and E. Flikkema,
  [The Minimal Perimeter for N Confined Deformable Bubbles of Equal Area](https://doi.org/10.37236/317)
  (2010), discuss polygonal container candidates. B. Bogosel and
  E. Oudet, [Longest minimal length partitions](https://arxiv.org/abs/2102.02891),
  study domain optimization numerically. These should be distinguished
  from a uniform lower bound that allows disconnected labels.
* C. Torres-Ulloa, P. Grassia and J. Hernández-Montelongo,
  [Equilibrium configurations of two-dimensional bubbles in a channel: N-bubble case](https://doi.org/10.1098/rspa.2024.0151)
  (2024), especially Fig. 1 and the discussion of finite and infinite
  staircases, illustrate standard “bamboo” and “staircase” terminology.
  The staircase geometry is not introduced here. Section 7 adds simple
  finite caps to compare exact energies, without requiring a stationary
  network. The present threshold is not a physical instability criterion.

Searches included cluster partitions, free boundaries, thin rectangles,
band and strip isoperimetry, foam channels, bamboo/staircase energy,
periodic honeycombs, paired calibrations, prescribed-area geometry,
and indexed arXiv and proof-repository results. The repository's existing
three-, four- and five-region square work was checked separately.
No equivalent all-n finite-rectangle threshold with the stated two-scale
estimate was identified in this pass. This is **not** a priority or
publication claim. Non-indexed sources and recent work remain to be
checked before any assertion of novelty.

## Next questions

1. Close the gap [1/√3, .63] for the universal coefficient. The
   certificate proves sufficiency, not optimality. A finer grid alone
   cannot be expected to reach the connected staircase limit.
2. Determine the exact finite-n transitions and whether intermediate
   mixed patterns occur. The staircase comparison does not prove the
   staircase minimizes in any particular case.
3. Determine sharp constants in the two terms of the uniform stability
   estimate. The two examples force their orders but not the displayed
   constants.
