# The first five-jump periodic Abel continued fractions

Question 3 of [Forgotten Open Questions II](https://hexagonmath.org/pdf/2612.08091v1) asks about five or more degree-two partial-quotient jumps. This companion determines the sharp minimum fundamental polynomial Pell degree.

For every complex monic squarefree periodic sextic, if J counts jumps and N is the fundamental Pell degree, then (J+2)^2-F ≤ 2(N−1), where F∈{0,1} has the parity of J+2 and vanishes for even N. The least N allowing J≥5 is **27**. At N=27 there are exactly three possible degree words, all with five jumps. The underlying unmarked genus-two curve is unique up to complex isomorphism:

    y² = (x³ + 6x² + 4x + 16)² + 256x.

The three possible marked nonbranch fibers are infinity, 0, and −2.

[Manuscript](manuscript.pdf) · [TeX](manuscript.tex) · [Exact checker](check_sharp.py) · [Checker output](check_output.txt) · [Verification](VERIFICATION.md)

The proof combines the classical jump/curve-hit correspondence and symmetric Sidon property (Forey–Fresán–Kowalski, crediting Katz), cyclic difference counting, exact enumeration, and symbolic elimination. The unrestricted maximum jump count remains open here.

Earlier companion: [five jumps in periodic and nonperiodic sextics](https://github.com/blakestone-x/math/tree/f36d09bd134f58dca82d066378c2bd7f7535955c/Number-Theory/Abel-ForgottenQuestionsII-Q3-FiveJumpsPeriodicAndNonperiodicSextics-ExactPellCertificates-20261230).

Run the checker with Python 3 and SymPy: `python check_sharp.py`.


[Lean: cyclic reflection and difference bound](Lean/Orbit/README.md) (finite combinatorial component).
