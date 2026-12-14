# Big Math Research — checkpoint 19

**14 December 2026 (US Central) · Six GPT-6.3 Astra / extra-high research tracks, six hostile reviews and one cross-package audit**

This checkpoint proves that the isolated 173-adic defect-two quadratic is irrational, classifies the second accumulation of the restricted Shankar hierarchy, and gives an exact terminating evaluator for the finite cost-two population in the tenth greedy gap. Three further tracks establish new structural or quantitative partial theorems. Every result is an AI-assisted proof proposal awaiting external specialist review, formal verification and priority confirmation.

## Complete theorem-level results in their stated scope

### 1. The isolated defect-two quadratic is irrational

For the five-cell derangement series, the [irrationality package](../Derangement-limits/transcendental/d-finite/equation/profile/compact/degree/locus/rational/parameters/irrational/README.md) proves that every admissible monic quadratic over \(\mathbb Q_{293}\) has normalized defect at most one. This bound is sharp: the integral interior chart contains exactly 283 residue triples, each lifting to a one-parameter local graph.

The unique defect-two coefficient pair previously isolated over \(\mathbb Q_{173}\) therefore has no embedding into \(\mathbb Q_{293}\). Its coefficient field \(L\) has exactly one embedding in \(\mathbb Q_{173}\), none in \(\mathbb Q_{293}\), trivial rational automorphism group and \([L:\mathbb Q]\ge3\). In particular the pair is irrational and is contained in no finite nilpotent Galois extension of \(\mathbb Q\). At least one coefficient lies outside every such extension, although the proof does not determine which one.

The complete prime-293 census covers 85,556 interior classes, all 86,143 projective classes, 585 distinct endpoint classes, both double endpoints and all symbol and tangent directions. Six adjacent degree-two gcds are false positives after normalization. At the final class \((b,c)=(160,82)\), the apparent roots \(-31,-32\) also kill the middle row and \(G(t)G(t-1)\); a normalized minor \(134t+233\) excludes both. The hostile reviewer rebuilt the operator, reversed the census order, reproduced all 283 unit Jacobians and independently checked the field argument.

### 2. The second accumulation of sharp Shankar exponents

The [second-accumulation package](../Shankar-lattice-words/log-concavity/second-accumulation/README.md) proves that residual offset 53 is sharp at stage \(\omega+42\). It then classifies 608 stages through \(\omega+649\), followed by alternating unique equalities \((602+2i,5)\) and \((631+2i,5)\), whose exponents increase to

\[
\lambda_5=\log_{6/5}\!\left(\frac{5226826488}{3663254375}\right)=1.949590516164873\ldots .
\]

At stage \(\omega\cdot2\), the sharp exponent jumps to

\[
\log_{17/11}\!\left(\frac{26887144729}{11506828410}\right)=1.949626499255022\ldots,
\]

with equality only at \((24,33)\). Forty-five consecutive stages are classified from there through \(\omega\cdot2+44\); afterward all retained comparisons are strict at \(3909/2000=1.9545\).

The proof checks 60,492 finite comparisons, 694 schedule entries, 134,435 positive Newton coefficients with 27 leading cancellations, and two central covers of 2,251,111 and 2,533,458 boxes. The hostile reviewer independently reconstructed every rank and logarithm enclosure, regenerated the rows at a wider packing and passed a third 2,454,127-box cover. Sharpness of the next candidate \((44,4)\) remains open.

### 3. Exact finite cost-two populations by a terminating evaluator

Let \(N_2(h)\) count skips between the ninth and tenth greedy \(B_h\) terms whose minimum uncancelled collision multiplicity is exactly two. The [finite-population package](../Greedy-Bh/tenth/cost/density/finite/README.md) supplies an exact terminating evaluator for every \(1\le h\le23,323\), after which the prior onset theorem applies.

The shipped lookup contains 19,561 of the 23,323 finite orders. The remaining 3,762 values are computed on demand by the same certified canonical algorithm and are not yet pre-tabulated. From order 6,000 through 23,323 the repaired thirteen-inequality formula is exact, with total 596,028,799,840,263,895,591. At order 23,323,

\[
N_2(23,323)=244,705,412,844,080,734.
\]

On the five eventual-zero residue classes there are 26,004,094 cost-two skips in total, at 51 orders. The last is \(h=421\), with 178. At \(h=4,124\), a residual region contributes 6,492 missed skips, giving \(N_2(4,124)=50,485,898,419\).

The two cost-three orders are resolved at population level: \(h=5\) has one cost-two skip, 22,663, and \(h=21\) has seven explicitly listed cost-two skips beside its single cost-three skip.

The proof uses 12 covers totaling 135,649,472 shared and 607,468,909 individual boxes, 16,103 cone rows and exact residual searches. Review found one uninitialized temporary in the C++ source; changing `Row temp;` to `Row temp{};` left every affected transcript byte-identical. The combined six-part replay passed before the repair, and the two affected parts plus alternate 763-million-box checks passed afterward. A second complete six-part replay after the one-line repair was not performed and is disclosed in the package.

## Substantial partial theorems

### Tree-transmission relation spectrum

The [spectrum package](../Tree-transmission/ties/arithmetic/effective/windows/count/height/derivative/gaps/lines/spectrum/README.md) determines all nine successive-minimum exponents for quadratic relations on the critical strip. The first five have height \(K^{1/5+o(1)}\), and the last four have height \(K^{1/4+o(1)}\). Uniformly for \(1\le H\le K^{1/4-\varepsilon}\),

\[
\min_{0<\|a\|_\infty\le H}|a\cdot Y|=K^{1+o(1)}H^{-4},
\]

for \(Y=(K,J,N,J^2-2K^2,N^2-3K^2)\), with a matching dual approximation theorem and \(\gcd(K,J,N)=K^{o(1)}\).

This is an ineffective structural theorem. It shows that the rounding strip alone cannot force the small relation needed by the previous effective last-tie criterion. The absolute last tie and spectra in higher ordinary degree remain open. Independent review reproduced the exact minima, 18,100 dual witnesses, all 65,024 graph comparisons through order 512 and the low-degree rank calculations.

### A369303 predecessor budgets

The [predecessor package](../A369303/predecessors/README.md) strengthens the unconditional necessary clearance tests in the actual inherited eighth trial:

| Test | Protected band | No-8 subset |
|---|---:|---:|
| \(\tau_5\) | more than 49.90% | more than 38.41% |
| \(\tau_6\) | more than 97.40% | more than 80.14% |
| \(\tau_7\) | more than 99.95% | more than 99.30% |

An additional exact event-order theorem forces \(B-6\) before \(\tau_5\), followed after the test by consecutive answers \(B-10,B-3,B-9\) through requests \(7,97,7\), under the stated two deficit bounds. The hostile review reproduced all interval maxima, continuation ratios, digit counts and strict timing. The actual giant counts and eventual leading-8 bit remain open.

### Erdős Problem 614 at \(k=13\)

The [extreme-score package](../Erdos-614-fifteen-vertices/extreme-scores/README.md) improves the vanishing nongood-arc bound to

\[
\eta\ge16d^{-1/3}-O(d^{-2/5})
\]

for the split graph of an admissible girth-at-least-seven graph of mean degree \(d\ge(n/2)^{1/5}\). The coefficient rises from \(63/4=15.75\) to 16.

The original attempted vertex-deletion proof was rejected because its rescaled error can be order \(B\). The corrected proof completes the tournament first, samples vertices, independently retains weighted arrows and deletes one arrow per surviving transitive triple. This has expected loss \(O(Bt^{-1/5})\). Two exact meshes check 317,548 rational samples, and an independent reviewer used different panels and direct polynomial expansions. The guarantee still tends to zero, so the limsup linear interval remains \([2/5,11/20]\).

## Review record and limitations

Each package received an independent hostile review, followed by a seventh cross-package audit. Review forced one source-safety repair in the greedy C++ checker and rejected an invalid vertex-deletion route in the Erdős argument before publication. A tree source locator was corrected from printed page 258 to 257. No blocking mathematical error remained.

These are internal AI reviews, not external peer review. Formal verification, external specialist review, novelty and priority confirmation remain outstanding. This checkpoint does **not** solve the global tree last-tie problem, the A369303 eventual bit, the Erdős linear coefficient, or rational defect-one existence.

## Sharpest next questions

1. Decide whether any rational quadratic of height above 32,768 has normalized defect one.
2. Prove or refute sharpness of \((44,4)\) at Shankar stage \(\omega\cdot2+45\).
3. Fill the 3,762 evaluator-only greedy entries and locate the last positive correction below order 6,000.
4. Exploit the exact zero-score cubic, beyond the rounding strip, to make the tree spectrum effective at putative ties.
5. Evaluate the true A369303 counts before \(\tau_5\), or exclude the forced \(7,97,7\) consecutive pattern.
6. Force a fixed positive nongood fraction in Erdős 614 rather than another vanishing \(d^{-1/3}\) improvement.
