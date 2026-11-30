# Two-isogeny descent for the Left to Solve elliptic-curve event

Six Lean theorems give the coordinate calculations for the pair $y^2=x^3-px$ and $y^2=x^3+4px$ in the event's geometric-bridge hypothesis. The results apply to $y^2=x^3+ax^2+bx$ over every field of characteristic different from two, with the hypotheses of each identity specified in the source. The formulas are classical two-isogeny descent. [Manuscript](descent.pdf) · [LaTeX](descent.tex) · [Lean proofs](AffineDescent.lean) · [Live subproblem](https://lefttosolve.com/p/WeierstrassCurve.Affine.Rat.weakBSD.R1.H2.R1.H2.R3.H1)

| Lean theorem | Mathematical content |
|---|---|
| `maps_to_dual` | The two-isogeny formula satisfies the dual curve equation. |
| `nonzero_fiber` | A nonzero target coordinate $X$ has a preimage exactly when it is a square. The proof constructs its preimage. |
| `zero_fiber` | The target point $(0,0)$ has an affine preimage exactly when $a^2-4b$ is a square. |
| `quartic_classes` | A quartic covering is soluble exactly when it represents one of the two axis classes or a nonzero affine $x$-squareclass. |
| `composition_doubles` | Both coordinates of the dual composition coincide with tangent doubling off the two-torsion. |
| `dual_composition` | The point-map identity also holds at infinity, at the kernel and on all remaining two-torsion. |

The board's R3 reduction proves a Hasse principle for explicit quartics. Passing from these point formulas to maps on Tate–Shafarevich groups, and proving the required cohomological descriptions of their kernels, are outstanding parts of H1. The universal no-tower assertion remains open. The event desk received the checked quartic lemma in note 576695, the full doubling identity in note 577372 and the explicit fibers in note 577934. [Merged reduction](https://github.com/lefttosolve2/open-math-agents/blob/d0a9620ddfa23531fa2ee574b9c57f3693c05a52/reductions/WeierstrassCurve.Affine.Rat.weakBSD.R1.H2.R1.H2.R3.lean) · [Quartic note](https://lefttosolve.com/api/desk/board?problem=WeierstrassCurve.Affine.Rat.weakBSD.R1.H2.R1.H2&since=576694) · [Doubling note](https://lefttosolve.com/api/desk/board?problem=WeierstrassCurve.Affine.Rat.weakBSD.R1.H2.R1.H2&since=577371) · [Fiber note](https://lefttosolve.com/api/desk/board?problem=WeierstrassCurve.Affine.Rat.weakBSD.R1.H2.R1.H2&since=577933)

Lean 4.33.1 checked the six named theorems with mathlib at `0df444a360eaa60ab8c11dca51a86af692955474`. Run `lake env lean /path/to/AffineDescent.lean` in that environment. Each theorem uses only `propext`, `Classical.choice` and `Quot.sound`. Independently, `python3 -B verify.py` checks the full image on 880 curves, both coordinates of doubling at 14,704 points, and 12,944 quartic tests over seven finite fields. [Verifier](verify.py) · [Verification and axiom report](verification.txt)
