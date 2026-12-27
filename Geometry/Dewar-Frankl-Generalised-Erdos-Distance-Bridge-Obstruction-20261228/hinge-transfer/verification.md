# Verification record · 27 December 2026

These are internal AI-assisted mathematical reviews and finite checks. The unrestricted hinge claim is conditional. This directory does not contain a formal verification or an independent proof of all the inputs of [Price v1](https://hexagonmath.org/pdf/2612.03581v1).

## What was checked

* **Direct incidence proof.** The input on incidences at distinct intersections is Lemma 3 of the [previous operator draft](../beyond-bridgeless/operator.pdf) at [d601803](https://github.com/blakestone-x/math/commit/d601803637fdeb2c7c597fc9d05e6f41e22b8f15). The other incidence inputs and references are listed in the [paper](hinges.pdf). A separate internal read checked the nine products in the rearrangement argument, the spectral interpolation, the entropy of irregular stationary walks, injectivity corrections and the exponent arithmetic. Reversal of a directed family can at most quadruple its energy. Backtracking adds at most one diagonal record per length.
* **Colored walks.** Reviewed the two extreme ranges of motion multiplicities, the radial cap under small doubling, the common list of ratios in the first sieve, and loss of one auxiliary label factor at the entropy-rate step. The radial deletion precedes marking. The upper tail of the hit count is paid under the tilted measure. The remaining marked area bound is applied before choosing sides.
* **Box step.** An additional read checked the paired-center estimates, including the use of the full rotation list for a third moment and the strengthened error estimates in the two applications of §22.6. A fixed exponent of 100 in the original error estimate would not by itself suffice here.
* **Iteration.** Checked the weighted matrix argument and the size-biased mixture calculation separately, including empty families, reversal of directed families and normalization by the mean size. In §28 the enlarged parameter is needed for the cutoff to match. The original value is restored for the remainder. The lower bound on comparisons in §28 uses the original box-regime threshold. The weaker bound in [compression](compression.md) applies only at the earlier stage.
* **External pins.** The argument was read against the four linked notes at [1b166f7](https://github.com/blakestone-x/math/commit/1b166f7aec546a3a380cbec7827eaf7d97e54378). Review focused on avoiding an extra dimension for each pin during specialization, affine versus homogeneous matching, a growing lower prime cutoff, the partition of intermediate primes and the cases of a bounded first scale and of no high bands. This extension is qualitative in the doubling parameter.

## Remaining mathematical review

1. Independently check whether [compression](compression.md) accounts for every use of the ordinary-distance bound. In particular check the changes of loss exponents in §§6–10, the marked-part and rectangle arguments of §§11–17, and the two changes of ground set in §§18–21. The field and height reductions are substantial dependencies.
2. Check the underlying lifting, congruence and weighted-count arguments in Price §§22–28. The two-orientation estimate through (28.13), the small-motion bound in §28.7, and the uniformity of the sieve for every choice of avoided sides are essential. The [mixture proof](iteration.md) uses those statements at the indicated parameters.
3. Verify the uses of the given field, the progression, all exceptional lists and power savings in §§29–32, especially their uniformity over multiple iterations. A growth factor in the constants depending on the number of iterations could invalidate the conclusion.
4. Check the dependencies for external pins independently, including specialization, the order action on long coordinates and both allocation lemmas. The graph consequences also require the earlier dense drawing theorem. No priority assessment has been completed.

## Reproduction

With Python 3.10 or later, assertions enabled, from this directory, run

```sh
python3 -B check_hinges.py | diff -u hinge-results.txt -
python3 -B check_endpoint.py | diff -u endpoint-results.txt -
```

* [check_hinges.py](check_hinges.py) · [results](hinge-results.txt). All 63 nonempty subgraphs of a square plus a rectangle, an irregular disconnected graph and a collinear set with unique positive unordered distances. The script constructs the matrix from projective line intersections and checks collision energies independently by enumerating walks through four steps. Integer powers test entropy inequalities. Rational arithmetic checks the incidence products and illustrative truncation exponents.
* [check_endpoint.py](check_endpoint.py) · [results](endpoint-results.txt). Tests 124 finite mixtures on a square, including 128 empty component choices, and a three-by-three grid mixture. Uses exact rational spectral upper certificates, compares the averaged energies after reversal, and checks paired-center squares and 9,840 labeled allocation samples. It verifies selected exponent inequalities and bounds the Hölder margin by a rational Taylor estimate. The avoidance flags in these tests are artificial. They test counting identities without assuming a number-field sieve.

The examples cannot prove asymptotic estimates or exclude an error in an imported argument. To typeset the [direct proof](hinges.tex), run `pdflatex -halt-on-error hinges.tex` twice with the packages in its preamble. The five-page [PDF](hinges.pdf) was compiled twice and checked for warnings and layout. The conditional proof and the external pin proof are in the linked Markdown notes.
