# Cyclic survival and binary mirrors

Blake Stone · 1 January 2027 · AI-assisted research draft

[Paper, 14 pages](Cyclic-Survival.pdf) · [Editable source](Cyclic-Survival.tex) · [Lean theorems](lean/Check.lean) · [Build and axiom report](lean-results.txt) · [Prior work](NOVELTY.md) · [Independent checks](verify.py)

## The correction in one example

Logvinovich and Perez's [Addendum v2.3, Theorem 2.2](https://github.com/Dr-Logvinovich/klein-v4-mirror-primes/blob/bf1880225beaeed783a319d158c704a8a99c9edd/platonic_mirror_addendum/platonic_mirror_bicone_addendum_v2_3.tex#L161-L180) asks when every cyclic rotation of a gap word avoids divisibility. The [published loop](https://github.com/Dr-Logvinovich/klein-v4-mirror-primes/blob/bf1880225beaeed783a319d158c704a8a99c9edd/platonic_mirror_addendum/platonic_mirror_omni_v2_3.py#L1330) checks whether a signed sum equals zero. A nonzero multiple of the modulus also fails the divisibility test.

In base 2, gaps **(1, 1, 2, 2, 2, 2, 2)** give the seven signed sums **6, −4, 6, 6, 6, 6, 6**. All seven avoid zero. Six vanish modulo 3. The original integer is 5463, divisible by 3. The source formula correctly counts words avoiding exact cancellation, and its separate assertion about arbitrary permutations survives.

For at least one odd gap, the modulus in base 2 is 3. The exact number of labelled sign patterns surviving all rotations, excluding the all-positive pattern, is

$$
S_3(k)=\frac{2^{k-1}+(-1)^k}{3}-\mathbf{1}_{3\mid k}+\mathbf{1}_{2\mid k}\,2^{k/2}.
$$

| Number of gaps | Exact cancellation avoided | Divisibility by 3 avoided |
|---:|---:|---:|
| 5 | 5 | 5 |
| 7 | 28 | **21** |
| 9 | 129 | 84 |
| 11 | 561 | 341 |
| 19 | 169,765 | 87,381 |

The fraction tends to **1/6**. This counts sign patterns, with each starting position distinguished. The 21 patterns at seven gaps form three rotation classes.

## What extends beyond this example

- **All moduli.** The paper gives two binomial sums for an arbitrary nonempty finite set of moduli at least 3. For at least two gaps, no pattern survives exactly when the gap count is odd and either it is three or the test includes modulus four.
- **Counting rotations and mirrors.** A finite transfer rule tracks forward and reversed sums. An arbitrary-weight criterion identifies when the four mirror labels cover a face and odd multiples of 60 supply the opposite face.
- **Joint count.** Fix an odd total exponent modulo 4, outer gaps at least three and an even number of gaps. Count each labelled gap vector modulo 4 once. Among those surviving every rotation modulo 3, the share covering the positive face at the initial cut tends to **4/25**. The two odd classes first trade places at binary weight **37**, then alternate. This sampling model gives no estimate of simultaneous primality.
- **Numerical examples.** The 18 eight-prime sets from the source reproduce. Seven balanced shifts preserve the mean 786,432. The other 11 shift all four entries in parallel and change the mean by 30 times the shift index. The paper reviews each of the 14 source items on pages 8–12.

## Lean verification

All 22 modules compiled with Lean 4.24.0 and its standard library. The driver audited 31 declarations. No proof placeholders, native evaluation or additional axioms are used. The reports show only the standard assumptions propext, Classical.choice and Quot.sound where needed.

| Result | Entry point |
|---|---|
| Positive gaps, sign reduction and canonical realization | [Base.lean](lean/Base.lean) |
| Counterexample and seven-gap count | [Main.lean](lean/Main.lean) |
| All lengths, single modulus and binary formula | [General.lean](lean/General.lean) |
| All lengths, multiple moduli and exact extinction | [Multi.lean](lean/Multi.lean) and [Extinction.lean](lean/Extinction.lean) |
| Reflected strip enumeration by the method of images | [Images.lean](lean/Images.lean) |
| Effective convergence to 1/6 | [BinaryLimit.lean](lean/BinaryLimit.lean) |
| Labelled paths and weighted filtering | [Transfer.lean](lean/Transfer.lean) |
| Character criterion and normalized residues from bits | [Characters.lean](lean/Characters.lean) and [Connection.lean](lean/Connection.lean) |
| Cumulative coordinates and multiplicities | [Coordinates.lean](lean/Coordinates.lean) and [Walks.lean](lean/Walks.lean) |
| Joint formulas, weight 37 and 4/25 in residue coordinates | [Lifts.lean](lean/Lifts.lean), [Refinement.lean](lean/Refinement.lean) and [Limit.lean](lean/Limit.lean) |

The results are formalized as separate theorems. Page 13 explains the boundaries. The manuscript identifies the ordered positions of nonzero bits with the residue coordinates used in the joint enumeration. The spectral and Burnside arguments, further asymptotics and all 14 source audits are outside the scope of a single end-to-end Lean verification. No external peer review, priority determination or independent certification of the large prime archives is claimed.

## Reproduce

With the pinned Lean toolchain on PATH and Python 3.10 or newer, run these commands from this directory. The scripts use no third-party Python packages.

```sh
python3 -I -B lean/check.py
python3 -I -B verify.py
```

Compare against [lean-results.txt](lean-results.txt) and [results.txt](results.txt). The finite checks include 455 exhaustive comparisons over moduli and lengths, 48 direct gap-sum checks, 120 transfer comparisons and full enumeration of the joint count through eight gaps. Rebuild the paper with two runs of `pdflatex Cyclic-Survival.tex`.

## Priority and next question

The authors supplied the underlying question and prime examples. Classical strip walks, cyclic closure of regular languages and the established minimum-weight result for 127 are credited in the [literature note](NOVELTY.md). The exact joint count and the weight-37 comparison are candidates for further review.

What happens if the total exponent is fixed exactly? Different residue patterns can then represent different numbers of gap words. The uniform residue-class limit does not automatically apply.
